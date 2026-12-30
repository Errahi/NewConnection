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
using Microsoft.ApplicationBlocks.Data;
using System.Threading;
public partial class testpay : System.Web.UI.Page
{

    static Random random = new Random();
    public string EnergyEfficentPumnpCharges = string.Empty;
    //  common objcommon = new common();
    protected void Page_Load(object sender, EventArgs e)
    {
        //Response.Redirect("Login.aspx");
        if (Request.QueryString["name"] == null)
        {
            if (Request.QueryString["REGNO"] != null)
            {
                string reg_no = Request.QueryString["REGNO"];
                REGNO.Value = reg_no;
                string Circle = Request.QueryString["Circle"];
                CSCPayment(reg_no, Circle);
                // TransLogSubmit1(reg_no, Circle);
            }
            else
            {
                string Circle = Request.QueryString["Circle"];
                String registrationNUmber = Request.QueryString["id"];
                PaymentGatewayRequest(registrationNUmber, Circle);
            }
        }
        else
        {
            if (Request.QueryString["PumpCharges"] != null)
            {
                EnergyEfficentPumnpCharges = Request.QueryString["PumpCharges"].ToString();
                String registrationNUmber = Request.QueryString["name"];
                string Circle = Request.QueryString["Circle"];
                PaymentGatewayRequest(registrationNUmber, Circle);
            }
            else
            {
                String registrationNUmber = Request.QueryString["name"];
                string Circle = Request.QueryString["Circle"];
                PaymentGatewayRequest(registrationNUmber, Circle);
            }
        }

    }
    protected void CSCPayment(string registrationNUmber, string circle)
    {
        String smer = string.Empty;
        if (Convert.ToInt32(circle) < 111)
            smer = "UHBVNSER";
        else
            smer = "DHBVNSER";
        string connStr = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
        SqlConnection con = new SqlConnection();
        SqlCommand cmd = null;
        SqlTransaction trans = null;
        try
        {
            //con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);

            if (Convert.ToInt32(circle) > 110)
            {
                //string Databasename = HttpContext.Current.Session["Databasename"].ToString();
                con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);
            }

            else
            {

                //string Databasename = HttpContext.Current.Session["Databasename"].ToString();
                con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
                // con = new SqlConnection(Databasename);
            }




            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();




            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_get_databilldesk", new SqlParameter("@registrationNumber", registrationNUmber));


            // obj = new OnlinePaymentBLL();
            string MerchantID = ConfigurationManager.AppSettings["MerchantID"].ToString();
            string SecurityID = ConfigurationManager.AppSettings["SecurityID"].ToString();
            string ReturnURL = ConfigurationManager.AppSettings["ReturnURL"].ToString();
            //DataSet Studentinfo = obj.FetchStudentChallanFEE(Session["StudentID"].ToString());

            //string Amount = (dsData.Tables[0].Rows[0][2]).ToString();
            //   string Amount = "2.00";
            //string AccountNumber = "67868767";




            string AccountNumber = (dsData.Tables[0].Rows[0][1]).ToString();
            string RegistrationNumber = (dsData.Tables[0].Rows[0][0]).ToString();
            string AdditionalInfo1 = dsData.Tables[0].Rows[0]["NewConnReConnection"].ToString();
            string Amount = "0.00";
            if (Convert.ToInt32(circle) < 111)
                Amount = (dsData.Tables[0].Rows[0][2]).ToString();
            //Amount = "1";
            DateTime tn = DateTime.Now;
            string RegNo = tn.ToString("yyyyMMddhhmmss");

            Session["REGNO"] = registrationNUmber;
            string vid = Convert.ToString(Session["vid"]);
            string mrtxid = "UHDHS" + RegNo + random.Next(10000, 99999);
            //string mrtxid = "UHDHS20161014191135";
            string KeyValue = ConfigurationManager.AppSettings["KeyValue"].ToString();// This your PG Key Value configured in Staging PG.

            string mid = "UHBVN_DHBVN_Services";//This is your MID which is configured in staging PG.
            //string mid = "UHBVN_Complaints";
            string mitem = AdditionalInfo1 + ' ' + AccountNumber;//This is your MITEM which is configured in staging PG.
            // string otherval = lblOMTID.Text;
            // DateTime tn = DateTime.Now;
            string notherval = AccountNumber;//This is your MRTXID(this value is created by you as per requirement or application point of view)
            //  HDNMTRXID.Value = mrtxid;
            //Encrypt these request parameter and send to PG
            byte[] array = System.Text.Encoding.UTF8.GetBytes(KeyValue);

            string enmtrxid = EncryptDecryptPG.EncryptDecrypt.Encrypt(mrtxid, array);
            string enfee = EncryptDecryptPG.EncryptDecrypt.Encrypt(Convert.ToString(Amount), array);
            string enmitem = EncryptDecryptPG.EncryptDecrypt.Encrypt(mitem, array);
            string enotherval = EncryptDecryptPG.EncryptDecrypt.Encrypt(AccountNumber, array);
            string enomtid = EncryptDecryptPG.EncryptDecrypt.Encrypt(vid, array);
            RemotePost myremotepost = new RemotePost();
            myremotepost.Url = ConfigurationManager.AppSettings["CSCURL"].ToString();
            myremotepost.Add("mtrxid", enmtrxid);
            myremotepost.Add("mid", "UHBVN_DHBVN_Services");
            myremotepost.Add("mitem", enmitem);
            myremotepost.Add("amount", enfee);
            myremotepost.Add("Othervals", enotherval);
            myremotepost.Add("omitid", enomtid);
            myremotepost.Add("smer", smer);
            myremotepost.Post();
        }
        catch (Exception ee)
        {
            string msg = ee.Message;
        }
        finally
        {
            con.Close();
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






    /// <summary>
    /// Request for Payment Gateway Page.
    /// </summary>
    public void PaymentGatewayRequest(String registrationNUmber, string circle)
    {
       
        SqlConnection con = new SqlConnection();
        DataSet dsData = new DataSet();
        //con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);


        //DHBVN Payment
        if (Convert.ToInt32(circle) > 110)
        {


            string Amount, AdditionalInfo4;
            if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "Other")
            {
                AdditionalInfo4 = "4";
            }
            else
            {

                if (Request.QueryString["name"] == null)
                {
                    AdditionalInfo4 = "3";
                }

                else if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "ReconnNewMeter")
                {
                    AdditionalInfo4 = "5";
                }
                ///AP Energy Efficient Pump Charges Payment When Track 
                else if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "EnergyEfficentChargesOnline")
                {
                    AdditionalInfo4 = "7";
                }

                ///AP Energy Efficient Pump Charges Offline Payment When Track 
                else if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "EnergyEfficentChargesOffline")
                {
                    AdditionalInfo4 = "8";
                }

