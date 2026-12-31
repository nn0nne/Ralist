# NFRD: Ralist

Status: draft, 2026-12-31. Target numbers are initial proposals.

| ID     | Requirement                   | Target                                                                                                                                                             | How to check                                                    |
| ------ | ----------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------- |
| NFR-01 | Fast pages                    | LCP under 2.5 seconds on the Lighthouse mobile profile                                                                                                             | Lighthouse                                                      |
| NFR-02 | Small size                    | Initial JavaScript under 150 KB gzipped, without hls.js                                                                                                            | `pnpm build` output                                             |
| NFR-03 | Fresh catalog                 | Weekly sync; stations the source marks as broken are left out                                                                                                      | Sync date in the catalog                                        |
| NFR-04 | Secure                        | Every stream uses HTTPS; the server does not accept arbitrary URLs from users                                                                                      | Catalog tests and endpoint tests                                |
| NFR-05 | Accessible                    | Every feature works with a keyboard; contrast meets WCAG 2.2 AA                                                                                                    | Manual check and axe                                            |
| NFR-06 | Compatible                    | The latest two versions of Chrome, Firefox, and Safari, including Chrome on Android and Safari on iOS                                                              | Manual check per release                                        |
| NFR-07 | No telemetry                  | No accounts, cookies, trackers, analytics, error tracking services, or click reports to Radio Browser. Requests go only to Ralist, station servers, and logo hosts | Review network requests                                         |
| NFR-08 | Cheap and portable            | Fits the Vercel Hobby plan; audio does not pass through a Ralist server; `web/` does not depend on Vercel-specific features                                        | Vercel dashboard; run the build output on a plain static server |
| NFR-10 | Complete translations         | A text key missing from English or Indonesian fails the build                                                                                                      | `pnpm build`                                                    |
| NFR-11 | Ready for Vimium and Vimium C | Every action is a native link, button, or form control, so link hints can reach it. Ralist adds no single-key shortcuts, and the main list scrolls with the page   | Manual check with Vimium C                                      |
| NFR-12 | Works on slow connections     | On the Slow 4G profile, the list is usable within 5 seconds. Logos load only when they come into view, and no audio loads before the user presses play             | Browser developer tools with throttling                         |
| NFR-13 | Tolerates lost connections    | Once the page is open, the list, search, sort, and likes keep working offline. Opening the website offline comes with the PWA in 0.4                               | Turn off the network in developer tools                         |
| NFR-14 | Consistent formatting         | Every committed file passes Prettier with its default configuration, except lock files                                                                             | `prettier --check` in CI                                        |

## Notes

- Station servers and logo hosts are third parties and may try to set their own cookies. Ralist does not control or read them. The about page must mention this.
- The browser sends requests directly to station servers, so stations can see the listener's IP address. The same applies to logo hosts. The about page must mention this.
- Vercel logs requests on its side. Ralist does not enable Vercel Analytics. Self-hosting removes this dependency.
- Audio is the main data cost: a 128 kbps stream uses about 58 MB per hour. Ralist cannot lower a station's bitrate, so it shows the bitrate and lets users sort by it.
- Stream availability depends on the stations, so there is no uptime target for audio.
