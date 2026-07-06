import { SECTION_HEADER_HEIGHT, SECTION_TITLE_FONT_SIZE } from '../common/Constants';

@Component
export struct SectionHeader {
  @Prop title: ResourceStr = '';

  build() {
    Column() {
      Row() {
        Text(this.title)
          .fontSize(SECTION_TITLE_FONT_SIZE)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.accent'))
      }
      .width('100%')
      .height(SECTION_HEADER_HEIGHT)
      .justifyContent(FlexAlign.Center)
      .backgroundColor($r('app.color.background_primary'))
    }
    .width('100%')
  }
}
 
@Builder
export function sectionHeaderBuilder(title: ResourceStr) {
  Column() {
    Row() {
      Text(title)
        .fontSize(SECTION_TITLE_FONT_SIZE)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.accent'))
    }
    .width('100%')
    .height(SECTION_HEADER_HEIGHT)
    .justifyContent(FlexAlign.Center)
    .backgroundColor($r('app.color.background_primary'))
  }
  .width('100%')
}
