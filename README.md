# Hyprland Configuration

## Dependencies

- `fuzzel` launcher
- `fd` find utility

## Scripts

## Fish Scripts

- a couple of important Fish scripts are located in my `fish` repository
- clone the repository to `~/Projects/fish` for Hyprland keybindings to work

### Find Music Fish Script

You can add as many music directories as you wish to `music_dirs` variable at the beginning of the script.
Full file paths and their short versions supplied to Fuzzel are automatically cached in `~/.cache/find_music/albums-db.txt` and `~/.cache/find_music/artists-db.txt`.

## Color Themes

- color themes are placed in `lua/colors-<somecolor>.lua` theme files , e.g. `lua/colors-pastel.lua`
- when setting the color theme in `lua/local-settings.lua` (ignored by git) use the part of the file name after `colors-` and leave out the extension

**Example of local-settings.lua:**

```lua
return {
    -- if the theme file name is colors-pastel.lua
    theme = "pastel"
    -- if the theme file name is colors-pine-rose.lua
    theme = "pine-rose"
}
```
