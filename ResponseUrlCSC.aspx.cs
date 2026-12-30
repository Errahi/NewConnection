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
using System.IO;
using DatabaseLayer.Conn;

public partial class ResponseUrl : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();

    StringBuilder strData = new StringBuilder();
    public string bridgeResponseMessage = "Error ", drcResponse = "Error", walletResponseMessage = "", merchant_txn = "", merchant_txn_date_time = "", csc_txn = "", product_id = "", product_name = "", merchant_id = "", csc_id = "", txn_amount = "", pay_to_email = "", amount_parameter = "", txn_mode = "", txn_type = "", merchant_receipt_no = "", csc_share_amount = "", Currency = "", Discount = "", param_1 = "", param_2 = "", param_3 = "", param_4 = "", txn_status = "", status_msg = "", recon_reference = "";
    protected void Page_Load(object sender, EventArgs e)
    {

        string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
        con = new SqlConnection(Databasename);
        cscResponsenew();
    }
    private void cscResponsenew()
    {
        string filePath = @"C:\error1.txt";
		string filePath1 = @"C:\error1.txt";
		int check = 0;
		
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
             //Response.Write(drcResponse);
       // drcResponse = drcResponse = "csc_txn=8362140625972654|merchant_id=62345|csc_id=444245730011|merchant_txn=62345201812281406420131|txn_status=100|merchant_txn_date_time=2018-12-28 14:06:42|product_id=6234597636|txn_amount=70.00|amount_parameter=NA|txn_mode=D|txn_type=1|merchant_receipt_no=62345201812281406340334|csc_share_amount=0.00|pay_to_email=NA|currency=INR|discount=0.00|param_1=352677790832|param_2=G23-1218-332_113|param_3=Change of Name|param_4=NA|txn_status_message=Success|status_message=Successful|";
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
				string[] P = param_2.Split('_');
				
				using (StreamWriter writer = new StreamWriter(filePath, true))
				{
					writer.WriteLine(DateTime.Now.ToString() + " CSC Payment Message : ApplicationNo- " + P[0]+" CircleID- " + P[1] + " Response- " + drcResponse+"<br/>");
				}
            // if (txn_status == "100")
				//{
                SqlParameter[] Paramsc = {
                                         new SqlParameter("@Applicationno",P[0]),
                                         new SqlParameter("@CircleID",P[1])
										 };
                int k = Convert.ToInt32(SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "getApplicationNo", Paramsc));
                
				if (k == 1)
                {
                    string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                    con = new SqlConnection(Databasename);
                
					try
					{
						//Update txn status,oxitrxid in your transaction table.
						DataSet ResponseDS = new DataSet();
						SqlParameter[] Params = 
						{ 
						new SqlParameter("@MerchantID",merchant_id),
						new SqlParameter("@CustomerID",P[0]),
						new SqlParameter("@TxnReferenceNo",merchant_txn),
						new SqlParameter("@BankReferenceNo",csc_txn),
						new SqlParameter("@TxnAmount",txn_amount),
						new SqlParameter("@BankID",csc_id),
						new SqlParameter("@BankMerchantID",merchant_receipt_no),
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
						new SqlParameter("@PaymentType","CSC"),
						new SqlParameter("@BilldeskOrderID","NA")

						};
							
						if (k == 1)
						{
							ResponseDS = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_insert_billdeskDatacsc", Params);//UHBVN_ApplyForUHBVN
								
								check = 1;




							BridgePGUtil objBridgePGUtil = new BridgePGUtil();
							string message = objBridgePGUtil.recon_log(merchant_id, merchant_txn, csc_txn, csc_id, product_id, txn_amount, merchant_txn_date_time, "S", merchant_receipt_no);
							string[] arr1 = message.Split("|".ToCharArray());
							
							for (int j = 0; j < arr1.Length; j++)
							{
								string[] arr2 = arr1[j].Split("=".ToCharArray());
								if (arr2[0] == "merchant_txn") merchant_txn = arr2[1];
								if (arr2[0] == "recon_log_status") status_msg = arr2[1];
								if (arr2[0] == "recon_reference") recon_reference = arr2[1];
							}
							
							SqlParameter[] RParams = 
							{ 
							new SqlParameter("@Applicationno",P[0]),
							new SqlParameter("@recon_reference",recon_reference),
							new SqlParameter("@status_msg",status_msg)
							};

							ResponseDS = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "updateRecallstatus", RParams);//UHBVN_ApplyForUHBVN
						}
						else
						{
							paymentstatus.InnerText = status_msg;
							spntransactionReferenceno.InnerText = merchant_txn;
						}
						
					dbConnection.Dispose(con);

					}
					catch (Exception e)
					{
                        dbConnection.Dispose(con);
                        using (StreamWriter writer1 = new StreamWriter(filePath1, true))
						{
							writer1.WriteLine(DateTime.Now.ToString() +" ResponceURLCSC :" + e.Message +" Applicationno- "  + P[0]+" CircleID- "+P[1] + "<br/>");
						}
                    
					}
					finally
					{
                        dbConnection.Dispose(con);
                    }
               
                paymentstatus.InnerText = status_msg;
                spntransactionReferenceno.InnerText = merchant_txn;
				}
                else
                {
                    paymentstatus.InnerText = "Invalid Data";
                }
       // }
        }
    }
    
	public static string Base64Decode(string base64EncodedData)
    {
        var base64EncodedBytes = System.Convert.FromBase64String(base64EncodedData);
        return System.Text.Encoding.UTF8.GetString(base64EncodedBytes);
    }
	
	//old code below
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
            finally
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
    
   
}
   
