/**
 * @Project:
 * @File: AddPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2023/12/23 17:34
 * @Description: 新增任务的页面
 **/

import systemDateTime from '@ohos.systemDateTime'
import promptAction from '@ohos.promptAction'
import { TaskModel } from './TaskModel'

@Preview
@Component
export struct AddPage {
  // 是否显示添加任务页面
  @Link displayAddPage: boolean
  // 用户输入的任务内容
  @State taskContent: string = ''
  // 任务列表
  @Link taskList: [TaskModel]
  //总任务数量
  @Link totalTask: number
  //已完成任务数量
  @Link finishTask: number

  build() {
    Column({ space: 20 }) {
      Stack() {
        // 返回按钮
        Column() {
          Image($r('app.media.ic_public_back'))
            .width(30)
            .fillColor(Color.Black)
            .onClick(() => {
              this.displayAddPage = false;
            })
        }
        .width('100%')
        .alignItems(HorizontalAlign.Start)

        // 标题
        Text($r('app.string.Add_task'))
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
      }

      //用户自定义任务名
      TextArea({ text: this.taskContent, placeholder: $r('app.string.enter_task_content') })
        .backgroundColor(Color.White)
        .width(315)
        .height(201)
        .borderRadius(9)
        .borderColor(Color.Gray)
        .onChange((value) => {
          this.taskContent = value;
        })
      //提交按钮
      Button({
        stateEffect: true,
        type: ButtonType.Normal
      }) {
        Text($r('app.string.submit'))
          .fontColor(Color.White)
      }
      .width(315)
      .height(50)
      .borderRadius(5)
      .borderColor($r('app.color.button_background'))
      // 当输入框内容发生变化时触发该函数
      .onClick(() => {
        // 判断输入框内容是否为空
        if (this.taskContent.length === 0) {
          try {
            // 显示提示信息
            promptAction.showToast({
              message: $r('app.string.not_empty'),
              duration: 2000,
            })
          } catch (error) {
            console.error(`showToast args error code is ${error.code}, message is ${error.message}`);
          }
          return
        }
        // 获取当前时间
        systemDateTime.getCurrentTime(true).then((currentTime) => {
          // 创建一个新的任务模型
          let task = new TaskModel({
            // 任务ID为当前时间
            taskId: currentTime,
            // 任务内容为输入框内容
            taskContent: this.taskContent,
            // 任务状态初始化为未完成
            isCompleted: false
          })
          // 将新任务添加到任务列表中
          this.taskList.push(task)
          // 更新任务总数量
          this.totalTask = this.taskList.length
          // 隐藏添加任务页面
          this.displayAddPage = false
        })
      })
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.background'))
    .padding({ top: 30, left: 20, right: 20, bottom: 20 })
  }
}