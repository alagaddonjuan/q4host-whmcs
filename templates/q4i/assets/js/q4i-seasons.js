/**
 * Q4I Nigerian Weather Seasonal Effects System
 * Automatically switches ambient visual effects based on Nigeria's seasonal calendar:
 * - Dec 1 - Feb 29: Harmattan Breeze (cool hazy golden/ivory dust motes & gentle trade wind)
 * - Mar 1 - Apr 30: Sunny Dry Glow (warm solar ambient embers)
 * - May 1 - Oct 15: Nigerian Rainy Season (diagonal frosted raindrops & aqua mist)
 * - Oct 16 - Nov 30: Clear Breeze (cool emerald/cyan post-rains transition particles)
 * Non-blocking 60fps canvas with localStorage toggle via #q4iSeasonToggle.
 */
(function () {
    'use strict';

    var STORAGE_KEY = 'q4i_season_effects';
    var prefersReduced = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (prefersReduced) {
        return;
    }

    function getNigerianWeatherSeason() {
        var now = new Date();
        var m = now.getMonth() + 1; // 1-12
        var d = now.getDate();      // 1-31

        // Harmattan: Dec, Jan, Feb
        if (m === 12 || m === 1 || m === 2) {
            return {
                id: 'harmattan',
                label: 'Harmattan Breeze',
                icon: 'fas fa-wind',
                count: 34,
                colors: ['rgba(253,230,138,0.68)', 'rgba(255,255,255,0.72)', 'rgba(186,230,253,0.52)']
            };
        }
        // Hot Dry Season: Mar - Apr
        if (m === 3 || m === 4) {
            return {
                id: 'dry_sunny',
                label: 'Sunny Dry Glow',
                icon: 'fas fa-sun',
                count: 26,
                colors: ['rgba(251,191,36,0.58)', 'rgba(254,243,199,0.72)', 'rgba(34,199,248,0.42)']
            };
        }
        // Nigerian Rainy Season: May 1 - Oct 15 (peaks Jun-Sep)
        if ((m >= 5 && m <= 9) || (m === 10 && d <= 15)) {
            return {
                id: 'rainy',
                label: 'Rainy Season',
                icon: 'fas fa-cloud-rain',
                count: 42,
                colors: ['rgba(125,211,252,0.72)', 'rgba(34,199,248,0.58)', 'rgba(255,255,255,0.65)']
            };
        }
        // Post-Rains Clear Transition: Oct 16 - Nov 30
        return {
            id: 'transition',
            label: 'Clear Breeze',
            icon: 'fas fa-feather-alt',
            count: 28,
            colors: ['rgba(16,185,129,0.52)', 'rgba(34,199,248,0.52)', 'rgba(255,255,255,0.74)']
        };
    }

    var season = getNigerianWeatherSeason();
    var enabled = localStorage.getItem(STORAGE_KEY) !== 'off';
    var canvas = null;
    var ctx = null;
    var particles = [];
    var rafId = null;

    function createCanvas() {
        if (canvas) return;
        canvas = document.createElement('canvas');
        canvas.id = 'q4i-season-canvas';
        canvas.setAttribute('aria-hidden', 'true');
        canvas.style.cssText = 'position:fixed;inset:0;width:100%;height:100%;pointer-events:none;z-index:5;';
        document.body.appendChild(canvas);
        ctx = canvas.getContext('2d');
        resizeCanvas();
        initParticles();
        window.addEventListener('resize', resizeCanvas);
    }

    function resizeCanvas() {
        if (!canvas) return;
        canvas.width = window.innerWidth;
        canvas.height = window.innerHeight;
    }

    function spawnParticle(startEdge) {
        var w = canvas ? canvas.width : 1200;
        var h = canvas ? canvas.height : 800;

        if (season.id === 'rainy') {
            return {
                x: Math.random() * (w + 160),
                y: startEdge ? (-15 - Math.random() * 50) : Math.random() * h,
                len: 9 + Math.random() * 11,
                r: 1.1 + Math.random() * 0.7,
                vy: 3.4 + Math.random() * 2.2,
                vx: -0.55 - Math.random() * 0.35,
                swayAmp: 0,
                phase: 0,
                rot: 0,
                rotSpeed: 0,
                color: season.colors[Math.floor(Math.random() * season.colors.length)]
            };
        }

        if (season.id === 'harmattan') {
            return {
                x: startEdge ? (-20 - Math.random() * 40) : Math.random() * w,
                y: Math.random() * h,
                len: 0,
                r: 1.6 + Math.random() * 3.0,
                vy: 0.18 + Math.random() * 0.45,
                vx: 0.45 + Math.random() * 0.65,
                swayAmp: 0.35 + Math.random() * 0.5,
                phase: Math.random() * Math.PI * 2,
                rot: Math.random() * Math.PI * 2,
                rotSpeed: (Math.random() - 0.5) * 0.015,
                color: season.colors[Math.floor(Math.random() * season.colors.length)]
            };
        }

        var risesUp = season.id === 'dry_sunny';
        return {
            x: Math.random() * w,
            y: startEdge ? (risesUp ? h + 15 : (-10 - Math.random() * 40)) : Math.random() * h,
            len: 0,
            r: 2.0 + Math.random() * 3.4,
            vy: risesUp ? (-0.35 - Math.random() * 0.45) : (0.45 + Math.random() * 0.65),
            vx: -0.3 + Math.random() * 0.6,
            swayAmp: 0.4 + Math.random() * 0.7,
            phase: Math.random() * Math.PI * 2,
            rot: Math.random() * Math.PI * 2,
            rotSpeed: (Math.random() - 0.5) * 0.02,
            color: season.colors[Math.floor(Math.random() * season.colors.length)]
        };
    }

    function initParticles() {
        particles = [];
        for (var i = 0; i < season.count; i++) {
            particles.push(spawnParticle(false));
        }
    }

    function drawRainDrop(p) {
        ctx.save();
        ctx.strokeStyle = p.color;
        ctx.lineWidth = p.r;
        ctx.lineCap = 'round';
        ctx.beginPath();
        ctx.moveTo(p.x, p.y);
        ctx.lineTo(p.x + p.vx * 2.2, p.y + p.len);
        ctx.stroke();
        ctx.restore();
    }

    function drawSoftMote(p) {
        ctx.save();
        ctx.translate(p.x, p.y);
        ctx.fillStyle = p.color;
        ctx.shadowColor = season.id === 'harmattan' ? 'rgba(253, 230, 138, 0.35)' : 'rgba(34, 199, 248, 0.35)';
        ctx.shadowBlur = 7;
        ctx.beginPath();
        ctx.arc(0, 0, p.r, 0, Math.PI * 2);
        ctx.fill();
        ctx.restore();
    }

    function tick() {
        if (!enabled || !ctx || !canvas) return;
        ctx.clearRect(0, 0, canvas.width, canvas.height);

        for (var i = 0; i < particles.length; i++) {
            var p = particles[i];
            p.phase += 0.014;
            p.x += p.vx + (p.swayAmp ? Math.sin(p.phase) * p.swayAmp : 0);
            p.y += p.vy;
            p.rot += p.rotSpeed;

            if (p.y > canvas.height + 24 || p.y < -28 || p.x > canvas.width + 28 || p.x < -34) {
                particles[i] = spawnParticle(true);
            }

            if (season.id === 'rainy') {
                drawRainDrop(p);
            } else {
                drawSoftMote(p);
            }
        }

        rafId = window.requestAnimationFrame(tick);
    }

    function updateToggleUi() {
        var btn = document.getElementById('q4iSeasonToggle');
        if (!btn) return;
        var seasonLabel = btn.getAttribute('data-label-' + season.id) || season.label;
        var stateLabel = enabled ? (btn.getAttribute('data-on') || 'On') : (btn.getAttribute('data-off') || 'Off');
        btn.innerHTML = '<i class="' + season.icon + '"></i> <span>' + seasonLabel + ': ' + stateLabel + '</span>';
        btn.setAttribute('aria-pressed', enabled ? 'true' : 'false');
        btn.classList.toggle('active', enabled);
        btn.classList.toggle('is-active', enabled);
    }

    function startEffects() {
        createCanvas();
        canvas.style.display = 'block';
        if (!rafId) {
            rafId = window.requestAnimationFrame(tick);
        }
    }

    function stopEffects() {
        if (rafId) {
            window.cancelAnimationFrame(rafId);
            rafId = null;
        }
        if (canvas) {
            canvas.style.display = 'none';
        }
    }

    document.addEventListener('DOMContentLoaded', function () {
        updateToggleUi();
        if (enabled) {
            startEffects();
        }
        var btn = document.getElementById('q4iSeasonToggle');
        if (btn) {
            btn.addEventListener('click', function () {
                enabled = !enabled;
                localStorage.setItem(STORAGE_KEY, enabled ? 'on' : 'off');
                updateToggleUi();
                if (enabled) {
                    startEffects();
                } else {
                    stopEffects();
                }
            });
        }
    });
})();
