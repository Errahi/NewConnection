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

public partial class CompleteConsumerTracking : System.Web.UI.Page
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
            if (ApplicationName == "DAKSHIN")
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
            }
            else
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            }
            GetLastLogin();

            if (!IsPostBack)
            {

            }
            else
            {

            }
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
    protected void btnSearchSummary_Click(object sender, EventArgs e)
    {
        rptCompleteConsumerTracking.Visible = true;
        string con = System.Configuration.ConfigurationSettings.AppSettings["reportsource"];
        rptCompleteConsumerTracking.ServerReport.ReportServerUrl = new Uri(con);
        rptCompleteConsumerTracking.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        rptCompleteConsumerTracking.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;

        string FromDate = string.Empty;// DateTime.ParseExact(txtStartDate.Text == "" ? "01-01-1900" : txtStartDate.Text, "dd-MM-yyyy", null).ToString("dd/MM/yyyy");
        string ToDate = string.Empty; //DateTime.ParseExact(txtEndDate.Text == "" ? "01-01-1900" : txtEndDate.Text, "dd-MM-yyyy", null).ToString("dd/MM/yyyy");
        if (string.IsNullOrEmpty(txtStartDate.Text.Trim()))
        {

            FromDate = DateTime.Today.AddMonths(-6).ToString("dd/MM/yyyy");
        }


        else
        {
            string StartDate1 = txtStartDate.Text.Trim();
            string[] stdate = StartDate1.Split('-');
            string StartDate = stdate[0] + "/" + stdate[1] + "/" + stdate[2];
            FromDate = DateTime.ParseExact(StartDate, "dd/MM/yyyy", CultureInfo.InvariantCulture).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
        }
        if (string.IsNullOrEmpty(txtEndDate.Text.Trim()))
        {
            ToDate = DateTime.Today.ToString("dd/MM/yyyy");
        }
        else
        {
            string EndDate1 = txtEndDate.Text.Trim();
            string[] enddate = EndDate1.Split('-');
            string EndDate = enddate[0] + "/" + enddate[1] + "/" + enddate[2];
            ToDate = DateTime.ParseExact(EndDate, "dd/MM/yyyy", CultureInfo.InvariantCulture).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);
        }
            

            rptCompleteConsumerTracking.ServerReport.ReportPath = "/UHVNL/ConsumerTrackingNewFullProject";//ConsumerTracking
            List<ReportParameter> parms = new List<ReportParameter>();
            parms.Add(new ReportParameter("FromDate", FromDate));
            parms.Add(new ReportParameter("ToDate", ToDate));
            parms.Add(new ReportParameter("Status", ddlFilterBy.SelectedValue));
            parms.Add(new ReportParameter("SubDivCode", Session["SubDivisionOffice"].ToString()));
            parms.Add(new ReportParameter("CircleCode", Session["CircleOffice"].ToString()));
            parms.Add(new ReportParameter("Type", Session["OfficeType"].ToString()));

            rptCompleteConsumerTracking.ServerReport.SetParameters(parms);
            rptCompleteConsumerTracking.ServerReport.Refresh();
        //}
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