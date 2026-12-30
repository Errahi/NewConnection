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
using System.Collections.Specialized;
using ConnectPayment;
using BridgePG;
using DatabaseLayer.Conn;

public partial class ResponseUrl : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();

    StringBuilder strData = new StringBuilder();
    public string bridgeResponseMessage = "Error ", drcResponse = "Error", walletResponseMessage = "", merchant_txn = "", merchant_txn_date_time = "", csc_txn = "", product_id = "", product_name = "", merchant_id = "", csc_id = "", txn_amount = "", pay_to_email = "", amount_parameter = "", txn_mode = "", txn_type = "", merchant_receipt_no = "", csc_share_amount = "", Currency = "", Discount = "", param_1 = "", param_2 = "", param_3 = "", param_4 = "", txn_status="",status_msg="";
    protected void Page_Load(object sender, EventArgs e)
    {

        string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
        con = new SqlConnection(Databasename);
        cscResponsenew();
    }
    private void cscResponsenew()
    {
        NameValueCollection nvc = Request.Form;
        if (!string.IsNullOrEmpty(nvc["bridgeResponseMessage"]))
        {

            bridgeResponseMessage = nvc["bridgeResponseMessage"];
            string strPrivateKey = ConfigurationManager.AppSettings["PRIVATE_KEY"];
            string strPublicKey = ConfigurationManager.AppSettings["PUBLIC_KEY"];
            strPrivateKey = Base64Decode(strPrivateKey);
            strPublicKey = Base64Decode(strPublicKey);
            Crypto.privateKey = strPrivateKey;
            drcResponse = Crypto.decrypt(bridgeResponseMessage, strPrivateKey, strPublicKey, true);
          //  Response.Write(drcResponse);
            string[] arr = drcResponse.Split("|".ToCharArray());
            for (int i = 0; i < arr.Length; i++)
            {
                string[] arr2 = arr[i].Split("=".ToCharArray());
                if (arr2[0] == "merchant_txn") merchant_txn = arr2[1];
                if (arr2[0] == "merchant_txn_date_time") merchant_txn_date_time = arr2[1];
                if (arr2[0] == "csc_txn") csc_txn = arr2[1];
                if (arr2[0] == "product_id") product_id = arr2[1];
                if (arr2[0] == "product_name") product_name = arr2[1];
                if (arr2[0] == "merchant_id") merchant_id = arr2[1];
                if (arr2[0] == "csc_id") csc_id = arr2[1];
                if (arr2[0] == "txn_amount") txn_amount = arr2[1];
                if (arr2[0] == "pay_to_email") pay_to_email = arr2[1];
                if (arr2[0] == "amount_parameter") amount_parameter = arr2[1];
                if (arr2[0] == "txn_mode") txn_mode = arr2[1];
                if (arr2[0] == "txn_type") txn_type = arr2[1];
                if (arr2[0] == "merchant_receipt_no") merchant_receipt_no = arr2[1];
                if (arr2[0] == "csc_share_amount") csc_share_amount = arr2[1];
                if (arr2[0] == "Currency") Currency = arr2[1];
                if (arr2[0] == "Discount") Discount = arr2[1];
                if (arr2[0] == "param_1") param_1 = arr2[1];
                if (arr2[0] == "param_2") param_2 = arr2[1];
                if (arr2[0] == "param_3") param_3 = arr2[1];
                if (arr2[0] == "param_4") param_4 = arr2[1];
                if (arr2[0] == "txn_status") txn_status = arr2[1];
                if (arr2[0] == "status_message") status_msg = arr2[1];
            }
           // if (txn_status == "100")
            {
                SqlParameter[] Paramsc = {
                                         new SqlParameter("@Applicationno",param_2),
};
                int i = Convert.ToInt32(SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "getApplicationNo", Paramsc));
                if (i == 0)
                {
                    string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                    con = new SqlConnection(Databasename);
                }
                try
                {
                    //Update txn status,oxitrxid in your transaction table.
                    DataSet ResponseDS = new DataSet();
                    SqlParameter[] Params = 
                { 
                new SqlParameter("@MerchantID",merchant_id),
                new SqlParameter("@CustomerID",param_2),
                new SqlParameter("@TxnReferenceNo",merchant_txn),
                new SqlParameter("@BankReferenceNo",csc_txn),
                new SqlParameter("@TxnAmount",txn_amount),
                new SqlParameter("@BankID",csc_id),
                new SqlParameter("@BankMerchantID",csc_id),
                new SqlParameter("@TxnType",txn_type),
                new SqlParameter("@CurrencyName",Currency),
                new SqlParameter("@ItemCode",product_id),
                new SqlParameter("@SecurityType",""),
                new SqlParameter("@SecurityID",""),
                new SqlParameter("@SecurityPassword",""),
                new SqlParameter("@TxnDate",merchant_txn_date_time),
                new SqlParameter("@AuthStatus","0300"),
                new SqlParameter("@AdditionalInfo1","1"),
                new SqlParameter("@AdditionalInfo2","0"),
                new SqlParameter("@AdditionalInfo3","0"),
                new SqlParameter("@AdditionalInfo4","0"),
                new SqlParameter("@AdditionalInfo5","0"),
                new SqlParameter("@AdditionalInfo6","1"),
                new SqlParameter("@ApplicantName",param_3),
                new SqlParameter("@AdditionalInfo7",""),
                new SqlParameter("@ErrorStatus",txn_status),
                new SqlParameter("@ErrorDescription",status_msg),
                new SqlParameter("@CheckSum","1"),
                new SqlParameter("@PaymentType","CSC")
            };

                    ResponseDS = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_insert_billdeskData", Params);//UHBVN_ApplyForUHBVN
                    dbConnection.Dispose(con);
                }
                catch (Exception e)
                {
                    dbConnection.Dispose(con);
                }
                
                spnApplicationNumber.InnerText = param_2;
                spntransactionReferenceno.InnerText = merchant_txn;
            }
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
                new SqlParameter("@SecurityID",""),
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
                new SqlParameter("@PaymentType","CSC")
            };

                ResponseDS = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_insert_billdeskData", Params);//UHBVN_ApplyForUHBVN
                dbConnection.Dispose(con);
                check = 1;
            }
            catch (Exception e)
            {
                dbConnection.Dispose(con);
            }
            
            if (check == 1)
            {
                //Encrypt the required data and request for double verification
                string encdata = "oxitrxid|" + oxitrxid + "&mtrxid|" + mtrxid1 + "&paidamt|" + paidamt;
                string Encdata = EncryptDecryptPG.EncryptDecrypt.Encrypt(encdata, array);
                //     ////Then you can request the double verification URL with your encrypted MID.
                WebRequest myWebRequest = WebRequest.Create(" http://wallet.csc.gov.in/DV/Default.aspx?Encdata=" + Encdata + "&mid=UHBVN_DHBVN_Services");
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
                        spntransactionReferenceno.InnerHtml = demtrxid1;
                    }
                    else
                    {
                        spnApplicationNumber.InnerHtml = deoxitrxid;
                        spntransactionReferenceno.InnerHtml = demtrxid1;
                    }
                }

            }
            //// if (chk == true)
            // {
            //     //Encrypt the required data and request for double verification
            //     string encdata = "oxitrxid|" + oxitrxid + "&mtrxid|" + mtrxid1 + "&paidamt|" + paidamt;
            //     string Encdata = EncryptDecryptPG.EncryptDecrypt.Encrypt(encdata, array);

            //     ////Then you can request the double verification URL with your encrypted MID.
            //     WebRequest myWebRequest = WebRequest.Create("http://103.253.36.55:8082/DV/Default.aspx?Encdata=" + Encdata + "&mid=HRPHED");


            //     WebResponse myWebResponse = myWebRequest.GetResponse();
            //     XmlDocument doc = new XmlDocument();
            //     doc.Load(myWebResponse.GetResponseStream());

            //    // XmlNode root1 = doc.DocumentElement.SelectSingleNode("//mtrxid");
            //     //XmlNode root2 = doc.DocumentElement.SelectSingleNode("//oxitrxid");
            //     XmlNode root3 = doc.DocumentElement.SelectSingleNode("//trxstatus");
            //     //XmlNode root4 = doc.DocumentElement.SelectSingleNode("//trxmsg");
            //     //XmlNode root5 = doc.DocumentElement.SelectSingleNode("//paidamt");

            //     //If trxstatus is 0 then txn is successfull otherwise not.
            //     if(Convert.ToInt32(root3.InnerText.ToString()) == 0)
            //     {
            //         //if Double Verification is successfull then update your transaction table.
            //         //string dvupdate = "update Transactions_Master set doublverstatus='Y',pay_status='Y',Trans_date=getdate() where mrtxid='" + demtrxid1 + "'";
            //         //bool payfinal = UpdateLog(dvupdate);

            //         //if (payfinal == true)
            //         //{
            //         //    //This is successfull message to show to user
            //         //    lblAmt.Text = root5.InnerText.ToString();
            //         //    lblCSCID.Text = Session["Id"].ToString();
            //         //    lblregno.Text = Session["REGNO"].ToString();
            //         //    lbldate.Text = DateTime.Now.Date.ToLongDateString();
            //         //    TransID.Text = root2.InnerText.ToString();
            //         //    string msg = "Transaction is Successfull";
            //         //    lblmsg.Text = msg;



            //         //}

            //     }

            //     else
            //     {

            //         string DV = "Error: UnSuccessful Transaction (Failure in Double verification)";
            //         //lblmsg.Text = DV;


            //     }
            // }

        }


        else
        {

            //  lblmsg.Text = detrxmsg;


        }

    }
    public static string Base64Decode(string base64EncodedData)
    {
        var base64EncodedBytes = System.Convert.FromBase64String(base64EncodedData);
        return System.Text.Encoding.UTF8.GetString(base64EncodedBytes);
    }
    protected bool UpdateLog(string UpdateQry)
    {

        string connStr = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;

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
            dbConnection.Dispose(con);

        }
    }
    #region Bill Desk Response
    private void BillDeskResponse()
    {
        // String Resp = "<br>";
        string MerchantID = ConfigurationManager.AppSettings["MerchantID"].ToString();
        //string StudentID = "111";
        string CheckSumKey = ConfigurationManager.AppSettings["CheckSumKey"].ToString();
        // String[] value = { "MerchantID", "CustomerID", "TxnReferenceNo", "BankReferenceNo", "TxnAmount", "BankID", "BankMerchantID", "TxnType", "CurrencyName", "ItemCode", "SecurityType", "SecurityID", "SecurityPassword", "TxnDate", "AuthStatus", "SettlementType", "AdditionalInfo1", "AdditionalInfo2", "AdditionalInfo3", "AdditionalInfo4", "AdditionalInfo5", "AdditionalInfo6", "AdditionalInfo7", "ErrorStatus", "ErrorDescription", "CheckSum" };

        //MerchantID|CustomerID|TxnReferenceNo|BankReferenceNo|TxnAmount|BankID|BankMerchantID|TxnType|CurrencyName|ItemCode|
        //SecurityType|SecurityID|SecurityPassword|TxnDate|AuthStatus|SettlementType|AdditionalInfo1|AdditionalInfo2|AdditionalInfo3|AdditionalInfo4|
        //AdditionalInfo5|AdditionalInfo6|AdditionalInfo7|ErrorStatus|ErrorDescription|CheckSum


        string[] segments;
        string response = Request.Form["msg"].ToString();

        //string response = "UHBVNCON|67868767|NA|NA|2.00|CIT|NA|NA|INR|DIRECT|NA|NA|NA|07-01-2016 11:42:11|NA|NA|400752137152|NA|NA|NA|NA|NA|NA|ERR113|Sorry.  We were unable to process your transaction.  We apologise for the inconvenience and request you to try again later.|4458CC6DAC56D3F94471C5EA37DE1F54D7F04A4131D69A0BB1A71D240BB46054";
        //paymentstatus.InnerHtml = "Success";
        segments = response.Split('|');

        // string[] segments = { "HARYEDUB", "1004", "DCIT3848976014", "278567-962393", "2.00", "CIT", "437551", "03", "INR", "DIRECT", "NA", "NA", "NA", "13-06-2015 13:44:15", "0300", "NA", "26", "NA", "NA", "NA", "NA", "NA", "NA", "NA", "Success", "D32F485AD96721373C67CE052DEE23052F72E81D5FC9180CA09D4D48ECFDB81B" };
        // string[] segments = { "HARYEDUB", "31", "DCIT3849106956", "278595-", "2.00", "CIT", "437551", "03", "INR", "DIRECT", "NA", "NA", "NA", "13-06-2015 14:58:39", "0399", "NA", "1004", "NA", "NA", "NA", "NA", "NA", "NA", "NA", "Network Delay" };

        DataSet ResponseDS = new DataSet();
        SqlParameter[] Params = 
                { 
                new SqlParameter("@MerchantID",segments[0].ToString()),
                new SqlParameter("@CustomerID",segments[1].ToString()),
                new SqlParameter("@TxnReferenceNo",segments[2].ToString()),
                new SqlParameter("@BankReferenceNo",segments[3].ToString()),
                new SqlParameter("@TxnAmount",segments[4].ToString()),
                new SqlParameter("@BankID",segments[5].ToString()),
                new SqlParameter("@BankMerchantID",segments[6].ToString()),
                new SqlParameter("@TxnType",segments[7].ToString()),
                new SqlParameter("@CurrencyName",segments[8].ToString()),
                new SqlParameter("@ItemCode",segments[9].ToString()),
                new SqlParameter("@SecurityType",segments[10].ToString()),
                new SqlParameter("@SecurityID",segments[11].ToString()),
                new SqlParameter("@SecurityPassword",segments[12].ToString()),
                new SqlParameter("@TxnDate",segments[13].ToString()),
                new SqlParameter("@AuthStatus",segments[14].ToString()),
                new SqlParameter("@AdditionalInfo1",segments[15].ToString()),
                new SqlParameter("@AdditionalInfo2",segments[16].ToString()),
                new SqlParameter("@AdditionalInfo3",segments[17].ToString()),
                new SqlParameter("@AdditionalInfo4",segments[18].ToString()),
                new SqlParameter("@AdditionalInfo5",segments[19].ToString()),
                new SqlParameter("@AdditionalInfo6",segments[20].ToString()),
                new SqlParameter("@ApplicantName",segments[21].ToString()),
                new SqlParameter("@AdditionalInfo7",segments[22].ToString()),
                new SqlParameter("@ErrorStatus",segments[23].ToString()),
                new SqlParameter("@ErrorDescription",segments[24].ToString()),
                new SqlParameter("@CheckSum",segments[25].ToString())
            };

        ResponseDS = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_insert_billdeskData", Params);//UHBVN_ApplyForUHBVN
        dbConnection.Dispose(con);
        if (ResponseDS.Tables[0].Rows.Count > 0)
        {
            try
            {
                if (segments.Count() > 0)
                {
                    spnApplicationNumber.InnerHtml = segments[1].ToString();
                    spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0][0].ToString();
                    //if (segments[14].ToString() == "0300")
                    //{
                    //    spnApplicationNumber.InnerHtml = segments[1].ToString();
                    //    spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0][0].ToString();
                    //    paymentstatus.InnerHtml = "Success";

                    //    //for (int i = 0; i < 26; i++)
                    //    //{
                    //    //    Resp += value[i] + " : " + segments[i].ToString() + "<br>";
                    //    //}
                    //    //lblparameter.Text = Resp;

                    //    //ResponseDS = obj.SavePaymentResponse(segments[0].ToString(), segments[1].ToString(), segments[2].ToString(), segments[3].ToString(), segments[4].ToString(), segments[5].ToString(), segments[6].ToString(), segments[7].ToString(), segments[8].ToString(), segments[9].ToString(), segments[10].ToString(), segments[11].ToString(), segments[12].ToString()
                    //    // , segments[13].ToString(), segments[14].ToString(), segments[15].ToString(), segments[16].ToString(), segments[17].ToString(), segments[18].ToString(), segments[19].ToString(), segments[20].ToString(), segments[21].ToString(), segments[22].ToString()
                    //    // , segments[23].ToString(), segments[24].ToString(), segments[25].ToString());
                    //    //TxtDate.Text = ResponseDS.Tables[0].Rows[0][3].ToString();
                    //    //StudentName.Text = ResponseDS.Tables[0].Rows[0][0].ToString();
                    //    //TxtReferenceNO.Text = ResponseDS.Tables[0].Rows[0][1].ToString();
                    //    //TxtAmount.Text = ResponseDS.Tables[0].Rows[0][2].ToString();
                    //    //lblStatus.Text = "Success";
                    //    //lblMessage.Text = "Successful Transaction";
                    //    //spnApplicationNumber.InnerHtml = segments[1].ToString();
                    //    //paymentstatus.InnerHtml = "Success";
                    //    //spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0][1].ToString();


                    //}
                    //else if (segments[14].ToString() == "0399")
                    //{
                    //    spnApplicationNumber.InnerHtml = segments[1].ToString();
                    //    spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0][0].ToString();
                    //    paymentstatus.InnerHtml = "Invalid Authentication at Bank";

                    //    //ResponseDS = obj.SavePaymentResponse(segments[1].ToString(), StudentID, segments[16].ToString(), segments[2].ToString(), segments[3].ToString(), segments[4].ToString(), segments[5].ToString(), segments[6].ToString(), segments[7].ToString(), segments[13].ToString(), segments[14].ToString(), segments[15].ToString(), segments[23].ToString(), segments[24].ToString());
                    //    //lblStatus.Text = "Invalid Authentication at Bank";
                    //    //lblMessage.Text = "Cancel Transaction";
                    //    //TxtDate.Text = ResponseDS.Tables[0].Rows[0][3].ToString();
                    //    //StudentName.Text = ResponseDS.Tables[0].Rows[0][0].ToString();
                    //    //TxtReferenceNO.Text = ResponseDS.Tables[0].Rows[0][1].ToString();
                    //    //TxtAmount.Text = ResponseDS.Tables[0].Rows[0][2].ToString();

                    //    //spnApplicationNumber.InnerHtml = segments[1].ToString();
                    //    // paymentstatus.InnerHtml = "Invalid Authentication at Bank";
                    //    //spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0][1].ToString();
                    //}
                    //else if (segments[14].ToString() == "0002")
                    //{

                    //    spnApplicationNumber.InnerHtml = segments[1].ToString();
                    //    spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0][0].ToString();
                    //    paymentstatus.InnerHtml = "Invalid Authentication at Bank";

                    //    //ResponseDS = obj.SavePaymentResponse(segments[1].ToString(), StudentID, segments[16].ToString(), segments[2].ToString(), segments[3].ToString(), segments[4].ToString(), segments[5].ToString(), segments[6].ToString(), segments[7].ToString(), segments[13].ToString(), segments[14].ToString(), segments[15].ToString(), segments[23].ToString(), segments[24].ToString());
                    //    //TxtDate.Text = ResponseDS.Tables[0].Rows[0][3].ToString();
                    //    //StudentName.Text = ResponseDS.Tables[0].Rows[0][0].ToString();
                    //    //TxtReferenceNO.Text = ResponseDS.Tables[0].Rows[0][1].ToString();
                    //    //TxtAmount.Text = ResponseDS.Tables[0].Rows[0][2].ToString();
                    //    //lblStatus.Text = "Waiting for Response from Bank";
                    //    //lblMessage.Text = "Pending Transaction";

                    //    //spnApplicationNumber.InnerHtml = segments[1].ToString();
                    //    //paymentstatus.InnerHtml = "Waiting for Response from Bank";
                    //    //spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0][1].ToString();
                    //}
                    //else if (segments[14].ToString() == "0001")
                    //{
                    //    spnApplicationNumber.InnerHtml = segments[1].ToString();
                    //    spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0][0].ToString();
                    //    paymentstatus.InnerHtml = "Waiting for Response from Bank";              
                    //}
                    //else
                    //{
                    //    spnApplicationNumber.InnerHtml = segments[1].ToString();
                    //    spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0][0].ToString();
                    //    paymentstatus.InnerHtml = "Waiting for Response from Bank";
                    //}
                }
            }
            catch
            {
                dbConnection.Dispose(con);
                spnApplicationNumber.InnerHtml = segments[1].ToString();
                spntransactionReferenceno.InnerHtml = ResponseDS.Tables[0].Rows[0][0].ToString();
              //  paymentstatus.InnerHtml = "We were unable to process your transaction.  We apologise for the inconvenience and request you to try again later.";
            }
        }
    }
}
    #endregion
