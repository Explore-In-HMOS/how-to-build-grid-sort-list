> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-build-grid-sort-list/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How to Build Grid Sort List

How to Build Grid Sort List project demonstrates drag-sortable grid layouts with Grid editMode, GridDataSource,
LazyForEach, and section-grouped content using ListItemGroup on a watch.

# Preview

<div>
    <img src="./screenshots/usage.gif" width="25%"/>
</div>

# Use Cases

- Build a drag-sortable grid of toggle items (Wi-Fi, Bluetooth, DND, etc.) with long-press drag reorder.
- Implement GridDataSource with IDataSource for LazyForEach-backed sortable grids.
- Group grid content into sections using ListItemGroup with @Builder section headers.
- Handle drag preview rendering via @Builder returned from onItemDragStart.
- Use onItemDrop with moveItem (splice-based) for correct reorder behavior.

# Technology

## Stack

Languages: ArkTS
Frameworks: HarmonyOS SDK 6.0.1(21)
Tools: DevEco Studio / hvigor build flow
Libraries/Kits: `@kit.ArkUI`, `@kit.AbilityKit`

## Required Permissions

- No additional runtime permissions are required.

# Directory Structure

```
entry/src/main/ets/
|---common
|---|---Constants.ets
|---components
|---|---CustomListItem.ets
|---|---NotificationList.ets
|---|---QuickSettingCell.ets
|---|---QuickSettingsGrid.ets
|---|---SectionHeader.ets
|---entryability
|---|---EntryAbility.ets
|---entrybackupability
|---|---EntryBackupAbility.ets
|---models
|---|---GridDataSource.ets
|---|---NotificationItem.ets
|---|---QuickSettingItem.ets
|---|---SampleData.ets
|---pages
|---|---Index.ets
```

# Constraints and Restrictions

## Supported Devices

- Huawei Watch 5

# LICENSE

How to Build Grid Sort List is distributed under the terms of the MIT License.
See the [LICENSE](/LICENSE) for more information.
