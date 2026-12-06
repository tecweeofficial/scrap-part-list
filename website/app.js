// Configure your APK download URL here.
// Option 1 (Recommended for GitHub Pages): Upload app-release.apk to GitHub Releases.
// Option 2 (Self-hosted / local server): './downloads/app-release.apk'
const APK_DOWNLOAD_URL =
  'https://github.com/tecweeofficial/scrap-part-list/releases/download/scrap-part-list/app-release.apk';
const RELEASES_PAGE_URL =
  'https://github.com/tecweeofficial/scrap-part-list/releases/tag/scrap-part-list';

// Sample items shown in the interactive phone UI preview
const SAMPLE_RATES = [
  { name: 'Armature Copper Wire', category: 'Copper', price: '₹785', unit: 'per kg' },
  { name: 'Super Enameled Copper', category: 'Copper', price: '₹810', unit: 'per kg' },
  { name: 'Yellow Brass Scrap', category: 'Brass', price: '₹520', unit: 'per kg' },
  { name: 'Heavy Melting Iron (HMS)', category: 'Iron', price: '₹38', unit: 'per kg' },
  { name: 'Cast Iron Engine Block', category: 'Iron', price: '₹44', unit: 'per kg' },
  { name: 'Aluminium Purja / Extrusion', category: 'Aluminium', price: '₹215', unit: 'per kg' },
];

