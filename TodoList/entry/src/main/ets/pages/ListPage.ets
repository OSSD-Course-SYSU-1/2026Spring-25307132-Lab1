/**
 * @Project:
 * @File: ListPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2023/12/23 17:36
 * @Description: 任务列表页面 - 支持响应式布局和大小屏适配
 **/

import { TaskHelper } from '../helper/TaskHelper'
import { TaskModel } from '../model/TaskModel'
import { promptAction } from '@kit.ArkUI'
import { BreakpointSystem, BreakpointType } from '../utils/BreakpointSystem'
import { ResponsiveLayout } from '../utils/ResponsiveLayout'


@Preview
@Component
export struct ListPage {
  //显示添加页面的布尔值
  @Link displayAddPage: boolean
  @Link displayThemesPage: boolean
  //任务列表
  @Link taskList: Array<TaskModel>
  //任务类型 默认为全部
  @State taskType: string = 'all'
  //总任务数量
  @Link totalTask: number
  //己完成任务数量
  @Link finishTask: number
  @State textContent: string = ''
  @State inputValue: string = ''
  @State textTime: string = ''
  @Link bgColor: string
  
  // 响应式布局相关
  private breakpointSystem: BreakpointSystem = BreakpointSystem.getInstance()
  @State currentBreakpoint: BreakpointType = BreakpointType.SM
  @State columns: number = 1
  @State gap: number = 12
  @State layoutPadding: number = 16
  @State titleFontSize: number = 23
  @State contentFontSize: number = 20

  aboutToAppear(): void {
    TaskHelper.readTaskList()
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
    this.columns = ResponsiveLayout.getListColumns(this.currentBreakpoint)
    this.gap = ResponsiveLayout.getGap(this.currentBreakpoint)
    this.layoutPadding = ResponsiveLayout.getPadding(this.currentBreakpoint)
    this.titleFontSize = ResponsiveLayout.getFontSize(this.currentBreakpoint, 23)
    this.contentFontSize = ResponsiveLayout.getFontSize(this.currentBreakpoint, 20)
  }

  aboutToDisappear() {
    this.dialogController = null
  }

  exitApp() {
    console.info('单击空白区域中的回调')
  }

