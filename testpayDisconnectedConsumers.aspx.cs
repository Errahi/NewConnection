using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Cryptography;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using Microsoft.ApplicationBlocks.Data;using DatabaseLayer.Conn;
using System.Threading;
public partial class testpayDisconnectedConsumers : System.Web.UI.Page
{

    static Random random = new Random();
    public string PrincipalAmount = string.Empty;
    //  common objcommon = new common();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["name"] != null)
        {
            string Circle = Request.QueryString["Circle"];
            String registrationNUmber = Request.QueryString["name"];
            PrincipalAmount = Request.QueryString["PrincipalAmount"].ToString();
            PaymentGatewayRequest(registrationNUmber, Circle);
        }
        else
        {

        }

    }
    #region HMAC
    public string GetHMACSHA256(string text, string key)
    {
        UTF8Encoding encoder = new UTF8Encoding();

        byte[] hashValue;
        byte[] keybyt = encoder.GetBytes(key);
        byte[] message = encoder.GetBytes(text);

        HMACSHA256 hashString = new HMACSHA256(keybyt);
        string hex = "";

        hashValue = hashString.ComputeHash(message);
        foreach (byte x in hashValue)
        {
            hex += String.Format("{0:x2}", x);
        }
        return hex;
    }

    #endregion




    #region Payment Gateway Request

    /// <summary>
    /// Request for Payment Gateway Page.
    /// </summary>
    public void PaymentGatewayRequest(String registrationNUmber, string circle)
    {
        #region Properties
        SqlConnection con = new SqlConnection();
        DataSet dsData = new DataSet();
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
         string Amount = "";




            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "PayPrincipalAmount")
            {
                dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_get_GetPrincipalAmountofDisconnectedConnection", new SqlParameter("@AccountNo", registrationNUmber));
            }



            //dbConnection.Dispose(con);

            string MerchantID = ConfigurationManager.AppSettings["MerchantID"].ToString();
            string SecurityID = ConfigurationManager.AppSettings["SecurityID"].ToString();
            string ReturnURL = ConfigurationManager.AppSettings["ReturnURL"].ToString();

            DateTime merchant_receipt_date = DateTime.Now;
        //string AccountNumber = (dsData.Tables[0].Rows[0][1]).ToString() + "_" + merchant_receipt_date.Year.ToString().PadLeft(4, '0') + merchant_receipt_date.Month.ToString().PadLeft(2, '0') + merchant_receipt_date.Day.ToString().PadLeft(2, '0') + merchant_receipt_date.Hour.ToString().PadLeft(2, '0') + merchant_receipt_date.Minute.ToString().PadLeft(2, '0') + merchant_receipt_date.Second.ToString().PadLeft(2, '0') + merchant_receipt_date.Millisecond.ToString().PadLeft(4, '0');
        string AccountNumber = (dsData.Tables[0].Rows[0]["ApplicationNumber"]).ToString();
        string RegistrationNumber = (dsData.Tables[0].Rows[0]["RegistrationNumber"]).ToString();
            string AdditionalInfo1 = dsData.Tables[0].Rows[0][5].ToString();
            string AdditionalInfo2 = dsData.Tables[0].Rows[0][6].ToString();
            string AdditionalInfo3 = dsData.Tables[0].Rows[0][1].ToString();
            string AdditionalInfo4 = "14";
            string Consumername, applicationMode, Load, category, sdocode;
            Consumername = (dsData.Tables[0].Rows[0]["Name"]).ToString();
            applicationMode = (dsData.Tables[0].Rows[0]["applicationMode"]).ToString();
            Load = (dsData.Tables[0].Rows[0]["Load"]).ToString();
            category = (dsData.Tables[0].Rows[0]["category"]).ToString();
            sdocode = (dsData.Tables[0].Rows[0]["sdocode"]).ToString();
        if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "PayPrincipalAmount")
            {
                AdditionalInfo4 = "14";
                Amount = PrincipalAmount;
            
            }
        Amount = System.Math.Round(Convert.ToDouble(Amount)).ToString();

        //string Amount = "0.00";
        /// Demand Notice Payment




        //string AdditionalInfo1 = "9087898767";
        //string AdditionalInfo2 = "ashish.sharma@weexcelindia.com";
        //string AdditionalInfo3 = "a11-1215-37";
        //string AdditionalInfo4 = "1.0";
        // String PaymentResponseID = "859445454";
        //"MerchantID|CustomerID|NA|TxnAmount|NA|NA|NA|CurrencyType|NA|TypeField1|SecurityID|NA|NA|TypeField2|NA|NA|NA|NA|NA|NA|NA|RU";
        // string data = MerchantID + "|" + AccountNumber + "|NA|" + Amount + "|NA|NA|NA|INR|NA|R|" + SecurityID + "|NA|NA|F|" + RegistrationNumber + "|NA|NA|NA|NA|NA|NA|" + ReturnURL;
        string RequestTime = DateTime.Now.ToString("yyyyMMddHHmmss");
            string data = MerchantID + "|" + AccountNumber + "|NA|" + Amount + "|NA|NA|NA|INR|NA|R|" + SecurityID + "|NA|NA|F|" + RegistrationNumber + "|" + AdditionalInfo1 + "|" + AdditionalInfo2 + "|" + AdditionalInfo3 + "|" + AdditionalInfo4 + "|NA|NA|" + ReturnURL;
            string hash = String.Empty;
            string PaymentURL = ConfigurationManager.AppSettings["PaymentURL"].ToString();
            string CheckSumKey = ConfigurationManager.AppSettings["CheckSumKey"].ToString();
            hash = GetHMACSHA256(data, CheckSumKey); //Use hash to send in CheckSum
            data = data + "|" + hash.ToUpper();
            const string FORMNAME = "Form2";
            const string METHOD = "POST";
            //SaveBilldeskRequest(MerchantID, AccountNumber, Amount, RegistrationNumber, AdditionalInfo1, AdditionalInfo2, AdditionalInfo3, AdditionalInfo4, hash.ToUpper(), RequestTime, data);

        string response = PostData("https://epayment.dhbvn.org.in/nonenergyapi.aspx", RegistrationNumber, AccountNumber, Amount, Consumername, applicationMode, Load, category, sdocode, AdditionalInfo4);
        Response.Write(response);
        #endregion

        //#region Post request to Bill Desk

        //HttpContext.Current.Response.Clear();
        //    HttpContext.Current.Response.Write("");
        //    HttpContext.Current.Response.Write("<html><head>");
        //    HttpContext.Current.Response.Write(String.Format("</head><body onload=document.{0}.submit()>", FORMNAME));
        //    HttpContext.Current.Response.Write(String.Format("<form name={0} method={1} action={2} >", FORMNAME, METHOD, PaymentURL));
        //    HttpContext.Current.Response.Write("<input type='hidden' name='MerchantID' value='" + MerchantID + "'> ");
        //    HttpContext.Current.Response.Write("<input type='hidden' name='CustomerID' value='" + AccountNumber + "'>");
        //    HttpContext.Current.Response.Write("<input type='hidden' name='TxnAmount' value='" + Amount + "'>");
        //    HttpContext.Current.Response.Write("<input type='hidden'name='CurrencyType' value='INR'>");
        //    HttpContext.Current.Response.Write("<input type='hidden' name='TypeField1' value='1'>");
        //    HttpContext.Current.Response.Write("<input type='hidden' name='SecurityID' value='" + SecurityID + "'>");
        //    HttpContext.Current.Response.Write("<input type='hidden' name='TypeField2' value='" + "F" + "'> ");
        //    HttpContext.Current.Response.Write("<input type='hidden' name='AdditionalInfo1' value='" + RegistrationNumber + "'> ");
        //    HttpContext.Current.Response.Write("<input type='hidden' name='RU' value='" + ReturnURL + "'> ");
        //    HttpContext.Current.Response.Write("<input type='hidden' id='msg' name='msg' value='" + data + "'> ");
        //    HttpContext.Current.Response.Write("</form>");
        //    HttpContext.Current.Response.Write("</body></html>");
        //    HttpContext.Current.Response.End();

        //    #endregion
    }


    static object locker = new object();
    static string Generate15UniqueDigits()
    {
        lock (locker)
        {
            Thread.Sleep(100);
            return DateTime.Now.ToString("yyyyMMddHHmmssfff");
        }
    }



    private static String PostData(string url, String registrationno, String customerid, String amount, string Consumername, string applicationMode, string Load, string category, string sdocode, string AdditionalInfo4)
    {
        string formID = "PostForm";
        StringBuilder strForm = new StringBuilder();
        strForm.Append("<form id=\"" + formID + "\" name=\"" +
                       formID + "\" action=\"" + url +
                       "\" method=\"POST\">");

        strForm.Append("<input type=\"hidden\" name=\"registrationno\" value=\"" + registrationno + "\">");
        strForm.Append("<input type=\"hidden\" name=\"customerid\" value=\"" + customerid + "\">");
        strForm.Append("<input type=\"hidden\" name=\"amount\" value=\"" + amount + "\">");
        strForm.Append("<input type=\"hidden\" name=\"caseid\" value=\"" + AdditionalInfo4 + "\">");


        strForm.Append("<input type=\"hidden\" name=\"Consumername\" value=\"" + Consumername + "\">");

        strForm.Append("<input type=\"hidden\" name=\"applicationMode\" value=\"" + applicationMode + "\">");
        strForm.Append("<input type=\"hidden\" name=\"Load\" value=\"" + Load + "\">");

        //if (AdditionalInfo4 == "1")
        //{
        //    strForm.Append("<input type=\"hidden\" name=\"acdFee\" value=\"" + acdFee + "\">");
        //    strForm.Append("<input type=\"hidden\" name=\"applicationFee\" value=\"" + applicationFee + "\">");
        //    strForm.Append("<input type=\"hidden\" name=\"OtherPayment\" value=\"" + OtherPayment + "\">");

        //}
        //else
        //{
        //    strForm.Append("<input type=\"hidden\" name=\"acdFee\" value=\"" + acdFee + "\">");
        //    strForm.Append("<input type=\"hidden\" name=\"applicationFee\" value=\"" + applicationFee + "\">");
        //    strForm.Append("<input type=\"hidden\" name=\"OtherPayment\" value=\"" + amount + "\">");

        //}


        strForm.Append("<input type=\"hidden\" name=\"category\" value=\"" + category + "\">");
        strForm.Append("<input type=\"hidden\" name=\"sdocode\" value=\"" + sdocode + "\">");
        strForm.Append("</form>");

        StringBuilder strScript = new StringBuilder();
        strScript.Append("<script language='javascript'>");
        strScript.Append("var v" + formID + " = document." +
                         formID + ";");
        strScript.Append("v" + formID + ".submit();");
        strScript.Append("</script>");

        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);


        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();



        int id = SqlHelper.ExecuteNonQuery(con, CommandType.StoredProcedure, "spbilldeskpostdata", new SqlParameter("@registrationNumber", registrationno),
        new SqlParameter("@customerid", customerid),
        new SqlParameter("@postdata", strForm.ToString() + strScript.ToString())

        );

        return strForm.ToString() + strScript.ToString();
    }




    public void SaveBilldeskRequest(string merchantID, string accountNumber, string amount, string registrationNumber, string additionalInfo1, string additionalInfo2, string additionalInfo3, string additionalInfo4, string checksumkey, string RequestTime, string data)
    {

        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);

        try
        {

            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();



            int id = SqlHelper.ExecuteNonQuery(con, CommandType.StoredProcedure, "SaveBilldeskRequest",
            new SqlParameter("@MerchantID", merchantID),
            new SqlParameter("@CustomerID", accountNumber),
            new SqlParameter("@RegistrationNumber", registrationNumber),
            new SqlParameter("@MobileNo", additionalInfo1),
            new SqlParameter("@ApplicationNumber", additionalInfo3),
            new SqlParameter("@AdditionalInfo4", additionalInfo4),
            new SqlParameter("@CheckSumKey", checksumkey),
            new SqlParameter("@RequestTime", RequestTime),
            new SqlParameter("@RequestString", data)
            );

            //dbConnection.Dispose(con);
        }

        catch (Exception ex)
        {
            //dbConnection.Dispose(con);
        }

        finally
        {

        }

    }


    #endregion
    protected void btn_Click(object sender, EventArgs e)
    {

    }
}