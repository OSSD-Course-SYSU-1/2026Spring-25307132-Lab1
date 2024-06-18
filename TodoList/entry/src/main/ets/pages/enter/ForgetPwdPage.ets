/**
 * @Project: TodoList
 * @File: ForgetPwdPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/6/17 21:37
 * @Description:
 **/
import TitleNavBar from '../../common/component/TitleNavBar'
import { Prompt, router } from '@kit.ArkUI';

@Entry
@Component
export struct ForgetPwdPage {
  @State username: string = '';
  @State password: string = '';
  @State phone: string = '';
  @State isVisibility: boolean = false;

  // @State url: string = CommonConstants.forgetPwd_url;

  build() {
    Column() {
      // 返回
      TitleNavBar({
        title: '忘记密码'
      })

      Row() {
        Image($r('app.media.logo'))
          .width(100)
          .height(100)
      }
      .height('25%')

      Row() {
        Column({ space: 35 }) {
          // 用户名
          Column({ space: 10 }) {
            Text('用户名')
              .fontSize(10)
              .width('100%')
              .fontColor($r('app.color.text_gray'))
              .margin({ left: 50 })
              .textAlign(TextAlign.Start)

            Row() {
              Image($r('app.media.ic_public_contacts'))
                .width('10%')
                .fillColor(Color.Black)

              TextInput({ placeholder: '请输入用户名', text: this.username })
                .fontColor(Color.Black)
                .width('80%')
                .onChange((value) => {
                  this.username = value
                })
            }
          }
          .margin({ top: 15 })

          // 手机号
          Column({ space: 10 }) {
            Text('手机号')
              .fontSize(10)
              .width('100%')
              .fontColor($r('app.color.text_gray'))
              .margin({ left: 50 })
              .textAlign(TextAlign.Start)
            Row() {
              Image($r('app.media.ic_public_phone'))
                .width('10%')
                .fillColor(Color.Black)

              TextInput({ placeholder: '请输入手机号', text: this.phone })
                .fontColor(Color.Black)
                .width('80%')
                .onChange((value) => {

                  this.phone = value

                })
            }
          }
          .width('100%')

          // 新密码
          Column({ space: 10 }) {
            Text('新密码')
              .fontSize(10)
              .width('100%')
              .fontColor($r('app.color.text_gray'))
              .margin({ left: 50 })
              .textAlign(TextAlign.Start)
            Row() {
              Image($r('app.media.ic_public_lock'))
                .width('10%')
                .fillColor(Color.Black)


              TextInput({ placeholder: '请输入新密码', text: this.password })
                .fontColor(Color.Black)
                .type(InputType.Password)
                .width('80%')
                .showPasswordIcon(true)
                .onChange((value) => {
                  this.password = value
                })
            }
          }
          .width('100%')

          // 重置密码
          Column({ space: 25 }) {
            Button('重置密码', { type: ButtonType.Normal, stateEffect: true })
              .fontColor(Color.White)
              .borderRadius(8)
              .backgroundColor($r('app.color.primary_blue'))
              .width(220)
              .onClick(() => {

                if (this.username == '' || this.password == '') {
                  Prompt.showToast({
                    message: '用户名或密码不能为空'
                  })
                } else if (this.phone.length != 11 || !this.phone.match(/^1[3-9]\d{9}$/)) {
                  Prompt.showToast({
                    message: '手机号格式不正确，请重新输入'
                  })
                } else {
                  Prompt.showToast({
                    message: '重置密码成功'
                  })
                  this.isVisibility = true
                  setTimeout(() => {
                    router.pushUrl({
                      url: 'pages/enter/LoginPage'
                    })
                  }, 2000)
                }
              })
          }

          if (this.isVisibility) {
            LoadingProgress()
              .width(50)
              .height(50)
              .margin({ top: 0 })
          } else {
            Text()
              .width(50)
              .height(50)
              .margin({ top: 0 })
          }
        }
        .width('100%')
        .height('120%')
        .borderRadius(30)
        .backgroundColor(Color.White)
        .border({ width: 5, color: Color.White })
      }
    }
    .backgroundColor($r('app.color.background_gray'))
  }
}