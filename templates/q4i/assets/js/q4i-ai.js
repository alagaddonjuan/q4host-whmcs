(function () {
    'use strict';

    var root = document.getElementById('q4iAiRoot');
    if (!root) return;

    var cfg = window.Q4I_AI_CONFIG || {};
    var webRoot = (cfg.webRoot || '').replace(/\/+$/, '');
    var endpoint = cfg.endpoint || (webRoot + '/q4i-ai-api.php');
    function absUrl(rel) {
        if (!rel) return webRoot + '/';
        if (/^https?:\/\//i.test(rel) || rel.charAt(0) === '/') return rel;
        return webRoot + '/' + rel;
    }
    var panel = document.getElementById('q4iAiPanel');
    var launcher = document.getElementById('q4iAiLauncher');
    var closeBtn = document.getElementById('q4iAiClose');
    var tabs = root.querySelectorAll('[data-q4i-tab]');
    var panes = root.querySelectorAll('[data-q4i-pane]');

    function el(tag, className, text) {
        var node = document.createElement(tag);
        if (className) node.className = className;
        if (typeof text === 'string') node.textContent = text;
        return node;
    }

    function clearEl(node) {
        while (node.firstChild) node.removeChild(node.firstChild);
    }

    function setMode(mode) {
        tabs.forEach(function (t) {
            t.classList.toggle('active', t.getAttribute('data-q4i-tab') === mode);
        });
        panes.forEach(function (p) {
            p.classList.toggle('active', p.getAttribute('data-q4i-pane') === mode);
        });
    }

    function openPanel(mode) {
        if (mode) setMode(mode);
        panel.hidden = false;
        launcher.setAttribute('aria-expanded', 'true');
        panel.classList.add('is-open');
    }

    function closePanel() {
        panel.classList.remove('is-open');
        panel.hidden = true;
        launcher.setAttribute('aria-expanded', 'false');
    }

    launcher.addEventListener('click', function () {
        if (panel.hidden) {
            openPanel(cfg.defaultMode || 'advisor');
        } else {
            closePanel();
        }
    });

    closeBtn.addEventListener('click', closePanel);

    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape' && !panel.hidden) {
            closePanel();
        }
    });

    tabs.forEach(function (tab) {
        tab.addEventListener('click', function () {
            setMode(tab.getAttribute('data-q4i-tab'));
        });
    });

    // Global click delegation for page contextual buttons: [data-q4i-ai-launch]
    document.addEventListener('click', function (e) {
        var trigger = e.target.closest('[data-q4i-ai-launch]');
        if (!trigger) return;
        e.preventDefault();
        var mode = trigger.getAttribute('data-q4i-ai-launch') || 'advisor';
        openPanel(mode);

        if (mode === 'support') {
            var subj = document.getElementById('inputSubject');
            var msg = document.getElementById('inputMessage');
            var combined = ((subj && subj.value ? subj.value : '') + ' ' + (msg && msg.value ? msg.value : '')).trim();
            var qInput = document.getElementById('q4iSupportQuestion');
            if (combined && qInput) {
                qInput.value = combined.slice(0, 450);
                runSupport(combined);
            }
        } else if (mode === 'diagnose') {
            var domInput = document.getElementById('q4iDiagDomain');
            if (domInput && !domInput.value && Array.isArray(cfg.clientDomains) && cfg.clientDomains.length > 0) {
                domInput.value = cfg.clientDomains[0];
            }
        }
    });

    // Quick domain pick chips inside Site Health tab
    root.querySelectorAll('[data-q4i-fill-domain]').forEach(function (chip) {
        chip.addEventListener('click', function () {
            var input = document.getElementById('q4iDiagDomain');
            if (input) {
                input.value = chip.getAttribute('data-q4i-fill-domain') || '';
                runDiagnose(input.value);
                var resBox = document.getElementById('q4iDiagResults');
                if (resBox && resBox.scrollIntoView) {
                    resBox.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                }
            }
        });
    });

    function postApi(payload) {
        var data = Object.assign({
            token: cfg.token || '',
            currency_id: cfg.currencyId || 0
        }, payload);
        return fetch(endpoint, {
            method: 'POST',
            credentials: 'same-origin',
            headers: {
                'Content-Type': 'application/json',
                'X-Q4I-Token': cfg.token || ''
            },
            body: JSON.stringify(data)
        }).then(function (r) {
            return r.json();
        });
    }

    function setLoading(container, msg) {
        clearEl(container);
        var box = el('div', 'q4i-ai-loading');
        if (cfg.faviconUrl) {
            var spinWrap = el('span', 'q4i-mini-loader');
            spinWrap.appendChild(el('span', 'q4i-mini-ring'));
            var ico = document.createElement('img');
            ico.src = cfg.faviconUrl;
            ico.alt = '';
            ico.width = 14;
            ico.height = 14;
            spinWrap.appendChild(ico);
            box.appendChild(spinWrap);
        } else {
            box.appendChild(el('i', 'fas fa-circle-notch fa-spin'));
        }
        box.appendChild(document.createTextNode(' ' + msg));
        container.appendChild(box);
    }

    function appendInlineFormatted(parent, lineText) {
        var tokenRe = /(\*\*[^*]+\*\*|`[^`]+`)/g;
        var lastIdx = 0;
        var match;
        while ((match = tokenRe.exec(lineText)) !== null) {
            if (match.index > lastIdx) {
                parent.appendChild(document.createTextNode(lineText.slice(lastIdx, match.index)));
            }
            var tok = match[0];
            if (tok.slice(0, 2) === '**' && tok.slice(-2) === '**') {
                var strong = document.createElement('strong');
                strong.textContent = tok.slice(2, -2);
                parent.appendChild(strong);
            } else if (tok.charAt(0) === '`' && tok.charAt(tok.length - 1) === '`') {
                var code = document.createElement('code');
                code.textContent = tok.slice(1, -1);
                parent.appendChild(code);
            }
            lastIdx = match.index + tok.length;
        }
        if (lastIdx < lineText.length) {
            parent.appendChild(document.createTextNode(lineText.slice(lastIdx)));
        }
    }

    function renderSummary(container, summaryText, badgeLabel) {
        var box = el('div', 'q4i-ai-summary');
        if (badgeLabel) {
            box.appendChild(el('span', 'q4i-ai-badge', badgeLabel));
        }
        var lines = String(summaryText || '').replace(/\r\n/g, '\n').split('\n');
        var listEl = null;
        lines.forEach(function (rawLine) {
            var line = rawLine.trim();
            if (!line) {
                listEl = null;
                return;
            }
            var numMatch = line.match(/^(\d+)[.)]\s+(.*)$/);
            var bulMatch = line.match(/^[-*•]\s+(.*)$/);
            if (numMatch || bulMatch) {
                if (!listEl || (numMatch && listEl.tagName !== 'OL') || (bulMatch && listEl.tagName !== 'UL')) {
                    listEl = document.createElement(numMatch ? 'ol' : 'ul');
                    listEl.className = 'q4i-ai-summary-list';
                    box.appendChild(listEl);
                }
                var li = document.createElement('li');
                appendInlineFormatted(li, numMatch ? numMatch[2] : bulMatch[1]);
                listEl.appendChild(li);
            } else {
                listEl = null;
                var p = document.createElement('p');
                appendInlineFormatted(p, line);
                box.appendChild(p);
            }
        });
        container.appendChild(box);
    }

    // Mode 1: Plan Advisor
    var advisorForm = document.getElementById('q4iAiAdvisorForm');
    if (advisorForm) {
        advisorForm.addEventListener('submit', function (e) {
            e.preventDefault();
            var container = document.getElementById('q4iAdvisorResults');
            var workload = document.getElementById('q4iWorkload').value;
            var budget = document.getElementById('q4iBudget').value;
            var query = document.getElementById('q4iAdvisorQuery').value.trim();

            setLoading(container, 'Scanning live Q4 plans & pricing...');
            postApi({ action: 'advisor', workload: workload, budget: budget, query: query })
                .then(function (res) {
                    clearEl(container);
                    if (!res || !res.ok) {
                        container.appendChild(el('div', 'q4i-ai-error', (res && res.error) || 'Could not load plan recommendations.'));
                        return;
                    }
                    var engineTag = res.provider === 'local' ? 'Q4I Live Catalog' : 'Q4I Plan Advisor';
                    renderSummary(container, res.summary, engineTag);

                    if (res.detected_domain && res.domain_check_url) {
                        var domLink = el('a', 'q4i-ai-domain-banner', 'Check Domain Availability: ' + res.detected_domain + ' ->');
                        domLink.href = absUrl(res.domain_check_url);
                        container.appendChild(domLink);
                    }

                    (res.plans || []).forEach(function (plan, idx) {
                        var card = el('div', 'q4i-ai-plan-card' + (idx === 0 ? ' is-top' : ''));
                        var top = el('div', 'q4i-ai-plan-head');
                        var titleWrap = el('div');
                        titleWrap.appendChild(el('strong', '', plan.name));
                        titleWrap.appendChild(el('small', '', plan.group));
                        top.appendChild(titleWrap);

                        var priceBox = el('div', 'q4i-ai-plan-price');
                        priceBox.appendChild(el('strong', '', plan.price_formatted));
                        priceBox.appendChild(el('span', '', plan.cycle));
                        top.appendChild(priceBox);
                        card.appendChild(top);

                        if (plan.description) {
                            card.appendChild(el('p', 'q4i-ai-plan-desc', plan.description));
                        }
                        var cta = el('a', 'q4i-ai-plan-cta', 'Select & Configure ->');
                        cta.href = absUrl(plan.cart_url);
                        card.appendChild(cta);
                        container.appendChild(card);
                    });
                })
                .catch(function () {
                    clearEl(container);
                    container.appendChild(el('div', 'q4i-ai-error', 'Network error contacting Q4I AI endpoint.'));
                });
        });
    }

    // Mode 2: Real-Time Site Health
    function runDiagnose(domain) {
        var container = document.getElementById('q4iDiagResults');
        setLoading(container, 'Checking live DNS, HTTPS & SSL for ' + domain + '...');
        postApi({ action: 'diagnose', domain: domain })
            .then(function (res) {
                clearEl(container);
                if (!res || !res.ok) {
                    container.appendChild(el('div', 'q4i-ai-error', (res && res.error) || 'Diagnostic check failed.'));
                    return;
                }
                var tag = res.provider === 'local' ? 'Q4I Site Diagnostics' : 'Q4I Live Diagnostics';
                renderSummary(container, res.summary, tag);

                var list = el('div', 'q4i-ai-checks');
                (res.checks || []).forEach(function (chk) {
                    var row = el('div', 'q4i-ai-check is-' + chk.status);
                    row.appendChild(el('span', 'q4i-ai-check-badge', chk.status.toUpperCase()));
                    var body = el('div', 'q4i-ai-check-body');
                    body.appendChild(el('strong', '', chk.label));
                    body.appendChild(el('p', '', chk.detail));
                    row.appendChild(body);
                    list.appendChild(row);
                });
                container.appendChild(list);

                if (res.ticket_prefill_url) {
                    var btn = el('a', 'q4i-ai-plan-cta', 'Need Help? Attach Report to Ticket ->');
                    btn.href = absUrl(res.ticket_prefill_url);
                    container.appendChild(btn);
                }
            })
            .catch(function () {
                clearEl(container);
                container.appendChild(el('div', 'q4i-ai-error', 'Network error running diagnostic probe.'));
            });
    }

    var diagForm = document.getElementById('q4iAiDiagnoseForm');
    if (diagForm) {
        diagForm.addEventListener('submit', function (e) {
            e.preventDefault();
            var domain = document.getElementById('q4iDiagDomain').value.trim();
            if (domain) runDiagnose(domain);
        });
    }

    // Mode 3: Instant Ticket Deflection & KB Help
    function runSupport(question) {
        var container = document.getElementById('q4iSupportResults');
        setLoading(container, 'Searching Q4 Knowledgebase & network status...');
        postApi({ action: 'support', question: question })
            .then(function (res) {
                clearEl(container);
                if (!res || !res.ok) {
                    container.appendChild(el('div', 'q4i-ai-error', (res && res.error) || 'Could not search Knowledgebase.'));
                    return;
                }
                var tag = res.provider === 'local' ? 'Q4I Help Desk' : 'Q4I Instant Help';
                renderSummary(container, res.summary, tag);

                if (Array.isArray(res.network_issues) && res.network_issues.length > 0) {
                    var net = el('div', 'q4i-ai-error');
                    net.textContent = 'Notice: ' + res.network_issues[0].status + ' — ' + res.network_issues[0].title;
                    container.appendChild(net);
                }

                (res.articles || []).forEach(function (art) {
                    var aCard = el('a', 'q4i-ai-kb-card');
                    aCard.href = absUrl(art.url);
                    aCard.target = '_blank';
                    aCard.appendChild(el('strong', '', art.title));
                    aCard.appendChild(el('p', '', art.snippet));
                    container.appendChild(aCard);
                });

                if (res.open_ticket_url) {
                    var tBtn = el('a', 'q4i-ai-plan-cta', 'Still Need Help? Open Support Ticket ->');
                    tBtn.href = absUrl(res.open_ticket_url);
                    container.appendChild(tBtn);
                }
            })
            .catch(function () {
                clearEl(container);
                container.appendChild(el('div', 'q4i-ai-error', 'Network error searching Q4 Help.'));
            });
    }

    var supportForm = document.getElementById('q4iAiSupportForm');
    if (supportForm) {
        supportForm.addEventListener('submit', function (e) {
            e.preventDefault();
            var question = document.getElementById('q4iSupportQuestion').value.trim();
            if (question) runSupport(question);
        });
    }

    // Set unambiguous starting tab matching current page
    if (cfg.defaultMode) {
        setMode(cfg.defaultMode);
    }
})();
