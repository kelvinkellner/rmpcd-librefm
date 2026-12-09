An [rmpcd](https://rmpc.mierak.dev/rmpcd/) plugin for scrobbling to LibreFM. Based on the built-in [LastFM scrobbling plugin](https://github.com/rmpc-org/rmpcd-lastfm/).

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
