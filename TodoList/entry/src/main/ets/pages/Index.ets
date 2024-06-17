/**
 * @Project: TodoList
 * @File: Index.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/6/17 21:38
 * @Description:
 **/
import {EnterPage} from './enter/EnterPage'

@Entry
@Component
struct Index{
  build() {
    Column(){
      EnterPage()
    }
  }
}