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

public partial class RptApplicationPendingAt : System.Web.UI.Page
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
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }
    protected void btn_export_Click(object sender, EventArgs e)
    {
        Response.Clear();
        Response.Buffer = true;
        Response.AddHeader("content-disposition", "attachment;filename=GridViewExport.xls");
        Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";

        using (StringWriter sw = new StringWriter())
        {
            using (HtmlTextWriter htw = new HtmlTextWriter(sw))
            {
                grdRpt.RenderControl(htw);
                Response.Output.Write(sw.ToString());
                Response.Flush();
                Response.End();
            }
        }
    }
    public override void VerifyRenderingInServerForm(Control control)
    {
        // Confirms that an HtmlForm control is rendered for the GridView control
    }
    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }
    protected void btn_submit_Click(object sender, EventArgs e)
    {
        DataSet ds = null;
        using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
        {
            if (con.State == ConnectionState.Closed)
                con.Open();


            string[] ss = txtApplicationNumber.Text.Replace("\r", "").Split('\n');
            string application_nos = "";
            foreach (string s in ss)
            {
                application_nos += "'" + s + "',";
            }

            if (!string.IsNullOrEmpty(application_nos))
            {
                application_nos = application_nos.Remove(application_nos.Length - 1);
               

                string queryString =
                    "SELECT " +
                    "   applicationnumber, " +
                    "   CASE " +
                    "       WHEN (AF.ApplicationStatus=1 OR AF.ApplicationStatus=0) AND ISNULL(IsTestingConnection,0)=0 AND ISNULL(DiscardConnectionStatus,0)=0 THEN 'New Application For Completeness' " +
                    "       WHEN AF.SiteverificationStatus=1 AND AF.ApplicationStatus=2 AND ISNULL(IsTestingConnection,0)=0 AND ISNULL(DiscardConnectionStatus,0)=0 THEN 'Site Verification' " +
                    "       WHEN (AF.SanctionLoadStatus=1 OR AF.SanctionLoadStatus=0) AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 AND ISNULL(IsTestingConnection,0)=0 AND ISNULL(DiscardConnectionStatus,0)=0 THEN 'Sanction of load & Estimate' " +
                    "       WHEN (AF.LoadApproved=1 OR AF.LoadApproved=0) AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 AND ISNULL(IsTestingConnection,0)=0 AND ISNULL(DiscardConnectionStatus,0)=0 THEN 'Issue of Demand Notice' " +
                    "       WHEN AF.TestReportStatus=1 AND AF.LoadApproved=2 AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 AND ISNULL(IsTestingConnection,0)=0 AND ISNULL(DiscardConnectionStatus,0)=0 THEN 'Compliance of Demand Notice & Test Report' " +
                    "       WHEN AF.CERequestStatus=1 AND AF.TestReportStatus=2 AND AF.LoadApproved=2 AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 AND ISNULL(IsTestingConnection,0)=0 AND ISNULL(DiscardConnectionStatus,0)=0 THEN 'CEI inspection' " +
                    "       WHEN SCOGenerateStatus=1 AND (CERequestStatus=0 OR CERequestStatus=2) AND AF.TestReportStatus=2 AND AF.LoadApproved=2 AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 AND ISNULL(IsTestingConnection,0)=0 AND ISNULL(DiscardConnectionStatus,0)=0 THEN 'Issue of Service connection order' " +
                    "       WHEN AF.Approved=1 AND AF.FinalApprovalStatus=1 AND SCOGenerateStatus=2 AND AF.TestReportStatus=2 AND AF.LoadApproved=2 AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 AND ISNULL(IsTestingConnection,0)=0 AND ISNULL(DiscardConnectionStatus,0)=0 THEN 'Release of connection' " +
                    "       WHEN FinalApprovalStatus = 2 AND approved=2 AND ISNULL(DiscardConnectionStatus,0)=0 THEN 'Nos. of connections released' " +
                    "       WHEN DiscardConnectionStatus=1 THEN 'Nos. of applications cancelled' " +
                    "   END AS CurrentStatus, " +
                    "   CASE " +
                    "       WHEN ((FinalApprovalStatus != 2 OR approved!=2) AND ISNULL(DiscardConnectionStatus,0)!=1) AND Receiptnumber IS NULL AND ReceiptDate IS NULL THEN 'Initial Payment Pending' " +
                    "       WHEN ((FinalApprovalStatus != 2 OR approved!=2) AND ISNULL(DiscardConnectionStatus,0)!=1) AND IsConnectionPending=1 AND PendingEnd=1 THEN 'Observation send to Consumer' " +
                    "       WHEN ((FinalApprovalStatus != 2 OR approved!=2) AND ISNULL(DiscardConnectionStatus,0)!=1) AND DemandNoticeIssueDate IS NOT NULL AND DemandNoticeAmount > -1 AND DemandNoticeReceiptNumber IS NULL AND DemandNoticeReceiptDate IS NULL THEN 'Demand Notice Payment Pending' " +
                    "       WHEN ((FinalApprovalStatus != 2 OR approved!=2) AND ISNULL(DiscardConnectionStatus,0)!=1) AND ((AF.LoadApproved<0) OR AF.SanctionLoadStatus<2 OR AF.SiteverificationStatus<2 OR AF.ApplicationStatus<2) AND (dbo.InlineMax(ConnectedLoad,ConnectedLoadKWKVA)>5000 OR dbo.InlineMax(ConnectedLoadTo,ConnectedLoadKWKVATo)>5000) THEN 'Commercial Office' " +
                    "       WHEN ((FinalApprovalStatus != 2 OR approved!=2) AND ISNULL(DiscardConnectionStatus,0)!=1) AND ((AF.LoadApproved<0) OR AF.SanctionLoadStatus<2 OR AF.SiteverificationStatus<2 OR AF.ApplicationStatus<2) AND ((dbo.InlineMax(ConnectedLoad,ConnectedLoadKWKVA)>2000 OR dbo.InlineMax(ConnectedLoadTo,ConnectedLoadKWKVATo)>2000) AND (dbo.InlineMax(ConnectedLoad,ConnectedLoadKWKVA)<=5000 OR dbo.InlineMax(ConnectedLoadTo,ConnectedLoadKWKVATo)<=5000)) THEN 'Cheif Office' " +
                    "       WHEN ((FinalApprovalStatus != 2 OR approved!=2) AND ISNULL(DiscardConnectionStatus,0)!=1) AND ((AF.LoadApproved<0) OR AF.SanctionLoadStatus<2 OR AF.SiteverificationStatus<2 OR AF.ApplicationStatus<2) AND ((dbo.InlineMax(ConnectedLoad,ConnectedLoadKWKVA)>500 OR dbo.InlineMax(ConnectedLoadTo,ConnectedLoadKWKVATo)>500) AND (dbo.InlineMax(ConnectedLoad,ConnectedLoadKWKVA)<=2000 OR dbo.InlineMax(ConnectedLoadTo,ConnectedLoadKWKVATo)<=2000)) THEN 'Circle Office' " +
                    "       WHEN ((FinalApprovalStatus != 2 OR approved!=2) AND ISNULL(DiscardConnectionStatus,0)!=1) AND ((AF.LoadApproved<0) OR AF.SanctionLoadStatus<2 OR AF.SiteverificationStatus<2 OR AF.ApplicationStatus<2) AND ((dbo.InlineMax(ConnectedLoad,ConnectedLoadKWKVA)>=50 OR dbo.InlineMax(ConnectedLoadTo,ConnectedLoadKWKVATo)>=50) AND (dbo.InlineMax(ConnectedLoad,ConnectedLoadKWKVA)<=500 OR dbo.InlineMax(ConnectedLoadTo,ConnectedLoadKWKVATo)<=500)) THEN 'Division Office' " +
                    "       WHEN ((FinalApprovalStatus != 2 OR approved!=2) AND ISNULL(DiscardConnectionStatus,0)!=1) THEN 'Subdivision Office' " +
                    "   END AS PendingAt " +
                    "FROM ApplicationForm AF " +
                    "WHERE applicationnumber IN (" + application_nos + ")";


                DataSet dsetApplicationNo = SqlHelper.ExecuteDataset(con, CommandType.Text, queryString);
                if (dsetApplicationNo.Tables[0].Rows.Count > 0)
                {
                    lbl_message.Visible = false;
                    grdRpt.DataSource = dsetApplicationNo.Tables[0];
                    grdRpt.DataBind();
                    dsetApplicationNo = null;
                }
                else
                {
                    lbl_message.Visible = true;
                    lbl_message.Text = "No Application Found";
                    grdRpt.DataSource = null;
                    grdRpt.DataBind();

                }
            }
            else
            {
                lbl_message.Text = "No Application Found";


            }
            ds = null;
            dbConnection.Dispose(con);
            grdRpt = null;

        }


        //try
        //{
        //    ReportViewer1.Visible = true;
        //    string con = System.Configuration.ConfigurationManager.AppSettings["reportsource"];
        //    ReportViewer1.ServerReport.ReportServerUrl = new Uri(con);
        //    ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        //    ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;

        //    ReportViewer1.ServerReport.ReportPath = "/UHVNL/Rpt_ApplicationSubDivisionTransfer";//ConsumerTracking
        //    List<ReportParameter> parms = new List<ReportParameter>();
        //    parms.Add(new ReportParameter("from_Date", DateTime.ParseExact(txt_from_date.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture)));
        //    parms.Add(new ReportParameter("to_Date", DateTime.ParseExact(txt_to_date.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture)));

        //    ReportViewer1.ServerReport.SetParameters(parms);
        //    ReportViewer1.ServerReport.Refresh();
        //}
        //catch (Exception c)
        //{
        //    lbl_message.Text = c.Message;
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