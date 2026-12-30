using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using System.Net;
using Microsoft.Reporting.WebForms;
using System.Security.Principal;
using DatabaseLayer.Conn;
using System.IO;


public partial class TopDefaulterList : System.Web.UI.Page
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
                if (Session["OfficeTypeCode"].ToString().Equals("2"))
                {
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
            if (conn.State == ConnectionState.Closed || conn.State == ConnectionState.Broken)
                conn.Open();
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
            conn.Close();
        }
        FillSubdivision();
    }



    protected void btnShowReport_Click(object sender, EventArgs e)
    {
        conn = dbConnection.GetConnection();
        try
        {
            if (conn.State == ConnectionState.Closed || conn.State == ConnectionState.Broken)
                conn.Open();

            DataSet dsDefaulter = new DataSet();
            SqlCommand sqlCmd = new SqlCommand("GetT100AndTop10Defaulter", conn);
            sqlCmd.CommandType = CommandType.StoredProcedure;
            sqlCmd.CommandTimeout = Int32.MaxValue;
            sqlCmd.Parameters.AddWithValue("@CircleCode", Convert.ToInt32(ddlCircle.SelectedValue));
            sqlCmd.Parameters.AddWithValue("@SubdivCode", Convert.ToInt32(ddlSubdivision.SelectedValue));
            sqlCmd.Parameters.AddWithValue("@Category", Convert.ToInt32(ddlCategory.SelectedValue));
            sqlCmd.Parameters.AddWithValue("@Type", Convert.ToInt32(ddlType.SelectedValue));
            SqlDataAdapter sqlAdp = new SqlDataAdapter(sqlCmd);
            sqlAdp.Fill(dsDefaulter);

            grdDefaulter.DataSource = dsDefaulter;
            grdDefaulter.DataBind();
            btnExport.Visible = true;
            if (dsDefaulter.Tables[1].Rows.Count > 0)
            {
                divAbstractReport.Visible = true;

                grdAbstractReport.DataSource = dsDefaulter.Tables[1];
                grdAbstractReport.DataBind();
            }
            else
            {
                divAbstractReport.Visible = false;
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


    protected void btnExport_Click(object sender, EventArgs e)
    {
        string attachment = "attachment; filename=" + ddlCircle.SelectedItem.Text + "Defaulter" + ".xls";
        Response.Clear();
        Response.Buffer = true;
        Response.AddHeader("content-disposition", attachment);
        Response.ContentType = "application/vnd.ms-excel";
        Response.Charset = "";

        StringWriter oStringWriter = new StringWriter();
        HtmlTextWriter oHtmlTextWriter = new HtmlTextWriter(oStringWriter);
        grdDefaulter.RenderControl(oHtmlTextWriter);
        Response.Write(oStringWriter.ToString());
        Response.End();


    }

    protected void btnExportTopTen_Click(object sender, EventArgs e)
    {
        string attachment = "attachment; filename=" + ddlCircle.SelectedItem.Text + "Abstract" + ".xls";
        Response.Clear();
        Response.Buffer = true;
        Response.AddHeader("content-disposition", attachment);
        Response.ContentType = "application/vnd.ms-excel";
        Response.Charset = "";

        StringWriter oStringWriter = new StringWriter();
        HtmlTextWriter oHtmlTextWriter = new HtmlTextWriter(oStringWriter);
        grdAbstractReport.RenderControl(oHtmlTextWriter);
        Response.Write(oStringWriter.ToString());
        Response.End();


    }



    public override void VerifyRenderingInServerForm(Control control)
    {
        //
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