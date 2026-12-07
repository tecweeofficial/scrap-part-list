// Official GitHub Release APK download link
const APK_DOWNLOAD_URL =
  'https://github.com/tecweeofficial/scrap-part-list/releases/download/scrap-part-list/app-release.apk';
const RELEASES_PAGE_URL =
  'https://github.com/tecweeofficial/scrap-part-list/releases/tag/scrap-part-list';

// Sample items shown in the interactive simulator & calculator
const SAMPLE_RATES = [
  { id: 'copper-armature', name: 'Armature Copper Wire', category: 'Copper', priceNum: 785, unit: 'per kg' },
  { id: 'copper-enameled', name: 'Super Enameled Copper', category: 'Copper', priceNum: 810, unit: 'per kg' },
  { id: 'brass-yellow', name: 'Yellow Brass Scrap', category: 'Brass', priceNum: 520, unit: 'per kg' },
  { id: 'iron-hms', name: 'Heavy Melting Iron (HMS)', category: 'Iron', priceNum: 38, unit: 'per kg' },
  { id: 'iron-cast', name: 'Cast Iron Engine Block', category: 'Iron', priceNum: 44, unit: 'per kg' },
  { id: 'alu-purja', name: 'Aluminium Purja / Extrusion', category: 'Aluminium', priceNum: 215, unit: 'per kg' },
  { id: 'plastic-pvc', name: 'PVC Cable Coating Scrap', category: 'Plastic', priceNum: 62, unit: 'per kg' },
];

const SLOTS = [
  { id: 0, label: '09:00 – 13:00', en: 'Morning Slot', hi: 'Subah ka Slot' },
  { id: 1, label: '13:00 – 17:00', en: 'Afternoon Slot', hi: 'Dopahar ka Slot' },
  { id: 2, label: '17:00 – 09:00', en: 'Evening / Night Slot', hi: 'Shaam / Raat ka Slot' },
];

const ROLE_CARDS = {
  user: {
    en: [
      { step: 'Step 01', title: 'One-Time Sign In', desc: 'Create an account with name, phone, and email, or sign in with Google in one tap.' },
      { step: 'Step 02', title: 'Instant Rate Lookup', desc: 'Browse updated daily rates with item photos, search bar, and category chips without lag.' },
      { step: 'Step 03', title: '24h Offline Cache', desc: 'Once synced in the current time slot, view saved scrap rates even in low-network yards.' },
    ],
    hi: [
      { step: 'Step 01', title: 'Ek Baar Login Karein', desc: 'Naam, phone aur email se account banayein ya Google Sign-In se turant login karein.' },
      { step: 'Step 02', title: 'Fast Rate Search', desc: 'Item photo, search bar aur category chips ke saath roz ke updated rates turant dekhein.' },
      { step: 'Step 03', title: '24 Ghante Offline Cache', desc: 'Ek baar sync hone ke baad kam network wale area mein bhi saved rate list dekh sakte hain.' },
    ],
  },
  admin: {
    en: [
      { step: 'Admin 01', title: 'Edit Rates & Photos', desc: 'Add or update items with unit choices (kg, gram, quintal, ton, piece) and attach item photos.' },
      { step: 'Admin 02', title: 'Mistake Guard (>20%)', desc: 'Before saving, changes above 20% are automatically highlighted with a confirmation summary.' },
      { step: 'Admin 03', title: 'Manage Subscriptions', desc: 'Search users by phone, email, or name and activate 1 month, 1 year, or custom expiry dates.' },
    ],
    hi: [
      { step: 'Admin 01', title: 'Rates & Photo Update', desc: 'Har item ka rate, unit (kg, gram, quintal, ton, piece) aur photo app ke andar se hi upload karein.' },
      { step: 'Admin 02', title: 'Galat Rate Alert (>20%)', desc: 'Save karne se pehle 20% se zyada change wale rates highlight hote hain taaki galti na ho.' },
      { step: 'Admin 03', title: 'Subscription Control', desc: 'Phone, email ya naam se user search karke 1 mahina, 1 saal ya custom date activate karein.' },
    ],
  },
};

