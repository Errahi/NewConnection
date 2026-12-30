using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using System.Globalization;
using System.Net;
using Microsoft.Reporting.WebForms;
using System.Security.Principal;
using DatabaseLayer.Conn;

public partial class ComparsionReport : System.Web.UI.Page
{
    //Get connection string from web.config
    SqlConnection conn = new SqlConnection();
    String ReportUrl = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["ConnectionString"] != null)
        {

            if (!IsPostBack)
            {
                conn = dbConnection.GetConnection();

                if (conn == null)
                {
                    HttpContext.Current.Response.Redirect("Login.aspx", false);
                }
                else if (Session["OfficeTypeCode"] != null)
                {
                    if (Session["AreaType"].ToString() == "1")
                    {
                        string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                        conn = new SqlConnection(Databasename);
                    }
                    else if (Session["AreaType"].ToString() == "2")
                    {
                        string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                        conn = new SqlConnection(Databasename);
                    }
                }


                if (Session["OfficeTypeCode"].ToString().Equals("2"))
                {
                    conn = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ToString());
                    BindCircle();
                    FillSubdivision();
                }
                else
                {
                    BindCircleSubDiv();
                }

            }
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }

    public void BindCircle()
    {
        try
        {
            if (conn.State == ConnectionState.Closed || conn.State == ConnectionState.Broken)
                conn.Open();

            SqlParameter[] Params =  { 
				                            new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                            new SqlParameter("@UserCode",Session["SerialCode"].ToString())  
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(conn, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew", Params);
            if (dsData.Tables.Count > 0)
            {
                if (dsData.Tables[0].Rows.Count > 0)
                {
                    ddlCircle.DataSource = dsData.Tables[0];
                    ddlCircle.DataValueField = "CircleOffice";
                    ddlCircle.DataTextField = "fsCircleName";
                    ddlCircle.DataBind();
                    if (Convert.ToString(Session["OfficeType"]) == "2")
                    {
                        ddlCircle.Items.Insert(0, new ListItem("ALL", "0"));
                        ddlCircle.SelectedItem.Value = "0";
                    }
                    else
                    {
                        ddlCircle.Enabled = false;
                    }
                }
            }
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            conn.Close();
        }

    }


    public void BindCircleSubDiv()
    {
        try
        {
            if (conn.State == ConnectionState.Closed)
                conn.Open();

            SqlParameter[] Params =   { 
				                            new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                            new SqlParameter("@CircleCode",Session["CircleOffice"].ToString()),
                                            new SqlParameter("@DivCode",Session["DivisonOffice"].ToString()),
                                            new SqlParameter("@fanSubDivCode",Session["SubDivisionOffice"].ToString())
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(conn, CommandType.StoredProcedure, "GetCircleAndDivisionNew", Params);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlCircle.DataSource = dsData.Tables[0];
                ddlCircle.DataValueField = "fanCircleCode";
                ddlCircle.DataTextField = "fsCircleName";
                ddlCircle.DataBind();
                if (dsData.Tables[1].Rows.Count > 0)
                {
                    ddlSubdivision.DataSource = dsData.Tables[1];
                    ddlSubdivision.DataValueField = "fanSubDivCode";
                    ddlSubdivision.DataTextField = "fsSubDivName";
                    ddlSubdivision.DataBind();
                    ListItem li = new ListItem();
                    li.Text = "All";
                    li.Value = "0";
                    ddlSubdivision.Items.Insert(0, li);
                }
            }
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            conn.Close();
        }
    }


    public void FillSubdivision()
    {
        try
        {
            if (conn.State == ConnectionState.Closed || conn.State == ConnectionState.Broken)
                conn.Open();

            SqlParameter[] ParamsData = null;
            SqlParameter[] Params =   {
                                            new SqlParameter("@CircleCode",Convert.ToInt32(ddlCircle.SelectedValue))                                           
                                         };
            ParamsData = Params;
            DataSet dsData = SqlHelper.ExecuteDataset(conn, CommandType.StoredProcedure, "GetCircleAndSubDivision", ParamsData);
            ddlSubdivision.DataSource = dsData;
            ddlSubdivision.DataValueField = "fanSubDivCode";
            ddlSubdivision.DataTextField = "fsSubDivName";
            ddlSubdivision.DataBind();
            ddlSubdivision.Items.Insert(0, new ListItem("ALL", "0"));
            ddlSubdivision.SelectedItem.Value = "0";


        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            conn.Close();
        }

    }

    protected void ddlCircle_SelectedIndexChanged(object sender, EventArgs e)
    {
        Int32 CircleCode = Convert.ToInt32(ddlCircle.SelectedValue);
        if (ddlCircle.SelectedValue == "0")
        {
            conn = dbConnection.GetConnection();
        }
        else
        {
            conn = dbConnection.GetConnection();
            // Set Database Connection here 
            DataSet dsConnection = new DataSet();
            SqlCommand sqlCmd = new SqlCommand("GetConnecitonStrinDetailDetail", conn);
            sqlCmd.CommandType = CommandType.StoredProcedure;
            sqlCmd.CommandTimeout = Int32.MaxValue;
            sqlCmd.Parameters.AddWithValue("@CircleID", CircleCode);
            sqlCmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(HttpContext.Current.Session["Areatype"].ToString()));
            SqlDataAdapter sqlAdp = new SqlDataAdapter(sqlCmd);
            sqlAdp.Fill(dsConnection);
            Session["ConnectionString"] = null;
            Session["DataBase"] = null;
            Session["Server"] = null;
            if (dsConnection.Tables[0].Rows.Count > 0)
            {
                Session["ConnectionString"] = dsConnection.Tables[0].Rows[0]["ConectionString"];
                Session["DataBase"] = dsConnection.Tables[0].Rows[0]["DataBaseName"];
                Session["Server"] = dsConnection.Tables[0].Rows[0]["ServerName"];
                conn = new SqlConnection(Session["ConnectionString"].ToString());
            }
           
        }
        FillSubdivision();
    }
    protected void btnShowReportDetails_Click(object sender, EventArgs e)
    {
        Int32 CircleCode = Convert.ToInt32(ddlCircle.SelectedValue);
        if (ddlCircle.SelectedValue == "0")
        {
            conn = dbConnection.GetConnection();
        }
        else
        {
            conn = dbConnection.GetConnection();
            // Set Database Connection here 
            DataSet dsConnection = new DataSet();
            SqlCommand sqlCmd = new SqlCommand("GetConnecitonStrinDetailDetail", conn);
            sqlCmd.CommandType = CommandType.StoredProcedure;
            sqlCmd.CommandTimeout = Int32.MaxValue;
            sqlCmd.Parameters.AddWithValue("@CircleID", CircleCode);
            sqlCmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(HttpContext.Current.Session["Areatype"].ToString()));
            SqlDataAdapter sqlAdp = new SqlDataAdapter(sqlCmd);
            sqlAdp.Fill(dsConnection);
            if (dsConnection.Tables[0].Rows.Count > 0)
            {
                Session["CurrentConnecion"] = dsConnection.Tables[0].Rows[0]["ConectionString"].ToString();
                conn = new SqlConnection(Session["CurrentConnecion"].ToString());
            }
        }
        string StartDate = DateTime.ParseExact(txtStartDate.Text, "dd/MM/yyyy", null).ToString("dd/MM/yyyy");
        string Enddate = DateTime.ParseExact(txtEndDate.Text, "dd/MM/yyyy", null).ToString("dd/MM/yyyy");
        String abdc = ddlAreaType.SelectedItem.ToString();
        if (conn.State == ConnectionState.Closed)
            conn.Open();

        //SqlParameter[] Params =   { 
        //                                    new SqlParameter("@StartDate",StartDate) ,
        //                                    new SqlParameter("@EndDate",Enddate),
        //                                    new SqlParameter("@SubDivisionCode",ddlSubdivision.SelectedValue),
        //                                    new SqlParameter("@AreaType",ddlAreaType.SelectedValue),
        //                                     new SqlParameter("@Type",ddlFilterType.SelectedValue),
        //                                      new SqlParameter("@Circle",ddlCircle.SelectedValue),
        //                                      // new SqlParameter("@UserAreaType",ddlAreaType.SelectedValue),
        //                                        new SqlParameter("@UserAreaType",Session["Areatype"].ToString())

        //                                 };
        //DataSet dsData = SqlHelper.ExecuteDataset(conn, CommandType.StoredProcedure, "ComparisionReportDetails", Params);


        DataSet _dsRealisation = new DataSet();
        SqlCommand cmd = new SqlCommand("ComparisionReportDetails", conn);
        cmd.CommandTimeout = Int32.MaxValue;
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@StartDate", StartDate);
        cmd.Parameters.AddWithValue("@EndDate", Enddate);
        cmd.Parameters.AddWithValue("@SubDivisionCode", ddlSubdivision.SelectedValue);
        cmd.Parameters.AddWithValue("@AreaType", ddlAreaType.SelectedValue);
        cmd.Parameters.AddWithValue("@Type", ddlFilterType.SelectedValue);
        cmd.Parameters.AddWithValue("@Circle", ddlCircle.SelectedValue);
        cmd.Parameters.AddWithValue("@UserAreaType", Session["Areatype"].ToString());
        SqlDataAdapter _daRealisation = new SqlDataAdapter(cmd);
        _daRealisation.Fill(_dsRealisation);
        if (_dsRealisation.Tables.Count > 0)
        {
            ExportToExcel(_dsRealisation.Tables[0]);
        }
        //String ReportTp = "0";
        //if (rdbtnSubDiv.Checked)
        //{
        //    ReportTp = "1";
        //}
        // ReportUrl = System.Configuration.ConfigurationSettings.AppSettings["reportsource"];
        // ReportViewer1.ServerReport.ReportServerUrl = new Uri(ReportUrl);
        // ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        // ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;


        // ReportViewer1.ServerReport.ReportPath = "/UHVNL/ComparisionReportNew";
        // ReportParameter[] parms ={
        //new ReportParameter("StartDate", StartDate),
        //new ReportParameter("EndDate", Enddate),
        //new ReportParameter("Server", Session["Server"].ToString()),
        // new ReportParameter("Database", Session["DataBase"].ToString()),
        // new ReportParameter("Name", Session["Name"].ToString().ToUpper()),
        //new ReportParameter("SubDivisionCode", ddlSubdivision.SelectedValue),
        // new ReportParameter("AreaType", ddlAreaType.SelectedValue),
        // new ReportParameter("Type", ddlFilterType.SelectedValue),
        // new ReportParameter("Circle", ddlCircle.SelectedValue),
        // new ReportParameter("UserAreaType", Session["Areatype"].ToString()),
        // new ReportParameter("AreaName", ddlAreaType.SelectedItem.ToString()),
        // new ReportParameter("SubDivisionName",ddlSubdivision.SelectedItem.ToString()),
        // new ReportParameter("ReportType",ReportTp)


        // };
        //ReportViewer1.ServerReport.SetParameters(parms);
        // ReportViewer1.ServerReport.Refresh();
    }

    protected void btnShowReport_Click(object sender, EventArgs e)
    {
        String ReportTp = "0";
        if (rdbtnSubDiv.Checked)
        {
            ReportTp = "1";
        }
        ReportUrl = System.Configuration.ConfigurationSettings.AppSettings["reportsource"];
        ReportViewer1.ServerReport.ReportServerUrl = new Uri(ReportUrl);
        ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;

        string StartDate = DateTime.ParseExact(txtStartDate.Text, "dd/MM/yyyy", null).ToString("dd/MM/yyyy");
        string Enddate = DateTime.ParseExact(txtEndDate.Text, "dd/MM/yyyy", null).ToString("dd/MM/yyyy");
        String abdc = ddlAreaType.SelectedItem.ToString();
        ReportViewer1.ServerReport.ReportPath = "/UHVNL/ComparisionReportNew";
        ReportParameter[] parms ={
       new ReportParameter("StartDate", StartDate),
       new ReportParameter("EndDate", Enddate),
       new ReportParameter("Server", Session["Server"].ToString()),
        new ReportParameter("Database", Session["DataBase"].ToString()),
       // if(ddlCircle.SelectedValue==0)
        new ReportParameter("Name", Session["Name"].ToString().ToUpper()),
       new ReportParameter("SubDivisiONCode", ddlSubdivision.SelectedValue),
       new ReportParameter("DivCode", Session["DivisonOffice"].ToString()),
       
        new ReportParameter("AreaType", ddlAreaType.SelectedValue),
        new ReportParameter("Type", ddlFilterType.SelectedValue),
        new ReportParameter("Circle", ddlCircle.SelectedValue),
        new ReportParameter("UserAreaType", Session["Areatype"].ToString()),
        new ReportParameter("AreaName", ddlAreaType.SelectedItem.ToString()),
        new ReportParameter("SubDivisionName",ddlSubdivision.SelectedItem.ToString()),
        new ReportParameter("ReportType",ReportTp)
    };
        ReportViewer1.ServerReport.SetParameters(parms);
        ReportViewer1.ServerReport.Refresh();
    }

    protected void btnAllCode_Click(object sender, EventArgs e)
    {
        String ReportTp = "0";
        if (rdbtnSubDiv.Checked)
        {
            ReportTp = "1";
        }
        ReportUrl = System.Configuration.ConfigurationSettings.AppSettings["reportsource"];
        ReportViewer1.ServerReport.ReportServerUrl = new Uri(ReportUrl);
        ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;

        string StartDate = DateTime.ParseExact(txtStartDate.Text, "dd/MM/yyyy", null).ToString("dd/MM/yyyy");
        string Enddate = DateTime.ParseExact(txtEndDate.Text, "dd/MM/yyyy", null).ToString("dd/MM/yyyy");
        String abdc = ddlAreaType.SelectedItem.ToString();
        ReportViewer1.ServerReport.ReportPath = "/UHVNL/AllCodeComparisionReportNew";
        ReportParameter[] parms ={
       new ReportParameter("StartDate", StartDate),
       new ReportParameter("EndDate", Enddate),
       new ReportParameter("Server", Session["Server"].ToString()),
        new ReportParameter("Database", Session["DataBase"].ToString()),
       // if(ddlCircle.SelectedValue==0)
        new ReportParameter("Name", Session["Name"].ToString().ToUpper()),
       new ReportParameter("SubDivisiONCode", ddlSubdivision.SelectedValue),
       new ReportParameter("DivCode", Session["DivisonOffice"].ToString()),
       
        new ReportParameter("AreaType", ddlAreaType.SelectedValue),
        new ReportParameter("Type", ddlFilterType.SelectedValue),
        new ReportParameter("Circle", ddlCircle.SelectedValue),
        new ReportParameter("UserAreaType", Session["Areatype"].ToString()),
        new ReportParameter("AreaName", ddlAreaType.SelectedItem.ToString()),
        new ReportParameter("SubDivisionName",ddlSubdivision.SelectedItem.ToString()),
        new ReportParameter("ReportType",ReportTp)
    };
        ReportViewer1.ServerReport.SetParameters(parms);
        ReportViewer1.ServerReport.Refresh();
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

    public void ExportToExcel(DataTable dt)
    {

        if (dt.Rows.Count > 0)
        {
            string filename = "ConsumerWiseDetails.xls";
            System.IO.StringWriter tw = new System.IO.StringWriter();
            System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(tw);
            DataGrid dgGrid = new DataGrid();
            dgGrid.DataSource = dt;
            dgGrid.DataBind();

            //Get the HTML for the control.
            dgGrid.RenderControl(hw);
            //Write the HTML back to the browser.
            //Response.ContentType = application/vnd.ms-excel;
            Response.ContentType = "application/vnd.ms-excel";
            Response.AppendHeader("Content-Disposition", "attachment; filename=" + filename + "");
            this.EnableViewState = false;
            Response.Write(tw.ToString());
            Response.End();
        }
    }
}