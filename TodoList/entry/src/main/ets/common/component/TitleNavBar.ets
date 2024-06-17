/**
 * @Project: WithDrawal
 * @File: TitleNavBar.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/4/23 8:47
 * @Description:
 **/
import router from '@ohos.router'
import Prompt from '@system.prompt'

@Component
export default struct TitleNavBar {
  @Prop title: string
  @Prop isBack: boolean = true

  build() {
    Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
      Image(this.isBack ? $r('app.media.ic_public_back') : null)
        .size({ width: 23 })
        .fillColor(Color.Black)
        .onClick(() => {
          router.back()
        })
      Text(this.title)
        .fontColor(Color.Black)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
      Text("    ")
        .fontSize(18)
    }
    .width('100%')
    .padding({ left: 20, right: 20, top: 12, bottom: 12 })
  }
}