# FRD: Ralist

Status: draft, 2026-12-31. See the [PRD](PRD.md) for context.

IDs are permanent, so they do not always follow version order.

## Version 0.1

### FR-01 Pick a country

- The website opens on "All stations", a merged list of every station from every available country.
- Users can narrow the list to one country: Japan or Indonesia.
- Each country shows its name, number of stations, and local time. Indonesia uses WIB as its local time.
- The selected list is stored in the URL, so pages can be shared and the back button works.

### FR-02 Browse the station list

- The list shows the station name, its logo if available, and its region if available. The merged list also shows the country.
- A logo that fails to load is replaced by a default image (Ralist logo).
- In a country, the initial order follows popularity in the source data. From 0.2 users can change it, see FR-11.
- The merged list alternates between countries, each in its own popularity order. A visible note says that this is a mix of countries and not an overall popularity ranking.
- All kinds of stations are shown, including news, talk, and hobby stations.

### FR-03 Search stations

- Users can filter the list being viewed by name or category, including the merged list. The search is not case sensitive.
- Categories come from the tags in the source data. Many stations have none, so they can only be found by name.
- If nothing matches, an empty message is shown.

### FR-04 Play a station

- Clicking a station plays it immediately and stops the previous one.
- The player is always visible and contains the station name, play/stop, and volume.
- The player shows its state: loading, playing, stopped, or failed.
- Switching countries does not stop the current station.
- Pressing play after a stop joins the live broadcast instead of resuming an old buffer.

### FR-05 Handle failed streams

- If a stream fails or produces no sound within 15 seconds, a failure message and a retry button are shown.
- If the connection drops during playback, the player shows that it is reconnecting and retries for up to 60 seconds before showing the failure message.
- When the device is offline, the message says so instead of blaming the station.
- Ralist never switches to another station on its own.

### FR-06 Shuffle

- The "Shuffle" button plays a random station from the list being viewed, other than the one currently playing.
- In "All stations" it picks from the entire catalog, in a country from that country, and from 0.2 in "Liked" from the liked stations.
- It picks from the whole list, not only from the page or part that is currently loaded.

### FR-07 Source attribution

- The website shows the catalog source with a link, as listed in [REFERENCES](REFERENCES.md). Links to the stations themselves are in FR-12.
- The about page links to GitHub Issues, where stations can contact the project owner, for example to ask for removal.

### FR-10 UI language

- The UI is available in English and Indonesian.
- On the first visit, Ralist uses the first supported language in the browser's language list. If none is supported, it uses English.
- An EN/ID switch is always easy to find. A choice made there is remembered in the browser and overrides the browser's language.
- Switching languages does not stop the current station.
- The page's `lang` attribute follows the active language.
- Station names, song titles, and regions are shown as they come from the source, without translation.

### FR-12 Station details

- Each station has a details view that can be opened without playing the station, but can till be access while playing (i.e. accessible from the player UI).
- It shows the name, logo, country, region, the categories, and the codec and bitrate if known.
- It links prominently to the station's official website, so listeners can support the station directly. If the source has no website, the link is not shown.
- Clicking the official website link first opens a notice. It shows the full destination address, says that the user is leaving Ralist, and warns that the link comes from a community catalog and may not lead to the station's own website. The user can continue or cancel.
- The website opens in a new tab, so the current station keeps playing.
- It links to the source of the catalog entry.
- These links are plain links, without paid advertising or tracking parameters.

### FR-15 Browser storage notice

- The about page explains what Ralist stores in the browser, why, and how to remove it: the language and theme choices, from 0.2 the liked stations, and from 0.3 the saved songs.
- It states that Ralist sets no cookies and that this data is never sent to Ralist.
- Ralist shows no cookie banner, because it stores only what the user chose.
- If browser storage is blocked or full, the website still works and says that choices and likes cannot be saved.

### FR-14 Theme

- Users can choose System, Light, or Dark. The default is System.
- System follows the device and updates while the page is open without disrupting the player.
- The choice is remembered in the browser (in `localStorage`, the same way as everything else Ralist stores, see FR-15), and the page does not flash the wrong theme while loading.

## Version 0.2

### FR-11 Sort the list

- The merged list starts in the mixed order from FR-02. Sorting it by popularity gives the overall ranking, without mixing.
- Users can sort by popularity, name, bitrate (lowest first), or random order. In the merged list they can also sort by country.
- Sorting works in every list and together with search.
- Random order is created once and then stays the same while the user scrolls, changes pages, searches, or goes back, so no station is repeated or skipped. A button creates a new random order and users reset to the first page.
- Random order only rearranges the list. It does not play anything, unlike Shuffle in FR-06.

### FR-13 Liked stations

- Users can like and unlike a station from the list, the player, and the details view.
- Liked stations have their own list, with the same search, sort, and shuffle.
- Likes are stored only in the browser, without an account. The UI says that clearing browser data removes them and offers export as a backup.
- Users can export their likes to a file and share it.
- Importing a file merges it with the existing likes. Nothing is removed, and stations that are already liked are not duplicated.
- After an import, a message shows how many stations were added, already liked, or not in the catalog.
- An invalid file shows an error message and changes nothing.
- A liked station that leaves the catalog stays in the list, marked as unavailable, and works again if it returns.

### FR-16 Filter by category

- Users can filter any list by one or more categories. A station matches if it has at least one of them.
- The filter works together with the country, search, sort, and Shuffle. Shuffle picks only from stations that match.
- Each category shows its number of stations in the list being viewed.
- The filter says that stations without a category are hidden while it is active. Clearing it shows every station again.
- Active categories are stored in the URL, so a filtered list can be shared.

## Version 0.3

### FR-08 Current song

- The player shows the title and artist if the stream provides them.
- The text updates at most 30 seconds after the song changes.
- If there is no metadata, the player shows only the station name, with no error message.

### FR-17 Save the current song

- A button in the player saves the current song: the title and artist as sent by the station, the station name, and the time.
- The player also shows the songs heard since the page was opened, so a song that has just ended can still be saved. This history is not stored.
- Saved songs have their own list. Users can copy an entry, search for it on the web, or remove it.
- Saved songs are stored only in the browser, under the same rules as likes.
- If the station sends no song metadata, the button stays available and opens a notice that explains why the song cannot be saved. The notice has a field for lyrics the user remembers, which opens a web search in a new tab.
- Stations sometimes send a program name or an advertisement instead of a song. Ralist saves the text as it is.

## Version 0.4

### FR-09 PWA

- The website can be installed on Android and desktop.
- System media controls show the station name, the song if available, and play and stop buttons.
- Without a connection, the app still opens and explains that radio needs the internet.