const TRANSLATIONS = {
  en: {
    ticker_label: 'SAMPLE RATES',
    nav_preview: 'App Demo',
    nav_categories: 'Categories',
    nav_roles: 'User & Admin',
    nav_calc: 'Calculator',
    nav_plans: 'Access Plans',
    nav_install: 'Install',
    nav_faq: 'FAQ',
    nav_download: 'Download APK',
    hero_badge: 'Android Release v1.0.0 • Direct GitHub APK Live',
    hero_title: 'Daily Scrap Part Rates, <span class="highlight">Right on Your Phone.</span>',
    hero_subtitle:
      'Check updated copper, brass, iron, aluminium, and scrap part rates in seconds. Built for scrap dealers, buyers, and yard owners with instant search, item photo previews, and offline-ready smart caching.',
    hero_cta_download: 'Download Android APK',
    hero_cta_copy: 'Copy APK Link',
    hero_cta_share: 'Share',
    meta_version_lbl: 'Version',
    meta_size_lbl: 'APK Size',
    meta_pkg_lbl: 'Package',
    meta_slot_lbl: 'Current Slot',
    tab_rates: 'Rates',
    tab_slots: 'Cache Slots',
    tab_access: 'Access View',
    slot_intro: 'Smart caching fetches once per slot to keep data super fast & light on mobile data:',
    slot_local_lbl: 'Your Local Time:',
    sub_btn_active: 'Active User',
    sub_btn_inactive: 'Inactive User',
    preview_caption: 'Tap any item to calculate weight value • Sample UI preview',
    stat_1: 'Smart India-time rate sync',
    stat_2: 'Offline cached rate viewing',
    stat_3: 'kg, gram, quintal, ton, piece',
    stat_4: 'Server-protected rate access',
    cat_tag: 'Supported Materials',
    cat_title: 'Explore Scrap Categories Tracked in the App',
    cat_subtitle: 'Click any category card below to preview matching sample rates inside the phone simulator.',
    c1_title: 'Copper & Winding',
    c1_desc: 'Armature wire, super enameled copper, burnt wire, and motor coils.',
    c2_title: 'Brass & Hardware',
    c2_desc: 'Yellow brass, radiator cores, honey brass, and plumbing fittings.',
    c3_title: 'Iron & Heavy Steel',
    c3_desc: 'HMS iron, cast iron engine blocks, MS turning, and structural scrap.',
    c4_title: 'Aluminium & Cast',
    c4_desc: 'Purja, extrusion sections, tension wire, and clean utensil scrap.',
    c5_title: 'Plastic & Cable',
    c5_desc: 'PVC cable coating, HDPE drums, industrial granules, and casings.',
    c6_title: 'Custom Units & Parts',
    c6_desc: 'Support for kg, gram, quintal, ton, piece, and custom dealer units.',
    cat_cta: 'Filter Copper →',
    cat_cta2: 'Filter Brass →',
    cat_cta3: 'Filter Iron →',
    cat_cta4: 'Filter Aluminium →',
    cat_cta5: 'Filter Plastic →',
    cat_cta6: 'View All Items →',
    role_tag: 'Two Experiences, One App',
    role_title: 'Built for Both Subscribers & Yard Admins',
    role_subtitle: 'Switch tabs to see how buyers view daily prices and how admins manage the entire business from one app.',
    role_btn_user: 'For Dealers & Users',
    role_btn_admin: 'For Admin & Owner',
    calc_tag: 'Try Interactive Demo',
    calc_title: 'Instant Scrap Value Estimator',
    calc_desc:
      "Select a sample material and slide the weight to estimate total scrap value instantly. Inside the Android app, you get your dealer's live daily updated rate list.",
    calc_presets_lbl: 'Quick weights:',
    calc_item_lbl: 'Select Sample Material',
    calc_weight_lbl: 'Weight (kg)',
    calc_est_lbl: 'Estimated Sample Total',
    feat_tag: 'Why Scrap Price App',
    feat_title: 'Built for Fast, Reliable Daily Rate Checks',
    feat_subtitle: 'Designed for scrap dealers, yards, and subscribers who need accurate rates without clutter.',
    f1_title: 'Daily Updated Rates',
    f1_desc: 'Clear item names, prices, photos, and units (kg, gram, quintal, ton, piece) with exact update timestamps.',
    f2_title: 'Instant Search & Filters',
    f2_desc: 'Filter by scrap category or search any part name instantly on your device with zero lag.',
    f3_title: 'Smart 3-Slot Caching',
    f3_desc: 'Automatic smart sync across 3 daily slots (9 AM, 1 PM, 5 PM) plus offline access to saved rates for up to 24 hours.',
    f4_title: 'Google & Email Sign-In',
    f4_desc: 'Sign in once with Google or Email/Password. Your session stays remembered so you open straight into rates.',
    f5_title: 'Verified Subscription Access',
    f5_desc: 'Server-side Firestore security ensures only active subscribers receive rates, with one-tap refresh.',
    f6_title: 'Built-in Admin Controls',
    f6_desc: 'Admins can add/edit rates with item photos and >20% change alerts, and activate subscriptions by phone, email, or name.',
    plan_tag: 'Access & Activation',
    plan_title: 'Simple Admin-Activated Access Plans',
    plan_subtitle: 'Download and create your account for free. Subscriptions are activated directly by the admin — no hidden in-app checkout.',
    p1_title: 'Monthly Access',
    p1_badge: '30 Days',
    p1_desc: 'Great for individual buyers and mechanics checking daily metal & scrap part rates.',
    p_feat_1: 'All daily updated scrap rates',
    p_feat_2: 'Item photo previews & search',
    p_feat_3: '24-hour offline cached list',
    plan_cta: 'Download & Sign Up',
    p2_title: 'Annual Yard Plan',
    p2_badge: '365 Days • Best Value',
    p2_desc: 'Ideal for active scrap dealers and regular traders needing uninterrupted year-round access.',
    p2_feat_1: 'Full year uninterrupted access',
    p2_feat_2: 'Auto-extension from expiry date',
    p2_feat_3: 'Priority manual refresh (30 min)',
    plan_cta2: 'Download APK Now',
    p3_title: 'Custom Duration',
    p3_badge: 'Flexible',
    p3_desc: 'Custom validity dates set directly by the admin for bulk teams or trial users.',
    p3_feat_1: 'Custom expiry date activation',
    p3_feat_2: 'Lookup by phone, email, or name',
    p3_feat_3: 'Instant activation & renewal',
    plan_cta3: 'See Setup Steps',
    inst_tag: 'Quick Setup',
    inst_title: 'How to Download & Install on Android',
    inst_subtitle: 'Click each step as you complete it — takes under 2 minutes.',
    inst_progress_lbl: 'Setup Progress:',
    s1_title: 'Download the APK',
    s1_desc: 'Tap the "Download Android APK" button to download app-release.apk (v1.0.0) directly from GitHub Releases.',
    s2_title: 'Allow Unknown Apps',
    s2_desc: 'Open the downloaded file. If Android asks, tap Settings → enable Allow from this source, then tap Install.',
    s3_title: 'Sign In & Activate',
    s3_desc: 'Sign in with Google or create an account with your phone number. Once the admin activates your plan, tap Refresh to view live rates.',
    banner_title: "Ready to check today's scrap rates?",
    banner_desc: 'Download Scrap Price App v1.0.0 (50.8 MB) directly for Android.',
    banner_cta: 'Download APK (50.8 MB)',
    faq_title: 'Frequently Asked Questions',
    q1: 'How do I activate my subscription after installing?',
    a1: 'After signing up in the app with your name, phone number, and email (or Google Sign-In), share your registered phone number with the admin. Once activated, tap the Refresh button on the inactive screen to load daily rates.',
    q2: 'Does the app work when internet is slow or offline?',
    a2: 'Yes. Once rates are fetched for the current slot, they are cached on your phone so search, category filtering, and viewing work smoothly offline for up to 24 hours (within active subscription validity).',
    q3: 'When do daily scrap rates update?',
    a3: 'Rates are updated by the admin daily (typically from 9:00 AM onwards) and synced across 3 smart daily slots (9:00–13:00, 13:00–17:00, 17:00–9:00), with a manual refresh option every 30 minutes.',
    q4: 'Can I see item photos and delete my account if needed?',
    a4: 'Yes. Items can include attached photo previews uploaded by the admin, and users can manage their profile or delete their account directly from the Profile screen.',
    q5: 'Is it safe to install the APK directly?',
    a5: 'Yes, only download from this official page / GitHub Release. Android shows a standard "Install unknown apps" prompt for any app installed outside Google Play.',
    footer_sub: 'Official Android distribution portal for daily scrap part rates, smart offline caching, and admin rate management.',
    footer_col_nav: 'Explore',
    footer_col_dl: 'Release & Support',
    footer_top: 'Back to Top',
  },
  hi: {
    ticker_label: 'SAMPLE RATES',
    nav_preview: 'App Demo',
    nav_categories: 'Categories',
    nav_roles: 'User & Admin',
    nav_calc: 'Calculator',
    nav_plans: 'Plans',
    nav_install: 'Install',
    nav_faq: 'FAQ',
    nav_download: 'APK Download',
    hero_badge: 'Android Version 1.0.0 • Direct GitHub APK Live',
    hero_title: 'Roz ke Scrap Part Rates, <span class="highlight">Seedha Aapke Phone Par.</span>',
    hero_subtitle:
      'Copper, brass, iron, aluminium aur sabhi scrap parts ke daily updated rates kuch hi seconds mein dekhein. Item photo preview, fast search aur offline smart caching ke saath.',
    hero_cta_download: 'Android APK Download Karein',
    hero_cta_copy: 'Link Copy Karein',
    hero_cta_share: 'Share Karein',
    meta_version_lbl: 'Version',
    meta_size_lbl: 'APK Size',
    meta_pkg_lbl: 'Package',
    meta_slot_lbl: 'Abhi ka Slot',
    tab_rates: 'Rates',
    tab_slots: 'Cache Slots',
    tab_access: 'Access View',
    slot_intro: 'Smart caching har slot mein sirf ek baar sync karta hai taaki app fast chale aur data bache:',
    slot_local_lbl: 'Aapka Local Time:',
    sub_btn_active: 'Active User',
    sub_btn_inactive: 'Inactive User',
    preview_caption: 'Kisi bhi item par tap karke calculator mein value dekhein • Sample preview',
    stat_1: 'Smart India-time rate sync',
    stat_2: 'Offline rate list available',
    stat_3: 'kg, gram, quintal, ton, piece',
    stat_4: 'Server-verified safe access',
    cat_tag: 'Sabhi Scrap Categories',
    cat_title: 'App mein Track Hone Wali Scrap Categories',
    cat_subtitle: 'Kisi bhi category par click karke phone preview mein sample rates filter karein.',
    c1_title: 'Copper aur Winding',
    c1_desc: 'Armature wire, super enameled copper, burnt wire aur motor coils.',
    c2_title: 'Brass aur Hardware',
    c2_desc: 'Yellow brass, radiator cores, honey brass aur fittings.',
    c3_title: 'Iron aur Heavy Steel',
    c3_desc: 'HMS iron, cast iron engine blocks, MS turning aur heavy loha.',
    c4_title: 'Aluminium aur Purja',
    c4_desc: 'Purja, extrusion sections, tension wire aur clean utensil scrap.',
    c5_title: 'Plastic aur Cable',
    c5_desc: 'PVC cable coating, HDPE drums, industrial granules aur casings.',
    c6_title: 'Custom Units aur Parts',
    c6_desc: 'kg, gram, quintal, ton, piece aur custom dealer units ka support.',
    cat_cta: 'Copper Dekhein →',
    cat_cta2: 'Brass Dekhein →',
    cat_cta3: 'Iron Dekhein →',
    cat_cta4: 'Aluminium Dekhein →',
    cat_cta5: 'Plastic Dekhein →',
    cat_cta6: 'Sabhi Items Dekhein →',
    role_tag: 'Do Views, Ek Hi App',
    role_title: 'Subscribers aur Yard Admins Dono ke Liye',
    role_subtitle: 'Tabs badal kar dekhein ki buyers rates kaise dekhte hain aur admin poora system kaise chalate hain.',
    role_btn_user: 'Dealers & Users ke Liye',
    role_btn_admin: 'Admin & Owner ke Liye',
    calc_tag: 'Interactive Demo Try Karein',
    calc_title: 'Instant Scrap Value Calculator',
    calc_desc:
      'Sample item chunein aur weight slide karke turant total value dekhein. Asli Android app mein aapko daily updated live rates milte hain.',
    calc_presets_lbl: 'Quick weights:',
    calc_item_lbl: 'Sample Material Chunein',
    calc_weight_lbl: 'Wazan (kg)',
    calc_est_lbl: 'Andazan Sample Total',
    feat_tag: 'Scrap Price App Kyun',
    feat_title: 'Tez aur Bharosemand Daily Rate Checking',
    feat_subtitle: 'Scrap dealers aur subscribers ke liye banaya gaya simple aur fast app.',
    f1_title: 'Roz Updated Rates',
    f1_desc: 'Har item ka naam, rate, photo aur unit (kg, gram, quintal, ton, piece) upar update time ke saath dikhta hai.',
    f2_title: 'Turant Search aur Filter',
    f2_desc: 'Category select karein ya naam type karein — bina kisi rukawat ke turant item milega.',
    f3_title: 'Smart 3-Slot Offline Cache',
    f3_desc: 'Din mein 3 slot (9 AM, 1 PM, 5 PM) par smart sync aur kam network mein bhi 24 ghante tak saved rates available.',
    f4_title: 'Google aur Email Login',
    f4_desc: 'Ek baar Google ya Email/Password se login karein — session yaad rehta hai.',
    f5_title: 'Active Subscription Security',
    f5_desc: 'Server-side Firestore rules se sirf active subscribers ko hi rates milte hain.',
    f6_title: 'Built-in Admin Panel',
    f6_desc: 'Admin isi app se item photo ke saath rates daal sakte hain (>20% change alert) aur phone, email ya naam se subscription activate kar sakte hain.',
    plan_tag: 'Access & Activation',
    plan_title: 'Admin-Activated Simple Access Plans',
    plan_subtitle: 'App download aur account banana bilkul free hai. Subscription admin ke zariye activate hota hai — app mein koi extra fee nahi.',
    p1_title: 'Monthly Access',
    p1_badge: '30 Din',
    p1_desc: 'Individual buyers aur mechanics ke liye roz ke metal & scrap part rates check karne ke liye best.',
    p_feat_1: 'Sabhi daily updated scrap rates',
    p_feat_2: 'Item photo preview aur search',
    p_feat_3: '24 ghante offline cached list',
    plan_cta: 'Download & Sign Up',
    p2_title: 'Annual Yard Plan',
    p2_badge: '365 Din • Best Value',
    p2_desc: 'Regular scrap dealers aur traders ke liye poore saal bina rukawat access.',
    p2_feat_1: 'Poore saal uninterrupted access',
    p2_feat_2: 'Purani expiry se aage auto-renewal',
    p2_feat_3: 'Manual refresh har 30 minute mein',
    plan_cta2: 'Abhi APK Download Karein',
    p3_title: 'Custom Duration',
    p3_badge: 'Flexible',
    p3_desc: 'Teams ya trial users ke liye admin custom expiry date set kar sakte hain.',
    p3_feat_1: 'Custom expiry date activation',
    p3_feat_2: 'Phone, email ya naam se search',
    p3_feat_3: 'Turant activation aur renewal',
    plan_cta3: 'Setup Steps Dekhein',
    inst_tag: 'Aasaan Setup',
    inst_title: 'Android Phone mein Install Kaise Karein',
    inst_subtitle: 'Har step complete hone par click karein — sirf 2 minute lagte hain.',
    inst_progress_lbl: 'Setup Progress:',
    s1_title: 'APK Download Karein',
    s1_desc: '"Android APK Download Karein" button par tap karke GitHub Releases se app-release.apk (v1.0.0) download karein.',
    s2_title: 'Unknown Apps Allow Karein',
    s2_desc: 'Downloaded file kholein. Agar Android puche, to Settings mein "Allow from this source" on karein aur Install dabayein.',
    s3_title: 'Login aur Activate Karein',
    s3_desc: 'Google ya email/phone se account banayein. Admin ke plan activate karne ke baad Refresh dabayein aur live rates dekhein.',
    banner_title: 'Aaj ke scrap rates dekhne ke liye taiyar?',
    banner_desc: 'Scrap Price App v1.0.0 (50.8 MB) seedha apne Android phone par download karein.',
    banner_cta: 'APK Download Karein (50.8 MB)',
    faq_title: 'Aam Sawal-Jawab (FAQ)',
    q1: 'Install karne ke baad subscription activate kaise hoga?',
    a1: 'App mein naam, phone number aur email (ya Google Sign-In) se signup karne ke baad apna phone number admin ko batayein. Activate hone par inactive screen par Refresh button dabayein.',
    q2: 'Kya bina internet ke bhi rate list dikhegi?',
    a2: 'Haan, ek baar rate load hone ke baad wo phone mein save rehte hain aur active subscription ke andar 24 ghante tak offline bhi dikh sakte hain.',
    q3: 'Roz ke rates kab update hote hain?',
    a3: 'Admin roz subah (9:00 AM se) rates update karte hain, aur app din ke 3 slots (9–1, 1–5, 5–9) mein sync karta hai. Har 30 minute mein manual refresh bhi available hai.',
    q4: 'Kya app mein item photos aur account delete option milta hai?',
    a4: 'Haan, admin item ke saath photo attach kar sakte hain, aur users Profile screen se apna account manage ya delete kar sakte hain.',
    q5: 'Kya direct APK install karna safe hai?',
    a5: 'Haan, sirf isi official page / GitHub Release se download karein. Play Store ke bahar se app install karne par Android ek standard permission puchta hai.',
    footer_sub: 'Roz ke scrap part rates, smart offline caching aur admin rate management ke liye official Android download portal.',
    footer_col_nav: 'Explore',
    footer_col_dl: 'Release & Support',
    footer_top: 'Upar Jayein',
  },
};

