import { HORIZONTAL_PADDING, LIST_ITEM_HEIGHT, LIST_ITEM_ICON_SIZE } from '../common/Constants';

/**
 * A wearable-compatible custom list item component.
 * Replaces the unavailable ComposeListItem on wearables.
 * Displays an app icon, app name, notification title, body preview, and time stamp.
 */
@Component
export struct CustomListItem {
  @Prop appIcon: ResourceStr = '';
  @Prop appName: string = '';
  @Prop title: string = '';
  @Prop body: string = '';
  @Prop time: string = '';
  @Prop showDivider: boolean = true;

  build() {
    Column() {
      Row() {
        // Leading app icon
        Image(this.appIcon)
          .width(LIST_ITEM_ICON_SIZE)
          .height(LIST_ITEM_ICON_SIZE)
          .borderRadius(4)
          .fillColor(Color.White)
          .objectFit(ImageFit.Contain)

        // Content column
        Column() {
          // App name + time row
          Row() {
            Text(this.appName)
              .fontSize(10)
              .fontColor($r('app.color.text_secondary'))
              .maxLines(1)
            Blank()
            Text(this.time)
              .fontSize(10)
              .fontColor($r('app.color.text_secondary'))
          }
          .width('100%')

          // Notification title
          Text(this.title)
            .fontSize(12)
            .fontColor($r('app.color.text_primary'))
            .fontWeight(FontWeight.Bold)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .width('100%')

          // Notification body preview
          Text(this.body)
            .fontSize(10)
            .fontColor($r('app.color.text_secondary'))
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .width('100%')
        }
        .layoutWeight(1)
        .margin({ left: 12 })
      }
      .width('100%')
      .height(LIST_ITEM_HEIGHT)
      .padding({
        top: 12,
        bottom: 12,
        left: HORIZONTAL_PADDING,
        right: HORIZONTAL_PADDING
      })

      // Subtle bottom divider
      if (this.showDivider) {
        Divider()
          .color($r('app.color.divider'))
          .strokeWidth(0.5)
      }
    }
    .width('100%')
  }
}
