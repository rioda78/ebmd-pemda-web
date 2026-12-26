(() => {
    const nav = document.getElementById('siteNav');
    const navToggle = document.getElementById('navToggle');

    const setNavOpen = (open) => {
        if (!nav || !navToggle) return;
        nav.classList.toggle('open', open);
        navToggle.setAttribute('aria-expanded', String(open));
        navToggle.setAttribute('aria-label', open ? 'Tutup menu navigasi' : 'Buka menu navigasi');
    };

    if (nav && navToggle) {
        navToggle.addEventListener('click', () => setNavOpen(!nav.classList.contains('open')));
        nav.addEventListener('click', (event) => {
            if (event.target.closest('a')) setNavOpen(false);
        });
        document.addEventListener('keydown', (event) => {
            if (event.key === 'Escape') setNavOpen(false);
        });
        window.addEventListener('resize', () => {
            if (window.innerWidth > 860) setNavOpen(false);
        });
    }

    const copyText = async (text) => {
        if (navigator.clipboard && window.isSecureContext) {
            await navigator.clipboard.writeText(text);
            return;
        }
        const area = document.createElement('textarea');
        area.value = text;
        area.setAttribute('readonly', '');
        area.style.position = 'fixed';
        area.style.opacity = '0';
        document.body.appendChild(area);
        area.select();
        document.execCommand('copy');
        area.remove();
    };

    document.querySelectorAll('[data-copy-target]').forEach((button) => {
        const label = button.querySelector('span');
        if (!label) return;
        const original = label.textContent || 'Salin';
        let timer = null;

        button.addEventListener('click', async () => {
            const target = document.getElementById(button.dataset.copyTarget || '');
            if (!target) return;
            const text = (target.textContent || '').trim();
            if (!text || text.startsWith('__')) {
                label.textContent = 'Belum tersedia';
                return;
            }
            try {
                await copyText(text);
                label.textContent = 'Tersalin';
                button.classList.add('copied');
            } catch {
                label.textContent = 'Gagal menyalin';
            }
            if (timer) window.clearTimeout(timer);
            timer = window.setTimeout(() => {
                label.textContent = original;
                button.classList.remove('copied');
            }, 1800);
        });
    });
})();