let currentLang = 'en';
let selectedCategory = 'All';
let searchQuery = '';
let sortMode = 'default';
let selectedItemId = SAMPLE_RATES[0].id;
let isSubActive = true;
let activeRole = 'user';

function formatINR(num) {
  return '₹' + Math.round(num).toLocaleString('en-IN');
}

function getCurrentSlotIndex(date = new Date()) {
  const h = date.getHours();
  if (h >= 9 && h < 13) return 0;
  if (h >= 13 && h < 17) return 1;
  return 2;
}

function showSiteToast(text) {
  const el = document.getElementById('siteToast');
  if (!el) return;
  el.textContent = text;
  el.hidden = false;
  clearTimeout(showSiteToast._t);
  showSiteToast._t = setTimeout(() => {
    el.hidden = true;
  }, 2500);
}

function showPhoneToast(text) {
  const el = document.getElementById('phoneToast');
  if (!el) return;
  el.textContent = text;
  el.hidden = false;
  clearTimeout(showPhoneToast._t);
  showPhoneToast._t = setTimeout(() => {
    el.hidden = true;
  }, 2400);
}

function renderTicker() {
  const track = document.getElementById('tickerTrack');
  if (!track) return;
  const items = [...SAMPLE_RATES, ...SAMPLE_RATES];
  track.innerHTML = items
    .map(
      (item) => `
      <button type="button" class="ticker-chip" data-ticker-id="${item.id}" data-ticker-cat="${item.category}">
        <span>${item.name}</span>
        <strong>₹${item.priceNum}/${item.unit.replace('per ', '')}</strong>
      </button>`
    )
    .join('');
}

