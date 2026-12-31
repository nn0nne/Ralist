# Decision Log

Product and project decisions with their reasons. Technical details are in the [TAD](TAD.md). When a decision changes, add a new entry and mark the old one as superseded.

## 2026-12-31

| ID   | Decision                                                                                                         | Reason                                                                                                                      |
| ---- | ---------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| D-01 | The list is the main screen, with local time, region, and a "Shuffle" button. A flat map per country comes later | A middle ground between an overkill globe and a list that is too plain. There is not enough location data for a map yet     |
| D-02 | Navigation is by country, not genre. Start with Japan and Indonesia                                              | This is how the project owner explores radio                                                                                |
| D-03 | Include every available station that can be played, including hobby, news, and other non-music stations          | The project owner listens to all of them. There is no curation by type or taste                                             |
| D-04 | Radio Browser is the catalog source; no scraper                                                                  | Public domain data with an open API                                                                                         |
| D-05 | Launch on Vercel, then move to the project owner's own hosting                                                   | Start easy and free, then take full control                                                                                 |
| D-06 | Song metadata is built together with the self-hosting plan                                                       | Vercel's rules on proxies and scrapers make this feature risky there                                                        |
| D-07 | Self-hosting by other people is possible, but not a priority                                                     | Self-hosting is mainly for the project owner's instance                                                                     |
| D-08 | No telemetry, ever                                                                                               | Ralist is free and open source to the core                                                                                  |
| D-09 | Do not register with Google Search for now. Do not use `noindex`                                                 | Early users come from the link in the repo. Appearing on Google later is welcome, so there is no need to block it           |
| D-10 | PWA in 0.3. Android Auto is not a PWA target                                                                     | Android Auto needs native Android code                                                                                      |
| D-11 | MIT license                                                                                                      | Free to use and modify, as long as Ralist's copyright notice is included                                                    |
| D-12 | The development environment uses devenv without direnv. `mise.toml` is kept as an artifact                       | The project owner moved from mise, and devenv has its own automatic activation                                              |
| D-13 | Everything in the repo is in US English only, with no Indonesian copy of the docs                                | Two versions of documents that change often would drift apart and confuse contributors                                      |
| D-14 | The website UI is in English and Indonesian from 0.1. No Japanese. A third language needs a volunteer maintainer | The project owner is Indonesian and can maintain that translation. The UI has little text, and adding this later costs more |
| D-15 | The first visit follows the browser's language, with English as the fallback. A manual choice overrides it       | Better UX than always starting in English, which was the earlier idea                                                       |

## Note on the MIT license

MIT lets anyone use, modify, and sell Ralist's code. In return, the copyright notice and license text must be included in every copy of the code. MIT does not require derived websites to display the Ralist name; the README only asks for it as a courtesy.
