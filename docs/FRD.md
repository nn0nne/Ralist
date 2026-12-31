# FRD: Ralist

Status: draft, 2026-12-31. See the [PRD](PRD.md) for context.

IDs are permanent, so they do not always follow version order.

## Version 0.1

### FR-01 Pick a country

- Users can pick Japan or Indonesia.
- Each country shows its name, number of stations, and local time. Indonesia uses WIB as its local time.
- The country is stored in the URL, so pages can be shared and the back button works.

### FR-02 Browse the station list

- The list shows the station name, its logo if available, and its region if available.
- A logo that fails to load is replaced by a default image.
- The initial order follows popularity in the source data.
- All kinds of stations are shown, including news, talk, and hobby stations.

### FR-03 Search stations

- Users can filter the list by name. The search is not case sensitive.
- If nothing matches, an empty message is shown.

### FR-04 Play a station

- Clicking a station plays it immediately and stops the previous one.
- The player is always visible and contains the station name, play/stop, and volume.
- The player shows its state: loading, playing, stopped, or failed.
- Switching countries does not stop the current station.
- Pressing play after a stop joins the live broadcast instead of resuming an old buffer.

### FR-05 Handle failed streams

- If a stream fails or produces no sound within 15 seconds, a failure message and a retry button are shown.
- Ralist never switches to another station on its own.

### FR-06 Shuffle

- The "Shuffle" button plays a random station from the selected country, other than the one currently playing.

### FR-07 Source attribution

- The website shows the catalog source with a link, as listed in [REFERENCES](REFERENCES.md).

### FR-10 UI language

- The UI is available in English and Indonesian.
- On the first visit, Ralist uses the first supported language in the browser's language list. If none is supported, it uses English.
- An EN/ID switch is always easy to find. A choice made there is remembered in the browser and overrides the browser's language.
- Switching languages does not stop the current station.
- The page's `lang` attribute follows the active language.
- Station names, song titles, and regions are shown as they come from the source, without translation.

## Version 0.2

### FR-08 Current song

- The player shows the title and artist if the stream provides them.
- The text updates at most 30 seconds after the song changes.
- If there is no metadata, the player shows only the station name, with no error message.

## Version 0.3

### FR-09 PWA

- The website can be installed on Android and desktop.
- System media controls show the station name, the song if available, and play and stop buttons.
- Without a connection, the app still opens and explains that radio needs the internet.