function renderRates() {
  const listEl = document.getElementById('previewList');
  if (!listEl) return;

  let filtered = SAMPLE_RATES.filter((item) => {
    const matchCat = selectedCategory === 'All' || item.category === selectedCategory;
    const matchQuery = item.name.toLowerCase().includes(searchQuery.trim().toLowerCase());
    return matchCat && matchQuery;
  });

  if (sortMode === 'asc') {
    filtered = [...filtered].sort((a, b) => a.priceNum - b.priceNum);
  } else if (sortMode === 'desc') {
    filtered = [...filtered].sort((a, b) => b.priceNum - a.priceNum);
  }

  if (filtered.length === 0) {
    listEl.innerHTML = `<div class="app-empty">${currentLang === 'hi' ? 'Koi matching item nahi mila.' : 'No matching items found.'}</div>`;
    return;
  }

  listEl.innerHTML = filtered
    .map(
      (item) => `
      <div class="rate-card ${item.id === selectedItemId ? 'selected' : ''}" data-item-id="${item.id}" role="button" tabindex="0">
        <div>
          <div class="rate-name">${item.name}</div>
          <div class="rate-cat">${item.category}</div>
        </div>
        <div class="rate-price">
          ₹${item.priceNum}
          <span class="rate-unit">${item.unit}</span>
        </div>
      </div>`
    )
    .join('');
}

