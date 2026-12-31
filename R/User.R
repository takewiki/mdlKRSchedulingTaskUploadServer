
#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' UserUploadServer()
UserUploadServer <- function(input,output,session,dms_token) {


  #获取参数
  text_file_User_upload = tsui::var_file("text_file_User_upload")



  shiny::observeEvent(input$btn_User_upload,{

    filename =text_file_User_upload()



    if(filename==''  || is.null(filename)){

      tsui::pop_notice("请先上传文件")


    }else{

      data <- readxl::read_excel(filename,col_types = c("text", "text", "text",
                                                        "text", "text", "text", "text"))

      data = as.data.frame(data)
      data = tsdo::na_standard(data)

      tsda::db_writeTable2(token = dms_token,table_name = 'rds_src_t_User_input',r_object = data,append = TRUE)


      mdlKRSchedulingTaskUploadPkg::User_upload(dms_token = dms_token)
      tsui::pop_notice("上传成功")
    }

  })

}

#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' UserViewServer()
UserViewServer <- function(input,output,session,dms_token) {


  #获取参数
  text_file_User_FBillNo = tsui::var_text("text_file_User_FBillNo")



  shiny::observeEvent(input$btn_User_view,{

    FBillNo =text_file_User_FBillNo()

    data = mdlKRSchedulingTaskUploadPkg::User_view(dms_token = dms_token,FBillNo=FBillNo)

    tsui::run_dataTable2(id = 'User_resultView',data = data)


    tsui::run_download_xlsx(id = 'dl_User_download',data =data ,filename = '人员.xlsx')


  })

}


#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' UserServer()
UserServer <- function(input,output,session,dms_token) {

  UserUploadServer(input = input,output = output,session = session,dms_token = dms_token)
  UserViewServer(input = input,output = output,session = session,dms_token = dms_token)


}
