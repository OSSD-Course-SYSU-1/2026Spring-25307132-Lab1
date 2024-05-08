/**
 * @Project: TodoList
 * @File: ThemesPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/5/8 14:35
 * @Description:
 **/
import { promptAction, router } from '@kit.ArkUI'

@Preview
@Component
export struct ThemesPage {
  @Link bgColor: string
  @Link displayThemesPage: boolean

  build() {
    Column({ space: 20 }) {
      Stack() {
        // 返回按钮
        Column() {
          Image($r('app.media.ic_public_close'))
            .width(30)
            .fillColor(Color.Black)
            .onClick(() => {
              promptAction.showToast({
                message: '返回',
              })
            })
        }
        .width('100%')
        .alignItems(HorizontalAlign.Start)

        // 标题
        Text('更换主题')
          .fontSize(23)
          .fontWeight(FontWeight.Bold)

        Column() {
          Image($r('app.media.ic_public_todo'))
            .width(30)
            .fillColor(Color.Black)
            .onClick(() => {
              promptAction.showToast({
                message: '确认',
              })
            })
        }
        .width('100%')
        .alignItems(HorizontalAlign.End)
      }

      Row({ space: 20 }) {
        Column() {
          Text('默认')
            .fontColor(Color.White)
            .TextStyle()
            .textAlign(TextAlign.Center)
        }
        .backgroundColor('#BCCEDA')
        .Item()
        .onClick(() => {
          promptAction.showToast({
            message: '默认',
          })
          this.bgColor = '#BCCEDA'
        })


        Column() {
          Text('粉色')
            .fontColor(Color.White)
            .TextStyle()
            .textAlign(TextAlign.Center)
        }
        .backgroundColor('#FFBFCD')
        .Item()
        .onClick(() => {
          promptAction.showToast({
            message: '粉色',
          })
          this.bgColor = '#FFBFCD'
        })

      }

      Row({ space: 20 }) {
        Column() {
          Text('灰色')
            .fontColor(Color.White)
            .TextStyle()
            .textAlign(TextAlign.Center)
        }
        .backgroundColor('#808080')
        .Item()
        .onClick(() => {
          promptAction.showToast({
            message: '灰色',
          })
          this.bgColor = '#808080'
        })

        Column() {
          Text('橙色')
            .fontColor(Color.White)
            .TextStyle()
            .textAlign(TextAlign.Center)
        }
        .backgroundColor('#FFA500')
        .Item()
        .onClick(() => {
          promptAction.showToast({
            message: '橙色',
          })
          this.bgColor = '#FFA500'
        })
      }

      Row({ space: 20 }) {
        Column() {
          Text('浅绿色')
            .fontColor(Color.White)
            .TextStyle()
            .textAlign(TextAlign.Center)
        }
        .backgroundColor('#2ecc71')
        .Item()
        .onClick(() => {
          promptAction.showToast({
            message: '浅绿色',
          })
          this.bgColor = '#2ecc71'
        })

        Column() {
          Text('紫色')
            .fontColor(Color.White)
            .TextStyle()
            .textAlign(TextAlign.Center)
        }
        .backgroundColor('#9b59b6')
        .Item()
        .onClick(() => {
          promptAction.showToast({
            message: '紫色',
          })
          this.bgColor = '#9b59b6'
        })
      }

      Row({ space: 20 }) {
        Column() {
          Text('蓝色')
            .fontColor(Color.White)
            .TextStyle()
            .textAlign(TextAlign.Center)
        }
        .backgroundColor('#8D9DFF')
        .Item()
        .onClick(() => {
          promptAction.showToast({
            message: '蓝色',
          })
          this.bgColor = '#8D9DFF'
        })

        Column() {
          Text('敬请期待')
            .fontColor(Color.White)
            .TextStyle()
            .textAlign(TextAlign.Center)

          Image($r('app.media.ic_gallery_photoedit_more'))
            .width('50%')
            .height('50%')
            .margin({ top: 20 })
        }
        .Item()
        .onClick(() => {
          promptAction.showToast({
            message: '敬请期待',
          })
        })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.bgColor)
    .padding({ top: 30, left: 20, right: 20, bottom: 20 })
  }
}

@Styles
function Item() {
  .width('45%')
  .height('20%')
  .border({ width: 5, color: Color.White, radius: 20 })

}

@Styles
function TextStyle() {
  .width('100%')
  .height('15%')
  .backgroundColor('#3F000000')
  .align(Alignment.Bottom)
}
