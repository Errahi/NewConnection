using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;
using System.Configuration;
using DatabaseLayer.Conn;
using System.Globalization;
using System.Net;
using System.Security.Principal;
using Microsoft.Reporting.WebForms;
using Citizen.EncriptDataRepository;
using System.Web.Script.Serialization;

public partial class ApplicantTracking : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        
        td_lblOTP.Visible = false;
        td_txtOTP.Visible = false;
        btnVerifyOTP.Visible = false;

        //if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        //{
            

        //    hdnType.Value = Session["OfficeType"].ToString();
        //    hdnCircleCode.Value = Session["CircleOffice"].ToString();
        //    hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
        //    hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();

        //    UserName = Session["UserName"].ToString();
        //    ApplicationName = Session["Name"].ToString();
            
            
        //    if (ApplicationName == "DAKSHIN")
        //    {
        //        Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
        //    }
        //    else
        //    {
        //        Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
        //    }
        //    GetLastLogin();
        //}
        //else
        //{
        //    //Response.Redirect("Login", true);
        //}
    }

    public void GetLastLogin()
    {
       // spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }

    protected void btnCheckMobile(object sender, EventArgs e)
    {
        try
        {
            if (txtApplicationNumber.Text == "")
            {
                throw new Exception("Please enter application number.");
            }
            else {
                String app=GetMobileNoByApplicationNumberNew(txtApplicationNumber.Text);
                if (app != "0" && app.Length == 10)
                {
                    td_lblOTP.Visible = true;
                    td_txtOTP.Visible = true;
                    btnVerifyOTP.Visible = true;
                    td_lblRegisterApplicationNo.Visible = false;
                    td_txtRegisterApplicationNo.Visible = false;
                    btnsendOTP.Visible = false;
                }
            }
        }
        catch (Exception ex)
        { }

    }
    protected void btn_VerifyOTP(object sender, EventArgs e)
    {
        try
        {
            if (txtApplicationNumber.Text == "")
            {
                throw new Exception("Please enter application number.");
            }
            else if (txtOTP.Text == "")
            {
                throw new Exception("Please enter valid OTP sent to registered mobile number.");
            }
            else
            {
                string map = VerifyOTPForTrackingNew(txtApplicationNumber.Text, txtOTP.Text);
                if (map == "0")
                {
                    Page.ClientScript.RegisterStartupScript(this.GetType(), "CallMyFunction", "alert('Invalid OTP. Please try again.')", true);
                }
                else
                {
                    string encry = AESEncrytDecry.EncryptStringAES("Type=1&ApplicationNo="+txtApplicationNumber.Text+ "&t=dh");
                    Response.Redirect("ConnectionConsumerDashBoard.aspx?"+ encry);
                  //  Page.ClientScript.RegisterStartupScript(this.GetType(), "CallMyFunction", "appcall('" + txtApplicationNumber.Text + "')", true);
                }
            }
        }
        catch (Exception ex)
        { }

    }
    public string GetMobileNoByApplicationNumberNew(string ApplicationNumber)
    {

        string Resultdata = string.Empty;
        string enpassword = "";
        string ApplicationCode = "";
        string DepartmentName = "";
        string DepartmentCode = "";
        string ServiceCode = "";
        System.Text.StringBuilder strCities = new System.Text.StringBuilder();
        string NewGeneratedOTP = GenerateOTP();

        con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
        try
        {

            SqlParameter[] DemandNoticeRollbackParams = {
              new SqlParameter("@ApplicationNumber",ApplicationNumber),
              new SqlParameter("@OTP",NewGeneratedOTP)
          };

            SqlDataReader mySqlDataReader = SqlHelper.ExecuteReader(con, CommandType.StoredProcedure, "GetPhoneNumberByApplicationNo", DemandNoticeRollbackParams);

            while (mySqlDataReader.Read())
            {
                Resultdata = Convert.ToString(mySqlDataReader["ret"]);
            }

            mySqlDataReader.Close();
            if (Resultdata != "0" && Resultdata.Length == 10)
            {
                SendSMSForApplicantTracking(Resultdata, NewGeneratedOTP, ApplicationNumber);
            }

        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        finally
        {
            dbConnection.Dispose(con);
        }
        return Resultdata;
    }
    public static string GenerateOTP()
    {
        string OTP = string.Empty;
        Random r = new Random();
        int k = r.Next(1001, 999999);
        OTP = k.ToString();
        return OTP;
    }
    public void SendSMSForApplicantTracking(string mobileno, string NewGeneratedOTP, string ApplicationNumber)
    {
        try
        {
            string enpassword = "";
            EncryptionDecryption encrydcry = new EncryptionDecryption();
            string strurl = "http://164.100.137.133:8080/SaralSMSAPI/api/SaralSMS/SendEngOTPMsg";
            System.Text.StringBuilder strCitiesNew = new System.Text.StringBuilder();
            string EmailID = string.Empty;
            string paraencode = string.Empty;
            string ApplicationCode = "";
            string DepartmentName = "";
            string DepartmentCode = "";
            string ServiceCode = "";
            string TemplateID = "";
            string IsOTPMsg = "N";
            string IsDeliveryRspnce = "Y";

            ApplicationCode = "37";
            DepartmentName = "DAKSHIN HARYANA BIJLI VITRAN NIGAM";
            DepartmentCode = "DHV";
            enpassword = "rKi@Cm35%)";
            ServiceCode = "2";
            TemplateID = "1407161967790186792";
            //Krishna
            //string msg = "OTP to authenticate applicant for tracking online electricity connection" + " is " + NewGeneratedOTP + "";
            //string msg = "OTP to authenticate applicant for tracking online electricity connection is :" + NewGeneratedOTP + "";
            string msg = "OTP to authenticate applicant for tracking online electricity connection is " + NewGeneratedOTP + "";

            strCitiesNew.Append("{");
            strCitiesNew.Append("\"FileReferenceNo\":\"" + ApplicationNumber + "\",");
            strCitiesNew.Append("\"ApplicationCode\":\"" + ApplicationCode + "\",");
            strCitiesNew.Append("\"ServiceCode\":\"" + ServiceCode + "\",");
            strCitiesNew.Append("\"MobileNo\":\"" + mobileno + "\",");
            strCitiesNew.Append("\"SMSText\":\"" + msg + "\",");
            strCitiesNew.Append("\"TemplateID\":\"" + TemplateID + "\",");
            strCitiesNew.Append("\"IsOTPMsg\":\"" + IsOTPMsg + "\",");
            strCitiesNew.Append("\"IsDeliveryRspnce\":\"" + IsDeliveryRspnce + "\"");
            strCitiesNew.Append("}");

            var httpWebRequest = (HttpWebRequest)WebRequest.Create(strurl);
            httpWebRequest.ContentType = "application/json";
            httpWebRequest.Method = "POST";
            paraencode = encrydcry.EncryptKey(strCitiesNew.ToString(), enpassword);
            httpWebRequest.Headers.Add("DeptCode", DepartmentCode);   // Add your DeptCode
            httpWebRequest.Headers.Add("InputParameters", paraencode);

            using (var streamWriter = new StreamWriter(httpWebRequest.GetRequestStream()))
            {
                var httpResponse = httpWebRequest.GetResponse();
                using (var streamReader = new StreamReader(httpResponse.GetResponseStream()))
                {
                    if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
                        con.Open();
                    string result = streamReader.ReadToEnd();

                    LogWriter lw = new LogWriter(msg + "_" + result + "_OTP_SMSFor_ApplicationTracking");
                    JavaScriptSerializer js = new JavaScriptSerializer();
                    dynamic movie = js.Deserialize<dynamic>(result);
                }
            }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
    }

    public string VerifyOTPForTrackingNew(string ApplicationNumber, string OTP)
    {
        string Resultdata = string.Empty;
        System.Text.StringBuilder strCities = new System.Text.StringBuilder();

        string DB = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString.ToString();
        con = new SqlConnection(DB);
        try
        {

            SqlParameter[] DemandNoticeRollbackParams = {
              new SqlParameter("@ApplicationNumber",ApplicationNumber),
              new SqlParameter("@OTP",OTP)
          };

            SqlDataReader mySqlDataReader = SqlHelper.ExecuteReader(con, CommandType.StoredProcedure, "VerifyOTPForTracking", DemandNoticeRollbackParams);

            while (mySqlDataReader.Read())
            {
                Resultdata = Convert.ToString(mySqlDataReader["ret"]);
            }

            mySqlDataReader.Close();
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        finally
        {
            dbConnection.Dispose(con);
        }
        return Resultdata;
    }


}