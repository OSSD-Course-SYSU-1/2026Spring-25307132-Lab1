/**
 * @Project: WithDrawal
 * @File: CommonConstants.ets
 * @IDE: DevEco Studio
 * @Author: 'Liu'
 * @Time: 2024/4/23 8:06
 * @Description:
 **/

const BASE_URL:string='http://59.110.29.22:9000'
export class CommonConstants {
  //login
  static readonly login_url = `${BASE_URL}/login/`;
  static readonly register_url = `${BASE_URL}/register/`;
  static readonly forgetPwd_url = `${BASE_URL}/resetPassword`
  //show
  static readonly query_url = `${BASE_URL}/show/quitByUser/`;
  static readonly selectByStatus_url =`${BASE_URL}/show/selectByStatus`
  //user
  static readonly update_url = `${BASE_URL}/user/update`
  static readonly selectById_url = `${BASE_URL}/user/selectById/`
  static readonly resetPwd_url = `${BASE_URL}/user/passwordReset`
  static readonly ByUsername_url = `${BASE_URL}/user/selectByUsername/`
  //click
  static readonly add_url = `${BASE_URL}/click/add`
  static readonly delete_url = `${BASE_URL}/click/abandon/`
  //ai
  static readonly people_url = `${BASE_URL}/PeopleCancel/Ai`
  static readonly AIChat_url = `${BASE_URL}/AiChat`
  static readonly phoneAI_url = `${BASE_URL}/Phone/Ai`
}