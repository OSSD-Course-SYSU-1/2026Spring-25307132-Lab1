/**
 * @Project: MyApplication
 * @File: EntryPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/4/18 16:57
 * @Description: 入场动画
 **/
import router from '@ohos.router'
import Prompt from '@system.prompt'
import { promptAction } from '@kit.ArkUI';

@Entry
@Component
struct EntryPage {
  @State isVisibility: boolean = false;

  build() {
    Row() {
      Column({ space: 50 }) {
        // logo
        Row() {
          Image($r('app.media.logo'))
            .width(100)
            .height(100)
        }
        .margin({ top: 30 })

        // welcome
        Column({ space: 20 }) {
          Text($r('app.string.welcome'))
            .fontSize(25)
            .fontWeight(FontWeight.Bold)
            .fontStyle(FontStyle.Italic)
          Text($r('app.string.Advertisement'))
            .fontSize(25)
            .fontWeight(FontWeight.Bold)
            .fontStyle(FontStyle.Italic)
        }

        // button
        Row() {
          Button('👉', { type: ButtonType.Normal, stateEffect: true })
            .fontSize(25)
            .borderRadius(20)
            .backgroundColor($r('app.color.button_background'))
            .width(70)
            .height(70)
            .onClick(() => {
              this.isVisibility = true
              promptAction.showToast({
                message: $r('app.string.welcome'),
              })
              // 延时跳转页面
              setTimeout(() => {
                router.replaceUrl({
                  url: 'pages/MainPage',
                })
              }, 2000)
            })
        }

        // loading
        if (this.isVisibility) {
          LoadingProgress()
            .width(50)
            .height(50)
        } else {
          Text()
            .width(50)
            .height(50)
        }
      }
      .width('100%')
    }
    .height('100%')
    .backgroundColor('#F6F6F6')
  }
}