const TRANSLATIONS = {
  en: {
    nav_features: 'Features',
    nav_preview: 'Preview',
    nav_install: 'How to Install',
    nav_faq: 'FAQ',
    nav_download: 'Download APK',
    hero_badge: 'Android Release v1.0.0 • Ready to Install',
    hero_title: 'Daily Scrap Part Rates, <span class="highlight">Right on Your Phone.</span>',
    hero_subtitle:
      'Check updated metal, copper, brass, iron, and part rates in seconds. Built for fast daily lookups with instant search, category filters, and offline-ready smart caching.',
    hero_cta_download: 'Download Android APK',
    hero_cta_guide: 'Install Guide',
    meta_version_lbl: 'Version',
    meta_size_lbl: 'APK Size',
    meta_pkg_lbl: 'Package',
    preview_caption: 'Interactive sample preview — live rates sync after login & activation.',
    feat_tag: 'Why Scrap Price App',
    feat_title: 'Built for Fast, Reliable Daily Rate Checks',
    feat_subtitle: 'Designed for scrap dealers, yards, and subscribers who need accurate rates without clutter.',
    f1_title: 'Daily Updated Rates',
    f1_desc: 'Clear item names, prices, and units (kg, gram, quintal, ton, piece) with the exact last-updated date and time at the top.',
    f2_title: 'Instant Search & Filters',
    f2_desc: 'Filter by scrap category or search any part name instantly on your device with zero lag.',
    f3_title: 'Smart 3-Slot Caching',
    f3_desc: 'Automatic smart sync across 3 daily slots (9 AM, 1 PM, 5 PM) plus offline access to saved rates for up to 24 hours.',
    f4_title: 'Google & Email Sign-In',
    f4_desc: 'Sign in once with Google or Email/Password. Your session stays remembered so you open straight into rates.',
    f5_title: 'Verified Subscription Access',
    f5_desc: 'Rates unlock automatically once your subscription is activated, with one-tap status refresh and profile management.',
    f6_title: 'Built-in Admin Controls',
    f6_desc: 'Admins can add/edit rates with >20% change alerts and activate user subscriptions by phone number inside the same app.',
    inst_tag: 'Quick Setup',
    inst_title: 'How to Download & Install on Android',
    inst_subtitle: 'Takes less than 2 minutes. No Play Store required.',
    s1_title: 'Download the APK',
    s1_desc: 'Tap the "Download Android APK" button above to download app-release.apk (v1.0.0) to your phone.',
    s2_title: 'Allow Unknown Apps',
    s2_desc: 'Open the downloaded file. If Android asks, tap Settings → enable Allow from this source, then tap Install.',
    s3_title: 'Sign In & Activate',
    s3_desc: 'Sign in with Google or create an account with your phone number. Once the admin activates your plan, tap Refresh to view live rates.',
    banner_title: 'Ready to get started?',
    banner_desc: 'Get Scrap Price App v1.0.0 for Android directly on your device.',
    banner_cta: 'Download APK (50.8 MB)',
    faq_title: 'Frequently Asked Questions',
    q1: 'How do I activate my subscription after installing?',
    a1: 'After signing up in the app with your name, phone number, and email, share your registered phone number with the admin. Once activated, tap the Refresh button on the inactive screen to load daily rates.',
    q2: 'Does the app work when internet is slow or offline?',
    a2: 'Yes. Once rates are fetched for the current slot, they are cached on your phone so search, category filtering, and viewing work smoothly offline for up to 24 hours (within active subscription validity).',
    q3: 'When do daily scrap rates update?',
    a3: 'Rates are updated by the admin daily (typically from 9:00 AM onwards) and synced across 3 smart daily slots (9:00–13:00, 13:00–17:00, 17:00–9:00), with a manual refresh option every 30 minutes.',
    q4: 'Is it safe to install the APK directly?',
    a4: 'Yes, only download from this official page. Android shows a standard "Install unknown apps" prompt for any app installed outside Google Play.',
    footer_sub: 'Official Android distribution page • Package: com.scrap.price_app',
    footer_top: 'Back to Top',
  },
  hi: {
    nav_features: 'Features',
    nav_preview: 'App Preview',
    nav_install: 'Install Kaise Karein',
    nav_faq: 'Sawal-Jawab',
    nav_download: 'APK Download',
    hero_badge: 'Android Version 1.0.0 • Install ke liye Taiyar',
    hero_title: 'Roz ke Scrap Part Rates, <span class="highlight">Seedha Aapke Phone Par.</span>',
    hero_subtitle:
      'Copper, brass, iron aur sabhi scrap parts ke daily updated rates kuch hi seconds mein dekhein. Fast search, category filter aur offline smart caching ke saath.',
    hero_cta_download: 'Android APK Download Karein',
    hero_cta_guide: 'Install Guide Dekhein',
    meta_version_lbl: 'Version',
    meta_size_lbl: 'APK Size',
    meta_pkg_lbl: 'Package',
    preview_caption: 'Sample preview — login aur subscription activation ke baad live rates dikhte hain.',
    feat_tag: 'Scrap Price App Kyun',
    feat_title: 'Tez aur Bharosemand Daily Rate Checking',
    feat_subtitle: 'Scrap dealers aur subscribers ke liye banaya gaya simple aur fast app.',
    f1_title: 'Roz Updated Rates',
    f1_desc: 'Har item ka naam, rate aur unit (kg, gram, quintal, ton, piece) upar update date aur time ke saath dikhta hai.',
    f2_title: 'Turant Search aur Filter',
    f2_desc: 'Category select karein ya naam type karein — bina kisi rukawat ke turant item milega.',
    f3_title: 'Smart 3-Slot Offline Cache',
    f3_desc: 'Din mein 3 slot (9 AM, 1 PM, 5 PM) par smart sync aur kam network mein bhi 24 ghante tak saved rates available.',
    f4_title: 'Google aur Email Login',
    f4_desc: 'Ek baar Google ya Email/Password se login karein — session yaad rehta hai.',
    f5_title: 'Active Subscription Security',
    f5_desc: 'Admin activation ke baad rates unlock hote hain; ek tap mein status refresh aur profile manage karein.',
    f6_title: 'Built-in Admin Panel',
    f6_desc: 'Admin isi app se naye rates daal sakte hain (>20% change alert ke saath) aur phone number se subscription activate kar sakte hain.',
    inst_tag: 'Aasaan Setup',
    inst_title: 'Android Phone mein Install Kaise Karein',
    inst_subtitle: 'Sirf 2 minute lagte hain. Play Store ki zaroorat nahi.',
    s1_title: 'APK Download Karein',
    s1_desc: 'Upar "Android APK Download Karein" button par tap karke app-release.apk (v1.0.0) download karein.',
    s2_title: 'Unknown Apps Allow Karein',
    s2_desc: 'Downloaded file kholein. Agar Android puche, to Settings mein "Allow from this source" on karein aur Install dabayein.',
    s3_title: 'Login aur Activate Karein',
    s3_desc: 'Google ya email/phone se account banayein. Admin ke plan activate karne ke baad Refresh dabayein aur live rates dekhein.',
    banner_title: 'Shuru karne ke liye taiyar?',
    banner_desc: 'Scrap Price App v1.0.0 seedha apne Android phone par download karein.',
    banner_cta: 'APK Download Karein (50.8 MB)',
    faq_title: 'Aam Sawal-Jawab (FAQ)',
    q1: 'Install karne ke baad subscription activate kaise hoga?',
    a1: 'App mein naam, phone number aur email se signup karne ke baad apna phone number admin ko batayein. Activate hone par inactive screen par Refresh button dabayein.',
    q2: 'Kya bina internet ke bhi rate list dikhegi?',
    a2: 'Haan, ek baar rate load hone ke baad wo phone mein save rehte hain aur active subscription ke andar 24 ghante tak offline bhi dikh sakte hain.',
    q3: 'Roz ke rates kab update hote hain?',
    a3: 'Admin roz subah (9:00 AM se) rates update karte hain, aur app din ke 3 slots (9–1, 1–5, 5–9) mein sync karta hai. Har 30 minute mein manual refresh bhi available hai.',
    q4: 'Kya direct APK install karna safe hai?',
    a4: 'Haan, sirf isi official page se download karein. Play Store ke bahar se app install karne par Android ek standard permission puchta hai.',
    footer_sub: 'Official Android download page • Package: com.scrap.price_app',
    footer_top: 'Upar Jayein',
  },
};