  //构建函数
  build() {
    Column({ space: this.gap }) {
      Stack() {
        // 标题
        Text($r('app.string.my_task'))
          .fontSize(this.titleFontSize)
          .fontWeight(FontWeight.Bold)
        // 主题按钮
        Column() {
          Image($r('app.media.ic_public_themes'))
            .width(30)
            .fillColor(Color.Black)
            .onClick(() => {
              this.displayThemesPage = true
            })
        }
        .width('100%')
        .alignItems(HorizontalAlign.End)

      }
      .margin({ bottom: 10 })

      //三个按钮可选项
      Row() {
        Column() {
          Text($r('app.string.all'))
            .fontSize(this.contentFontSize)
          // 单选框，组为taskType
          Radio({ value: 'all', group: 'taskType' })
            .onChange((isSelect) => {
              if (isSelect) {
                // 任务类型设置为all
                this.taskType = 'all'
              }
            })// 设置是否被选中
            .checked(this.taskType == 'all' ? true : false)
        }

        Column() {
          Text($r('app.string.todo'))
            .fontSize(this.contentFontSize)
          Radio({ value: 'todo', group: 'taskType' })
            .onChange((isSelect) => {
              if (isSelect) {
                this.taskType = 'todo'
              }
            })
            .checked(this.taskType == 'todo' ? true : false)
        }

        Column() {
          Text($r('app.string.finish'))
            .fontSize(this.contentFontSize)
          Radio({ value: 'finish', group: 'taskType' })
            .onChange((isSelect) => {
              if (isSelect) {
                this.taskType = 'finish'
              }
            })
            .checked(this.taskType == 'finish' ? true : false)
        }
      }
      .width('95%')
      .justifyContent(FlexAlign.SpaceAround)
      .backgroundColor('#5Fffffff')
      .borderRadius(15)
      .padding(this.layoutPadding)
      .border({ width: 5, color: '#5Fffffff' })

      // 任务进度卡片
      Row() {
        Text($r('app.string.task_progress'))
          .fontSize(this.titleFontSize + 5)
          .fontWeight(FontWeight.Bold)

        Stack() {
          Progress({
            value: this.finishTask,
            total: this.totalTask,
            type: ProgressType.Ring
          })
            .width(70)

          Row() {
            Text(this.finishTask.toString())
              .fontSize(this.contentFontSize)
              .fontColor($r('app.color.button_background'))
            Text('/ ' + this.totalTask.toString())
              .fontSize(this.contentFontSize)
          }
        }

      }
      .card()
      .backgroundColor(Color.White)
      .margin({ top: 10 })
      .justifyContent(FlexAlign.SpaceEvenly)

      Stack({ alignContent: Alignment.BottomEnd }) {
        //显示任务
        Column({ space: this.gap }) {
          // 如果任务列表为空，则显示提示信息
          if (this.taskList.length == 0) {
            Text($r('app.string.no_task'))
              .height('100%')
              .fontSize(this.titleFontSize + 5)
              .fontColor(Color.Black)
              .fontWeight(FontWeight.Bold)
          } else {
            // 根据屏幕大小使用不同的布局
            if (this.columns === 1) {
              // 小屏：单列列表布局
              List({ space: this.gap }) {
                ForEach(
                  this.getTaskList(),
                  (item: TaskModel, index) => {
                    ListItem() {
                      Row() {
                        //完成待办后的样式
                        Column({ space: 5 }) {
                          Text(item.taskContent)// 设置左边距
                            .fontSize(this.contentFontSize)// 设置字体大小
                            .margin({ left: 10 })// 根据任务是否完成，设置文本的样式
                            .decoration({
                              type: item.isCompleted ? TextDecorationType.LineThrough : TextDecorationType.None
                            })// 设置行数
                            .maxLines(1)// 设置文本溢出时的样式
                            .textOverflow({ overflow: TextOverflow.MARQUEE })
                          
                          // 截止时间显示
                          if (item.deadline) {
                            Row({ space: 5 }) {
                              Text('截止: ')
                                .fontSize(14)
                                .fontColor(this.isOverdue(item.deadline) && !item.isCompleted ? Color.Red : '#666666')
                              
                              Text(item.deadline)
                                .fontSize(14)
                                .fontColor(this.isOverdue(item.deadline) && !item.isCompleted ? Color.Red : '#666666')
                              
                              if (!item.isCompleted) {
                                Text(`(${this.getDeadlineInfo(item.deadline)})`)
                                  .fontSize(14)
                                  .fontColor(this.isOverdue(item.deadline) ? Color.Red : '#999999')
                                  .fontWeight(this.isOverdue(item.deadline) ? FontWeight.Bold : FontWeight.Normal)
                              }
                            }
                            .margin({ left: 10 })
                          }
                        }
                        .layoutWeight(1)
                        .alignItems(HorizontalAlign.Start)
                        
                        // 添加一个空行
                        Blank()
                        // 创建复选框
                        Checkbox()// 设置复选框的值
                          .select(item.isCompleted)// 当复选框的值发生变化时，执行回调函数
                          .selectedColor(0x4CAF50) // 完成时显示绿色
                          .unselectedColor(0x9E9E9E) // 未完成时显示灰色
                          .onChange((value) => {
                            // 获取任务id在任务列表中的索引
                            let taskIndex = TaskHelper.getIndexByTaskId(this.taskList, item.taskId)
                            // 获取任务列表中对应任务id的任务
                            let oldTask = this.taskList[taskIndex]
                            // 创建新的任务模型
                            let newTask = new TaskModel(
                              item.taskId,
                              oldTask.taskContent,
                              oldTask.taskColor,
                              value,
                              oldTask.taskTime,
                              oldTask.bgColor,
                              oldTask.deadline
                            )
                            // 将新的任务模型替换任务列表中对应任务id的任务
                            this.taskList[taskIndex] = newTask

                            // 更新任务状态
                            item.isCompleted = value
                            // 更新任务数量
                            this.handleTaskChange()
                            
                            // 显示完成/取消完成的提示
                            if (value) {
                              promptAction.showToast({
                                message: '任务已完成！',
                                duration: 1500
                              })
                            } else {
                              promptAction.showToast({
                                message: '任务已标记为未完成',
                                duration: 1500
                              })
                            }
                          })
                      }
                      .card()
                      .backgroundColor(item.taskColor)
                      .justifyContent(FlexAlign.SpaceBetween)
                      .onClick(() => {
                        this.textContent = item.taskContent
                        this.textTime = item.taskTime
                        //展示详情弹窗
                        if (this.dialogController != null) {
                          this.dialogController.open()
                        }
                      })
                    }
                    .swipeAction({ end: this.deleteButton(item.taskId) })
                  }
                )
              }
              .width('100%')
              .height('100%')
              .alignListItem(ListItemAlign.Center)
              .scrollBarColor(Color.Transparent)
            } else {
              // 大屏：多列网格布局
              Grid() {
                ForEach(
                  this.getTaskList(),
                  (item: TaskModel, index) => {
                    GridItem() {
                      Row() {
                        //完成待办后的样式
                        Column({ space: 5 }) {
                          Text(item.taskContent)// 设置左边距
                            .fontSize(this.contentFontSize)// 设置字体大小
                            .margin({ left: 10 })// 根据任务是否完成，设置文本的样式
                            .decoration({
                              type: item.isCompleted ? TextDecorationType.LineThrough : TextDecorationType.None
                            })// 设置行数
                            .maxLines(1)// 设置文本溢出时的样式
                            .textOverflow({ overflow: TextOverflow.MARQUEE })
                          
                          // 截止时间显示
                          if (item.deadline) {
                            Row({ space: 5 }) {
                              Text('截止: ')
                                .fontSize(14)
                                .fontColor(this.isOverdue(item.deadline) && !item.isCompleted ? Color.Red : '#666666')
                              
                              Text(item.deadline)
                                .fontSize(14)
                                .fontColor(this.isOverdue(item.deadline) && !item.isCompleted ? Color.Red : '#666666')
                              
                              if (!item.isCompleted) {
                                Text(`(${this.getDeadlineInfo(item.deadline)})`)
                                  .fontSize(14)
                                  .fontColor(this.isOverdue(item.deadline) ? Color.Red : '#999999')
                                  .fontWeight(this.isOverdue(item.deadline) ? FontWeight.Bold : FontWeight.Normal)
                              }
                            }
                            .margin({ left: 10 })
                          }
                        }
                        .layoutWeight(1)
                        .alignItems(HorizontalAlign.Start)
                        
                        // 添加一个空行
                        Blank()
                        // 创建复选框
                        Checkbox()// 设置复选框的值
                          .select(item.isCompleted)// 当复选框的值发生变化时，执行回调函数
                          .selectedColor(0x4CAF50) // 完成时显示绿色
                          .unselectedColor(0x9E9E9E) // 未完成时显示灰色
                          .onChange((value) => {
                            // 获取任务id在任务列表中的索引
                            let taskIndex = TaskHelper.getIndexByTaskId(this.taskList, item.taskId)
                            // 获取任务列表中对应任务id的任务
                            let oldTask = this.taskList[taskIndex]
                            // 创建新的任务模型
                            let newTask = new TaskModel(
                              item.taskId,
                              oldTask.taskContent,
                              oldTask.taskColor,
                              value,
                              oldTask.taskTime,
                              oldTask.bgColor,
                              oldTask.deadline
                            )
                            // 将新的任务模型替换任务列表中对应任务id的任务
                            this.taskList[taskIndex] = newTask

                            // 更新任务状态
                            item.isCompleted = value
                            // 更新任务数量
                            this.handleTaskChange()
                            
                            // 显示完成/取消完成的提示
                            if (value) {
                              promptAction.showToast({
                                message: '任务已完成！',
                                duration: 1500
                              })
                            } else {
                              promptAction.showToast({
                                message: '任务已标记为未完成',
                                duration: 1500
                              })
                            }
                          })
                      }
                      .card()
                      .backgroundColor(item.taskColor)
                      .justifyContent(FlexAlign.SpaceBetween)
                      .onClick(() => {
                        this.textContent = item.taskContent
                        this.textTime = item.taskTime
                        //展示详情弹窗
                        if (this.dialogController != null) {
                          this.dialogController.open()
                        }
                      })
                    }
                  }
                )
              }
              .columnsTemplate('1fr '.repeat(this.columns).trim())
              .rowsGap(this.gap)
              .columnsGap(this.gap)
              .width('100%')
              .height('100%')
              .scrollBarColor(Color.Transparent)
            }
          }

        }
        .width('100%')
        .height('100%')

        //新增任务按钮
        Button({
          // 设置按钮类型
          type: ButtonType.Circle,
          // 设置按钮状态
          stateEffect: true
        }) {
          Text('+')
            .fontSize(50)
            .fontColor(Color.White)
        }
        .width(60)
        .height(60)
        .borderColor($r('app.color.button_background'))
        .position({ x: '100%', y: '100%' })
        .translate({ x: -80, y: -80 })
        .onClick(() => {
          // 显示添加页面
          this.displayAddPage = true
          this.handleTaskChange()
        })
      }
      .width('100%')
      .layoutWeight(1)  // 使用layoutWeight占据剩余空间
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.bgColor)
    .padding({ top: this.layoutPadding, left: this.layoutPadding, right: this.layoutPadding, bottom: this.layoutPadding })
  }

