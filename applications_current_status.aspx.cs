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
using Anthem;

public partial class applications_current_status : System.Web.UI.Page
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
    protected void btn_submit_Click(object sender, EventArgs e)
    {
        string[] ss = txt_application_no.Text.Replace("\r", "").Split('\n');
        string application_nos = "";
        foreach (string s in ss)
        {
            application_nos += "'" + s + "',";
        }
        if (!string.IsNullOrEmpty(application_nos))
        {
            application_nos = application_nos.Remove(application_nos.Length - 1);
            CommonService op = new CommonService();
            try
            {
                DataSet ds = new DataSet();
                string appno = "";
                using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
                {
                    if (con.State == ConnectionState.Closed)
                        con.Open();
                    ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select ApplicationNumber, "
+ "case when (AF.ApplicationStatus=1 or AF.ApplicationStatus=0) and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 then 'New Application For Completeness' "
+ "when AF.SiteverificationStatus=1 AND AF.ApplicationStatus=2 and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 then 'Site Verification' "
+ "when (AF.SanctionLoadStatus=1 OR AF.SanctionLoadStatus=0) AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 then 'Sanction of load & Estimate' "
+ "when (AF.LoadApproved=1 OR AF.LoadApproved=0) AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 then 'Issue of Demand Notice' "
+ "when AF.TestReportStatus=1 AND AF.LoadApproved=2 AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 then 'Compliance of Demand Notice & Test Report' "
+ "when AF.CERequestStatus=1 AND AF.TestReportStatus=2 AND AF.LoadApproved=2 AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 then 'CEI inspection' "
+ "when SCOGenerateStatus=1 AND (CERequestStatus=0 or CERequestStatus=2) AND AF.TestReportStatus=2 AND AF.LoadApproved=2 AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 then 'Issue of Service connection order' "
+ "when AF.Approved=1 AND AF.FinalApprovalStatus=1 AND SCOGenerateStatus=2 AND AF.TestReportStatus=2 AND AF.LoadApproved=2 AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 then 'Release of connection' "
+ "when FinalApprovalStatus = 2 and approved=2 and isnull(DiscardConnectionStatus,0)=0 then 'Nos. of connections released' "
+ "when DiscardConnectionStatus=1 then 'Nos. of applications cancelled' "
+ "END as CurrentStatus from ApplicationForm AF where applicationnumber in(" + application_nos + ")");

                    GridView1.DataSource = ds.Tables[0];
                    GridView1.DataBind();
                }
            }
            catch (Exception c)
            {
                lbl_message.Text = c.Message;
            }
        }
    }
    //protected void btn_export_Click(object sender, EventArgs e)
    //{
    //    Response.Clear();
    //    Response.Buffer = true;
    //    Response.ClearContent();
    //    Response.ClearHeaders();
    //    Response.Charset = "";
    //    string FileName = "Vithal" + DateTime.Now + ".xls";
    //    StringWriter strwritter = new StringWriter();
    //    HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);
    //    Response.Cache.SetCacheability(HttpCacheability.NoCache);
    //    Response.ContentType = "application/vnd.ms-excel";
    //    Response.AddHeader("Content-Disposition", "attachment;filename=" + FileName);
    //    GridView1.GridLines = GridLines.Both;
    //    GridView1.HeaderStyle.Font.Bold = true;0.
    //    GridView1.RenderControl(htmltextwrtter);
    //    Response.Write(strwritter.ToString());
    //    Response.End();
    //}
    public override void VerifyRenderingInServerForm(Control control)
    {
        //required to avoid the run time error "  
        //Control 'GridView1' of type 'Grid View' must be placed inside a form tag with runat=server."  
    }
}