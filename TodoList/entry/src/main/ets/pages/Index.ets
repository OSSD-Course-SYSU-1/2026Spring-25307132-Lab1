/**
 * @Project:
 * @File: Index.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2023/12/23 17:34
 * @Description: Index页面 主要用来 调用页面和函数
 **/
import { TaskHelper } from '../helper/TaskHelper'
import { AddPage } from './AddPage'
import { ListPage } from './ListPage'
import { TaskModel } from './TaskModel'

@Entry
@Component
struct Index {
  @State displayAddPage: boolean = false
  @State @Watch('saveTaskList') taskList: Array<TaskModel> = []

  saveTaskList() {
    TaskHelper.saveTaskList(this.taskList)
  }

  aboutToAppear() {
    this.taskList = TaskHelper.readTaskList()
  }

  build() {
    if (this.displayAddPage) {
      AddPage({
        displayAddPage: $displayAddPage,
        taskList: $taskList
      })

    } else {
      ListPage({
        displayAddPage: $displayAddPage,
        taskList: $taskList
      })

    }
  }
}