function renderSlots() {
  const wrap = document.getElementById('slotCards');
  const clockEl = document.getElementById('localTimeReadout');
  const heroSlotEl = document.getElementById('liveSlotBadge');
  const now = new Date();
  const activeIdx = getCurrentSlotIndex(now);

  if (clockEl) {
    clockEl.textContent = now.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
  }
  if (heroSlotEl) {
    heroSlotEl.textContent = SLOTS[activeIdx].label;
  }
  if (!wrap) return;

  wrap.innerHTML = SLOTS.map((slot) => {
    const isNow = slot.id === activeIdx;
    const title = currentLang === 'hi' ? slot.hi : slot.en;
    const badge = isNow ? (currentLang === 'hi' ? 'ACTIVE' : 'NOW') : (currentLang === 'hi' ? 'CACHED' : 'SLOT');
    return `
      <div class="slot-card ${isNow ? 'current' : ''}">
        <div>
          <strong>${title}</strong>
          <div class="mono">${slot.label}</div>
        </div>
        <span class="slot-status">${badge}</span>
      </div>`;
  }).join('');
}

function renderAccessView() {
  const box = document.getElementById('accessPreviewBox');
  const pill = document.getElementById('phoneModePill');
  if (pill) {
    pill.textContent = isSubActive
      ? currentLang === 'hi' ? 'Active Plan' : 'Subscriber Active'
      : currentLang === 'hi' ? 'Inactive Plan' : 'Subscription Inactive';
    pill.classList.toggle('inactive', !isSubActive);
  }
  if (!box) return;

  if (isSubActive) {
    box.innerHTML = `
      <div class="access-badge-icon ok">✓</div>
      <strong>${currentLang === 'hi' ? 'Subscription Active Hai' : 'Subscription Active'}</strong>
      <p style="margin:0;font-size:0.78rem;color:#475569;">
        ${currentLang === 'hi'
          ? 'Aap sabhi daily scrap rates, search aur category filters dekh sakte hain.'
          : 'You have full access to daily scrap rates, instant search, and offline cache.'}
      </p>`;
  } else {
    box.innerHTML = `
      <div class="access-badge-icon lock">!</div>
      <strong>${currentLang === 'hi' ? 'Aapka subscription active nahi hai' : 'Subscription Not Active'}</strong>
      <p style="margin:0;font-size:0.78rem;color:#475569;">
        ${currentLang === 'hi'
          ? 'Rates dekhne ke liye admin se apna plan activate karwayein, phir Refresh dabayein.'
          : 'Ask the admin to activate your registered phone number, then tap Refresh.'}
      </p>`;
  }
}

