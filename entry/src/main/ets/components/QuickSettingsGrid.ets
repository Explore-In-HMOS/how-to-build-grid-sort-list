import { QuickSettingItem } from '../models/QuickSettingItem';
import { GridDataSource } from '../models/GridDataSource';
import { QuickSettingCell } from './QuickSettingCell';
import { GRID_CELL_SIZE, GRID_COLUMN_GAP, GRID_HEIGHT, GRID_ROW_GAP } from '../common/Constants';

@Component
export struct QuickSettingsGrid {
  @Prop settingsItems: QuickSettingItem[] = [];
  @Prop editable: boolean = true;
  numbers: GridDataSource = new GridDataSource([]);
  scroller: Scroller = new Scroller();
  @State dragItemLabel: ResourceStr = '';
  @State dragItemIcon: Resource = $r('sys.symbol.ohos_wifi');

  aboutToAppear(): void {
    this.numbers = new GridDataSource(this.settingsItems);
  }

  @Builder
  dragPreviewBuilder() {
    Column() {
      SymbolGlyph(this.dragItemIcon)
        .fontSize(COL_ICON_SM)
        .fontColor([Color.White])

      Text(this.dragItemLabel)
        .fontSize(COL_FONT_SM)
        .fontColor($r('app.color.text_primary'))
        .maxLines(1)
        .textAlign(TextAlign.Center)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .width(GRID_CELL_SIZE)
    .height(GRID_CELL_SIZE)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .backgroundColor($r('app.color.surface'))
    .borderRadius(12)
    .opacity(0.8)
    .scale({ x: 0.9, y: 0.9 })
    .border({ width: 1, color: $r('app.color.accent') })
  }

  build() {
    Grid(this.scroller) {
      LazyForEach(this.numbers, (item: QuickSettingItem) => {
        GridItem() {
          QuickSettingCell({
            label: item.label,
            icon: item.icon,
            isEnabled: item.isEnabled
          })
            .reuseId(item.id)
        }
        .onClick(() => {
          item.isEnabled = !item.isEnabled;
        })
      }, (item: QuickSettingItem) => item.id)
    }
    .cachedCount(8)
    .columnsTemplate('1fr 1fr 1fr 1fr')
    .columnsGap(GRID_COLUMN_GAP)
    .rowsGap(GRID_ROW_GAP)
    .editMode(this.editable)
    .supportAnimation(true)
    .enableScrollInteraction(false)
    .width('100%')
    .height(GRID_HEIGHT)
    .onItemDragStart((event: ItemDragInfo, itemIndex: number) => {
      const draggedItem: QuickSettingItem = this.numbers.getData(itemIndex);
      this.dragItemLabel = draggedItem.label;
      this.dragItemIcon = draggedItem.icon;
      return this.dragPreviewBuilder();
    })
    .onItemDrop((event: ItemDragInfo, itemIndex: number, insertIndex: number, isSuccess: boolean) => {
      if (!isSuccess || insertIndex >= this.numbers.totalCount()) {
        return;
      }
      this.numbers.moveItem(itemIndex, insertIndex);
    })
  }
}

const COL_ICON_SM: number = 16;
const COL_FONT_SM: number = 8;
