# Ralist

Ralist (**Ra**dio **list**) is a simple online radio website: pick a country, pick a station, listen.

## About Ralist

Ralist is for people who want to explore radio by country without a complicated interface. It is still being built, and the first version will have:

- Stations from Japan and Indonesia: music, news, talk, and hobby stations.
- One list with every station, which you can narrow to a country and search by name or category.
- A "Shuffle" button that plays a random station.
- A link to each station's official website, so you can support it directly.
- Light and dark themes.
- An interface in English and Indonesian.

Later versions add sorting, a category filter, liked stations that you can export and share, and saving the song that is playing.

Ralist is free, with no account, no cookies of its own, and no telemetry. Audio plays directly from each station, so stations can see your IP address, as with any online radio.

Station data comes from [Radio Browser](https://www.radio-browser.info/), a public domain catalog.

## For contributors

### Project direction

Read [docs/PRD.md](docs/PRD.md) for the vision and scope, then [docs/DECISIONS.md](docs/DECISIONS.md) for the decisions and the reasons behind them. If your idea changes a decision, please open an issue before a pull request.

### Development

The work for the next version is split into tasks in [docs/plans/v0.1.md](docs/plans/v0.1.md).

The project uses [devenv](https://devenv.sh), it is not mandatory but the project would be centered around it.

Without devenv, install Node.js 24 and pnpm 12 yourself, then skip the first command.

```sh
devenv shell
cd web        # or server
pnpm install
pnpm dev
```

## License

Ralist's code is licensed under [MIT](LICENSE). If you use or modify it, please mention the Ralist project and link to https://github.com/nn0nne/Ralist. All data sources and their licenses are listed in [docs/REFERENCES.md](docs/REFERENCES.md).
