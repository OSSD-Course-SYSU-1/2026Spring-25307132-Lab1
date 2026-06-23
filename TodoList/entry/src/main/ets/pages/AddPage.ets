/**
 * @Project:
 * @File: AddPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2023/12/23 17:34
 * @Description: 新增任务的页面 - 支持响应式布局
 **/

import systemDateTime from '@ohos.systemDateTime'
import promptAction from '@ohos.promptAction'
import { TaskModel } from '../model/TaskModel'
import { BreakpointSystem, BreakpointType } from '../utils/BreakpointSystem'
import { ResponsiveLayout } from '../utils/ResponsiveLayout'


@Preview
@Component
export struct AddPage {
  // 是否显示添加任务页面
  @Link displayAddPage: boolean
  //任务id
  @State taskId: number = new Date().getTime()
  // 用户输入的任务内容
  @State taskContent: string = ''
  // 任务颜色
  @State taskColor: string = '#FFFFFF'
  // 任务时间
  @State taskTime: string = this.getCurrentTime24HourFormat()
  // 截止时间
  @State deadline: string = ''
  @State showDatePicker: boolean = false
  // 日期选择器状态
  @State selectedYear: number = new Date().getFullYear()
  @State selectedMonth: number = new Date().getMonth() + 1
  @State selectedDay: number = new Date().getDate()
  @State selectedHour: number = new Date().getHours()
  @State selectedMinute: number = new Date().getMinutes()
  // 任务列表
  @Link taskList: Array<TaskModel>
  //总任务数量
  @Link totalTask: number
  //已完成任务数量
  @Link finishTask: number
  @Link bgColor: string
  
  // 响应式布局相关
  private breakpointSystem: BreakpointSystem = BreakpointSystem.getInstance()
  @State currentBreakpoint: BreakpointType = BreakpointType.SM
  @State layoutPadding: number = 16
  @State titleFontSize: number = 23
  @State contentFontSize: number = 20

  aboutToAppear() {
    // 初始化断点
    this.currentBreakpoint = this.breakpointSystem.getCurrentBreakpoint()
    this.updateLayoutParams()
    
    // 监听断点变化
    this.breakpointSystem.addListener((breakpoint: BreakpointType) => {
      this.currentBreakpoint = breakpoint
      this.updateLayoutParams()
    })
  }
  
  // 更新布局参数
  updateLayoutParams() {
    this.layoutPadding = ResponsiveLayout.getPadding(this.currentBreakpoint)
    this.titleFontSize = ResponsiveLayout.getFontSize(this.currentBreakpoint, 23)
    this.contentFontSize = ResponsiveLayout.getFontSize(this.currentBreakpoint, 20)
  }

