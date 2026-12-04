# iTerm2 config

`beleyenv.json` is an iTerm2 [Dynamic Profile](https://iterm2.com/documentation-dynamic-profiles.html)
that mirrors `../kitty.conf`: font, Solarized colors, cursor, bell, scrollback, and the
`ctrl+shift` (`kitty_mod`) key bindings. `configScripts/setup-iterm2.sh` links it into
`~/Library/Application Support/iTerm2/DynamicProfiles/`, makes it the default profile, and sets
the app-wide preferences a profile can't hold (tab bar position, pane titles and dimming, and so on).

The profile is read-only inside iTerm2. Change it by editing `beleyenv.json`, then restart iTerm2.

## Editing key bindings

Entries in `"Keyboard Map"` are keyed `"0x<character>-0x<modifiers>"`:

- **character**: the character macOS reports *with* Shift applied (US layout). `ctrl+shift+]`
  is `}` (`0x7d`), `ctrl+shift+t` is `T` (`0x54`). Special keys: Enter `0xd`, Backspace `0x7f`,
  Forward Delete `0xf728`, ↑ `0xf700`, ↓ `0xf701`, ← `0xf702`, → `0xf703`, Home `0xf729`,
  End `0xf72b`, Page Up `0xf72c`, Page Down `0xf72d`, F1 `0xf704` … F12 `0xf70f`.
- **modifiers**: Shift `0x20000`, Control `0x40000`, Option `0x80000`, Command `0x100000`,
  summed. Arrow keys also add `0x200000`. So `ctrl+shift` = `0x60000`, `ctrl+shift+→` =
  `0xf703-0x260000`.

Values are `{"Action": <id>, "Text": <parameter>}`. The action ids come from
[`iTermKeyBindingAction.h`](https://github.com/gnachman/iTerm2/blob/master/sources/iTermKeyBindingAction.h).
`25` (Select Menu Item) takes `"<menu title>\n<menu identifier>"`. The split, new tab and new
window actions take this profile's `Guid`.

The easiest way to find the value for a new binding is to add it in
**Settings ▸ Profiles ▸ Keys ▸ Key Mappings** on a regular profile, then use
**Other Actions ▸ Copy Profile as JSON** and copy the entry over.