                else
                {
                    AdditionalInfo4 = "1";
                }
            }




            con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);
            //string PaymentURL = ConfigurationManager.AppSettings["PaymentURLDh"].ToString();





            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();


            if (AdditionalInfo4 == "8")
            {
                dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_get_APDataBilldesk", new SqlParameter("@id", registrationNUmber));
            }

            else
            {
                dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "usp_get_databilldesknew1", new SqlParameter("@registrationNumber", registrationNUmber));
            }


            string BillTrid = DateTime.Now.ToString("yyyyMMddHHmmssfff");


            string AccountNumber = (dsData.Tables[0].Rows[0][1]).ToString();
            string RegistrationNumber = BillTrid.ToString();
            string AdditionalInfo1 = dsData.Tables[0].Rows[0][5].ToString();
            string AdditionalInfo2 = dsData.Tables[0].Rows[0][6].ToString();
            string AdditionalInfo3 = dsData.Tables[0].Rows[0][1].ToString();

            string Consumername, applicationMode, Load, OtherPayment, category, sdocode, ReconnectionCharges;
            string PumpCharges = "0";
            Consumername = (dsData.Tables[0].Rows[0]["Name"]).ToString();

            applicationMode = (dsData.Tables[0].Rows[0]["NewConnReConnection"]).ToString();
            Load = (dsData.Tables[0].Rows[0]["ConnectedLoad"]).ToString();
            ReconnectionCharges = (dsData.Tables[0].Rows[0]["ReconnNewMeterCharges"]).ToString().Replace(".00", "");
            category = (dsData.Tables[0].Rows[0]["CategoryConnection"]).ToString();
            sdocode = (dsData.Tables[0].Rows[0]["SubDivision"]).ToString();
            OtherPayment = (dsData.Tables[0].Rows[0]["Other"]).ToString().Replace(".00", "");

            if (AdditionalInfo4 == "7")
            {
                PumpCharges = EnergyEfficentPumnpCharges.ToString().Replace(".00", "");
            }

            else if (AdditionalInfo4 == "8")
            {
                //PumpCharges = "1";
                PumpCharges = EnergyEfficentPumnpCharges.ToString().Replace(".00", "");
            }

            if (Request.QueryString["name"] == null)
            {

                // For Demand Notice Paymnet
                AdditionalInfo4 = "3";
                Amount = (dsData.Tables[0].Rows[0][7]).ToString().Replace(".00", "");
                //Amount = "2";
            }
            else
            {
                /// Initial Payment While Applying
                if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "0")
                {
                    AdditionalInfo4 = "1";
                    Amount = dsData.Tables[0].Rows[0][2].ToString().Replace(".00", "");
                    OtherPayment = "0";
                }

                /// Additional Payment
                else if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "Other")
                {
                    AdditionalInfo4 = "4";
                    Amount = OtherPayment;

                }

                 ////ReconnectionCharges Payment When Track 
                else if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "ReconnNewMeter")
                {
                    AdditionalInfo4 = "5";
                    Amount = ReconnectionCharges;

                }

                     ///AP Energy Efficient Pump Charges Payment When Track 
                else if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "EnergyEfficentChargesOnline")
                {
                    AdditionalInfo4 = "7";
                    Amount = PumpCharges;
                }

                ///AP Energy Efficient Pump Charges Offline Payment When Track 
                else if (Request.QueryString["Demand"].ToString().Replace(".00", "") == "EnergyEfficentChargesOffline")
                {
                    AdditionalInfo4 = "8";
                    Amount = PumpCharges;
                }

                ////Initial Payment When Track 
                else
                {
                    Amount = Request.QueryString["Demand"].ToString().Replace(".00", "");
                    OtherPayment = Amount;

                }
                //Amount = "2";
            }


            string response = PostData("https://epayment.dhbvn.org.in/nonenergyapi.aspx", RegistrationNumber, AccountNumber, Amount, Consumername, applicationMode, Load, category, sdocode, AdditionalInfo4,Lastpaymentdate);
            Response.Write(response);
        }

        else
        {
            Response.Redirect("Login.aspx");
        }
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

    //private static String PostData(string url, String registrationno, String customerid, String amount)
    //{
    //    string formID = "PostForm";
    //    StringBuilder strForm = new StringBuilder();
    //    strForm.Append("<form id=\"" + formID + "\" name=\"" +
    //                   formID + "\" action=\"" + url +
    //                   "\" method=\"POST\">");

    //    strForm.Append("<input type=\"hidden\" name=\"registrationno\" value=\"" + registrationno + "\">");
    //    strForm.Append("<input type=\"hidden\" name=\"customerid\" value=\"" + customerid + "\">");
    //    strForm.Append("<input type=\"hidden\" name=\"amount\" value=\"" + amount + "\">");
    //    strForm.Append("<input type=\"hidden\" name=\"caseid\" value=\"" + 1 + "\">");
    //    strForm.Append("</form>");

    //    StringBuilder strScript = new StringBuilder();
    //    strScript.Append("<script language='javascript'>");
    //    strScript.Append("var v" + formID + " = document." +
    //                     formID + ";");
    //    strScript.Append("v" + formID + ".submit();");
    //    strScript.Append("</script>");

    //    return strForm.ToString() + strScript.ToString();
    //}



  
    protected void btn_Click(object sender, EventArgs e)
    {

    }
}