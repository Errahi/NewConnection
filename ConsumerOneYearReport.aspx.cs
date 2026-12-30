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

public partial class ConsumerOneYearReport : System.Web.UI.Page
{
    //Get connection string from web.config
    SqlConnection conn = new SqlConnection();
    String ReportUrl = string.Empty;
    ListItem li = new ListItem();
    protected void Page_Load(object sender, EventArgs e)
    {        
        li.Value = "0";
        li.Text = "ALL";
        lblMessage.Text = string.Empty;

        if (Session["ConnectionString"] != null)
        {

            if (!IsPostBack)
            {
                conn = dbConnection.GetConnection();

                if (Session["AreaType"].ToString() == "1")
                {
                    string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                    conn = new SqlConnection(Databasename);
                    BindCircle();
                }
                else if (Session["AreaType"].ToString() == "2")
                {
                    string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                    conn = new SqlConnection(Databasename);
                    BindCircle();
                }



                             else
                {
                    BindCircleSubDiv();
                }
                FillSubdivision();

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
                    if (!Convert.ToString(Session["OfficeType"]).Equals("2"))
                    {
                        ddlCircle.Enabled = false;
                    }
                    //else
                    //{
                    //    ddlCircle.Enabled = false;
                    //}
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
            DataSet dsData = SqlHelper.ExecuteDataset(conn, CommandType.StoredProcedure, "GetCircleAndDivision", Params);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlCircle.DataSource = dsData.Tables[0];
                ddlCircle.DataValueField = "fanCircleCode";
                ddlCircle.DataTextField = "fsCircleName";
                ddlCircle.DataBind();
                if (Session["OfficeTypeCode"].ToString().Equals("2"))
                {
                    ddlSubdivision.Items.Insert(0, new ListItem("ALL", "0"));
                    ddlSubdivision.SelectedItem.Value = "0";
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
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();

        try
        {
            //DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivNew", new SqlParameter("@CircleCode", ddlCircle.SelectedValue), new SqlParameter("@CmpCode", Session["CmpCode"]));
            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivNew", new SqlParameter("@CircleCode", ddlCircle.SelectedValue), new SqlParameter("@CmpCode", Session["CmpCode"]), new SqlParameter("@DivCode", Session["DivisonOffice"]), new SqlParameter("@SubDivCode", Session["SubDivisionOffice"]));
            if (ds.Tables.Count > 0)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    ddlSubdivision.Items.Clear();
                    ddlSubdivision.DataSource = ds.Tables[0];
                    ddlSubdivision.DataTextField = "fsSubDivName";
                    ddlSubdivision.DataValueField = "fanSubDivCode";
                    ddlSubdivision.DataBind();
                    if (Session["OfficeTypeCode"].ToString().Equals("3"))
                    {
                        ddlSubdivision.Enabled = false;
                    }
                    else
                    {
                        ddlSubdivision.Items.Insert(0, li);
                        ddlSubdivision.SelectedIndex = 0;
                    }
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
            if (dsConnection.Tables[0].Rows.Count > 0)
            {
                Session["CurrentConnecion"] = dsConnection.Tables[0].Rows[0]["ConectionString"].ToString();
                conn = new SqlConnection(Session["CurrentConnecion"].ToString());
            }
        }
        FillSubdivision();
    }

    protected void btnShowReport_Click(object sender, EventArgs e)
    {        
        try
        {
            lblMessage.Text = string.Empty;
            conn = dbConnection.GetConnection();

            DataSet dsConnection = new DataSet();
            SqlCommand sqlCmd = new SqlCommand("GetConnecitonStrinDetailDetail", conn);
            sqlCmd.CommandType = CommandType.StoredProcedure;
            sqlCmd.CommandTimeout = Int32.MaxValue;
            sqlCmd.Parameters.AddWithValue("@CircleID", Convert.ToInt32(ddlCircle.SelectedValue));
            sqlCmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(Session["Areatype"].ToString()));
            SqlDataAdapter sqlAdp = new SqlDataAdapter(sqlCmd);
            sqlAdp.Fill(dsConnection);
            if (dsConnection.Tables[0].Rows.Count > 0)
            {
                conn = new SqlConnection(dsConnection.Tables[0].Rows[0]["ConectionString"].ToString());
            }

            if (conn.State == ConnectionState.Closed || conn.State == ConnectionState.Broken)
                conn.Open();

              string subdivision = string.Empty;
            try {

                if (Convert.ToInt32(txtReckey.Text.Substring(0, 2)) == 0)
                {
                    subdivision = txtReckey.Text.Substring(2, 3);
                }
            }
            catch
            {
                subdivision = txtReckey.Text.Substring(0, 3);
            }            

           // string subdivision = txtReckey.Text.Substring(0, 3);
            if (ddlSubdivision.Items.FindByText(subdivision) == null && ddlSubdivision.SelectedValue=="0")
            {
                lblMessage.Text = "This Reckey does not exist in " + ddlCircle.SelectedItem.Text;
                return;
            }
            if (!ddlSubdivision.SelectedItem.Text.Equals(subdivision) && ddlSubdivision.SelectedValue != "0")
            {
                lblMessage.Text = "This Reckey does not Match in this subdivision " + ddlSubdivision.SelectedItem.Text;
                return;
            }

            DataSet dsDefaulter = new DataSet();
            SqlCommand sqlCmdNew = new SqlCommand("getConsumerYearlyDetail", conn);
            sqlCmdNew.CommandType = CommandType.StoredProcedure;
            sqlCmdNew.CommandTimeout = Int32.MaxValue;
            sqlCmdNew.Parameters.AddWithValue("@CircleCode", Convert.ToInt32(ddlCircle.SelectedValue));
            sqlCmdNew.Parameters.AddWithValue("@SubdivCode", Convert.ToInt32(ddlSubdivision.SelectedValue));
            sqlCmdNew.Parameters.AddWithValue("@fsreckey", txtReckey.Text.Trim());
            sqlCmdNew.Parameters.AddWithValue("@StartDate", FirstDayOfMonthFromDateTime(txtStartDate.Text.Trim()));
            sqlCmdNew.Parameters.AddWithValue("@EndDate", LastDayOfMonthFromDateTime(txtEndDate.Text.Trim()));
            SqlDataAdapter sqlAdpNEWW = new SqlDataAdapter(sqlCmdNew);
            sqlAdpNEWW.Fill(dsDefaulter);
            if (dsDefaulter.Tables[0].Rows.Count > 0)
            {
                Session["Connection"] = dsDefaulter.Tables[0];
                grdOneYearReport.DataSource = dsDefaulter;
                grdOneYearReport.DataBind();
                btnExport.Visible = true;
            }
            else
            {
                Session["Connection"] = dsDefaulter.Tables[0];
                grdOneYearReport.DataSource = dsDefaulter;
                grdOneYearReport.DataBind();
                btnExport.Visible = false;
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

    public DateTime FirstDayOfMonthFromDateTime(string startdate)
    {
        string StartDate = DateTime.ParseExact(txtStartDate.Text, "dd/MM/yyyy", null).ToString("dd/MM/yyyy");
        DateTime statrtdate = Convert.ToDateTime("01/01/2014");
        if (!string.IsNullOrEmpty(startdate))
        {
            statrtdate = Convert.ToDateTime(DateTime.ParseExact(txtStartDate.Text, "dd/MM/yyyy", null).ToString("dd/MM/yyyy"));
        }
        return statrtdate;
    }

    public DateTime LastDayOfMonthFromDateTime(string EndDate)
    {

        DateTime EnddDate = DateTime.Today;
        if (!string.IsNullOrEmpty(EndDate))
        {
            EnddDate = Convert.ToDateTime(DateTime.ParseExact(txtEndDate.Text, "dd/MM/yyyy", null).ToString("dd/MM/yyyy"));
        }
        return EnddDate;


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
        grdOneYearReport.RenderControl(oHtmlTextWriter);
        Response.Write(oStringWriter.ToString());
        Response.End();


    }

    public override void VerifyRenderingInServerForm(Control control)
    {
        //
    }


}