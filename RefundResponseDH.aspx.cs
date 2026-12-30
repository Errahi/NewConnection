using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;
using System.Text;
using System.Net;
using System.Xml;
using System.Globalization;
using DatabaseLayer.Conn;
using System.Threading;
public partial class RefundResponseDH : System.Web.UI.Page
{

    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);

    StringBuilder strData = new StringBuilder();
    protected void Page_Load(object sender, EventArgs e)
    {
        DataSet DTExceptionDetail = new DataSet();
        string ErrorMesage = "";
        try
        {
			LogWriter lw1 = new LogWriter("REFUNDRESPONSEDH page load:- ");   //+Request.Form["msg"].ToString() +"--->  Applicationnumber:"+Request.QueryString["Applicationnumber"].ToString() 

            if (Request.Form["msg"] != null)
            {
                LogWriter lw = new LogWriter("Pragyaware Response msg:- " + Request.Form["msg"].ToString());
                string[] segments;
                string response = Request.Form["msg"].ToString();
                //string response = "20180306155521233|69393|1|ID:69393 Dear Consumer, Payment of Rs 00000001.00 was AUTHORIZED by your Bank.|1.00|4";
               // lblMsg.Text = response;
                //string response = "UHBVNCON|67868767|NA|NA|2.00|CIT|NA|NA|INR|DIRECT|NA|NA|NA|07-01-2016 11:42:11|NA|NA|400752137152|NA|NA|NA|NA|NA|NA|ERR113|Sorry.  We were unable to process your transaction.  We apologise for the inconvenience and request you to try again later.|4458CC6DAC56D3F94471C5EA37DE1F54D7F04A4131D69A0BB1A71D240BB46054";
                //paymentstatus.InnerHtml = "Success";
                segments = response.Split('|');
                ErrorMesage = segments[3];
                if (segments[2].ToString() == "1")
                {

                    SqlCommand cmd = new SqlCommand();
					if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
                        con.Open();

                    SqlParameter[] Params = 
					{ 
               
					new SqlParameter("@response",response),
					new SqlParameter("@AppID",segments[0])
					};
                    int ResponseDS = SqlHelper.ExecuteNonQuery(con, CommandType.StoredProcedure, "RefundOrderApprovedByDivisiondh", Params);//UHBVN_ApplyForUHBVN

                    lblMsg.Text = ErrorMesage;
                }
                else if (segments[2].ToString() == "2") //&& ((segments[2].ToString() == "0") || (segments[2].ToString() == "2"))   //jsy
                {
					
					if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
                        con.Open();

                    SqlParameter[] Params1 = 
					{ 
					
					new SqlParameter("@response",response),
                    new SqlParameter("@AppID",segments[0]),
                    new SqlParameter("@Refundid",segments[1]),
                    new SqlParameter("@error",segments[3]),
                    new SqlParameter("@amt",segments[4]),
					new SqlParameter("@path","URL")
					
					};
                    int ResponseDS1 = SqlHelper.ExecuteNonQuery(con, CommandType.StoredProcedure, "RefundOrderApprovedByDivisiondh_refundid", Params1);    //jsy
                    
					lblMsg.Text = ErrorMesage;
                }
				else
                {
					lblMsg.Text = ErrorMesage;
                }

            }

            else if (Request.QueryString["Applicationnumber"] != null)
            {
                LogWriter lw = new LogWriter("Pragyaware Response Applicationnumber:- " + Request.QueryString["Applicationnumber"].ToString());
                string Applicationnumber = Request.QueryString["Applicationnumber"];


                SqlCommand cmd = new SqlCommand();


                if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
                    con.Open();

                if (Request.QueryString["TransactionNo"] != null)
                {
                    string transactionNo = Request.QueryString["TransactionNo"];
                    SqlParameter[] Params = {                 
                    new SqlParameter("@Applicationnumber", Applicationnumber),
                    new SqlParameter("@TransactionNo", transactionNo),
                    };
                    DTExceptionDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetInfoAboutDuplicateRefundDh", Params);
                }
                else
                {
                    SqlParameter[] Params = {                 
                    new SqlParameter("@Applicationnumber", Applicationnumber),
                    };
                    DTExceptionDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetInfoAboutRefundDh", Params);
                }

                if (DTExceptionDetail.Tables.Count > 0)
                {
                    if (DTExceptionDetail.Tables[0].Rows.Count > 0 && DTExceptionDetail.Tables[0].Rows.Count > 0)
                    {

                        for (int i = 0; i < DTExceptionDetail.Tables[0].Rows.Count; i++)
                        {
                            string response = PostDataBilldeskForRefund("https://epayment.dhbvn.org.in/NonEnergyRefundAPI.aspx", DTExceptionDetail.Tables[0].Rows[i]["BilldeskOrderID"].ToString(), DTExceptionDetail.Tables[0].Rows[i]["TxnReferenceNo"].ToString(), DTExceptionDetail.Tables[0].Rows[i]["TxnAmount"].ToString(), DTExceptionDetail.Tables[0].Rows[i]["RefundAmount"].ToString());
                            Response.BufferOutput = false;
                            Response.Flush();
                            Response.Write(response);
                        }
                    }

                }

            }
        }
        catch (Exception ex)
        {

            lblMsg.Text = "please try after some time";
        }
    }

    public string RefundOrderApprovedByDivision(int AppID, string ApplicationNumber, string DivMobileNo, string ConsumerMobileNo)
    {
        string Resultdata = string.Empty;
        string BilldeskOrderID = string.Empty, TxnReferenceNo = string.Empty, RefundAmount = string.Empty, TxnAmount = string.Empty;
        System.Text.StringBuilder strCities = new System.Text.StringBuilder();

        string Databasename = HttpContext.Current.Session["Databasename"].ToString();
        string DB = HttpContext.Current.Session["DB"].ToString();
        con = new SqlConnection(Databasename);
        try
        {

            SqlParameter[] DemandNoticeRollbackParams = { 
              new SqlParameter("@AppID",AppID)
          };

            SqlDataReader mySqlDataReader = SqlHelper.ExecuteReader(con, CommandType.StoredProcedure, "RefundOrderApprovedByDivision", DemandNoticeRollbackParams);

            while (mySqlDataReader.Read())
            {
                Resultdata = Convert.ToString(mySqlDataReader["ret"]);
                //BilldeskOrderID = Convert.ToString(mySqlDataReader["BilldeskOrderID"]);
                //TxnReferenceNo = Convert.ToString(mySqlDataReader["TxnReferenceNo"]);
                //RefundAmount = Convert.ToString(mySqlDataReader["RefundAmount"]);
                //TxnAmount = Convert.ToString(mySqlDataReader["TxnAmount"]);
            }

            mySqlDataReader.Close();


         

            //if (DB == "dhDemoTestApplicationForm")
            //{



            //    Resultdata = BilldeskOrderID + ',' + TxnReferenceNo + ',' + TxnAmount + ',' + RefundAmount;
            //}

            //SendRefundOrderApprovedSMS(ConsumerMobileNo, ApplicationNumber);
        }
        catch (Exception ex)
        {
            //throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
        return Resultdata;
    }

    private static String PostDataBilldeskForRefund(string url, String RegistrationNo, String ID, string ActualAmount, string RefundAmount)
    {
        string formID = "PostForm";
        StringBuilder strForm = new StringBuilder();
        strForm.Append("<form id=\"" + formID + "\" name=\"" +
                       formID + "\" action=\"" + url +
                       "\" method=\"POST\">");

        strForm.Append("<input type=\"hidden\" name=\"RegistrationNo\" value=\"" + RegistrationNo + "\">");
        strForm.Append("<input type=\"hidden\" name=\"ID\" value=\"" + ID + "\">");
        strForm.Append("<input type=\"hidden\" name=\"ActualAmount\" value=\"" + ActualAmount + "\">");
        strForm.Append("<input type=\"hidden\" name=\"RefundAmount\" value=\"" + RefundAmount + "\">");



        strForm.Append("</form>");

        StringBuilder strScript = new StringBuilder();
        strScript.Append("<script language='javascript'>");
        strScript.Append("var v" + formID + " = document." +
                         formID + ";");
        strScript.Append("v" + formID + ".submit();");
        strScript.Append("</script>");
        return strForm.ToString() + strScript.ToString();
    }
}