/**
 * @Project:
 * @File: ListPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2023/12/23 17:36
 * @Description: 任务列表页面
 **/

import { TaskHelper } from '../helper/TaskHelper'
import { TaskModel } from './TaskModel'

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

@Preview
@Component
export struct ListPage {
  //显示添加页面的布尔值
  @Link displayAddPage: boolean
  //任务列表
  @Link taskList: Array<TaskModel>
  //任务类型 默认为全部
  @State taskType: string = 'all'
  //总任务数量
  @Link totalTask: number
  //己完成任务数量
  @Link finishTask: number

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

  //删除弹窗提示函数
  deleteTask(taskId: number) {
    // 弹出提示框
    AlertDialog.show({
      title: $r('app.string.delete'),
      message: $r('app.string.sure_delete'),
      autoCancel: true,
      alignment: DialogAlignment.Bottom,
      // 偏移量
      offset: { dx: 0, dy: -20 },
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

  //构建函数
  build() {
    Column({ space: 10 }) {
      //标题
      Text($r('app.string.my_task'))
        .fontSize(23)
        .fontWeight(FontWeight.Bold)

      //三个按钮可选项
      Row() {
        Column() {
          Text($r('app.string.all'))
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
          Radio({ value: 'todo', group: 'taskType' })
            .onChange((isSelect) => {
              if (isSelect) {
                this.taskType = 'todo'
              }
            })
            .checked(this.taskType == 'todo' ? true : false)
        }

        //

        Column() {
          Text($r('app.string.finish'))
          Radio({ value: 'finish', group: 'taskType' })
            .onChange((isSelect) => {
              if (isSelect) {
                this.taskType = 'finish'
              }
            })
            .checked(this.taskType == 'finish' ? true : false)
        }
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceAround)

      // 任务进度卡片
      Row() {
        Text($r('app.string.task_progress'))
          .fontSize(24)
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
              .fontSize(18)
              .fontColor($r('app.color.button_background'))
            Text('/ ' + this.totalTask.toString())
              .fontSize(18)
          }
        }

      }
      .card()
      .backgroundColor(Color.White)
      .margin({ top: 10 })
      .justifyContent(FlexAlign.SpaceEvenly)

      // 分割线
      Text()
        .width('90%')
        .height(1.5)
        .backgroundColor($r('app.color.Line_Between'))

      Stack() {
        //显示任务
        Column({ space: 10 }) {
          List({ space: 10 }) {
            ForEach(
              this.getTaskList(),
              (item: TaskModel, index) => {
                ListItem() {
                  Row() {
                    //完成待办后的样式
                    Text(item.taskContent)// 设置左边距
                      .fontSize(20)// 设置字体大小
                      .margin({ left: 10 })// 根据任务是否完成，设置文本的样式
                      .decoration({
                        type: item.isCompleted ? TextDecorationType.LineThrough : TextDecorationType.None
                      })// 设置宽度
                      .width('70%')// 设置行数
                      .maxLines(1)// 设置文本溢出时的样式
                      .textOverflow({ overflow: TextOverflow.Ellipsis })

                    // 添加一个空行
                    Blank()

                    // 创建复选框
                    Checkbox()// 设置复选框的值
                      .select(item.isCompleted)// 当复选框的值发生变化时，执行回调函数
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
                          value
                        )
                        // 将新的任务模型替换任务列表中对应任务id的任务
                        this.taskList[taskIndex] = newTask

                        // 更新任务状态
                        item.isCompleted = value
                        // 更新任务数量
                        this.handleTaskChange()
                      })
                  }
                  .card()
                  .backgroundColor(item.taskColor)
                  .justifyContent(FlexAlign.SpaceBetween)
                }
                .swipeAction({ end: this.deleteButton(item.taskId) })
              }
            )
          }
          .width('100%')
          .height('70%')
          .alignListItem(ListItemAlign.Center)
          .scrollBarColor(Color.Transparent)
        }
        .margin({ top: 5, bottom: 5 })

        //新增任务按钮
        Column() {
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
          .onClick(() => {
            // 显示添加页面
            this.displayAddPage = true
            this.handleTaskChange()
          })
        }
        .width('100%')
        .margin({ top: 130 })
        .alignItems(HorizontalAlign.End)

      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.background'))
    .padding({ top: 20, left: 20, right: 20, bottom: 20 })
  }
}