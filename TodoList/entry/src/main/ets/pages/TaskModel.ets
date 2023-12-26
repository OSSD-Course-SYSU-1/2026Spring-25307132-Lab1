/**
 * @Project:
 * @File: TaskModel.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2023/12/23 17:36
 * @Description:  任务类
 **/
export class TaskModel {
  taskId: number = 0
  taskContent: string = ''
  isCompleted: boolean = false

  constructor({ taskId:taskId, taskContent:taskContent, isCompleted:isCompleted}) {
    this.taskId = taskId
    this.taskContent = taskContent
    this.isCompleted = isCompleted
  }

  //初始化值
  static initValue() {
    return new TaskModel({
      taskId: 0,
      taskContent: '右滑可以删除任务哦~',
      isCompleted: false
    })
  }
}