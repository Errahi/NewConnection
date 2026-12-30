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

public partial class Rpt_Bulk_Rollback_Demand_Notice : System.Web.UI.Page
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

    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }
    protected void btn_Excel_Click(object sender, EventArgs e)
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
    protected void btn_submit_Click(object sender, EventArgs e)
    {

        string sp_name = "";
        int rptParam = 0;
        
        if (int.Parse(drop_type.SelectedValue) == 3)
        {

            rptParam = 3;
        }
        else
        //Additional payment
        if (int.Parse(drop_type.SelectedValue) == 2)
        {
            rptParam = 2;
         }
        //initial payment
        else if (int.Parse(drop_type.SelectedValue) == 1)
        {
            rptParam = 1;
        }


        using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
        {
            if (con.State == ConnectionState.Closed)
                con.Open();
            //DateTime frmDate = DateTime.ParseExact(txt_from_date.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            //DateTime toDate = DateTime.ParseExact(txt_to_date.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture);

            DateTime frmDate;
            DateTime toDate;
            string convertedDateFROMString = "";
            string convertedDatetOString = "";

            //DateTime frmDate = DateTime.ParseExact(txt_from_date.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            //DateTime toDate = DateTime.ParseExact(txt_to_date.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture);

            if (DateTime.TryParseExact(txt_from_date.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, out frmDate))
            {
                // Successful parse, now converting it to "yyyy-MM-dd" format
                convertedDateFROMString = frmDate.ToString("yyyy-MM-dd");
                // Use convertedDateString as needed
            }

            if (DateTime.TryParseExact(txt_to_date.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, out toDate))
            {
                // Successful parse, now converting it to "yyyy-MM-dd" format
                convertedDatetOString = toDate.ToString("yyyy-MM-dd");
                // Use convertedDateString as needed
            }


            SqlParameter[] Params =
              {
                    new SqlParameter("@from_Date",convertedDateFROMString),
                    new SqlParameter("@to_Date",convertedDatetOString),
                    new SqlParameter("@StatementType",rptParam)
              };
            
            
            DataSet dsetApplicationNo = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "RptBulkPaymentDemand", Params);
            if (dsetApplicationNo.Tables[0].Rows.Count > 0)
            {
                grdRpt.DataSource = dsetApplicationNo.Tables[0];
                grdRpt.DataBind();
            }
            else
            {
                grdRpt.DataSource = null;
                grdRpt.DataBind();

            }
            grdRpt = null;
            dbConnection.Dispose(con);

        }





        //try
        //{
        //    string DBName = string.Empty;
        //    if (Session["AreaType"].ToString() == "1")
        //    {
        //        DBName = "UhDemoTestApplicationForm";
        //    }
        //    else if (Session["AreaType"].ToString() == "2")
        //    {
        //        DBName = "dhDemoTestApplicationForm";
        //    }
        //    ReportViewer1.Visible = true;
        //    string con = System.Configuration.ConfigurationManager.AppSettings["reportsource"];
        //    ReportViewer1.ServerReport.ReportServerUrl = new Uri(con);
        //    ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        //    ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Local ;
        //    //Demand Report
        //    if (int.Parse(drop_type.SelectedValue) == 3)
        //    {
        //        ReportViewer1.ServerReport.ReportPath = "/UHVNL/BulkPaymentMisReport";//ConsumerTracking
        //    }
        //    else
        //    //Additional payment
        //    if (int.Parse(drop_type.SelectedValue) == 2) {
        //        ReportViewer1.ServerReport.ReportPath = "/UHVNL/BulkAdditionalPaymentMisReport";//ConsumerTracking
        //    }
        //    //initial payment
        //    else if (int.Parse(drop_type.SelectedValue) == 1)
        //    {
        //        ReportViewer1.ServerReport.ReportPath = "/UHVNL/BulkInitialPaymentMisReport";//ConsumerTracking
        //    }

        //    List<ReportParameter> parms = new List<ReportParameter>();
        //    parms.Add(new ReportParameter("Databasename", DBName));
        //    parms.Add(new ReportParameter("from_Date", DateTime.ParseExact(txt_from_date.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture)));
        //    parms.Add(new ReportParameter("to_Date", DateTime.ParseExact(txt_to_date.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture)));
        //    parms.Add(new ReportParameter("StatementType", drop_type.SelectedValue));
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