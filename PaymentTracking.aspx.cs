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
       
    }

    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }
    protected void btnSearchSummary_Click(object sender, EventArgs e)
    {
        string FromDate = string.Empty;// DateTime.ParseExact(txtStartDate.Text == "" ? "01-01-1900" : txtStartDate.Text, "dd-MM-yyyy", null).ToString("dd/MM/yyyy");
        string ToDate = string.Empty;
        string StartDate = DateTime.ParseExact(txtStartDate.Text.Trim(), "dd-MM-yyyy", null).ToString("dd/MM/yyyy");
        string EndDate = DateTime.ParseExact(txtEndDate.Text.Trim(), "dd-MM-yyyy", null).ToString("dd/MM/yyyy");
        string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
        SqlConnection con = new SqlConnection(Databasename);

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();
        DataSet ds = new DataSet();
        SqlCommand cmdNew = new SqlCommand("GetCSCPAyment", con);
        cmdNew.CommandType = CommandType.StoredProcedure;
        cmdNew.Parameters.AddWithValue("@StartDate", StartDate);
        cmdNew.Parameters.AddWithValue("@EndDate", EndDate);
        cmdNew.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
        cmdNew.CommandTimeout = Int32.MaxValue;
        SqlDataAdapter daa = new SqlDataAdapter(cmdNew);

        daa.Fill(ds);
        string appPath = Request.PhysicalApplicationPath;
        string filePath = appPath + "CSCPayment.txt";
        StreamWriter w;
        w = File.CreateText(filePath);
        w.WriteLine("MID|MTXN|CSCTXN|PID|DateTime|DateFormat|Amount|CSCID|Status|MerchantReceiptNumber|AddInfo1|AddInfo2");
        for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
        {
            w.WriteLine(ds.Tables[0].Rows[i][0]);  
        }
       
        w.Flush();
        w.Close();
        System.IO.FileStream fs = null;
        fs = System.IO.File.Open(filePath, System.IO.FileMode.Open);
        byte[] btFile = new byte[fs.Length];
        fs.Read(btFile, 0, Convert.ToInt32(fs.Length));
        fs.Close();
        Response.AddHeader("Content-disposition", "attachment; filename=" +
                           "CSCPayment.dat");
        Response.ContentType = "application/octet-stream";
        Response.BinaryWrite(btFile);
        Response.End();
        con.Close();
    }
    public void ExportToExcel(DataTable dt, string FileName)
    {

        string filename = FileName + ".dat";
        System.IO.StringWriter tw = new System.IO.StringWriter();
        System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(tw);
        DataGrid dgGrid = new DataGrid();
        dgGrid.DataSource = dt;

        dgGrid.DataBind();
        dgGrid.RenderControl(hw);


        Response.ContentType = "application/vnd.ms-excel";
        Response.AppendHeader("Content-Disposition", "attachment; filename=" + filename + "");
        this.EnableViewState = false;
        Response.Write(tw.ToString());
        Response.End();
       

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