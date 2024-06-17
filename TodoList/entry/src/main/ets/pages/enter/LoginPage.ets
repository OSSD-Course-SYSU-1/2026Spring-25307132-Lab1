/**
 * @Project: TodoList
 * @File: LoginPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/6/17 21:36
 * @Description:
 **/
import TitleNavBar from '../../common/component/TitleNavBar';
import { Prompt, router } from '@kit.ArkUI';

@Entry
@Component
export struct LoginPage {
  @State username: string = '123123';
  @State password: string = '123123';
  // @State url: string = CommonConstants.login_url;
  @State isVisibility: boolean = false;
  @State agree: boolean = false;

  build() {
    Column() {
      // 返回
      TitleNavBar({
        title: '登录'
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

          // 登录注册
          Column({ space: 25 }) {
            Button('登录', { type: ButtonType.Normal, stateEffect: true })
              .fontColor(Color.White)
              .borderRadius(8)
              .backgroundColor($r('app.color.primary_blue'))
              .width(220)
              .onClick(() => {
                // //如果网络没有连接
                // if (!http.createHttp()) {
                //   Prompt.showToast({
                //     message: '网络未连接，请检查网络'
                //   })
                // } else if (this.username == '' || this.password == '') {
                //   Prompt.showToast({
                //     message: '用户名或密码不能为空'
                //   })
                // } else {
                //   this.isVisibility = true
                //   // 延时跳转
                //   setTimeout(() => {
                //     this.login(this.username, this.password)
                //   }, 2000)
                // }
                if (!this.agree) {
                  Prompt.showToast({
                    message: '请勾选同意协议'
                  })
                } else {
                  Prompt.showToast({
                    message: '登录'
                  })
                  // router.pushUrl({
                  //   url: 'pages/main/ListPage'
                  // })
                }
              })

            Button('注册', { type: ButtonType.Normal, stateEffect: true })
              .fontColor($r('app.color.primary_blue'))
              .borderRadius(8)
              .backgroundColor($r('app.color.secondary_blue'))
              .width(220)
              .onClick(() => {
                Prompt.showToast({
                  message: '注册'
                })
                router.pushUrl({
                  url: 'pages/enter/RegisterPage'
                })
              })
          }

          Text('忘记密码？')
            .width('100%')
            .textAlign(TextAlign.Center)
            .fontColor($r('app.color.primary_blue'))
            .onClick(() => {
              Prompt.showToast({
                message: '忘记密码'
              })
              router.pushUrl({
                url: 'pages/enter/ForgetPwdPage'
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

          Row() {
            Checkbox()
              .margin({ left: 20, right: 10 })
              .onChange((value) => {
                if (value) {
                  Prompt.showToast({
                    message: '已同意用户协议和隐私政策'
                  })
                  this.agree = true
                }
              })

            Text('阅读并同意')
              .fontSize(15)
              .fontColor($r('app.color.text_gray'))
            Text('《用户协议》')
              .fontSize(15)
              .fontColor($r('app.color.primary_blue'))
            Text('和')
              .fontSize(15)
              .fontColor($r('app.color.text_gray'))
            Text('《隐私政策》')
              .fontSize(15)
              .fontColor($r('app.color.primary_blue'))

          }
          .width('100%')
          .margin({ top: 40 })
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