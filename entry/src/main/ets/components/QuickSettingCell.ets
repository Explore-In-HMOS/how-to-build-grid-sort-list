import {
  CELL_BORDER_RADIUS,
  CELL_ICON_SIZE,
  CELL_LABEL_FONT_SIZE,
  CELL_STATE_FONT_SIZE,
  GRID_CELL_SIZE
} from '../common/Constants';

@Component
@Reusable
export struct QuickSettingCell {
  @State label: ResourceStr = '';
  @State icon: Resource = $r('sys.symbol.ohos_wifi');
  @State isEnabled: boolean = false;

  aboutToReuse(params: Record<string, ESObject>): void {
    this.label = params.label as ResourceStr;
    this.icon = params.icon as Resource;
    this.isEnabled = params.isEnabled as boolean;
  }

  build() {
    Column() {
      SymbolGlyph(this.icon)
        .fontSize(CELL_ICON_SIZE)
        .fontColor([Color.White])

      Text(this.label)
        .fontSize(CELL_LABEL_FONT_SIZE)
        .fontColor($r('app.color.text_secondary'))
        .maxLines(1)
        .textAlign(TextAlign.Center)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')
        .padding({ left: 2, right: 2 })

      Text(this.isEnabled ? $r('app.string.toggle_on_label') : $r('app.string.toggle_off_label'))
        .fontSize(CELL_STATE_FONT_SIZE)
        .fontColor(this.isEnabled ? $r('app.color.toggle_on') : $r('app.color.toggle_off'))
    }
    .width(GRID_CELL_SIZE)
    .height(GRID_CELL_SIZE)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .backgroundColor($r('app.color.surface'))
    .borderRadius(CELL_BORDER_RADIUS)
    .padding({ top: 1, bottom: 1 })
  }
}
