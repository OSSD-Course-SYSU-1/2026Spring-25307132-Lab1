/*
 * @author 鼓捣JIA
 * @date 2023/12/03 23:35
 */

import router from '@ohos.router';

@Component
export default struct Title {
  @Prop pageTitle: string

  build() {
    Stack(){
      Row() {
        Text(this.pageTitle)
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
      }
      .justifyContent(FlexAlign.Center)
      .alignItems(VerticalAlign.Center)
      .width('100%')
      .height(60)
      Row(){
        Row(){
          Image($r('app.media.ic_public_arrow_left_filled'))
            .height(32)
        }
        .width(48)
        .justifyContent(FlexAlign.Center)
        .onClick(()=>{router.back()})

        Blank()
      }
      .width('100%')
    }
  }

}