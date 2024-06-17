/**
 * @Project: TodoList
 * @File: UserPage.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/6/17 21:43
 * @Description:
 **/

@Entry
@Component
export struct UserPage {
  build() {
    Column(){
      Text('UserPage')
        .fontSize(25)
        .fontWeight(FontWeight.Bold)
        .fontStyle(FontStyle.Italic)
    }
  }
}