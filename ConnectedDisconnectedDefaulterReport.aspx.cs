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

public partial class ConnectedDisconnectedDefaulterReport : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    ListItem li = new ListItem();
    protected void Page_Load(object sender, EventArgs e)
    {
        li.Value = "0";
        li.Text = "ALL";

        if (Session["ConnectionString"] != null)
        {
            if (Session["OfficeTypeCode"] != null)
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



                 else
                {
                    con = dbConnection.GetConnection();
                    ddDistrict.Enabled = false;
                }

            }
            else
            {
                con = dbConnection.GetConnection();
            }
            if (!IsPostBack)
            {
                con = dbConnection.GetConnection();
                if (Session["OfficeTypeCode"].ToString().Equals("2"))
                {
                    BindCircle();
                    FillSubdivision();
                }
                else
                {
                    BindCircleSubDiv();
                    FillSubdivision();
                }
            }
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }

    public void FillSubdivision()
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] ParamsData = null;
            SqlParameter[] Params =   {
                                            new SqlParameter("@CircleCode",Convert.ToInt32(ddDistrict.SelectedValue))                                           
                                         };
            ParamsData = Params;
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCircleAndSubDivision", ParamsData);
            ddSubDivison.DataSource = dsData;
            ddSubDivison.DataValueField = "fanSubDivCode";
            ddSubDivison.DataTextField = "fsSubDivName";
            ddSubDivison.DataBind();
            ddSubDivison.Items.Insert(0, new ListItem("ALL", "0"));
            ddSubDivison.SelectedItem.Value = "0";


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

    /// <summary>
    /// Bind Group
    /// </summary>

    protected void btnShowReport_Click(object sender, EventArgs e)
    {
        try
        {


            DataSet dsConnection = new DataSet();
            SqlCommand sqlCmd = new SqlCommand("GetConnecitonStrinDetailDetail", con);
            sqlCmd.CommandType = CommandType.StoredProcedure;
            sqlCmd.CommandTimeout = Int32.MaxValue;
            sqlCmd.Parameters.AddWithValue("@CircleID", Convert.ToInt32(ddDistrict.SelectedValue));
            sqlCmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(Session["Areatype"].ToString()));
            SqlDataAdapter sqlAdp = new SqlDataAdapter(sqlCmd);
            sqlAdp.Fill(dsConnection);
            if (dsConnection.Tables[0].Rows.Count > 0)
            {
                con = new SqlConnection(dsConnection.Tables[0].Rows[0]["ConectionString"].ToString());
            }

            if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
                con.Open();

            DataSet dsData = new DataSet();
            SqlCommand Cmd = new SqlCommand("GetDetailsofConnectedAndDisconnectedDefaulterList", con);
            Cmd.CommandType = CommandType.StoredProcedure;
            Cmd.CommandTimeout = Int32.MaxValue;
            Cmd.Parameters.AddWithValue("@Circle", Convert.ToInt32(ddDistrict.SelectedValue));
            Cmd.Parameters.AddWithValue("@SubDivisiONCode", Convert.ToInt32(ddSubDivison.SelectedValue));
            SqlDataAdapter da = new SqlDataAdapter(Cmd);
            da.Fill(dsData);



            // DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDetailsofConnectedAndDisconnectedDefaulterList", Params);
            Session["Connected"] = dsData.Tables[0];

            if (dsData.Tables[0].Rows.Count > 0)
            {
                grdConnectedDissconnectedDefaulter.DataSource = dsData;
                grdConnectedDissconnectedDefaulter.DataBind();
                btnPrint.Visible = true;
            }
            else
            {
                btnPrint.Visible = false;
            }
        }
        catch
        {
            con.Close();
        }

    }

    public void BindCircle()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();

        try
        {
            SqlParameter[] Params =  { 
				                             new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",Session["SerialCode"].ToString())  
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew", Params);

            ddDistrict.DataSource = dsData.Tables[0];
            ddDistrict.DataTextField = "fsCircleName";
            ddDistrict.DataValueField = "CircleOffice";
            ddDistrict.DataBind();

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
            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivNew", new SqlParameter("@CircleCode", ddDistrict.SelectedValue), new SqlParameter("@CmpCode", Session["CmpCode"]), new SqlParameter("@DivCode", Session["DivisonOffice"]), new SqlParameter("@SubDivCode", Session["SubDivisionOffice"]));
            if (ds.Tables.Count > 0)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    ddSubDivison.Items.Clear();
                    ddSubDivison.DataSource = ds.Tables[0];
                    ddSubDivison.DataTextField = "fsSubDivName";
                    ddSubDivison.DataValueField = "fanSubDivCode";
                    ddSubDivison.DataBind();
                    if (Session["OfficeTypeCode"].ToString().Equals("3"))
                    {
                        ddSubDivison.Enabled = false;
                    }
                    else
                    {
                        ddSubDivison.Items.Insert(0, li);
                        ddSubDivison.SelectedIndex = 0;
                    }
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

    public void BindCircleSubDiv()
    {
        try
        {

            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
                                            new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                            new SqlParameter("@CircleCode",Session["CircleOffice"].ToString()),
                                            new SqlParameter("@DivCode",Session["DivisonOffice"].ToString()),
                                            new SqlParameter("@fanSubDivCode",Session["SubDivisionOffice"].ToString())
                                         };

            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCircleAndDivision", Params);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddDistrict.DataSource = dsData.Tables[0];
                ddDistrict.DataValueField = "fanCircleCode";
                ddDistrict.DataTextField = "fsCircleName";
                ddDistrict.DataBind();
                if (Session["OfficeTypeCode"].ToString().Equals("2"))
                {

                    ddSubDivison.Items.Insert(0, new ListItem("ALL", "0"));
                    ddSubDivison.SelectedItem.Value = "0";
                }
            }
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
    protected void btnPrint_Click(object sender, EventArgs e)
    {
        if (Session["Connected"] != null)
        {
            DataTable connectedDisconnectedDefaulter = Session["Connected"] as DataTable;
            ExportToExcel(connectedDisconnectedDefaulter);
        }
        else
        {
            Response.Redirect("ConnectedDisconnectedDefaulterReport.aspx");
        }
    }


    public void ExportToExcel(DataTable dt)
    {

        //try
        //{
        //    string filename = "Connected & DisConnected Defaulter Report" + ".xls";
        //    System.IO.StringWriter tw = new System.IO.StringWriter();
        //    System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(tw);

        //    DataGrid dgGrid = new DataGrid();
        //    dgGrid.DataSource = dt;
        //    dgGrid.DataBind();
        //    dgGrid.RenderControl(hw);

        //    Response.ContentType = "application/vnd.ms-excel";
        //    Response.AppendHeader("Content-Disposition", "attachment; filename=" + filename + "");
        //    this.EnableViewState = false;
        //    Response.Write(tw.ToString());
        //    Response.End();
        //    ScriptManager.RegisterStartupScript(Page, Page.GetType(), Guid.NewGuid().ToString(), "HideLoader();", true);
        //}
        //catch
        //{
        //    ScriptManager.RegisterStartupScript(Page, Page.GetType(), Guid.NewGuid().ToString(), "FailedLoader();", true);
        //}

        if (dt.Rows.Count > 0)
        {
            string filename = ddDistrict.SelectedItem.Text + "Report" + ".xls";
            System.IO.StringWriter tw = new System.IO.StringWriter();
            System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(tw);
            DataGrid dgGrid = new DataGrid();
            dgGrid.DataSource = dt;
            dgGrid.DataBind();

            //Get the HTML for the control.
            dgGrid.RenderControl(hw);

            Response.ContentType = "application/vnd.ms-excel";
            Response.AppendHeader("Content-Disposition", "attachment; filename=" + filename + "");
            this.EnableViewState = false;
            Response.Write(tw.ToString());
            Response.End();
        }


    }

}