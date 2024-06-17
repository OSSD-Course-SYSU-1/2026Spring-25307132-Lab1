/**
 * @Project: WithDrawal
 * @File: type.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/4/23 8:21
 * @Description:
 **/
export class NavItem{
  normalIcon:Resource
  selectIcon:Resource
  isSelect:boolean = false
  constructor(selectIcon:Resource,normalIcon:Resource) {
    this.normalIcon = normalIcon
    this.selectIcon = selectIcon
  }
}