  // 处理任务更改
  handleTaskChange() {
    //2.更新任务总数量
    this.totalTask = this.taskList.length
    //2.更新已完成任务数量
    this.finishTask = this.taskList.filter(item => item.isCompleted).length

  }

  //获取任务列表
  getTaskList(): Array<TaskModel> {
    if (this.taskType == 'todo') {
      return this.taskList.filter((item) => {
        // 如果任务未完成，则返回true
        if (!item.isCompleted) {
          return true
        }
        return false
      })
      // 如果任务类型为finish，则返回已完成的任务列表
    } else if (this.taskType == 'finish') {
      return this.taskList.filter((item) => {
        // 如果任务已完成，则返回true
        if (item.isCompleted) {
          return true
        }
        return false;
      })
    }
    // 如果任务类型为all，则返回任务列表
    return this.taskList
    // 如果任务类型为todo，则返回未完成的任务列表
  }

  // 判断任务是否过期
  isOverdue(deadline: string): boolean {
    if (!deadline) {
      return false
    }
    try {
      const deadlineDate = new Date(deadline.replace(/\//g, '-'))
      const now = new Date()
      return deadlineDate < now
    } catch (e) {
      return false
    }
  }

  // 获取剩余时间描述
  getDeadlineInfo(deadline: string): string {
    if (!deadline) {
      return ''
    }
    try {
      const deadlineDate = new Date(deadline.replace(/\//g, '-'))
      const now = new Date()
      const diff = deadlineDate.getTime() - now.getTime()
      const days = Math.floor(diff / (1000 * 60 * 60 * 24))
      const hours = Math.floor(diff / (1000 * 60 * 60))
      
      if (diff < 0) {
        return '已过期'
      } else if (days > 0) {
        return `${days}天后`
      } else if (hours > 0) {
        return `${hours}小时后`
      } else {
        return '即将到期'
      }
    } catch (e) {
      return ''
    }
  }

  //删除弹窗提示函数
  deleteTask(taskId: number) {
    // 弹出提示框
    AlertDialog.show({
      title: $r('app.string.delete'),
      message: $r('app.string.sure_delete'),
      autoCancel: true,
      alignment: DialogAlignment.Bottom,
      // 偏移量
      offset: { dx: 0, dy: -30 },
      // 主要按钮
      primaryButton: {
        value: $r('app.string.no'),
        action: () => {
        }
      },
      // 次要按钮
      secondaryButton: {
        value: $r('app.string.yes'),
        action: () => {
          // 根据任务id获取任务索引
          let taskIndex = TaskHelper.getIndexByTaskId(this.taskList, taskId)
          // 从任务列表中删除任务
          this.taskList.splice(taskIndex, 1)
          this.handleTaskChange()
          // 显示删除成功提示
          promptAction.showToast({
            message: '任务已删除',
            duration: 1500
          })
        }
      }
    })

  }

  @Builder
  deleteButton(taskId: number) {
    //删除按钮
    Button() {
      Image($r('app.media.ic_public_delete_filled'))
        .fillColor(Color.White)
        .width(20)
    }
    .width(40)
    .height(40)
    .type(ButtonType.Circle)
    .backgroundColor(Color.Red)
    .margin(5)
    .onClick(() => {
      this.deleteTask(taskId)
    })
  }

  dialogController: CustomDialogController | null = new CustomDialogController({
    builder: CustomDialogShow({
      textContent: $textContent,
      inputValue: $inputValue,
      textTime: $textTime
    }),
    cancel: this.exitApp,
    autoCancel: true,
    alignment: DialogAlignment.Center,
    offset: { dx: 0, dy: -20 },
    gridCount: 4,
    customStyle: false,
    cornerRadius: 10,
  })
}

//统一的卡片样式
@Styles
function card() {
  .width('95%')
  .padding(20)
  .borderRadius(15)
  .shadow({ radius: 6, color: '#1F000000', offsetX: 2, offsetY: 4 })
}

// 任务完成样式
@Extend(Text)
function finishedTask() {
  .decoration({ type: TextDecorationType.LineThrough })
  .fontColor('#B1B2B1')
}

@CustomDialog
struct CustomDialogShow {
  @Link textContent: string
  @Link inputValue: string
  @Link textTime: string
  controller?: CustomDialogController
  dialogController: CustomDialogController | null = new CustomDialogController({
    builder: CustomDialogModify({
      textContent: $textContent,
      inputValue: $inputValue,
      textTime: $textTime
    }),
    alignment: DialogAlignment.Center,
    offset: { dx: 0, dy: -25 }
  })

  build() {
    Column() {
      Text($r('app.string.task_content'))
        .fontSize(15)
        .margin({ top: 10, bottom: 10 })
      Text(this.textContent)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 10, bottom: 10 })
      Text($r('app.string.create_time'))
        .fontSize(15)
        .margin({ top: 10, bottom: 10 })
      Text(this.textTime)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 10, bottom: 10 })

      Button($r('app.string.click_modify'))
        .onClick(() => {
          if (this.dialogController != null) {
            this.dialogController.open()
          }
        })
        .margin(20)
    }.borderRadius(10)
    .card()
  }
}

