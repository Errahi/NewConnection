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

public partial class RptAPOfflineConnectionDetail : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ApplicationName = "DAKSHIN";
            Logo = "<img alt='' style='height: 50px; width: 50px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            Session["DataBaseID"] = 2;
            Session["AreaType"] = 2;
            BindCircleSubDiv();
            BindCircleWiseDivision(0);
            BindSubdivision(0, 0);
        }
    }

    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }


    public void BindCircleSubDiv()
    {
        try
        {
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



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
				                             new SqlParameter("@Type",2) ,
                                             new SqlParameter("@CircleType",HttpContext.Current.Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",100)  
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlCircleNew.DataSource = dsData.Tables[0];
                ddlCircleNew.DataValueField = "CircleOffice";
                ddlCircleNew.DataTextField = "fsCircleName";
                ddlCircleNew.DataBind();
                ddlCircleNew.Items.Insert(0, new ListItem("ALL", "0"));


            }
            else
            {
                ddlCircleNew.Items.Clear();
                ddlCircleNew.Items.Insert(0, new ListItem("ALL", "0"));
            }


        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
    }

    public void BindCircleWiseDivision(int CircleID)
    {
        try
        {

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



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
				                          
                                             new SqlParameter("@CircleId",CircleID)
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDivisionByCircleID", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlDivisionNew.DataSource = dsData.Tables[0];
                ddlDivisionNew.DataValueField = "DivisonOffice";
                ddlDivisionNew.DataTextField = "fsDivName";
                ddlDivisionNew.DataBind();
                ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
            }

            else
            {
                if (ddlDivisionNew.Items.Count == 0)
                {
                    ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                }
                else
                {
                    ddlDivisionNew.Items.Clear();
                    ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                    ddlSubDivisionNew.Items.Clear();
                    ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                }
                
            }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
    }

    public void BindSubdivision(int CircleID, int DivisionID)
    {
        try
        {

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



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
				                          
                                             new SqlParameter("@DivisionId",DivisionID)
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivisionByDivisionID", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlSubDivisionNew.DataSource = dsData.Tables[0];
                ddlSubDivisionNew.DataValueField = "SubDivisionOffice";
                ddlSubDivisionNew.DataTextField = "fsSubDivName";
                ddlSubDivisionNew.DataBind();
                ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
            }


            else
            {
                if (ddlSubDivisionNew.Items.Count == 0)
                {
                    ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                }
                else
                {
                    ddlSubDivisionNew.Items.Clear();
                    ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                }
            }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
    }

    protected void ddlCircleNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindCircleWiseDivision(CircleID);
        
    }
    protected void ddlDivisionNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int DivisionId = Convert.ToInt32(ddlDivisionNew.SelectedValue);
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindSubdivision(CircleID, DivisionId);
    }
    protected void ddlSubDivisionNew_SelectedIndexChanged(object sender, EventArgs e)
    {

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
                DBName = "dhDemoTestApplicationForm";
            }


            ReportViewer1.Visible = true;
            string con = System.Configuration.ConfigurationManager.AppSettings["reportsource"];
            ReportViewer1.ServerReport.ReportServerUrl = new Uri(con);
            ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
            ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;


            string FromDate = DateTime.ParseExact(txtConnFromDate.Value.Trim(), "dd-MM-yyyy", null).ToString("dd/MM/yyyy");
            string ToDate = DateTime.ParseExact(txtConnToDate.Value.Trim(), "dd-MM-yyyy", null).ToString("dd/MM/yyyy");

            ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptAPOfflineConnection";//ConsumerTracking

            List<ReportParameter> parms = new List<ReportParameter>();
            parms.Add(new ReportParameter("Databasename", DBName));
            parms.Add(new ReportParameter("CircleID", ddlCircleNew.SelectedValue));
            parms.Add(new ReportParameter("DivisionID", ddlDivisionNew.SelectedValue));
            parms.Add(new ReportParameter("SubdivisionID", ddlSubDivisionNew.SelectedValue));
            parms.Add(new ReportParameter("FromDate", FromDate));
            parms.Add(new ReportParameter("ToDate", ToDate));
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