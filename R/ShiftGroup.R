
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
#' ShiftGroupUploadServer()
ShiftGroupUploadServer <- function(input,output,session,dms_token) {


  #获取参数
  text_file_ShiftGroup_upload = tsui::var_file("text_file_ShiftGroup_upload")



  shiny::observeEvent(input$btn_ShiftGroup_upload,{

    filename =text_file_ShiftGroup_upload()



    if(filename==''  || is.null(filename)){

      tsui::pop_notice("请先上传文件")


    }else{

      data <- readxl::read_excel(filename,col_types = c("text", "text", "numeric",
                                                        "text", "text", "text", "text", "text",
                                                        "text", "text", "text", "date", "text",
                                                        "text"))

      data = as.data.frame(data)
      data = tsdo::na_standard(data)

      tsda::db_writeTable2(token = dms_token,table_name = 'rds_src_t_ShiftGroup_input',r_object = data,append = TRUE)


      mdlKRSchedulingTaskUploadPkg::ShiftGroup_upload(dms_token = dms_token)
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
#' ShiftGroupViewServer()
ShiftGroupViewServer <- function(input,output,session,dms_token) {


  #获取参数
  text_file_ShiftGroup_FBillNo = tsui::var_text("text_file_ShiftGroup_FBillNo")



  shiny::observeEvent(input$btn_ShiftGroup_view,{

    FBillNo =text_file_ShiftGroup_FBillNo()

    data = mdlKRSchedulingTaskUploadPkg::ShiftGroup_view(dms_token = dms_token,FBillNo=FBillNo)

    tsui::run_dataTable2(id = 'ShiftGroup_resultView',data = data)


    tsui::run_download_xlsx(id = 'dl_ShiftGroup_download',data =data ,filename = '班组及成员.xlsx')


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
#' ShiftGroupServer()
ShiftGroupServer <- function(input,output,session,dms_token) {

  ShiftGroupUploadServer(input = input,output = output,session = session,dms_token = dms_token)
  ShiftGroupViewServer(input = input,output = output,session = session,dms_token = dms_token)


}
