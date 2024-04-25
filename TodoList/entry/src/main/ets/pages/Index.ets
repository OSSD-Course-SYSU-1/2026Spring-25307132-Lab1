/**
 * @Project: MyApplication
 * @File: SecondPage.ets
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
struct Index {
  @State isVisibility: boolean = false;

  build() {
    Row() {
      Column({ space: 30 }) {
        Image($r('app.media.logo'))
          .width(100)
          .height(100)
        Text($r('app.string.welcome'))
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontStyle(FontStyle.Italic)


        Button('👉', { type: ButtonType.Normal, stateEffect: true })
          .fontSize(20)
          .borderRadius(20)
          .backgroundColor(0x317aff)
          .width(60)
          .height(60)
          .onClick(() => {
            this.isVisibility = true
            // Prompt.showToast({
            //   message: $r('app.string.welcome')
            // })
            promptAction.showToast({
              message: $r('app.string.welcome'),
            })
            // 延时跳转页面
            setTimeout(() => {
              router.replaceUrl({
                url: 'pages/SecondPage',
              })
            }, 2000)
          })

        if (this.isVisibility) {
          LoadingProgress()
            .width(50)
            .height(50)
            .margin({ top: 50 })
        } else {
          Text()
            .width(50)
            .height(50)
            .margin({ top: 50 })
        }

      }
      .width('100%')
    }
    .height('100%')
    .backgroundColor('#F6F6F6')
  }
}