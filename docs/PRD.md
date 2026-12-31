# PRD: Ralist

Status: draft, 2026-12-31

## Vision

Ralist (**Ra**dio **list**) is an online radio website with a simple UI. Users pick a country, see its stations, and listen.

## Principles

- **Free and open source to the core.** The code is MIT licensed.
- **No telemetry.** No analytics, trackers, error tracking services, or accounts, ever.
- **Every station is welcome.** Music, news, talk, and hobby stations are all included as long as they can be played.

The reason for each decision is recorded in [DECISIONS](DECISIONS.md).

## Problem

[Radio Garden](https://radio.garden) has a great catalog, but its 3D globe feels like overkill for someone who only wants to explore stations in few countries. A plain list, on the other hand, loses the feeling of visiting a place and the element of chance that make the globe fun.

## Users

The first user is the project owner, who explores radio by country rather than by genre, mainly Japan and Indonesia.

## UI direction: a bridge between globe and list

What we keep from the globe is the sense of place and chance, not the globe itself.

1. **The list is the main screen.** It has to be fast, accessible, and comfortable on a phone, laptop and desktop display.
2. **Sense of place.** Each country shows its local time. Stations show their region when the data exists.
3. **Chance.** A "Shuffle" button plays a random station from the list being viewed: one country, the liked stations, or the entire catalog.
4. **A flat map per country, later.** A 2D map of regions (provinces or prefectures) filters the list. It does not replace it.

The map is not in the first release because the location data is too thin: only 22 of 150 Japanese stations and 242 of 646 Indonesian stations have coordinates.

## Scope per version

| Version | Contents                                                                                                                                                                                           |
| ------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 0.1     | Japan and Indonesia catalog, merged list of all countries, search by name and category, playback, shuffle, station details, light and dark themes, English and Indonesian UI, deployment to Vercel |
| 0.2     | Sorting, including random order; category filter; liked stations with export and import                                                                                                            |
| 0.3     | Self-hosting by the project owner (still tba), metadata for the current song (title and artist), saved songs                                                                                       |
| 0.4     | PWA: installable, media controls on the lock screen                                                                                                                                                |
| Later   | Flat map per country, more countries, Android Auto                                                                                                                                                 |

## Out of scope

- User accounts, comments, and social features.
- Navigation by genre. Categories only help to search and filter; countries stay the main way to explore.
- Recognizing songs from the audio itself. Ralist relies on the metadata that stations send.
- Paid advertising. Ralist promotes stations by linking to their official websites.
- A 3D globe.
- Recording or rebroadcasting audio.
- Registering with Google Search, for now.
- A self-hosting guide for other people. Self-hosting is allowed, but it is not a priority.
- A third and or other UI languages, unless someone volunteers to maintain it.

## Success criteria for 0.1

- Going from opening the website to hearing a station takes at most two clicks: optionally pick a country, then pick a station.
- The website can be opened from a link in the GitHub repo description and README.md.
- The project owner uses it for everyday listening to Japanese and Indonesian radio.

## Risks

| Risk                                                                                                  | Response                                                                                      |
| ----------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| The Japanese catalog is small, and part of it is hobby stations rather than Japanese FM/AM broadcasts | Accept everything; look for more sources with a clear license                                 |
| Some stations are only available over HTTP and cannot play on an HTTPS page                           | Try the HTTPS version during sync; the rest are left out                                      |
| Dead streams                                                                                          | Regular sync and clear error messages                                                         |
| Categories are missing for about half of the stations                                                 | Stations without a category stay in the list, and the filter says that it is incomplete       |
| A station website link leads somewhere else                                                           | Show the destination and a notice before leaving Ralist                                       |
| Slow or unstable connections                                                                          | Small pages, visible bitrate, and automatic reconnection; see [NFRD](NFRD.md)                 |
| Liked stations are lost when browser data is cleared                                                  | Export to a file; the UI says that the list lives only in this browser                        |
| A station asks to be removed                                                                          | Remove it through the catalog blocklist, though have a way for them to contact project owner. |
| Android Auto is out of reach for a PWA                                                                | See decision 6 in the [TAD](TAD.md)                                                           |
