# rmpcd-librefm

Scrobble your MPD listening history to [LibreFM](https://libre.fm/) from [rmpcd](https://rmpc.mierak.dev/rmpcd/). Based on the built-in [LastFM scrobbling plugin](https://github.com/rmpc-org/rmpcd-lastfm/).

The plugin marks a track as "playing now" when it starts, then records a listen once you have played half of it or four minutes, whichever comes first.

## Installation

You need your own Libre.fm API key. Go to <https://libre.fm/api-keys.php>, login to your account, get an API key and then put the `API key` and `secret` into your `init.lua`.

```lua
---@type LibreFmPluginHandle
local librefm = rmpcd.install({ url = "https://github.com/kelvinkellner/rmpcd-librefm.git" })
librefm:setup({
    api_key = "<libre_fm_api_key>",
    shared_secret = "<libre_fm_secret>",
})
```

You are inside a full lua runtime here, so if you don't want to hardcode these here you can for
example read them from disk.

The plugin will open Libre.fm in your browser on the first start, you have to authorize the plugin
for the application you created. It uses `xdg-open` to open the browser. The link is also in rmpcd's
log in case `xdg-open` is not installed on your machine. The plugin waits 10 minutes for you to
allow access, after that restart rmpcd to get a new link.

## Configuration

`api_key` and `shared_secret` are required, everything else is optional. The values below are the
defaults.

```lua
---@type LibreFmPluginHandle
local librefm = rmpcd.install({ url = "https://github.com/kelvinkellner/rmpcd-librefm.git" })
librefm:setup({
    api_key = "<libre_fm_api_key>",
    shared_secret = "<libre_fm_secret>",
	-- Send the current song to Libre.fm as "now playing"
	update_now_playing = true,
	-- Whether scrobbling is on when rmpcd starts, can be changed at runtime, see below
	enabled = true,
	-- Where the session key is saved after you log in
	session_key_path = os.getenv("HOME") .. "/.local/share/rmpcd/lastfm-session-key",
})
```

## Runtime control

Scrobbling can be turned on and off without restarting rmpcd by sending a message to the
`rmpcd.librefm` channel, for example with rmpc:

```sh
rmpc sendmessage rmpcd.librefm disable
rmpc sendmessage rmpcd.librefm enable
rmpc sendmessage rmpcd.lastfm toggle
```

### Why?

The [rmpcd documentation](https://rmpc.mierak.dev/rmpcd/) includes a plugin for scrobbling to Last.fm. I wanted to support scrobbling to Libre.fm, so I wrote a copy of the plugin to do that. In addition to scrobbling plays, this plugin includes an option to update the "now playing" section on your Libre.fm profile.

### Instructions

To use this plugin:

1. Install [rmpcd](https://rmpc.mierak.dev/rmpcd/) and run `rmpcd init` to get an `init.lua` file.
2. Navigate to the location where `init.lua` was created (probably `$HOME/.config/rmpcd/`).
3. [Get an API key for Libre.fm](https://libre.fm/api-keys.php).
4. Add the following lines to your `init.lua` file to install the plguin (update the api key and shared secret values):
    ```lua
    local librefm = rmpcd.install({ url = "https://github.com/kelvinkellner/rmpcd-librefm.git" })
    librefm:setup({
      api_key = "<libre_fm_api_key>",
      shared_secret = "<libre_fm_secret>",
    })
    ```

### License

BSD 3-Clause open-source license; see [LICENSE](LICENSE) for complete copyright and license statement.
