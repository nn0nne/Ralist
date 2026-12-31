# References and Licenses

Checked on 2026-12-31.

## Catalog sources

| Source                                                                                    | License                   | Japan | Indonesia  | Status                                            |
| ----------------------------------------------------------------------------------------- | ------------------------- | ----- | ---------- | ------------------------------------------------- |
| [Radio Browser](https://www.radio-browser.info/) ([API](https://api.radio-browser.info/)) | Public domain data        | 150   | 646        | In use                                            |
| [iprd-org/iprd](https://github.com/iprd-org/iprd)                                         | MIT                       | 35    | 104        | Candidate for additional data                     |
| [AlonDrilich/radio-playlists](https://github.com/AlonDrilich/radio-playlists)             | CC0 1.0 data, MIT scripts | 141   | 300 of 635 | Reference only; its data comes from Radio Browser |

Radio Browser's server code is licensed under AGPL-3.0, not MIT. Ralist uses only its data and copies none of its code, so Ralist's MIT license is not affected.

If IPRD data is used, its MIT license text and copyright notice must be included in the repo.

## Not used

| Source                                                                         | Reason                                                                                   |
| ------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------- |
| [Radio Garden](https://radio.garden)                                           | UI inspiration only. Its catalog is not copied because we know of no permission to do so |
| [eRQee's gist](https://gist.github.com/eRQee/557f53e75f943391e21918233b5ee4b9) | No visible license                                                                       |

## License limits

The licenses above cover the catalog data, not the broadcasts. Rights to audio, names, and logos stay with each station. Ralist only links to public streams and does not store or rebroadcast audio.

## Technical documentation

- [Android: media apps for cars](https://developer.android.com/training/cars/media)
- [Vercel: fair use guidelines](https://vercel.com/docs/limits/fair-use-guidelines)
- [Vercel: Cloudflare in front of Vercel](https://vercel.com/docs/integrations/cloudflare)
- [Cloudflare: cookies](https://developers.cloudflare.com/fundamentals/reference/policies-compliances/cloudflare-cookies/)
- [devenv](https://devenv.sh)
- [Radio Browser server code](https://gitlab.com/radiobrowser/radiobrowser-api-rust)
