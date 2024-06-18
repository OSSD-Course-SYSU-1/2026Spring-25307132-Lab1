/**
 * @Project: TodoList
 * @File: RegisterPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/6/17 21:37
 * @Description:
 **/
import TitleNavBar from '../../common/component/TitleNavBar'
import { Prompt, router } from '@kit.ArkUI';

@Entry
@Component
export struct RegisterPage {
  @State username: string = '';
  @State password: string = '';
  @State phone: string = '';
  @State isVisibility: boolean = false;

  // @State url: string = CommonConstants.register_url;

  build() {
    Column() {
      //标题栏
      TitleNavBar({
        title: '注册'
      })

      //logo
      Row() {
        Image($r('app.media.logo'))
          .width(100)
          .height(100)
      }
      .height('25%')

      //输入框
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

          // 密码
          Column({ space: 10 }) {
            Text('密码')
              .fontSize(10)
              .width('100%')
              .fontColor($r('app.color.text_gray'))
              .margin({ left: 50 })
              .textAlign(TextAlign.Start)
            Row() {
              Image($r('app.media.ic_public_lock'))
                .width('10%')
                .fillColor(Color.Black)

              TextInput({ placeholder: '请输入密码', text: this.password })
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

          // 确认密码
          Column({ space: 10 }) {
            Text('确认密码')
              .fontSize(10)
              .width('100%')
              .fontColor($r('app.color.text_gray'))
              .margin({ left: 50 })
              .textAlign(TextAlign.Start)
            Row() {
              Image($r('app.media.ic_public_lock'))
                .width('10%')
                .fillColor(Color.Black)

              TextInput({ placeholder: '请再次确认密码' })
                .placeholderColor($r('app.color.text_gray'))
                .type(InputType.Password)
                .width('80%')
                .showPasswordIcon(true)
                .onChange((value) => {
                  if (this.password != value) {
                    Prompt.showToast({
                      message: '两次密码不一致，请重新输入'
                    })
                  }
                })
            }
          }
          .width('100%')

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
                .type(InputType.Password)
                .width('80%')
                .showPasswordIcon(true)
                .onChange((value) => {
                  if (value.length != 11 || !value.match(/^1[3-9]\d{9}$/)) {
                    Prompt.showToast({
                      message: '手机号格式不正确，请重新输入'
                    })
                  } else {
                    this.phone = value
                  }
                })
            }
          }
          .width('100%')

          // 登录注册
          Column({ space: 25 }) {
            Button('注册', { type: ButtonType.Normal, stateEffect: true })
              .fontColor(Color.White)
              .borderRadius(8)
              .backgroundColor($r('app.color.primary_blue'))
              .width(220)
              .onClick(() => {
                if (this.username == '' || this.password == '' || this.phone == '') {
                  Prompt.showToast({
                    message: '用户名或密码不能为空'
                  })
                } else {
                  Prompt.showToast({
                    message: '注册成功，请登录'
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

          Text('已有账号？登录')
            .width('100%')
            .textAlign(TextAlign.Center)
            .fontColor($r('app.color.primary_blue'))
            .onClick(() => {
              Prompt.showToast({
                message: '登录'
              })
              router.pushUrl({
                url: 'pages/enter/LoginPage'
              })
            })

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