let currentLang = 'en';
let selectedCategory = 'All';
let searchQuery = '';

function renderRates() {
  const listEl = document.getElementById('previewList');
  if (!listEl) return;

  const filtered = SAMPLE_RATES.filter((item) => {
    const matchCat = selectedCategory === 'All' || item.category === selectedCategory;
    const matchQuery = item.name.toLowerCase().includes(searchQuery.trim().toLowerCase());
    return matchCat && matchQuery;
  });

  if (filtered.length === 0) {
    listEl.innerHTML = `<div class="app-empty">No matching items found.</div>`;
    return;
  }

  listEl.innerHTML = filtered
    .map(
      (item) => `
      <div class="rate-card">
        <div>
          <div class="rate-name">${item.name}</div>
          <div class="rate-cat">${item.category}</div>
        </div>
        <div class="rate-price">
          ${item.price}
          <span class="rate-unit">${item.unit}</span>
        </div>
      </div>`
    )
    .join('');
}

function applyLanguage(lang) {
  currentLang = lang;
  const dict = TRANSLATIONS[lang] || TRANSLATIONS.en;
  document.querySelectorAll('[data-i18n]').forEach((el) => {
    const key = el.getAttribute('data-i18n');
    if (dict[key]) {
      el.innerHTML = dict[key];
    }
  });
  const toggleBtn = document.getElementById('langToggle');
  if (toggleBtn) {
    toggleBtn.textContent = lang === 'en' ? 'EN / हिं' : 'हिं / EN';
  }
}

function openModal(title, message) {
  const modal = document.getElementById('downloadModal');
  const titleEl = document.getElementById('modalTitle');
  const msgEl = document.getElementById('modalMessage');
  const fallback = document.getElementById('modalFallbackLink');
  if (!modal || !titleEl || !msgEl) return;
  titleEl.textContent = title;
  msgEl.textContent = message;
  if (fallback) fallback.href = RELEASES_PAGE_URL;
  modal.hidden = false;
}

function closeModal() {
  const modal = document.getElementById('downloadModal');
  if (modal) modal.hidden = true;
}

document.addEventListener('DOMContentLoaded', () => {
  renderRates();

  const searchInput = document.getElementById('previewSearch');
  if (searchInput) {
    searchInput.addEventListener('input', (e) => {
      searchQuery = e.target.value;
      renderRates();
    });
  }

  const chipsWrap = document.getElementById('previewChips');
  if (chipsWrap) {
    chipsWrap.addEventListener('click', (e) => {
      const btn = e.target.closest('.chip');
      if (!btn) return;
      chipsWrap.querySelectorAll('.chip').forEach((c) => c.classList.remove('active'));
      btn.classList.add('active');
      selectedCategory = btn.getAttribute('data-cat') || 'All';
      renderRates();
    });
  }

  const langBtn = document.getElementById('langToggle');
  if (langBtn) {
    langBtn.addEventListener('click', () => {
      applyLanguage(currentLang === 'en' ? 'hi' : 'en');
    });
  }

  document.querySelectorAll('[data-download-trigger]').forEach((el) => {
    el.setAttribute('href', APK_DOWNLOAD_URL);
    el.addEventListener('click', (e) => {
      e.preventDefault();
      // Trigger download and show helpful fallback note in case GitHub Release hasn't been uploaded yet
      const a = document.createElement('a');
      a.href = APK_DOWNLOAD_URL;
      a.download = 'app-release.apk';
      document.body.appendChild(a);
      a.click();
      a.remove();

      const msg =
        currentLang === 'hi'
          ? 'Agar download automatically start na ho, to GitHub Releases page par jakar app-release.apk download karein.'
          : 'Your APK download should begin shortly. If the release file is not uploaded yet, open the GitHub Releases page below.';
      const title =
        currentLang === 'hi' ? 'Download Shuru Ho Raha Hai...' : 'Starting APK Download...';
      openModal(title, msg);
    });
  });

  document.querySelectorAll('[data-close-modal]').forEach((el) => {
    el.addEventListener('click', closeModal);
  });

  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') closeModal();
  });
});