function renderRoleStage() {
  const stage = document.getElementById('roleStage');
  if (!stage) return;
  const cards = ROLE_CARDS[activeRole][currentLang] || ROLE_CARDS.user.en;
  stage.innerHTML = cards
    .map(
      (c) => `
      <article class="role-card">
        <span class="role-step">${c.step}</span>
        <h3>${c.title}</h3>
        <p>${c.desc}</p>
      </article>`
    )
    .join('');
}

function jumpPhoneToCategory(cat, itemId) {
  selectedCategory = cat || 'All';
  if (itemId) selectedItemId = itemId;

  const ratesTab = document.querySelector('.phone-tab[data-tab="rates"]');
  ratesTab?.click();

  document.querySelectorAll('#previewChips .chip').forEach((c) => {
    c.classList.toggle('active', c.getAttribute('data-cat') === selectedCategory);
  });
  renderRates();

  if (itemId) {
    const selectEl = document.getElementById('calcItemSelect');
    if (selectEl) {
      selectEl.value = itemId;
      selectEl.dispatchEvent(new Event('change'));
    }
  }
  document.getElementById('preview')?.scrollIntoView({ behavior: 'smooth', block: 'center' });
}

function setupCalculator() {
  const selectEl = document.getElementById('calcItemSelect');
  const rangeEl = document.getElementById('calcWeightRange');
  const numEl = document.getElementById('calcWeightInput');
  const totalEl = document.getElementById('calcTotalOutput');
  const badgeEl = document.getElementById('calcRateBadge');
  if (!selectEl || !rangeEl || !numEl || !totalEl || !badgeEl) return;

  selectEl.innerHTML = SAMPLE_RATES.map(
    (item) => `<option value="${item.id}">${item.name} (₹${item.priceNum}/kg)</option>`
  ).join('');

  function recalc() {
    const item = SAMPLE_RATES.find((x) => x.id === selectEl.value) || SAMPLE_RATES[0];
    const weight = Math.max(1, Math.min(5000, Number(numEl.value) || 1));
    totalEl.textContent = formatINR(item.priceNum * weight);
    badgeEl.textContent = `₹${item.priceNum} / kg`;
  }

  selectEl.addEventListener('change', recalc);
  rangeEl.addEventListener('input', () => {
    numEl.value = rangeEl.value;
    updatePresetHighlight(Number(rangeEl.value));
    recalc();
  });
  numEl.addEventListener('input', () => {
    const val = Math.max(1, Number(numEl.value) || 1);
    rangeEl.value = Math.min(500, val);
    updatePresetHighlight(val);
    recalc();
  });

  document.querySelectorAll('.preset-btn').forEach((btn) => {
    btn.addEventListener('click', () => {
      const w = Number(btn.getAttribute('data-weight')) || 50;
      numEl.value = w;
      rangeEl.value = Math.min(500, w);
      updatePresetHighlight(w);
      recalc();
    });
  });

  recalc();
}

