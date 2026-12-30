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
using System.Web;

public partial class ShowReport : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    ListItem li = new ListItem();
    protected void Page_Load(object sender, EventArgs e)
    {

        if (con == null)
        {
            HttpContext.Current.Response.Redirect("Login.aspx", false);
        }
        else if (Session["OfficeTypeCode"] != null)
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
        }
        
        
        
        li.Value = "0";
        li.Text = "ALL";

        if (Session["ConnectionString"] != null)
        {
            if (Session["OfficeTypeCode"] != null)
            {
                if (Session["OfficeTypeCode"].ToString().Equals("2"))
                {
                    //string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                    //con = new SqlConnection(Databasename);
                }
                else
                {
                    con = dbConnection.GetConnection();
                }
            }
            else
            {
                con = dbConnection.GetConnection();
            }
            if (!IsPostBack)
            {
                BindCircle();
                BindSubDiv();
            }
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }

    /// <summary>
    /// Bind Group
    /// </summary>

    protected void btnShowReport_Click(object sender, EventArgs e)
    {
        string conB;
        conB = System.Configuration.ConfigurationSettings.AppSettings["reportsource"];
        ReportViewer1.ServerReport.ReportServerUrl = new Uri(conB);
        ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
        if (ddDistrict.SelectedIndex > 0)
        {
            ReportViewer1.ServerReport.ReportPath = "/UHVNL/rptAgencyWiseExport";
            List<ReportParameter> parms = new List<ReportParameter>();
            parms.Add(new ReportParameter("CircleCode", ddDistrict.SelectedValue));
            parms.Add(new ReportParameter("SubDivCode", ddSubDivison.SelectedValue));
            parms.Add(new ReportParameter("Server", Session["Server"].ToString()));
            parms.Add(new ReportParameter("DataBase", Session["DataBase"].ToString()));
            ReportViewer1.ServerReport.SetParameters(parms);
            ReportViewer1.ServerReport.Refresh();
        }
        else
        {
            lblMsg.Text = "Please Select Circle First.";
            return;
        }
    }

    public void BindCircle()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
        {
            con.Open();
        }
        try
        {
            DataSet ds = new System.Data.DataSet();
            if (Session["CmpCode"].ToString().Length > 2)
            {
                //ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCricleDetailNew", new SqlParameter("@CmpCode",Convert.ToInt32(0)), new SqlParameter("@CircleOffice",Convert.ToInt32(Session["CircleOffice"].ToString()));
                SqlCommand cmd = new SqlCommand("GetCricleDetailNew", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandTimeout = int.MaxValue;
                cmd.Parameters.AddWithValue("@CmpCode", 0);
                cmd.Parameters.AddWithValue("@CircleOffice", Convert.ToInt32(Session["CircleOffice"].ToString()));
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(ds);
            }
            else
            {
                ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCricleDetailNew", new SqlParameter("@CmpCode", Session["CmpCode"]), new SqlParameter("@CircleOffice", 0));
            }
            ddDistrict.DataSource = ds.Tables[0];
            ddDistrict.DataTextField = "fsCircleName";
            ddDistrict.DataValueField = "fanCircleCode";
            ddDistrict.DataBind();
            ListItem lil = new ListItem();
            lil.Value = "0";
            lil.Text = "Select";
            ddDistrict.Items.Insert(0, lil);
            ddDistrict.SelectedIndex = 0;
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
    }

    public void BindSubDiv()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
        {
            con.Open();
        }
        try
        {
            //DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivNew", new SqlParameter("@CircleCode", ddlCircle.SelectedValue), new SqlParameter("@CmpCode", Session["CmpCode"]));
            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivNew", new SqlParameter("@CircleCode", ddDistrict.SelectedValue), new SqlParameter("@CmpCode", Session["CmpCode"]), new SqlParameter("@SubDivCode", Session["SubDivisionOffice"]));
            if (ds.Tables.Count > 0)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    ddSubDivison.Items.Clear();
                    ddSubDivison.DataSource = ds.Tables[0];
                    ddSubDivison.DataTextField = "fsSubDivName";
                    ddSubDivison.DataValueField = "fanSubDivCode";
                    ddSubDivison.DataBind();
                    ddSubDivison.Items.Insert(0, li);
                    ddSubDivison.SelectedIndex = 0;

                }
                else
                {
                    ddSubDivison.Items.Insert(0, li);
                }
            }
        }
        catch
        {

        }
        finally
        {
            con.Close();
        }
    }

    protected void ddDistrict_SelectedIndexChanged(object sender, EventArgs e)
    {

        DataSet dsConnection = new DataSet();
        SqlCommand cmd = new SqlCommand("GetConnecitonStrinDetailDetail", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.CommandTimeout = Int32.MaxValue;
        cmd.Parameters.AddWithValue("@CircleID", Convert.ToInt32(ddDistrict.SelectedValue));
        cmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(Session["Areatype"].ToString()));
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        da.Fill(dsConnection);

        // BindSubDiv();       
        // DataSet dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName FROM UHDemo..TblDBConnection WHERE DataBaseID=" + ddlCircle.SelectedValue + "");
        Session["ConnectionString"] = null;
        Session["DataBase"] = null;
        Session["Server"] = null;
        if (dsConnection.Tables[0].Rows.Count > 0)
        {
            Session["ConnectionString"] = dsConnection.Tables[0].Rows[0]["ConectionString"];
            Session["DataBase"] = dsConnection.Tables[0].Rows[0]["DataBaseName"];
            Session["Server"] = dsConnection.Tables[0].Rows[0]["ServerName"];
        }
        con = dbConnection.GetConnection();
        BindSubDiv();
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