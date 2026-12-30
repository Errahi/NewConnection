using System;
using System.Data;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Microsoft.Reporting.WebForms;
using System.Security.Principal;
using System.Net;
using System.IO;
using DatabaseLayer.Conn;
using Microsoft.ApplicationBlocks.Data;
using System.Security.Authentication;
using System.Net.Security;
using Microsoft.Reporting.WebForms;
using System.Collections.Generic;

public partial class PrintConnectionReport : System.Web.UI.Page
{
    public String strData = string.Empty;
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = new SqlConnection();
    protected void Page_Load(object sender, EventArgs e)
    {
      
        UserName = Session["UserName"].ToString();
        ApplicationName = Session["Name"].ToString();
        if (ApplicationName == "DAKSHIN")
        {
            Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
        }
        else
        {
            Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
        }

        SqlConnection con = new SqlConnection();
        if (Session["AreaType"].ToString() == "1")
        {
            string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            con = new SqlConnection(Databasename);

        }
        else if (Session["AreaType"].ToString() == "2")
        {
            string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            con = new SqlConnection(Databasename);


        }
        
        
        if (Page.IsPostBack == false)
        {
            if (Request.QueryString["RType"].ToString() == "NewCon")
            {
                string conNew;
                conNew = System.Configuration.ConfigurationSettings.AppSettings["reportsource"];
                ReportViewer1.ServerReport.ReportServerUrl = new Uri(conNew);
                ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
                ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
                ReportViewer1.ServerReport.ReportPath = "/UHVNL/SDOUHVNApplyFormNew"; //UHVNApplyForm
                List<ReportParameter> parms = new List<ReportParameter>();
                parms.Add(new ReportParameter("ID", Request.QueryString["ID"].ToString()));
                ReportViewer1.ServerReport.SetParameters(parms);
                ReportViewer1.ServerReport.Refresh();

            }
            //else if (Request.QueryString["RType"].ToString() == "NewConPrint")
            //{
            //    string conNew;
            //    conNew = System.Configuration.ConfigurationSettings.AppSettings["reportsource"];
            //    ReportViewer1.ServerReport.ReportServerUrl = new Uri(conNew);
            //    ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
            //    ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
            //    ReportViewer1.ServerReport.ReportPath = "/UHVNL/NewConnectionDetail";
            //    List<ReportParameter> parms = new List<ReportParameter>();
            //    parms.Add(new ReportParameter("RegistrationNumber", Request.QueryString["RegNum"].ToString()));
            //    ReportViewer1.ServerReport.SetParameters(parms);
            //    ReportViewer1.ServerReport.Refresh();
            //}
        }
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

        public bool GetFormsCredentials(out Cookie authCookie, out string userName, out string password, out string authority)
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