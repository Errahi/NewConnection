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
using DatabaseLayer.Conn;
using System.IO;

public partial class ResponseUrlDhNeft : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();

    StringBuilder strData = new StringBuilder();
	string response = "";
	 
    protected void Page_Load(object sender, EventArgs e)
    {

        string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
        con = new SqlConnection(Databasename);
		TextWriter newWriter = new StreamWriter(MapPath("~/ResponseUrlDhNeft_log.txt"), true);
		
        if (Request.Form["msg"] != null)
        {
            newWriter.WriteLine("\n***************" + DateTime.Now.ToString() + "**********************************");
            newWriter.WriteLine(Request.Form["msg"].ToString());
            newWriter.Flush();
            newWriter.Close();
			
			response=Request.Form["msg"].ToString();
			BillDeskResponse();
        }
		else
		{
				newWriter.WriteLine("\n****BLANK*********" + DateTime.Now.ToString() + "**********************************");
                //newWriter.WriteLine();
                newWriter.Flush();
                newWriter.Close();
         }
           
	}

    #region Bill Desk Response
    private void BillDeskResponse()
    {
        string Reg = "", app = "", txndate="";
		string[] segments;
       	TextWriter newWriter1 = new StreamWriter(MapPath("~/ResponseUrlDhNeft_log.txt"), true);
		
		lblMsg.Text = response;
			
			 segments = response.Split('|');
			 Reg = segments[0].ToString();
			 app = segments[6].ToString();
			 txndate = segments[7].ToString();
			
		try
		{ 
		 
		  if ((segments[0].ToString() != "NA") && (segments[2].ToString()=="1"))
          {
			//"244|14|1|test|4505.00"
			//string response = "UHBVNCON|67868767|NA|NA|2.00|CIT|NA|NA|INR|DIRECT|NA|NA|NA|07-01-2016 11:42:11|NA|NA|400752137152|NA|NA|NA|NA|NA|NA|ERR113|Sorry.  We were unable to process your transaction.  We apologise for the inconvenience and request you to try again later.|4458CC6DAC56D3F94471C5EA37DE1F54D7F04A4131D69A0BB1A71D240BB46054";
			//paymentstatus.InnerHtml = "Success";
			

			// string[] segments = { "HARYEDUB", "1004", "DCIT3848976014", "278567-962393", "2.00", "CIT", "437551", "03", "INR", "DIRECT", "NA", "NA", "NA", "13-06-2015 13:44:15", "0300", "NA", "26", "NA", "NA", "NA", "NA", "NA", "NA", "NA", "Success", "D32F485AD96721373C67CE052DEE23052F72E81D5FC9180CA09D4D48ECFDB81B" };
			// string[] segments = { "HARYEDUB", "31", "DCIT3849106956", "278595-", "2.00", "CIT", "437551", "03", "INR", "DIRECT", "NA", "NA", "NA", "13-06-2015 14:58:39", "0399", "NA", "1004", "NA", "NA", "NA", "NA", "NA", "NA", "NA", "Network Delay" };

			//DataSet ResponseDS1 = new DataSet();
			
			string authst = segments[2].ToString();
			string AdditionalInfo6 = "";
			
			if (authst == "1")
			{
            authst = "0300";

			}

            DataSet ResponseDS = new DataSet();
            SqlParameter[] Params = 
                { 
                new SqlParameter("@MerchantID","Dhbvn MerchantID "),
                new SqlParameter("@CustomerID",segments[6].ToString()),
                new SqlParameter("@TxnReferenceNo",segments[1].ToString()),
                new SqlParameter("@BankReferenceNo",""),
                new SqlParameter("@TxnAmount",segments[4].ToString()),
                new SqlParameter("@BankID","Bill Desk"),
                new SqlParameter("@BankMerchantID","Bill Desk"),
                new SqlParameter("@TxnType",""),
                new SqlParameter("@CurrencyName",""),
                new SqlParameter("@ItemCode",""),
                new SqlParameter("@SecurityType",""),
                new SqlParameter("@SecurityID",""),
                new SqlParameter("@SecurityPassword",""),
                new SqlParameter("@TxnDate",segments[7].ToString()),   //jsy  txndate.Substring(0, 16)
                 new SqlParameter("@AuthStatus",authst),
                new SqlParameter("@AdditionalInfo1",""),
                new SqlParameter("@AdditionalInfo2",""),
                new SqlParameter("@AdditionalInfo3",""),
                new SqlParameter("@AdditionalInfo4",""),
                new SqlParameter("@AdditionalInfo5",""),
                new SqlParameter("@AdditionalInfo6", segments[5].ToString()),
                new SqlParameter("@ApplicantName",""),
                new SqlParameter("@AdditionalInfo7",""),
                new SqlParameter("@ErrorStatus",segments[2].ToString()),
                new SqlParameter("@ErrorDescription",segments[3].ToString()),
                new SqlParameter("@CheckSum",""),
                new SqlParameter("@RegistrationNo",segments[0].ToString()),
                new SqlParameter("@response",response)
                 
            };
			

			ResponseDS = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_insert_billdeskRTGS_NEFT", Params);//UHBVN_ApplyForUHBVN
            dbConnection.Dispose(con);
				if (ResponseDS.Tables.Count>0) 
				{
						spnApplicationNumber.InnerHtml = ResponseDS.Tables[0].Rows[0]["CustomerID"].ToString();
                        spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0]["TxnReferenceNo"].ToString();
						spnRegistrationNumber.InnerHtml = ResponseDS.Tables[0].Rows[0]["RegistrationNo"].ToString();
                        paymentstatus.InnerHtml = segments[3].ToString();
						newWriter1.Flush();
						newWriter1.Close();
                }
				else
				{
					spnApplicationNumber.InnerHtml = app;
                    spntransactionReferenceno.InnerHtml = Reg;
					spnRegistrationNumber.InnerHtml ="";
                    paymentstatus.InnerHtml = "We were unable to process your transaction.  We apologise for the inconvenience and request you to try again later.";
					newWriter1.Flush();
					newWriter1.Close();
				}
			
		  }
        }
        catch(Exception ex)
        {
            //LogWriter lw = new LogWriter(Reg + "_registraion_" + app + "_applicationnumber " + ex.Message.ToString());
            newWriter1.WriteLine("\n***************" + DateTime.Now.ToString() + "**********************************");
			newWriter1.WriteLine(Reg + "_registration " + app + "_applicationnumber " + ex.Message.ToString());
			newWriter1.Flush();
			newWriter1.Close();
			dbConnection.Dispose(con);

        }
    }
    

        

    #endregion
}