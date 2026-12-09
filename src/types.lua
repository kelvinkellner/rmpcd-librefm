---@meta
---@module "rmpcd.librefm"

---@class LibreFmArgs
---@field api_key string For now you are required to create your own LibreFM api key because of their insane API design https://libre.fm/api-keys.php
---@field shared_secret string For now you are required to create your own LibreFM secret because of their insane API design https://libre.fm/api-keys.php
---@field update_now_playing? boolean Whether to update the now playing status on song change
---@field enabled? boolean Whether to enable scrobbling on startup
---@field api_url? string Alternate API url to use instead of LibreFM
---@field auth_url? string Alternate url for browser authentication instead of LibreFM, use when setting an alternate API url
---@field session_key_path? string Where to cache the Libre.fm session key. Defaults to "$HOME/.local/share/rmpcd/librefm-session-key"

---@class LibreFmPlugin: RmpcdPlugin<LibreFmArgs>
---@field enabled boolean
---@field api LibreFmApi
---@field scrobble_queue Deque<{ song: Song, timestamp: integer }>
---@field listen Listen | nil
---@field playback_state PlaybackState | nil Kept in sync with state_change events, nil until known
---@field update_now_playing boolean

---@alias LibreFmPluginHandle RmpcdPluginHandle<LibreFmArgs>

local M = {}
return M
