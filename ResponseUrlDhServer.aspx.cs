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

public partial class ResponseUrlDhServer : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    StringBuilder strData = new StringBuilder();
    protected void Page_Load(object sender, EventArgs e)
    {

        string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
        con = new SqlConnection(Databasename);

        TextWriter newWriter = new StreamWriter(MapPath("~/ResponseUrlDhServer_log.txt"), true);

         if (Request.Form["oxitrxid"] != null)
        {
            newWriter.WriteLine("\n***************" + DateTime.Now.ToString() + "**********************************");
            newWriter.WriteLine(Request.Form["oxitrxid"].ToString());
            newWriter.Flush();
            newWriter.Close();
			
			CSCResponse();
        }
        else if (Request.Form["msg"] != null)
        {
            newWriter.WriteLine("\n***************" + DateTime.Now.ToString() + "**********************************");
            newWriter.WriteLine(Request.Form["msg"].ToString());
            newWriter.Flush();
            newWriter.Close();
		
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

    private void CSCResponse()
    {
        DateTime tn = DateTime.Now;
        string RegNo = tn.ToString("yyyy-MM-dd HH:mm:ss");
        int check = 0;
        String oxitrxid = Request.Form["oxitrxid"];//This is response parameter from PG
        String mtrxid1 = Request.Form["mtrxid"];//This is your mtrxid which PG can response back to you.
        String trxstatus = Request.Form["trxstatus"];//This is first txn status from PG its 0 or 1(0 for success and 1 for failure)
        String trxmsg = Request.Form["trxmsg"];//This is txn message from PG its Success.
        String paidamt = Request.Form["paidamt"];//This is your amount which PG can response back to you.
        String othervals = Request.Form["othervals"];
        String omtid = Request.Form["omtid"];
        String mitem = "";
        String KeyValue = "4UhDh32SeRvIcE7T";
        String DecryptedData = string.Empty;
        byte[] array = System.Text.Encoding.UTF8.GetBytes(KeyValue);

        String deoxitrxid = EncryptDecryptPG.EncryptDecrypt.Decrypt(oxitrxid, array);
        String demtrxid1 = EncryptDecryptPG.EncryptDecrypt.Decrypt(mtrxid1, array);
        String detrxstatus = EncryptDecryptPG.EncryptDecrypt.Decrypt(trxstatus, array);
        String detrxmsg = EncryptDecryptPG.EncryptDecrypt.Decrypt(trxmsg, array);
        String depaidamt = EncryptDecryptPG.EncryptDecrypt.Decrypt(paidamt, array);
        String depothervals = EncryptDecryptPG.EncryptDecrypt.Decrypt(othervals, array);
        String deomtid = EncryptDecryptPG.EncryptDecrypt.Decrypt(omtid, array);
        int ItemCode = 1669;
        //String demitem = EncryptDecryptPG.EncryptDecrypt.Decrypt(mitem, array);
        // if your txn status is 0 then you can proceed this txn to double verification otherwise not.
        TextWriter newWriter2 = new StreamWriter(MapPath("~/ResponseUrlDhServer_log.txt"), true);       
		
		if (detrxstatus.Equals("0"))
        {
            SqlParameter[] Paramsc = {
                                         new SqlParameter("@Applicationno",depothervals),
};
            int i = Convert.ToInt32(SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "getApplicationNo", Paramsc));
            if (i == 0)
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
                ItemCode = 1670;
            }
            try
            {
                //Update txn status,oxitrxid in your transaction table.
                DataSet ResponseDS = new DataSet();
                SqlParameter[] Params = 
                { 
                new SqlParameter("@MerchantID","UHBVN_DHBVN_Services"),
                new SqlParameter("@CustomerID",depothervals),
                new SqlParameter("@TxnReferenceNo",demtrxid1),
                new SqlParameter("@BankReferenceNo",deoxitrxid),
                new SqlParameter("@TxnAmount",depaidamt),
                new SqlParameter("@BankID",deomtid),
                new SqlParameter("@BankMerchantID",RegNo),
                new SqlParameter("@TxnType",""),
                new SqlParameter("@CurrencyName","INR"),
                new SqlParameter("@ItemCode",ItemCode),
                new SqlParameter("@SecurityType",""),
                new SqlParameter("@SecurityID","S2S"),
                new SqlParameter("@SecurityPassword",""),
                new SqlParameter("@TxnDate",""),
                new SqlParameter("@AuthStatus","0300"),
                new SqlParameter("@AdditionalInfo1","1"),
                new SqlParameter("@AdditionalInfo2","0"),
                new SqlParameter("@AdditionalInfo3","0"),
                new SqlParameter("@AdditionalInfo4","0"),
                new SqlParameter("@AdditionalInfo5","0"),
                new SqlParameter("@AdditionalInfo6","1"),
                new SqlParameter("@ApplicantName",mitem),
                new SqlParameter("@AdditionalInfo7",""),
                new SqlParameter("@ErrorStatus",detrxstatus),
                new SqlParameter("@ErrorDescription",detrxmsg),
                new SqlParameter("@CheckSum","1"),
                new SqlParameter("@PaymentType","CSC"),
                  new SqlParameter("@RegistrationNo",""),
                  new SqlParameter("@response","")

            };

                ResponseDS = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_insert_billdeskData", Params);//UHBVN_ApplyForUHBVN
                dbConnection.Dispose(con);
                check = 1;
				newWriter2.Flush();
				newWriter2.Close();
            }
            catch (Exception e)
            {
                dbConnection.Dispose(con);
						newWriter2.WriteLine("\n***************" + DateTime.Now.ToString() + "**********************************");
						newWriter2.WriteLine(e.Message.ToString());
						newWriter2.Flush();
						newWriter2.Close();
            }
            
            if (check == 1)
            {
                //Encrypt the required data and request for double verification
                string encdata = "oxitrxid|" + oxitrxid + "&mtrxid|" + mtrxid1 + "&paidamt|" + paidamt;
                string Encdata = EncryptDecryptPG.EncryptDecrypt.Encrypt(encdata, array);
                //     ////Then you can request the double verification URL with your encrypted MID.
                WebRequest myWebRequest = WebRequest.Create("http://wallet.csc.gov.in/DV/Default.aspx?Encdata=" + Encdata + "&mid=UHBVN_DHBVN_Services");
                WebResponse myWebResponse = myWebRequest.GetResponse();
                XmlDocument doc = new XmlDocument();
                doc.Load(myWebResponse.GetResponseStream());
                XmlNode root3 = doc.DocumentElement.SelectSingleNode("//trxstatus");
                if (Convert.ToInt32(root3.InnerText.ToString()) == 0)
                {
                    // if Double Verification is successfull then update your transaction table.
                    string dvupdate = "update ApplicationForm set CSCStatus=1 where ApplicationNumber='" + depothervals + "'";
                    bool payfinal = UpdateLog(dvupdate);
                    if (payfinal == true)
                    {
                        spnApplicationNumber.InnerHtml = depothervals;
                        paymentstatus.InnerHtml = detrxmsg;
                        spntransactionReferenceno.InnerHtml = demtrxid1;
                    }
                    else
                    {
                        spnApplicationNumber.InnerHtml = deoxitrxid;
                        paymentstatus.InnerHtml = "Invalid response";
                        spntransactionReferenceno.InnerHtml = demtrxid1;
                    }
                }

            }

        }


        else
        {

            //  lblmsg.Text = detrxmsg;


        }

    }
    protected bool UpdateLog(string UpdateQry)
    {

        string connStr = ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString;

        SqlConnection con = new SqlConnection(connStr);

        SqlCommand cmd = null;
        cmd = con.CreateCommand();
        SqlTransaction trans = null;
        try
        {

            con.Open();
            trans = con.BeginTransaction();
            cmd.Transaction = trans;
            cmd.CommandText = UpdateQry;
            cmd.CommandType = CommandType.Text;

            cmd.ExecuteNonQuery();
            trans.Commit();
            dbConnection.Dispose(con);
            return true;


        }
        catch (Exception ee)
        {
            trans.Rollback();
            dbConnection.Dispose(con);
            return false;

        }
        finally
        {
            trans.Dispose();
            //con.Dispose();
            //con.Close();

        }
    }
    #region Bill Desk Response
    private void BillDeskResponse()
    {
        string Reg = "", app = "";
        TextWriter newWriter1 = new StreamWriter(MapPath("~/ResponseUrlDhServer_log.txt"), true);
		
		try
        {

            string[] segments;
            string response = Request.Form["msg"].ToString();
			//LogWriter lw1 = new LogWriter("ResponseUrlDHServer:- "+response);

            //string response = "90109094902579|393736|1|ID:393736 Dear Consumer, Payment of Rs 00000002.00 was AUTHORIZED by your Bank.|2.00|1|B11-119-140";
            lblMsg.Text = response;
            //string response = "UHBVNCON|67868767|NA|NA|2.00|CIT|NA|NA|INR|DIRECT|NA|NA|NA|07-01-2016 11:42:11|NA|NA|400752137152|NA|NA|NA|NA|NA|NA|ERR113|Sorry.  We were unable to process your transaction.  We apologise for the inconvenience and request you to try again later.|4458CC6DAC56D3F94471C5EA37DE1F54D7F04A4131D69A0BB1A71D240BB46054";
            //paymentstatus.InnerHtml = "Success";
            segments = response.Split('|');
			Reg = segments[0].ToString();
			app = segments[6].ToString();


            if (segments[5].ToString() == "9")
            {

                string html = "<html><head>";
                html += "</head><body onload='document.forms[0].submit()'>";
                html += string.Format("<form name='PostForm' method='POST' action='{0}'>", "https://pmkusum.uhbvn.org.in/ResponseUrlDh.aspx");
                html += string.Format("<input type='hidden' name='response' value='" + response + "'> ");
                html += "</form></body></html>";
                Response.Clear();
                Response.ContentEncoding = Encoding.GetEncoding("ISO-8859-1");
                Response.HeaderEncoding = Encoding.GetEncoding("ISO-8859-1");
                Response.Charset = "ISO-8859-1";
                Response.Write(html);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
				
						newWriter1.WriteLine("\n***************" + DateTime.Now.ToString() + "**********************************");
						newWriter1.WriteLine(Reg + "_registration " + app + "_applicationnumber " + " Diverted to https://pmkusum.uhbvn.org.in/ResponseUrlDh.aspx");
						newWriter1.Flush();
						newWriter1.Close();
            }
            else if (segments[5].ToString() == "2" || segments[5].ToString() == "12")
            {
                lblMsg.Text = response;
                string html = "<html><head>";
                html += "</head><body onload='document.forms[0].submit()'>";
                html += string.Format("<form name='PostForm' method='POST' action='{0}'>", "https://esolarconn.dhbvn.org.in/ResponseUrlDh.aspx");
                html += string.Format("<input type='hidden' name='msg' value='" + response + "'> ");
                html += "</form></body></html>";
                Response.Clear();
                Response.ContentEncoding = Encoding.GetEncoding("ISO-8859-1");
                Response.HeaderEncoding = Encoding.GetEncoding("ISO-8859-1");
                Response.Charset = "ISO-8859-1";
                Response.Write(html);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
				
						newWriter1.WriteLine("\n***************" + DateTime.Now.ToString() + "**********************************");
						newWriter1.WriteLine(Reg + "_registration " + app + "_applicationnumber " + " Diverted to https://esolarconn.dhbvn.org.in/ResponseUrlDh.aspx");
						newWriter1.Flush();
						newWriter1.Close();
            }
            else
            {

                // string[] segments = { "HARYEDUB", "1004", "DCIT3848976014", "278567-962393", "2.00", "CIT", "437551", "03", "INR", "DIRECT", "NA", "NA", "NA", "13-06-2015 13:44:15", "0300", "NA", "26", "NA", "NA", "NA", "NA", "NA", "NA", "NA", "Success", "D32F485AD96721373C67CE052DEE23052F72E81D5FC9180CA09D4D48ECFDB81B" };
                // string[] segments = { "HARYEDUB", "31", "DCIT3849106956", "278595-", "2.00", "CIT", "437551", "03", "INR", "DIRECT", "NA", "NA", "NA", "13-06-2015 14:58:39", "0399", "NA", "1004", "NA", "NA", "NA", "NA", "NA", "NA", "NA", "Network Delay" };

                //DataSet ResponseDS1 = new DataSet();

                string authst = segments[2].ToString();
                string AdditionalInfo6 = "";
                if (authst == "1")
                {
					authst = "0300";
				}
				else 
				{
					SqlCommand cmd = new SqlCommand();
					if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
                        con.Open();

                    SqlParameter[] Params1 = 
					{ 
					new SqlParameter("@status","ResponseUrlDHServer:- "+response)             	
					
					};
                    int jsyD = SqlHelper.ExecuteNonQuery(con, CommandType.StoredProcedure, "InsertData", Params1);    //jsy
				}					


                if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                    con.Open();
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
                new SqlParameter("@SecurityID","S2S"),
                new SqlParameter("@SecurityPassword",""),
                new SqlParameter("@TxnDate",""),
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
				
				
				if (segments[5].ToString() == "8")
                {

                    ResponseDS = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_insert_billdeskDataAP", Params);//UHBVN_ApplyForUHBVN
                }
                else if (segments[2].ToString() == "1")
                {
                    ResponseDS = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_insert_billdeskData", Params);//UHBVN_ApplyForUHBVN

                }
                dbConnection.Dispose(con);


                if ((ResponseDS.Tables.Count > 0 ) && (ResponseDS.Tables[0].Rows.Count > 0))
                {
                    try
                    {
                        if (segments.Count() > 0)
                        {
                            spnApplicationNumber.InnerHtml = ResponseDS.Tables[0].Rows[0]["CustomerID"].ToString();
                            spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0]["TxnReferenceNo"].ToString();
                            paymentstatus.InnerHtml = segments[3].ToString();
							newWriter1.Flush();
							newWriter1.Close();

                        }
                    }

                    catch (Exception ex)
                    {
                        dbConnection.Dispose(con); 
                        //LogWriter lw = new LogWriter(Reg + "_registraion" + app + "_applicationnumber " + ex.ToString());
                        newWriter1.WriteLine("\n***************" + DateTime.Now.ToString() + "**********************************");
						newWriter1.WriteLine(Reg + "_registration " + app + "_applicationnumber " + ex.Message.ToString());
						newWriter1.Flush();
						newWriter1.Close();
						
						spnApplicationNumber.InnerHtml = ResponseDS.Tables[0].Rows[0]["CustomerID"].ToString();
                        spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0]["TxnReferenceNo"].ToString();
                        paymentstatus.InnerHtml = "We were unable to process your transaction.  We apologise for the inconvenience and request you to try again later.";
                    }
                }
            }
        }
        catch(Exception ex)
        {
            dbConnection.Dispose(con);
           // LogWriter lw = new LogWriter(Reg + "_registraion" + app + "_applicationnumber " + ex.ToString());
            newWriter1.WriteLine("\n***************" + DateTime.Now.ToString() + "**********************************");
			newWriter1.WriteLine(Reg + "_registration " + app + "_applicationnumber " + ex.Message.ToString());
			newWriter1.Flush();
			newWriter1.Close();
						
			paymentstatus.InnerHtml = "We were unable to process your transaction.  We apologise for the inconvenience and request you to try again later.";
        }
    }

    #endregion


}