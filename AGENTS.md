# How To Build Grid Sort List

HarmonyOS smart watch codelab for drag-sortable grids. One scrolling page shows two sections, "Quick settings" and "Device", each with a section header and a 4-column `Grid` of eight toggle tiles (Wi-Fi, Bluetooth, DND, brightness, sound, NFC and so on, drawn with system `SymbolGlyph` icons). The grids run in `editMode`: long-press a tile to drag it, a `@Builder` preview follows the finger (`onItemDragStart`), and `onItemDrop` reorders the backing `IDataSource` with a splice-based `moveItem`. Tiles come from `LazyForEach` and use a `@Reusable` cell. All data is static sample data. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page `pages/Index` |
| SDK | HarmonyOS 6.0.1(21), target and compatible (`build-profile.json5`); `modelVersion` 6.0.1 |
| Kits | ArkUI only for the sample logic |
| Permissions | None |
| Bundle | `com.hmosdemos.wearable.how_to_build_grid_sort_list` |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | `Scroll` with the two sections, each a header plus `QuickSettingsGrid` |
| `entry/src/main/ets/components/QuickSettingsGrid.ets` | `Grid` with `editMode`, `supportAnimation`, drag preview builder, `onItemDragStart`/`onItemDrop`, tap to toggle |
| `entry/src/main/ets/components/QuickSettingCell.ets` | `@Reusable` tile; state is reset in `aboutToReuse` |
| `entry/src/main/ets/components/SectionHeader.ets` | `sectionHeaderBuilder` and `SectionHeader` |
| `entry/src/main/ets/components/CustomListItem.ets` | Notification-style list row; not used by any page |
| `entry/src/main/ets/models/GridDataSource.ets` | `IDataSource` with `moveItem` (splice, then `onDataReloaded`) and `updateItems` |
| `entry/src/main/ets/models/QuickSettingItem.ets`, `SampleData.ets` | Item class and the two item lists |
| `entry/src/main/ets/common/Constants.ets` | Cell size (44 vp), grid height (104 vp), gaps, font sizes |

## Grid gotchas

- `GridDataSource` is created once in `aboutToAppear` from the `@Prop` array; later changes to the parent array do not reach it. Use `updateItems`.
- `onItemDrop` ignores drops with `isSuccess` false or an `insertIndex` past the end.
- `QuickSettingItem` is a plain class (not `@Observed`) and the cell copies `isEnabled` into its own `@State`, so the tap handler that flips `item.isEnabled` does not repaint the tile.
- `enableScrollInteraction(false)` keeps the grid from scrolling so the outer `Scroll` handles it.

## Build and run

1. Open the repository root in DevEco Studio 6.0.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch or the wearable emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
