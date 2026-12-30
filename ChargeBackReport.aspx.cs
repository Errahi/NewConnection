using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using System.Globalization;
using System.Net;
using Microsoft.Reporting.WebForms;
using System.Security.Principal;
using DatabaseLayer.Conn;

public partial class ChargeBackReport : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection conn = new SqlConnection();
    static HttpWebRequest request;
    static String username = "username";
    static String password = "password";
    static String senderid = "senderid";
    static String message = "message";
    static String mobileNo = "9856XXXXX";
    static String scheduledTime = "20110819 13:26:00";


    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            conn = dbConnection.GetConnection();

            hdnType.Value = Session["OfficeType"].ToString();
            hdnCircleCode.Value = Session["CircleOffice"].ToString();
            hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
            hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();

            UserName = Session["UserName"].ToString();
            ApplicationName = Session["Name"].ToString();
            if (!Page.IsPostBack)
            {
                bindchargeback();
            }
            else
            {
                //BindCircleSubDiv();
            }
            if (hdnType.Value == "16")
            {
                A1.Visible = false;
                lnkHome.HRef = "javascript:void(0)";
            }
            else
            {
                A1.Visible = true;
            }
            if (Request.QueryString["t"] != null)
            {
                dbType.Value = Convert.ToString(Request.QueryString["t"]);
            }
            if (ApplicationName == "DAKSHIN")
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
            }
            else
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            }
            GetLastLogin();
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }

    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }
    private void bindchargeback()
    {
        string DatabaseName1 = "";
        if (Session["AreaType"].ToString() == "1")
        {
            string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            conn = new SqlConnection(Databasename);
            DatabaseName1 = "uhdemotestapplicationform";
        }
        else if (Session["AreaType"].ToString() == "2")
        {
            string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            conn = new SqlConnection(Databasename);
            DatabaseName1 = "dhDemoTestApplicationForm";
        }

       

        ReportViewer1.Visible = true;
        string con = System.Configuration.ConfigurationManager.AppSettings["reportsource"];
        ReportViewer1.ServerReport.ReportServerUrl = new Uri(con);
        ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;



        ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptChargeBackReport";//ConsumerTracking
        List<ReportParameter> parms = new List<ReportParameter>();
        parms.Add(new ReportParameter("DatabaseName", DatabaseName1));
        parms.Add(new ReportParameter("circleID", Session["CircleOffice"].ToString()));
        parms.Add(new ReportParameter("DivisonOffice", Session["DivisonOffice"].ToString()));
        parms.Add(new ReportParameter("SubdivisionId", Session["SubDivisionOffice"].ToString()));
        //parms.Add(new ReportParameter("ToDate", ToDate));
        ReportViewer1.ServerReport.SetParameters(parms);
        ReportViewer1.ServerReport.Refresh();


    }

    [Serializable]
    public sealed class MyReportServerCredentials :
        IReportServerCredentials
    {
        public WindowsIdentity ImpersonationUser
        {
            get
            {
                // Use the default Windows user.  Credentials will be
                // provided by the NetworkCredentials property.
                return null;
            }
        }

        public ICredentials NetworkCredentials
        {
            get
            {
                // Read the user information from the Web.config file.  
                // By reading the information on demand instead of 
                // storing it, the credentials will not be stored in 
                // session, reducing the vulnerable surface area to the
                // Web.config file, which can be secured with an ACL.

                // User name
                //string userName =
                //    ConfigurationManager.AppSettings
                //        ["MyReportViewerUser"];

                //string userName = System.Configuration.ConfigurationSettings.AppSettings["usrname"];
                string userName = ConfigurationManager.AppSettings["usrname"];
                if (string.IsNullOrEmpty(userName))
                    throw new Exception(
                        "Missing user name from web.config file");

                // Password
                //string password =
                //    ConfigurationManager.AppSettings
                //        ["MyReportViewerPassword"];

                string password = System.Configuration.ConfigurationSettings.AppSettings["password"];

                if (string.IsNullOrEmpty(password))
                    throw new Exception(
                        "Missing password from web.config file");

                // Domain

                //string domain =
                //    ConfigurationManager.AppSettings
                //        ["MyReportViewerDomain"];

                // string domain ="";

                //if (string.IsNullOrEmpty(domain))
                //    throw new Exception(
                //        "Missing domain from web.config file");

                return new NetworkCredential(userName, password, "");
            }
        }

        public bool GetFormsCredentials(out Cookie authCookie,
                    out string userName, out string password,
                    out string authority)
        {
            authCookie = null;
            userName = null;
            password = null;
            authority = null;

            // Not using form credentials
            return false;
        }


    }


   
}