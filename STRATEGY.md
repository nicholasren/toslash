# ToSlash Strategy

## Vision

<!-- vision: author-approved 2026-12-13 -->

`ToSlash` exists so that anything you work with on a Mac has a short name you can type in the browser.
It serves one person, on their own Macs, and the coding agents working beside them.
It turns a name into the place it stands for: a dev server on some port, a box on the home network, or a page an agent published last week.
It owns exactly one thing: the list of names and the URLs they point to.

### A chosen name is the product

A link exists because a person or an agent chose its name on purpose.
ToSlash never names things on its own; it does not watch ports or folders to create links.
A good name is short, lowercase and says what the thing is; `artifact-1`, a port number or a date alone is not a name.
`to/<name>` redirects to the saved URL, and extra path and query pass through unchanged.
A saved URL may hold a placeholder that the rest of the path fills, so `to/pr/412` can open pull request 412.
ToSlash redirects to http and https addresses; it does not proxy, cache or serve what is behind them.
A file on disk gets no `file:///` link and ToSlash never serves it, even when an agent wrote it.
Each link carries one line of description, the date it was added, and an expiry when an agent set one.

### The owner holds the links

Links live in one JSON file that a person can read and edit by hand.
The file sits on the owner's Mac, or in a folder the owner chooses to share between their own Macs, such as iCloud Drive.
ToSlash reads that file on every access, so a hand edit or a synced change shows up at once.
ToSlash never overwrites a link file it cannot read, because one bad edit must not erase every link.
The Mac running ToSlash can always change links.
Another device can add, edit and remove links only after the owner pairs it from that Mac, and the owner can unpair it there.
Other devices may read links only while the owner has Allow Other Devices on, and it is off by default.
The server refuses requests that name another host and writes that come from other websites, so a page you visit cannot change your links.
A change that widens who can reach the links keeps the default closed and says plainly in the README who can read what.

### Agents are first-class users

Agents make pages and start servers faster than a person can bookmark them, so ToSlash gives agents a way to name what they make.
Agents reach ToSlash through plain JSON over HTTP on localhost and the skill; ToSlash ships no second agent surface, such as an MCP server.
A PUT is safe to repeat.
The skill tells an agent when to register a link, how to pick a name, and to look links up before searching anywhere else.
An agent may give a short-lived link an expiry; ToSlash removes it after that date unless the owner opened it in the meantime.
ToSlash notes when a link was last opened only to make that call.
Otherwise an agent never takes a name that points somewhere else, never removes a link unasked, and asks before installing anything.

### The page stays quiet

The to/ page exists to find a link and go there, so the list gets the space.
At rest a row shows its live dot, name and description; its URL, date, edit and remove appear on hover or keyboard focus.
Rarer actions, such as adding a link, wait behind a button.
The list stays in name order; it never ranks links or shows when they were last opened.
Every action works from the keyboard, and the page reads well in a narrow window and on a phone.
The live dot answers one question: does a local or home-network target accept a connection right now.

### Small, checkable and free to trust

ToSlash is a few Swift files built with the system toolchain and no third-party packages.
It runs without root and, by default, without an administrator password: links work at `to.localhost/<name>`.
The bare `to/<name>` is an opt-in that asks once for the password to add the `to` line to `/etc/hosts`.
CI builds every release from this repo with a checksum, a build attestation and a Homebrew cask, and the README says what each install route proves.
ToSlash pays for no distribution service: no paid Developer ID and no notarization, so the README explains the first-open step instead.
`test.sh` drives a throwaway copy over real HTTP, and a change in behavior adds a check there that fails without it.

### Scope

ToSlash is not a bookmark manager, a team go-links service, or a URL shortener for the public web.
It does not fetch, import or serve anyone else's list of links.
It is not a file server, a reverse proxy, or a monitor of the services it links to.
It runs no service of its own and has no accounts; the link file is the whole state, wherever the owner keeps it.
It is a macOS menu bar app.

A change aligns when it makes naming, finding or opening a link faster for the owner or their agents, keeps writes on the owner's Macs and the devices they paired, and keeps the default closed.
A change should be resisted when it creates names nobody chose, lets an unpaired device or another website change links, turns opens into a ranking or history, serves files or proxies content, brings in someone else's links, adds a second agent surface, needs root or a paid service, or crowds the resting page.