function updatePresetHighlight(weight) {
  document.querySelectorAll('.preset-btn').forEach((btn) => {
    btn.classList.toggle('active', Number(btn.getAttribute('data-weight')) === weight);
  });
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
  renderRates();
  renderSlots();
  renderAccessView();
  renderRoleStage();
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
  renderTicker();
  renderRates();
  renderSlots();
  renderAccessView();
  renderRoleStage();
  setupCalculator();

  // WhatsApp share link
  const waBtn = document.getElementById('whatsappShareBtn');
  if (waBtn) {
    const shareText = `Download Scrap Price App (Android APK v1.0.0): ${APK_DOWNLOAD_URL}`;
    waBtn.href = `https://wa.me/?text=${encodeURIComponent(shareText)}`;
  }

  // Copy link button
  const copyBtn = document.getElementById('copyLinkBtn');
  if (copyBtn) {
    copyBtn.addEventListener('click', async () => {
      try {
        await navigator.clipboard.writeText(APK_DOWNLOAD_URL);
        showSiteToast(currentLang === 'hi' ? 'APK Download Link copy ho gaya!' : 'APK download link copied!');
      } catch {
        showSiteToast(APK_DOWNLOAD_URL);
      }
    });
  }

  // Category cards jump to phone filter
  document.querySelectorAll('[data-jump-cat]').forEach((btn) => {
    btn.addEventListener('click', () => {
      jumpPhoneToCategory(btn.getAttribute('data-jump-cat'));
    });
  });

  // Role switcher tabs
  document.querySelectorAll('.role-tab').forEach((tab) => {
    tab.addEventListener('click', () => {
      document.querySelectorAll('.role-tab').forEach((t) => t.classList.remove('active'));
      tab.classList.add('active');
      activeRole = tab.getAttribute('data-role') || 'user';
      renderRoleStage();
    });
  });

  // Phone preview search
  const searchInput = document.getElementById('previewSearch');
  if (searchInput) {
    searchInput.addEventListener('input', (e) => {
      searchQuery = e.target.value;
      renderRates();
    });
  }

  // Sort toggle inside phone
  const sortBtn = document.getElementById('sortToggleBtn');
  const sortLbl = document.getElementById('sortLabel');
  if (sortBtn && sortLbl) {
    sortBtn.addEventListener('click', () => {
      sortMode = sortMode === 'default' ? 'desc' : sortMode === 'desc' ? 'asc' : 'default';
      sortLbl.textContent = sortMode === 'desc' ? 'High→Low' : sortMode === 'asc' ? 'Low→High' : 'Default';
      renderRates();
    });
  }

  // Phone category chips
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

  // Tap an item in phone list -> sync calculator & show toast
  const listEl = document.getElementById('previewList');
  if (listEl) {
    listEl.addEventListener('click', (e) => {
      const card = e.target.closest('.rate-card');
      if (!card) return;
      selectedItemId = card.getAttribute('data-item-id');
      const item = SAMPLE_RATES.find((x) => x.id === selectedItemId);
      renderRates();
      if (item) {
        const selectEl = document.getElementById('calcItemSelect');
        if (selectEl) {
          selectEl.value = item.id;
          selectEl.dispatchEvent(new Event('change'));
        }
        showPhoneToast(`${item.name}: ₹${item.priceNum}/kg → Calculator updated!`);
      }
    });
  }

  // Ticker click -> jump to item in phone & calculator
  const tickerTrack = document.getElementById('tickerTrack');
  if (tickerTrack) {
    tickerTrack.addEventListener('click', (e) => {
      const chip = e.target.closest('.ticker-chip');
      if (!chip) return;
      jumpPhoneToCategory(chip.getAttribute('data-ticker-cat'), chip.getAttribute('data-ticker-id'));
    });
  }

  // Phone Tabs
  document.querySelectorAll('.phone-tab').forEach((tab) => {
    tab.addEventListener('click', () => {
      const target = tab.getAttribute('data-tab');
      document.querySelectorAll('.phone-tab').forEach((t) => t.classList.remove('active'));
      tab.classList.add('active');
      document.querySelectorAll('.phone-panel').forEach((p) => {
        p.hidden = p.id !== `panel-${target}`;
      });
    });
  });

  // Phone Refresh button simulation
  const refreshBtn = document.getElementById('phoneRefreshBtn');
  if (refreshBtn) {
    refreshBtn.addEventListener('click', () => {
      refreshBtn.classList.add('spinning');
      setTimeout(() => refreshBtn.classList.remove('spinning'), 650);
      const upd = document.getElementById('phoneUpdatedText');
      if (upd) {
        const t = new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
        upd.textContent = `Last Updated: Today, ${t}`;
      }
      showPhoneToast(
        currentLang === 'hi'
          ? 'Slot cache refresh ho gaya (30-min limit demo)'
          : 'Slot cache refreshed (30-min cooldown demo)'
      );
    });
  }

  // Phone Profile button -> switch to Access View
  const profileBtn = document.getElementById('phoneProfileBtn');
  if (profileBtn) {
    profileBtn.addEventListener('click', () => {
      const accessTab = document.querySelector('.phone-tab[data-tab="access"]');
      accessTab?.click();
    });
  }

  // Subscription toggle buttons inside Access View
  document.querySelectorAll('.access-pill').forEach((btn) => {
    btn.addEventListener('click', () => {
      document.querySelectorAll('.access-pill').forEach((b) => b.classList.remove('active'));
      btn.classList.add('active');
      isSubActive = btn.getAttribute('data-sub') === 'active';
      renderAccessView();
    });
  });

  // Interactive 3-step install checklist
  const stepCheckboxes = document.querySelectorAll('.step-checkbox');
  const progressCount = document.getElementById('installProgressCount');
  const progressBar = document.getElementById('installProgressBar');
  function updateInstallProgress() {
    let done = 0;
    stepCheckboxes.forEach((cb) => {
      const card = cb.closest('.step-card');
      if (cb.checked) done += 1;
      card?.classList.toggle('completed', cb.checked);
    });
    if (progressCount) progressCount.textContent = `${done} / ${stepCheckboxes.length}`;
    if (progressBar) progressBar.style.width = `${(done / stepCheckboxes.length) * 100}%`;
    if (done === stepCheckboxes.length && stepCheckboxes.length > 0) {
      showSiteToast(currentLang === 'hi' ? 'Badhai! Setup steps complete ho gaye!' : 'All setup steps checked!');
    }
  }
  stepCheckboxes.forEach((cb) => cb.addEventListener('change', updateInstallProgress));

  // Subtle 3D phone hover tilt on desktop
  const stage = document.getElementById('phoneStage');
  const frame = document.getElementById('phoneFrame');
  if (stage && frame && window.matchMedia('(pointer: fine)').matches) {
    stage.addEventListener('mousemove', (e) => {
      const rect = stage.getBoundingClientRect();
      const x = (e.clientX - rect.left) / rect.width - 0.5;
      const y = (e.clientY - rect.top) / rect.height - 0.5;
      frame.style.transform = `rotateY(${x * 9}deg) rotateX(${-y * 7}deg)`;
    });
    stage.addEventListener('mouseleave', () => {
      frame.style.transform = 'rotateY(0deg) rotateX(0deg)';
    });
  }

  // Scroll reveal
  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add('visible');
          observer.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.12 }
  );
  document.querySelectorAll('.reveal').forEach((el) => observer.observe(el));

  // Language toggle
  const langBtn = document.getElementById('langToggle');
  if (langBtn) {
    langBtn.addEventListener('click', () => {
      applyLanguage(currentLang === 'en' ? 'hi' : 'en');
    });
  }

  // APK download buttons
  document.querySelectorAll('[data-download-trigger]').forEach((el) => {
    el.setAttribute('href', APK_DOWNLOAD_URL);
    el.addEventListener('click', (e) => {
      e.preventDefault();
      const a = document.createElement('a');
      a.href = APK_DOWNLOAD_URL;
      a.download = 'app-release.apk';
      document.body.appendChild(a);
      a.click();
      a.remove();

      const msg =
        currentLang === 'hi'
          ? 'Aapka APK download shuru ho raha hai. Agar auto-start na ho, to neeche GitHub Release page kholein.'
          : 'Your APK download should begin shortly. If it does not start automatically, open the GitHub Release page below.';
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
