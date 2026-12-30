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
using System.Globalization;

public partial class EneryLoss : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        
    }

    protected void btnShowReport_Click(object sender, EventArgs e)
    {
        string conB;
        conB = System.Configuration.ConfigurationSettings.AppSettings["reportsource"];
        rptEnergyLossReport.ServerReport.ReportServerUrl = new Uri(conB);
        rptEnergyLossReport.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        rptEnergyLossReport.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;

        rptEnergyLossReport.ServerReport.ReportPath = "/UHVNL/EnergyLoss";
            List<ReportParameter> parms = new List<ReportParameter>();
            parms.Add(new ReportParameter("StartDate", DateTime.ParseExact(txtStartDate.Text, "dd/MM/yyyy", CultureInfo.InvariantCulture).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture)));
            parms.Add(new ReportParameter("Enddate", DateTime.ParseExact(txtEndDate.Text, "dd/MM/yyyy", CultureInfo.InvariantCulture).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture)));
            parms.Add(new ReportParameter("Server", Session["Server"].ToString()));
            parms.Add(new ReportParameter("DataBase", Session["DataBase"].ToString()));
            parms.Add(new ReportParameter("Name", Session["Name"].ToString()));
            rptEnergyLossReport.ServerReport.SetParameters(parms);
            rptEnergyLossReport.ServerReport.Refresh();
        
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