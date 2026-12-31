# NFRD: Ralist

Status: draft, 2026-12-31. Target numbers are initial proposals.

| ID     | Requirement           | Target                                                                                                                           | How to check                                                    |
| ------ | --------------------- | -------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------- |
| NFR-01 | Fast pages            | LCP under 2.5 seconds on the Lighthouse mobile profile                                                                           | Lighthouse                                                      |
| NFR-02 | Small size            | Initial JavaScript under 150 KB gzipped, without hls.js                                                                          | `pnpm build` output                                             |
| NFR-03 | Fresh catalog         | Weekly sync; stations the source marks as broken are left out                                                                    | Sync date in the catalog                                        |
| NFR-04 | Secure                | Every stream uses HTTPS; the server does not accept arbitrary URLs from users                                                    | Catalog tests and endpoint tests                                |
| NFR-05 | Accessible            | Every feature works with a keyboard; contrast meets WCAG 2.2 AA                                                                  | Manual check and axe                                            |
| NFR-06 | Compatible            | The latest two versions of Chrome, Firefox, and Safari, including Chrome on Android and Safari on iOS                            | Manual check per release                                        |
| NFR-07 | No telemetry          | No accounts, trackers, analytics, or click reports to Radio Browser. Requests go only to Ralist, station servers, and logo hosts | Review network requests                                         |
| NFR-08 | Cheap and portable    | Fits the Vercel Hobby plan; audio does not pass through a Ralist server; `web/` does not depend on Vercel-specific features      | Vercel dashboard; run the build output on a plain static server |
| NFR-10 | Complete translations | A text key missing from English or Indonesian fails the build                                                                    | `pnpm build`                                                    |

## Notes

- The browser sends requests directly to station servers, so stations can see the listener's IP address. The same applies to logo hosts. The about page must mention this.
- Vercel logs requests on its side. Ralist does not enable Vercel Analytics. Self-hosting removes this dependency.
- Stream availability depends on the stations, so there is no uptime target for audio.
