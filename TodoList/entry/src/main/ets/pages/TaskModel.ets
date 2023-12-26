/**
 * @Project:
 * @File: TaskModel.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2023/12/23 17:36
 * @Description:  任务类
 **/
export class TaskModel {
  // 任务id
  taskId: number = 0
  // 任务内容
  taskContent: string = ''
  // 任务是否完成
  isCompleted: boolean = false

  constructor({ taskId:taskId, taskContent:taskContent, isCompleted:isCompleted}) {
    this.taskId = taskId
    this.taskContent = taskContent
    this.isCompleted = isCompleted
  }
}