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

public partial class RptApplicationWisePayment : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            con = dbConnection.GetConnection();

            hdnType.Value = Session["OfficeType"].ToString();
            hdnCircleCode.Value = Session["CircleOffice"].ToString();
            hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
            hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();

            UserName = Session["UserName"].ToString();
            ApplicationName = Session["Name"].ToString();
            if (!Page.IsPostBack)
            {
                //BindCircleSubDiv();
               // BindCircleWiseDivision(0);
               // BindSubdivision(0);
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
            Response.Redirect("logout.aspx", true);
        }
    }

    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }

    protected void btnSearchSummary_Click(object sender, EventArgs e)
    {
        try
        {
            string DBName = string.Empty;

            if (Session["AreaType"].ToString() == "1")
            {
                DBName = "UhDemoTestApplicationForm";
            }
            else if (Session["AreaType"].ToString() == "2")
            {
                DBName = "dhdemotestapplicationform";
            }

            ReportViewer1.Visible = true;
            string con = System.Configuration.ConfigurationManager.AppSettings["reportsource"];
            ReportViewer1.ServerReport.ReportServerUrl = new Uri(con);
            ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
            ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
            CultureInfo culture = CultureInfo.InvariantCulture; // Use the invariant culture to ensure consistency
            string from_Date = DateTime.ParseExact(txtConnFromDate.Value.Trim(), "dd-MM-yyyy", null).ToString("yyyy-MM-dd");
            //string to_Date = DateTime.ParseExact(txtConnToDate.Value.Trim(), "dd-MM-yyyy", null).ToString("yyyy-MM-dd");
            ReportViewer1.ServerReport.ReportPath = "/UHVNL/BulkPaymentMisReport";//ConsumerTracking
            List<ReportParameter> parms = new List<ReportParameter>();
            parms.Add(new ReportParameter("StatementType", "3"));
            parms.Add(new ReportParameter("from_Date", from_Date));
            parms.Add(new ReportParameter("to_Date", "2023-10-01"));


            ReportViewer1.ServerReport.SetParameters(parms);
            ReportViewer1.ServerReport.Refresh();
        }
        catch (Exception ex)
        { dbConnection.Dispose(con); }

    }

    [Serializable]
    public sealed class MyReportServerCredentials : IReportServerCredentials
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