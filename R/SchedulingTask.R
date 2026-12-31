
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
#' SchedulingTaskUploadServer()
SchedulingTaskUploadServer <- function(input,output,session,dms_token) {


  #获取参数
  text_file_SchedulingTask_upload = tsui::var_file("text_file_SchedulingTask_upload")



  shiny::observeEvent(input$btn_SchedulingTask_upload,{

    filename =text_file_SchedulingTask_upload()



    if(filename==''  || is.null(filename)){

      tsui::pop_notice("请先上传文件")


    }else{

      data <- readxl::read_excel(filename,col_types = c("text", "text", "date",
                                                        "text", "numeric", "text", "text",
                                                        "text", "text", "text", "text", "text",
                                                        "text", "text", "text", "numeric",
                                                        "text"))

      data = as.data.frame(data)
      data = tsdo::na_standard(data)

      tsda::db_writeTable2(token = dms_token,table_name = 'rds_src_t_SchedulingTask_input',r_object = data,append = TRUE)


      mdlKRSchedulingTaskUploadPkg::SchedulingTask_upload(dms_token = dms_token)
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
#' SchedulingTaskViewServer()
SchedulingTaskViewServer <- function(input,output,session,dms_token) {


  #获取参数
  text_file_SchedulingTask_FBillNo = tsui::var_text("text_file_SchedulingTask_FBillNo")



  shiny::observeEvent(input$btn_SchedulingTask_view,{

    FBillNo =text_file_SchedulingTask_FBillNo()

    data = mdlKRSchedulingTaskUploadPkg::SchedulingTask_view(dms_token = dms_token,FBillNo=FBillNo)

    tsui::run_dataTable2(id = 'SchedulingTask_resultView',data = data)


    tsui::run_download_xlsx(id = 'dl_SchedulingTask_download',data =data ,filename = '排产任务.xlsx')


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
#' SchedulingTaskServer()
SchedulingTaskServer <- function(input,output,session,dms_token) {

  SchedulingTaskUploadServer(input = input,output = output,session = session,dms_token = dms_token)
  SchedulingTaskViewServer(input = input,output = output,session = session,dms_token = dms_token)


}
