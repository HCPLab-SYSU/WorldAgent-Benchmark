/* UI adapted from WorldAgent viewer_studio 3b651382, with Astra playback and camera bindings. */
export const studioIcons:Record<string,string> = {
  play: '<svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M8 5.5v13l11-6.5z"/></svg>',
  pause: '<svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><rect x="7" y="5" width="3.4" height="14" rx="1"/><rect x="13.6" y="5" width="3.4" height="14" rx="1"/></svg>',
  prev: '<svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M17 5.5v13L7.6 12z"/><rect x="5" y="5" width="2.2" height="14" rx="1"/></svg>',
  next: '<svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M7 5.5v13L16.4 12z"/><rect x="16.8" y="5" width="2.2" height="14" rx="1"/></svg>',
  reset: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" aria-hidden="true"><path d="M4 12a8 8 0 1 0 2.6-5.9"/><path d="M4 4v4.4h4.4"/></svg>',
  hero: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M3 17l6-6 4 4 3-3 5 5"/><circle cx="8" cy="7" r="1.6"/></svg>',
  aerial: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3v18M3 12h18"/><circle cx="12" cy="12" r="8.2"/></svg>',
  top: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linejoin="round"><rect x="5" y="5" width="14" height="14" rx="1.5"/><path d="M5 12h14M12 5v14"/></svg>',
  lock: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="5" y="10.5" width="14" height="9" rx="1.6"/><path d="M8.5 10.5V7.6a3.5 3.5 0 0 1 7 0v2.9"/></svg>',
  bay: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"><path d="M2.5 15c2-2 4-2 6 0s4 2 6 0 4-2 6 0"/><path d="M2.5 19c2-2 4-2 6 0s4 2 6 0 4-2 6 0"/></svg>',
  hospital: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"><path d="M12 6v12M6 12h12"/><rect x="3.5" y="3.5" width="17" height="17" rx="3"/></svg>',
  village: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linejoin="round"><path d="M3 11l4.5-4 4.5 4v8H3z"/><path d="M12.5 19v-6l4-3 4 3v6z"/></svg>',
  waterline: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"><path d="M3 14.5h18"/><path d="M6.5 14.5V9l5.5-4 5.5 4v5.5"/></svg>',
  ridge: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linejoin="round"><path d="M2.5 19l6.5-11 4 6.5 2.5-3.5 6 8z"/></svg>',
  autorotate: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"><path d="M20 12a8 8 0 1 1-2.4-5.7"/><path d="M20 3.6v4.6h-4.6"/></svg>',
  labels: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M4 4h7l9 9-7 7-9-9z"/><circle cx="8.5" cy="8.5" r="1.3"/></svg>',
  quality: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"><path d="M4 7h8M16 7h4M4 12h3M11 12h9M4 17h8M16 17h4"/><circle cx="14" cy="7" r="2"/><circle cx="9" cy="12" r="2"/><circle cx="14" cy="17" r="2"/></svg>',

  tilt: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round"><path d="M3 5.5h18" opacity="0.35"/><path d="M3 8.6h18" opacity="0.6"/><rect x="3" y="10.4" width="18" height="3.2" rx="1.6" fill="currentColor" stroke="none"/><path d="M3 15.4h18" opacity="0.6"/><path d="M3 18.5h18" opacity="0.35"/></svg>',

  chat: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20.2 4.8H3.8v10.4h4.4v3.6l4.3-3.6h7.7z"/><path d="M7.6 8.7h8.8M7.6 11.5h5.8"/></svg>',
  compass: `<svg viewBox="0 0 64 64" fill="none">
    <circle cx="32" cy="32" r="27" stroke="rgba(243,236,220,0.30)" stroke-width="0.8"/>
    <circle cx="32" cy="32" r="20" stroke="rgba(243,236,220,0.16)" stroke-width="0.6"/>
    <path d="M32 6 L32 12 M32 52 L32 58 M6 32 L12 32 M52 32 L58 32" stroke="rgba(243,236,220,0.42)" stroke-width="1"/>
    <path d="M32 15 L36 32 L32 49 L28 32 Z" fill="rgba(243,236,220,0.72)"/>
    <path d="M32 15 L36 32 L32 32 Z" fill="rgba(176,95,67,0.95)"/>
    <text x="32" y="9" text-anchor="middle" font-size="6" fill="rgba(243,236,220,0.6)" font-family="monospace">N</text>
  </svg>`,
}
