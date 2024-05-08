/**
 * @Project: TodoList
 * @File: ThemesPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/5/8 14:35
 * @Description:
 **/
import { promptAction, router } from '@kit.ArkUI'
import { dialogRequest } from '@kit.AbilityKit'

@Preview
@Component
export struct ThemesPage {
  @Link bgColor: string
  @State selectedColor: string = ''
  @Link displayThemesPage: boolean

  build() {
    Column({ space: 20 }) {
      Row() {
        // 返回按钮
        Image($r('app.media.ic_public_close'))
          .width(30)
          .fillColor(Color.Black)
          .margin({ right: 80 })
          .onClick(() => {
            promptAction.showToast({
              message: '取消更改',
            })
            this.displayThemesPage = false
          })

        // 标题
        Text('更换主题')
          .fontSize(23)
          .width('30%')
          .fontWeight(FontWeight.Bold)

        // 确认按钮
        Image($r('app.media.ic_public_todo'))
          .width(30)
          .fillColor(Color.Black)
          .margin({ left: 80 })
          .onClick(() => {
            // 弹出提示框
            this.confirmDialog()
          })
      }
      .width('100%')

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
          this.selectedColor = '#BCCEDA'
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
          this.selectedColor = '#FFBFCD'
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
          this.selectedColor = '#808080'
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
          this.selectedColor = '#FFA500'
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
          this.selectedColor = '#2ecc71'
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
          this.selectedColor = '#9b59b6'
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
          this.selectedColor = '#8D9DFF'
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

  //确认弹窗提示函数

  confirmDialog() {
    AlertDialog.show({
      title: '提示',
      message: '确认要更换主题吗？',
      autoCancel: true,
      alignment: DialogAlignment.Bottom,
      // 偏移量
      offset: { dx: 0, dy: -30 },
      // 主要按钮
      primaryButton: {
        value: '取消',
        action: () => {
        }
      },
      // 次要按钮
      secondaryButton: {
        value: '确认',
        action: () => {
          this.bgColor = this.selectedColor
        }
      }
    })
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