  build() {
    Column({ space: this.layoutPadding }) {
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
          .fontSize(this.titleFontSize)
          .fontWeight(FontWeight.Bold)
      }

      //用户自定义任务名
      TextArea({ text: this.taskContent, placeholder: $r('app.string.enter_task_content') })
        .backgroundColor(Color.White)
        .placeholderFont({ size: this.contentFontSize - 2 })
        .width('95%')
        .height('25%')
        .fontSize(this.contentFontSize)
        .borderRadius(9)
        .maxLength(150)
        .copyOption(CopyOptions.None)
        .borderColor(Color.Gray)
        .onChange((value) => {
          this.taskContent = value;
        })

      // 任务颜色
      Row({ space: 10 }) {
        Column({ space: 5 }) {
          Text() {
            Span($r('app.string.importance'))
          }
          .fontSize(this.contentFontSize - 1)
        }
        .width('40%')
        .alignItems(HorizontalAlign.Start)

        Column({ space: 5 }) {
          Row({ space: 10 }) {
            // 红色
            Column() {
              Radio({ value: 'Red', group: 'taskColor' })
                .radioStyle({
                  checkedBackgroundColor: $r('app.color.button_red'),
                  indicatorColor: $r('app.color.button_red'),
                })
                .onChange((isSelect) => {
                  if (isSelect) {
                    this.taskColor = '#ff8280'
                  }
                  promptAction.showToast({
                    message: $r('app.string.red'),
                  })
                })
                .checked(this.taskColor == '#ff8280' ? true : false)
            }

            // 橙色
            Column() {
              Radio({ value: 'Orange', group: 'taskColor' })
                .radioStyle({
                  checkedBackgroundColor: $r('app.color.button_orange'),
                  indicatorColor: $r('app.color.button_orange'),
                })
                .onChange((isSelect) => {
                  if (isSelect) {
                    this.taskColor = '#ffb978'
                  }
                  promptAction.showToast({
                    message: $r('app.string.orange'),
                  })
                })
                .checked(this.taskColor == '#ffb978' ? true : false)
            }

            // 黄色
            Column() {
              Radio({ value: 'Yellow', group: 'taskColor' })
                .radioStyle({
                  checkedBackgroundColor: $r('app.color.button_yellow'),
                  indicatorColor: $r('app.color.button_yellow'),
                })
                .onChange((isSelect) => {
                  if (isSelect) {
                    this.taskColor = '#f0eb6e'
                  }
                  promptAction.showToast({
                    message: $r('app.string.yellow'),
                  })
                })
                .checked(this.taskColor == '#f0eb6e' ? true : false)
            }

            // 绿色
            Column() {
              Radio({ value: 'Green', group: 'taskColor' })
                .radioStyle({
                  checkedBackgroundColor: $r('app.color.button_green'),
                  indicatorColor: $r('app.color.button_green'),
                })
                .onChange((isSelect) => {
                  if (isSelect) {
                    this.taskColor = '#85ff85'
                  }
                  promptAction.showToast({
                    message: $r('app.string.green'),
                  })
                })
                .checked(this.taskColor == '#85ff85' ? true : false)
            }
          }

          Row({ space: 10 }) {
            // 青色
            Column() {
              Radio({ value: 'Cyan', group: 'taskColor' })
                .radioStyle({
                  checkedBackgroundColor: $r('app.color.button_cyan'),
                  indicatorColor: $r('app.color.button_cyan'),
                })
                .onChange((isSelect) => {
                  if (isSelect) {
                    this.taskColor = '#89f1f5'
                  }
                  promptAction.showToast({
                    message: $r('app.string.cyan'),
                  })
                })
                .checked(this.taskColor == '#89f1f5' ? true : false)
            }

            // 蓝色
            Column() {
              Radio({ value: 'Blue', group: 'taskColor' })
                .radioStyle({
                  checkedBackgroundColor: $r('app.color.button_blue'),
                  indicatorColor: $r('app.color.button_blue'),
                })
                .onChange((isSelect) => {
                  if (isSelect) {
                    this.taskColor = '#8c9dff'
                  }
                  promptAction.showToast({
                    message: $r('app.string.blue'),
                  })
                })
                .checked(this.taskColor == '#8c9dff' ? true : false)
            }

            //紫色
            Column() {
              Radio({ value: 'Purple', group: 'taskColor' })
                .radioStyle({
                  checkedBackgroundColor: $r('app.color.button_purple'),
                  indicatorColor: $r('app.color.button_purple'),
                })
                .onChange((isSelect) => {
                  if (isSelect) {
                    this.taskColor = '#c39cff'
                  }
                  promptAction.showToast({
                    message: $r('app.string.purple'),
                  })
                })
                .checked(this.taskColor == '#c39cff' ? true : false)
            }

            // 白色
            Column() {
              Radio({ value: 'White', group: 'taskColor' })
                .radioStyle({
                  checkedBackgroundColor: Color.White,
                  indicatorColor: Color.White
                })
                .onChange((isSelect) => {
                  if (isSelect) {
                    this.taskColor = '#FFFFFF'
                  }
                  promptAction.showToast({
                    message: $r('app.string.white'),
                  })
                })
                .checked(this.taskColor == '#FFFFFF' ? true : false)
            }
          }
        }
      }
      .backgroundColor('#5Fffffff')
      .borderRadius(15)
      .padding(15)
      .border({ width: 5, color: '#5Fffffff' })

      // 截止时间选择器（简化版）
      Row({ space: 8 }) {
        Text('截止时间')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
        
        Button(this.deadline || '选择')
          .height(32)
          .fontSize(14)
          .backgroundColor('#5Fffffff')
          .fontColor(this.deadline ? Color.Black : '#999999')
          .onClick(() => {
            this.showDatePicker = !this.showDatePicker
          })
        
        if (this.deadline) {
          Button('×')
            .width(32)
            .height(32)
            .fontSize(18)
            .backgroundColor('#ff5252')
            .fontColor(Color.White)
            .onClick(() => {
              this.deadline = ''
            })
        }
      }
      .width('95%')
      .justifyContent(FlexAlign.Start)
      
      // 紧凑的日期时间选择器
      if (this.showDatePicker) {
        Column({ space: 8 }) {
          Row({ space: 8 }) {
            DatePicker({
              selected: new Date(this.selectedYear, this.selectedMonth - 1, this.selectedDay)
            })
              .onChange((value: DatePickerResult) => {
                if (value.year !== undefined) this.selectedYear = value.year
                if (value.month !== undefined) this.selectedMonth = value.month + 1
                if (value.day !== undefined) this.selectedDay = value.day
              })
            
            TimePicker({
              selected: new Date(0, 0, 0, this.selectedHour, this.selectedMinute)
            })
              .onChange((value: TimePickerResult) => {
                if (value.hour !== undefined) this.selectedHour = value.hour
                if (value.minute !== undefined) this.selectedMinute = value.minute
              })
          }
          
          Row({ space: 8 }) {
            Button('取消')
              .width('45%')
              .height(32)
              .fontSize(14)
              .backgroundColor('#e0e0e0')
              .fontColor(Color.Black)
              .onClick(() => {
                this.showDatePicker = false
              })
            
            Button('确定')
              .width('45%')
              .height(32)
              .fontSize(14)
              .onClick(() => {
                this.deadline = `${this.selectedYear}/${String(this.selectedMonth).padStart(2, '0')}/${String(this.selectedDay).padStart(2, '0')} ${String(this.selectedHour).padStart(2, '0')}:${String(this.selectedMinute).padStart(2, '0')}`
                this.showDatePicker = false
              })
          }
        }
        .width('95%')
        .padding(8)
        .backgroundColor('#F5F5F5')
        .borderRadius(8)
      }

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
        systemDateTime.getCurrentTime(true).then(() => {
          // 创建一个新的任务模型
          let task = new TaskModel(
            // 任务ID为当前时间
            this.taskId,
            // 任务内容为输入框内容
            this.taskContent,
            // 任务颜色
            this.taskColor,
            // 任务状态初始化为未完成
            false,
            // 任务创建时间为当前时间
            this.taskTime,
            this.bgColor,
            // 截止时间
            this.deadline
          )
          // 将新任务添加到任务列表中
          this.taskList.push(task)
          // 更新任务总数量
          this.totalTask = this.taskList.length
          // 隐藏添加任务页面
          this.displayAddPage = false
          console.info(`id : ${task.taskId}`)
          console.info(`content : ${task.taskContent}`)
          console.info(`color : ${task.taskColor}`)
          console.info(`isCompleted : ${task.isCompleted}`)
          console.info(`taskTime : ${task.taskTime}`)
        })

        console.info(`taskList is ${this.taskList}`)
        //输出任务的信息
      })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.bgColor)
    .padding({ top: 30, left: 20, right: 20, bottom: 20 })
  }

  getCurrentTime24HourFormat(): string {
    const now = new Date();
    const year = now.getFullYear();
    const month = String(now.getMonth() + 1).padStart(2, '0');
    const day = String(now.getDate()).padStart(2, '0');
    const hours = String(now.getHours()).padStart(2, '0');
    const minutes = String(now.getMinutes()).padStart(2, '0');
    const seconds = String(now.getSeconds()).padStart(2, '0');
    return `${year}/${month}/${day}  ${hours}:${minutes}:${seconds}`;
  }
}