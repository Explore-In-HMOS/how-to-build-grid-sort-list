import { QuickSettingItem } from '../models/QuickSettingItem';
import { getDeviceItems, getQuickSettingsItems } from '../models/SampleData';
import { QuickSettingsGrid } from '../components/QuickSettingsGrid';
import { sectionHeaderBuilder } from '../components/SectionHeader';

@Entry
@Component
struct Index {
  @State quickSettingsItems: QuickSettingItem[] = getQuickSettingsItems();
  @State deviceItems: QuickSettingItem[] = getDeviceItems();

  build() {
    Scroll() {
      Column() {
        Column() {
          sectionHeaderBuilder($r('app.string.section_quick_settings'))
          QuickSettingsGrid({
            settingsItems: this.quickSettingsItems,
            editable: true
          })
        }
        .width('100%')

        Column() {
          sectionHeaderBuilder($r('app.string.section_device'))
          QuickSettingsGrid({
            settingsItems: this.deviceItems,
            editable: true
          })
        }
        .width('100%')
      }
      .width('100%')
      .padding({ top: 16, bottom: 24 })
    }
    .width('100%')
    .height('100%')
    .scrollBar(BarState.Off)
    .edgeEffect(EdgeEffect.Spring)
    .backgroundColor($r('app.color.background_primary'))
  }
}
