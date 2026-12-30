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

public partial class ResponseUrl : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();

    StringBuilder strData = new StringBuilder();
    public string bridgeResponseMessage = "Error ", drcResponse = "Error", walletResponseMessage = "", merchant_txn = "", merchant_txn_date_time = "", csc_txn = "", product_id = "", product_name = "", merchant_id = "", csc_id = "", txn_amount = "", pay_to_email = "", amount_parameter = "", txn_mode = "", txn_type = "", merchant_receipt_no = "", csc_share_amount = "", Currency = "", Discount = "", param_1 = "", param_2 = "", param_3 = "", param_4 = "", txn_status = "", status_msg = "";
    protected void Page_Load(object sender, EventArgs e)
    {


        NameValueCollection nvc = Request.Form;
        try
        {
            if (!string.IsNullOrEmpty(nvc["bridgeResponseMessage"]))
            {

                bridgeResponseMessage = nvc["bridgeResponseMessage"];
                string strPrivateKey = ConfigurationManager.AppSettings["PRIVATE_KEY"];
                string strPublicKey = ConfigurationManager.AppSettings["PUBLIC_KEY"];
                strPrivateKey = Base64Decode(strPrivateKey);
                strPublicKey = Base64Decode(strPublicKey);
                Crypto.privateKey = strPrivateKey;
                //Response.Write(bridgeResponseMessage);

                drcResponse = Crypto.decrypt(bridgeResponseMessage, strPrivateKey, strPublicKey, true);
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
                }
                merchant_txn_date_time = merchant_txn.Replace(merchant_id, "");
                merchant_txn_date_time = merchant_txn_date_time.Substring(1, 4) + "-" + merchant_txn_date_time.Substring(5, 2) + "-" + merchant_txn_date_time.Substring(7, 2) + " " + merchant_txn_date_time.Substring(9, 2) + ":" + merchant_txn_date_time.Substring(11, 2) + ":" + merchant_txn_date_time.Substring(13, 2);
                //DataSet RecallDS = new DataSet();
                //SqlParameter[] RParams = 
                //    { 
                //    new SqlParameter("@Applicationno",param_2),
                //    new SqlParameter("@recon_reference",recon_reference),
                //    new SqlParameter("@status_msg",status_msg)
                //};

                //ResponseDS = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "updateRecallstatus", RParams);
                // Response.Write(merchant_txn_date_time);
                BridgePGUtil objBridgePGUtil = new BridgePGUtil();
                string response = objBridgePGUtil.transaction_reversal(merchant_id, merchant_txn, merchant_txn_date_time);


            }
        }
        catch { }
        finally
        { }
    }

    public static string Base64Decode(string base64EncodedData)
    {
        var base64EncodedBytes = System.Convert.FromBase64String(base64EncodedData);
        return System.Text.Encoding.UTF8.GetString(base64EncodedBytes);
    }
}