<?php

namespace Q4I\AiSuite;

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly.');
}

class Q4iThemeLang
{
    /**
     * Canonical English fallback strings for Q4I theme templates.
     * Any key missing from an active language pack automatically falls back here.
     *
     * @return array<string, string>
     */
    public static function getDefaults()
    {
        return [
            // Navigation & Header
            'nav_home' => 'Home',
            'nav_hosting' => 'Hosting',
            'nav_domain' => 'Domain',
            'nav_pricing' => 'Pricing',
            'nav_portal' => 'Portal',
            'nav_contact' => 'Contact',
            'nav_help' => 'Help',
            'nav_my_account' => 'My Account',
            'nav_client_area' => 'Client Area',
            'nav_dashboard' => 'Dashboard',
            'nav_order_service' => 'Order Service',
            'nav_open_ticket' => 'Open Ticket',
            'nav_currency' => 'Currency:',
            'nav_company_resources' => 'Company & Resources',

            // Mega Menus & Help Dropdown
            'mega_hosting_title' => 'RELIABLE HOSTING PLANS',
            'mega_save_annual' => 'Save More',
            'mega_with_annual' => 'with Annual Hosting',
            'mega_domain_title' => 'DOMAIN & MIGRATION',
            'mega_domain_tools' => 'DOMAIN PRICING & TOOLS',
            'mega_domain_lookup_title' => 'All TLD Pricing & Instant Lookup',
            'mega_domain_lookup_desc' => 'Check availability across global TLDs, transfer existing domains, and manage DNS effortlessly.',
            'mega_view_domain_pricing' => 'View Domain Pricing',
            'help_title' => 'Need Assistance?',
            'help_desc' => 'Our hosting engineers and billing team are available 24/7 to help.',
            'help_channels' => 'Support & Sales Channels',
            'help_open_ticket' => 'Open a Support Ticket',
            'help_browse_kb' => 'Browse Knowledgebase',
            'help_submit_ticket' => 'Submit Ticket',
            'help_presales' => 'Have a pre-sales question?',
            'help_quick_links' => 'Quick Links',

            // Hosting & Domain Menu Services
            'svc_web_hosting' => 'Web Hosting',
            'svc_web_short' => 'Fast, secure, and reliable hosting solutions for growing sites',
            'svc_wp_hosting' => 'WordPress Hosting',
            'svc_wp_short' => 'Optimized, managed, and high-performance WordPress hosting',
            'svc_cloud_hosting' => 'Cloud Hosting',
            'svc_cloud_short' => 'Scalable cloud infrastructure engineered for uptime',
            'svc_shared_hosting' => 'Shared Hosting',
            'svc_shared_short' => 'Affordable SSD hosting packed with free SSL & daily backups',
            'svc_vps_hosting' => 'VPS Hosting',
            'svc_vps_short' => 'Dedicated virtual resources with full root control',
            'svc_nvme_hosting' => 'NVMe Hosting',
            'svc_nvme_short' => 'Ultra-low latency NVMe storage for mission-critical apps',
            'dom_search_title' => 'Domain Name Search',
            'dom_search_short' => 'Find and register your ideal domain name instantly',
            'dom_transfer_title' => 'Domain Transfer',
            'dom_transfer_short_pre' => 'Transfer your domain seamlessly to',
            'dom_migrate_title' => 'Migrate Your Website',
            'dom_migrate_short' => 'Zero-downtime migration handled by our engineering team',

            // Company Pages
            'page_about' => 'About Us',
            'page_reviews' => 'Client Reviews',
            'page_blog' => 'Hosting Blog',
            'page_terms' => 'Terms & Conditions',
            'page_privacy' => 'Privacy Policy',

            // Footer & Weather & Modals
            'footer_cta_title' => 'Need a Hosting Plan for Your Business?',
            'footer_cta_desc_1' => 'Switch to',
            'footer_cta_desc_2' => 'today! Migrate your website effortlessly with our 24/7 engineering support.',
            'footer_explore_plans' => 'Explore Plans',
            'footer_tagline' => 'We provide reliable, secure, and high-performance hosting solutions tailored to your needs, ensuring fast, scalable, and dependable online operations.',
            'footer_quick_access' => 'Quick Access',
            'footer_all_pricing' => 'All Pricing',
            'footer_domains_client' => 'Domains & Client Area',
            'footer_search_domain' => 'Search Domain',
            'footer_website_migration' => 'Website Migration',
            'footer_domain_pricing' => 'Domain Pricing',
            'footer_order_services' => 'Order Services',
            'footer_company_pages' => 'Company & Pages',
            'footer_we_accept' => 'We Accept',
            'footer_bank_transfer' => 'Bank / Transfer',
            'footer_ssl_secured' => 'SSL Secured',
            'footer_open_ticket' => 'Open Support Ticket',
            'footer_weather' => 'Weather',
            'weather_harmattan' => 'Harmattan Breeze',
            'weather_dry_sunny' => 'Sunny Dry Glow',
            'weather_rainy' => 'Rainy Season',
            'weather_transition' => 'Clear Breeze',
            'weather_on' => 'On',
            'weather_off' => 'Off',
            'footer_recaptcha_pre' => 'Protected by reCAPTCHA · Google',
            'footer_recaptcha_and' => '&',
            'footer_recaptcha_post' => 'apply.',
            'footer_recaptcha_terms' => 'Terms',
            'modal_currency_note_1' => 'Switching updates storefront & plan pricing across the site. Your signed-in billing account settles invoices in',
            'modal_currency_note_2' => '(RexPay automatically converts USD invoices to NGN at checkout).',

            // Client Area Quick Launch Banner & Invoice Labels
            'ca_banner_title' => 'Need Another Hosting Node or Domain Name?',
            'ca_banner_desc' => 'Deploy NVMe hosting instantly, register new TLDs, or open a migration ticket with our team.',
            'ca_order_hosting' => 'Order Hosting',
            'ca_register_domain' => 'Register Domain',
            'ca_ai_health' => 'AI Site Health',
            'inv_rexpay_methods' => 'Cards / Transfer / USSD',

            // Live Plans & Plan Highlights
            'plan_most_popular' => 'Most Popular',
            'plan_popular' => 'Popular',
            'plan_best_value' => 'Best Value',
            'plan_setup_fee' => 'setup fee',
            'plan_instant_setup' => 'Instant setup',
            'plan_free_ssl' => 'Free SSL',
            'plan_get_started' => 'Get Started',
            'plan_order' => 'Order',
            'plan_more_features' => 'More Features',
            'plan_less_features' => 'Less Features',
            'hl_ssd_title' => '100% SSD Powered',
            'hl_ssd_desc' => 'Processor: 10 Core 2.20 GHz Intel Xeon(R) CPU, Memory: 128GB DDR4, Entry Processes 25/100, Physical Memory 1.0GB, IOPS 1000. Server location: USA, Europe.',
            'hl_packed_title' => 'Feature Packed',
            'hl_packed_desc' => "PHP 7, 8 & MySQL / MariaDB, CloudLinux, cPanel, Softaculous, Free SSL via Let's Encrypt, Weekly Backups, SpamExperts, and more!",
            'hl_unlim_title' => 'Unlimited Features',
            'hl_unlim_desc' => "Limits suck, and we know it. That's why aside from your allocated disk space and addon domains, we provide everything else without artificial limits.",
            'hl_mbg_title' => '3 Days Money Back Guarantee',
            'hl_mbg_desc' => "Not happy with our hosting? We'll give your payment back, no questions asked! Except Starter Plan...",
            'hl_read_policy' => 'Read Policy',

            // Homepage Hero & Deal Bar & Pricing Header
            'hero_badge' => 'High-Speed NVMe & Cloud Hosting',
            'hero_title_1' => 'Fast, Secure, and Reliable',
            'hero_title_hl' => 'Hosting',
            'hero_title_2' => 'You Can Trust',
            'hero_subtitle' => 'delivers enterprise-grade NVMe web hosting, automated SSL, and reliable cloud infrastructure for websites, email, and growing businesses.',
            'hero_cta' => 'Get Started',
            'deal_prefix' => 'Grab Our Hosting Deal: Starting at',
            'deal_suffix' => 'with Free SSL & Migration',
            'deal_btn' => 'Grab Deal Now',
            'plans_title' => 'Web Hosting Plans That Fit Your Budget',
            'plans_subtitle' => 'Experience ultra-fast loading speeds globally for seamless performance and reliability anywhere in the world.',
            'plans_advisor_btn' => 'Not sure which plan? Ask Q4I Plan Advisor',
            'plans_monthly' => 'Monthly',
            'plans_yearly' => 'Yearly',
            'plans_save30' => '(save 30%)',
            'cat_subtitle' => 'Browse live order categories directly from our billing platform.',
            'cat_default_desc' => 'Explore configurable packages and instant provisioning.',

            // Homepage Hosting Grid & Success Tabs
            'hosting_sec_title' => 'Tailored hosting solutions for every business need',
            'hosting_sec_sub' => 'Switch to a better host today! Migrate your website effortlessly with our expert support. Get started now!',
            'hosting_nvme_title' => 'NVMe SSD Hosting',
            'hosting_web_desc' => 'Fast, secure, and reliable web hosting solutions engineered for personal websites, startups, and corporate portals.',
            'hosting_wp_desc' => 'Optimized, auto-updated, and pre-cached WordPress hosting for peak Core Web Vitals and effortless site management.',
            'hosting_cloud_desc' => 'Elastic cloud clusters with automated failover, isolated compute, and instant vertical scaling on demand.',
            'hosting_nvme_desc' => 'Pure enterprise NVMe storage arrays delivering blazing-fast database queries and sub-second page loads.',
            'hosting_shared_desc' => 'Cost-effective shared hosting packed with one-click installers, automated SSL certificates, and email accounts.',
            'hosting_vps_desc' => 'Full root access, dedicated virtual cores, and scalable RAM for custom workloads, APIs, and SaaS deployments.',
            'see_more' => 'See More',
            'rating_text_pre' => 'Rated',
            'rating_text_post' => 'out of 5 by developers, agencies, and businesses worldwide.',

            'success_sec_title' => 'Kickstart your online success today.',
            'success_sec_sub' => 'Everything you need to deploy, scale, and protect your digital presence on one unified platform.',
            'success_t1_title_1' => 'Blazing-Fast Loading Websites,',
            'success_t1_title_2' => 'Speeds Worldwide.',
            'success_t1_desc' => 'Experience ultra-fast loading speeds globally for seamless performance and conversions.',
            'success_t1_b1_t' => 'Global CDN Integration:',
            'success_t1_b1_d' => 'Ensures fast content delivery across all regions.',
            'success_t1_b2_t' => 'Advanced Caching:',
            'success_t1_b2_d' => 'Reduces load times with smart caching technology.',
            'success_t1_b3_t' => 'NVMe SSD Storage:',
            'success_t1_b3_d' => 'Up to 10x faster data retrieval compared to traditional drives.',
            'success_t1_b4_t' => '24/7 Monitoring:',
            'success_t1_b4_d' => 'Ensures optimal server performance and proactive uptime protection.',
            'success_t1_btn' => 'Explore Hosting',

            'success_t2_title_1' => 'Choose a Hosting Plan That Best',
            'success_t2_title_2' => 'Matches Your Business Needs',
            'success_t2_desc' => 'Manage domains, SSL, email, DNS, and billing from one intuitive client portal.',
            'success_t2_b1_t' => 'Unified Control Panel:',
            'success_t2_b1_d' => 'Launch apps, manage DNS, and monitor resources easily.',
            'success_t2_b2_t' => 'One-Click Upgrades:',
            'success_t2_b2_d' => 'Scale CPU, RAM, and storage without downtime.',
            'success_t2_b3_t' => 'Automated Billing:',
            'success_t2_b3_d' => 'Transparent renewals, instant invoices, and multi-currency checkout.',
            'success_t2_btn' => 'Open Client Area',

            'success_t3_title_1' => 'Enterprise Security Built for',
            'success_t3_title_2' => 'Peace of Mind',
            'success_t3_desc' => 'Automated SSL, continuous malware defense, DDoS mitigation, and 2FA keep your workloads safe round the clock.',
            'success_t3_btn' => 'Free Migration',

            'success_tab1_t' => 'Fast & Reliable Performance',
            'success_tab1_d' => 'High-speed NVMe servers and 99.99% uptime SLA keep your website running smoothly.',
            'success_tab2_t' => 'All-in-One Management',
            'success_tab2_d' => 'Seamless domain registration, hosting, email, and DNS control in one unified platform.',
            'success_tab3_t' => 'Always-On Security & Backups',
            'success_tab3_d' => 'Free SSL, DDoS protection, daily backups, and 24/7 expert support keep your site protected.',

            // Homepage Reviews & Support Banner
            'reviews_title' => 'Trusted by Thousands, Read Their Stories',
            'reviews_sub' => 'Switch to a better host today! Migrate your website effortlessly with our expert support.',
            'reviews_btn' => 'Read All Reviews',
            'rev_1_text_1' => 'Reliable, fast, and always supportive — moving our storefronts to',
            'rev_1_text_2' => 'cut page load times in half. Their uptime is rock-solid, and technical support responds within minutes.',
            'rev_1_role' => 'E-Commerce Director',
            'rev_2_text' => 'Zero downtime during our 14-site migration. The control panel and domain DNS tools make client management effortless.',
            'rev_2_role' => 'Digital Agency Lead',
            'rev_3_text' => 'NVMe performance made a measurable difference in our WooCommerce checkout speed and Google Lighthouse scores.',
            'rev_3_role' => 'Store Founder',
            'rev_4_text' => 'Affordable, transparent pricing with no surprise renewal shocks. Billing and ticket support are always responsive.',
            'rev_4_role' => 'SaaS Engineer',
            'rev_5_text' => 'Provisioning our VPS took seconds, and automated daily backups already saved us after a bad plugin update.',
            'rev_5_role' => 'Product Manager',

            'support_title' => 'Award-Winning Support by an Outstanding Engineering Team',
            'support_b1_t' => '24/7 Expert Support',
            'support_b1_d' => 'Get round-the-clock technical assistance whenever you need it.',
            'support_b2_t' => 'Rapid Ticket Response',
            'support_b2_d' => 'Direct access to Linux & WordPress engineers without tier-1 scripts.',
            'support_b3_t' => '99% Customer Satisfaction',
            'support_b3_d' => 'Proactive monitoring and guided migrations included on every plan.',
            'support_btn' => 'Open Support Ticket',

            // Performance / Security Feature Split
            'perf_title_1' => 'A speedy website',
            'perf_title_2' => 'boosts business success!',
            'perf_b1_t' => 'Blazing-Fast Speed',
            'perf_b1_d' => 'Ensure lightning-fast load times with NVMe storage.',
            'perf_b2_t' => '99.99% Uptime Guarantee',
            'perf_b2_d' => 'Keep your website online and accessible 24/7.',
            'perf_b3_t' => 'Optimized for Performance',
            'perf_b3_d' => 'Caching and CDN support for seamless speed.',
            'perf_b4_t' => 'Easy Management',
            'perf_b4_d' => 'User-friendly control panel and one-click installers.',
            'perf_b5_t' => '24/7 Expert Support',
            'perf_b5_d' => 'Get round-the-clock assistance whenever you need it.',
            'perf_watermark' => 'PERFORMANCE',

            'sec_title_1' => 'Enhanced website security for',
            'sec_title_2' => 'greater peace of mind!',
            'sec_b1_t' => 'Firewall Protection',
            'sec_b1_d' => 'Safeguard your website from cyber threats & attacks.',
            'sec_b2_t' => 'SSL Encryption',
            'sec_b2_d' => 'Secure data & build customer trust with free SSL certificates.',
            'sec_b3_t' => 'DDoS Protection',
            'sec_b3_d' => 'Prevent downtime and keep your site resilient against floods.',
            'sec_b4_t' => 'Two-Factor Authentication',
            'sec_b4_d' => 'Protect your client portal with multi-factor security.',
            'sec_b5_t' => 'Secure Data Centers',
            'sec_b5_d' => 'Host your workloads on hardened, compliant infrastructure.',
            'sec_watermark' => 'SECURITY',

            // Homepage Blog & Promo Cards
            'blog_title' => 'Latest Guides & Hosting Insights',
            'blog_sub' => 'Practical advice on performance, security, domain management, and scaling your infrastructure.',
            'blog_tag_security' => 'Security',
            'blog_1_title' => 'Securing Your Site: SSL, Backups, and More Hosting Essentials',
            'blog_1_desc' => "In today's digital landscape, website security isn't optional. Learn how automated SSL, off-site backups, and 2FA protect your business.",
            'blog_1_author' => 'Team',
            'blog_1_meta' => 'Hosting Guide',
            'blog_tag_domains' => 'Domains',
            'blog_2_title' => 'How to Choose the Right Domain & TLD for Your Brand',
            'blog_2_desc' => 'Key strategies for picking a memorable, SEO-friendly domain name and protecting your brand online.',
            'blog_2_author' => 'Infrastructure Desk',
            'blog_2_meta' => '5 min read',
            'blog_tag_cloud' => 'Cloud',
            'blog_3_title' => 'Why NVMe Storage & 99.99% Uptime Matter for Conversions',
            'blog_3_desc' => 'Discover how storage latency impacts TTFB, search rankings, and customer trust across global markets.',
            'blog_3_author' => 'Performance Team',
            'blog_3_meta' => '4 min read',
            'blog_tag_migration' => 'Migration',
            'blog_4_title' => 'Zero-Downtime Website Migration Checklist',
            'blog_4_desc' => 'Step-by-step guide to moving files, databases, and email seamlessly to',
            'blog_4_author' => 'Support Engineers',
            'blog_4_meta' => '6 min read',

            'feat_wp_pre' => 'Effortless Managed',
            'feat_wp_desc' => 'Get fast, secure, and hassle-free WordPress hosting with automatic updates, daily backups, and expert support.',
            'feat_cloud_pre' => 'Powerful & Scalable',
            'feat_cloud_desc' => 'Deploy scalable cloud servers with dedicated resources, automated failover, and instant resource expansion.',
            'see_pricing' => 'See Pricing',

            // Homepage FAQs
            'faq_title' => 'Help Center – Hosting FAQs',
            'faq_sub' => 'Quick answers about plans, billing, domain transfers, and technical support.',
            'faq_tab_general' => 'General',
            'faq_tab_pricing' => 'Pricing',
            'faq_tab_hosting' => 'Hosting',
            'faq_tab_security' => 'Security',
            'faq_q1' => 'How fast is account activation after ordering?',
            'faq_a1' => 'Shared, WordPress, Cloud, and NVMe hosting accounts are provisioned automatically within minutes of payment confirmation through our client billing portal.',
            'faq_q2_pre' => 'Can I transfer my existing domain and website to',
            'faq_a2' => 'Yes. You can initiate a domain transfer directly from our Domain Transfer page and request a free zero-downtime website migration via support ticket.',
            'faq_q3' => 'Do you include professional email hosting with plans?',
            'faq_a3' => 'Yes, every hosting package includes custom domain email accounts with webmail access, IMAP/SMTP support, and spam filtering.',
            'faq_q4' => 'Is 24/7 technical support included?',
            'faq_a4' => 'Yes! Our support engineers are available 24/7 via support tickets inside the client area for setup, migrations, DNS, and server assistance.',
            'faq_q5' => 'Can I upgrade or downgrade my hosting plan anytime?',
            'faq_a5' => 'Yes, upgrades and downgrades can be done directly from your Client Area with automatic prorated billing and zero file loss.',
            'faq_q6' => 'What payment methods are accepted?',
            'faq_a6' => 'We support major credit/debit cards and online payment gateways configured at checkout in your preferred currency.',
            'faq_q7' => 'What control panel is included?',
            'faq_a7' => 'Shared and NVMe plans come with a modern control panel featuring one-click WordPress/app installers, file manager, DNS editor, and database tools.',
            'faq_q8' => 'Do VPS plans include full root access?',
            'faq_a8' => 'Yes, every VPS plan includes full SSH root access, OS reinstallation options, and dedicated CPU and RAM allocations.',
            'faq_q9' => 'Are SSL certificates included for free?',
            'faq_a9' => 'Yes, automated SSL certificates are provisioned and renewed free of charge for all hosted domains and subdomains.',
            'faq_q10' => 'How often are backups taken?',
            'faq_a10' => 'Automated backups run daily with easy one-click restore capabilities to protect your files and databases.',
            'faq_footer_q' => "Didn't find your answer? Please feel free to",
            'faq_contact_btn' => 'Contact us',
        ];
    }

    /**
     * Resolve active theme translations with guaranteed English fallback for all languages.
     *
     * @param array $vars ClientAreaPage hook vars
     * @return array<string, string>
     */
    public static function resolve($vars)
    {
        $defaults = self::getDefaults();
        $custom = [];
        if (isset($vars['LANG']['q4iTheme']) && is_array($vars['LANG']['q4iTheme'])) {
            $custom = $vars['LANG']['q4iTheme'];
        } elseif (isset($GLOBALS['_LANG']['q4iTheme']) && is_array($GLOBALS['_LANG']['q4iTheme'])) {
            $custom = $GLOBALS['_LANG']['q4iTheme'];
        }
        return $custom ? array_replace($defaults, $custom) : $defaults;
    }
}