@CustomDialog
struct CustomDialogModify {
  controllerTwo?: CustomDialogController
  @Link textContent: string
  @Link inputValue: string
  @Link textTime: string

  build() {
    Column() {
      Text($r('app.string.change_text')).fontSize(20).margin({ top: 10, bottom: 10 })
      TextInput({ placeholder: '', text: this.textContent }).height(60).width('90%')
        .onChange((value: string) => {
          this.textContent = value
        })
      Text($r('app.string.sure_change_text')).fontSize(16).margin({ bottom: 10 })
      Flex({ justifyContent: FlexAlign.SpaceAround }) {
        Button($r('app.string.cancel'))
          .onClick(() => {
            if (this.controllerTwo != undefined) {
              this.controllerTwo.close()
              console.info('cancel')
              promptAction.showToast({
                message: $r('app.string.cancel_changes')
              })
            }
          }).backgroundColor(0xffffff).fontColor(Color.Black)
        Button($r('app.string.confirm'))
          .onClick(() => {
            if (this.controllerTwo != undefined) {
              this.inputValue = this.textContent
              this.controllerTwo.close()
              TaskHelper.readTaskList()
              promptAction.showToast({
                message: $r('app.string.change_succeeded')
              })
            }
          }).backgroundColor(0xffffff).fontColor(Color.Red)
      }.margin({ bottom: 10 })
    }.borderRadius(10)
  }
}

