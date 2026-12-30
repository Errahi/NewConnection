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

public partial class RptTotalApplicationDetailNewConnection : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
           
              //  con = dbConnection.GetConnection();

                hdnType.Value = Session["OfficeType"].ToString();
                hdnZoneCode.Value = Session["ZoneOffice"].ToString();
                hdnCircleCode.Value = Session["CircleOffice"].ToString();
                hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
                hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();

                UserName = Session["UserName"].ToString();
                ApplicationName = Session["Name"].ToString();
                if (!Page.IsPostBack)
                {
                BindZone();
                BindCircleSubDiv(Convert.ToInt32(hdnZoneCode.Value));
                BindCircleWiseDivision(Convert.ToInt32(hdnZoneCode.Value), Convert.ToInt32(hdnCircleCode.Value), Convert.ToInt32(hdnDivisionCode.Value));
                BindSubdivision(Convert.ToInt32(hdnZoneCode.Value), Convert.ToInt32(hdnCircleCode.Value), Convert.ToInt32(hdnDivisionCode.Value), Convert.ToInt32(hdnSubDivisionCode.Value));

            }
                else
                {
                   
                    //BindCircleSubDiv();
                }
                if (hdnType.Value == "16")
                {
                    A1.Visible = false;
                    lnkHome.HRef = "javascript:void(0)";
                }
                else
                {
                    A1.Visible = true;
                }
                if (Request.QueryString["t"] != null)
                {
                    dbType.Value = Convert.ToString(Request.QueryString["t"]);
                }

                

                if (hdnType.Value == "2")
                {

                    li_HEPCReport.Visible = true;
                }

                else
                {
                    li_HEPCReport.Visible = false;

                }

                if (hdnType.Value == "2")
                {

                    li_ManPay.Visible = true;
                }

                else
                {
                    li_ManPay.Visible = false;

                }

                if (hdnType.Value == "2")
                {

                    li_saralrecon.Visible = true;
                }

                else
                {
                    li_saralrecon.Visible = false;

                }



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
            Response.Redirect("logout.aspx", true);
        }
    }

    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }


    public void BindZone()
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
                                             new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",Session["SerialCode"].ToString())
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetZoneDetailByUserIDNew2021", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlZoneNew.DataSource = dsData.Tables[0];
                ddlZoneNew.DataValueField = "ZoneCode";
                ddlZoneNew.DataTextField = "ZoneName";
                ddlZoneNew.DataBind();
                //ddlCircleNew.Items.Insert(0, new ListItem("ALL", "0"));
                if (Session["OfficeType"].ToString() == "2" || Session["OfficeType"].ToString() == "15" || Session["OfficeType"].ToString() == "25")
                {
                    ddlZoneNew.Items.Insert(0, new ListItem("ALL", "0"));
                }
            }

            if (Session["OfficeType"].ToString() == "5" || Session["OfficeType"].ToString() == "3" || Session["OfficeType"].ToString() == "26")
            {
                ddlZoneNew.Enabled = false;
            }
            else
            {
                ddlZoneNew.Enabled = true;
            }


        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
    }
    public void BindCircleSubDiv(int ZoneID)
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
                                             new SqlParameter("@ZoneID",ddlZoneNew.SelectedValue) ,
                                             new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",Session["SerialCode"].ToString())
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew2021", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlCircleNew.DataSource = dsData.Tables[0];
                ddlCircleNew.DataValueField = "CircleOffice";
                ddlCircleNew.DataTextField = "fsCircleName";
                ddlCircleNew.DataBind();
                //ddlCircleNew.Items.Insert(0, new ListItem("ALL", "0"));
                if (Session["OfficeType"].ToString() == "2" || Session["OfficeType"].ToString() == "15" || Session["OfficeType"].ToString() == "25" || Session["OfficeType"].ToString() == "26")
                {
                    ddlCircleNew.Items.Insert(0, new ListItem("ALL", "0"));
                }
            }

            if (Session["OfficeType"].ToString() == "5" || Session["OfficeType"].ToString() == "3")
            {
                ddlCircleNew.Enabled = false;
            }
            else
            {
                ddlCircleNew.Enabled = true;
            }


        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
    }
    public void BindCircleWiseDivision(int ZoneID, int CircleID, int DivisionCode)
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
            //int ZoneID = Convert.ToInt32(ddlZoneNew.SelectedValue);

            SqlParameter[] Params =  {

                                             new SqlParameter("@ZoneID",ddlZoneNew.SelectedValue) ,
                                             new SqlParameter("@CircleCode",CircleID),
                                             new SqlParameter("@DivisionCode",DivisionCode),

                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDivisionByCircleCodeForRefund2021", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlDivisionNew.DataSource = dsData.Tables[0];
                ddlDivisionNew.DataValueField = "fanDivCode";
                ddlDivisionNew.DataTextField = "fsDivName";
                ddlDivisionNew.DataBind();
                //ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));


            }



            else
            {
                ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
            }


            if (Session["OfficeType"].ToString() == "3")
            {
                ddlDivisionNew.Enabled = false;
            }
            else
            {
                ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                ddlDivisionNew.Enabled = true;
            }

            //else
            //{
            //    ddlDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
            //}
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
    }
    public void BindSubdivision(int ZoneID, int CircleID, int DivisionID, int SubdivisionID)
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
                                          new SqlParameter("@ZoneID",ddlZoneNew.SelectedValue) ,
                                             new SqlParameter("@CircleCode",CircleID),
                                             new SqlParameter("@DivisionID",DivisionID),
                                              new SqlParameter("@SubDivCode",SubdivisionID)
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivisionByCircleCodeForRefund2021", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlSubDivisionNew.DataSource = dsData.Tables[0];
                ddlSubDivisionNew.DataValueField = "fanSubDivCode";
                ddlSubDivisionNew.DataTextField = "fsSubDivName";
                ddlSubDivisionNew.DataBind();
                //ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                //ddlSubDivisionNew.SelectedItem.Value = "0";
            }

            else
            {
                ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
            }


            if (Session["OfficeType"].ToString() == "3")
            {
                ddlSubDivisionNew.Enabled = false;
            }
            else
            {
                ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
                ddlSubDivisionNew.Enabled = true;
            }

            //else
            //{
            //    ddlSubDivisionNew.Items.Insert(0, new ListItem("ALL", "0"));
            //}
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
    }
    protected void ddlZoneNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int ZoneID = Convert.ToInt32(ddlZoneNew.SelectedValue);
        BindCircleSubDiv(ZoneID);
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindCircleWiseDivision(ZoneID, CircleID, Convert.ToInt32(hdnDivisionCode.Value));
        int DivisionId = Convert.ToInt32(ddlDivisionNew.SelectedValue);
        BindSubdivision(ZoneID, CircleID, DivisionId, Convert.ToInt32(hdnSubDivisionCode.Value));
    }
    protected void ddlCircleNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int ZoneID = Convert.ToInt32(ddlZoneNew.SelectedValue);
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindCircleWiseDivision(ZoneID, CircleID, Convert.ToInt32(hdnDivisionCode.Value));

    }
    protected void ddlDivisionNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int ZoneID = Convert.ToInt32(ddlZoneNew.SelectedValue);
        int DivisionId = Convert.ToInt32(ddlDivisionNew.SelectedValue);
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindSubdivision(ZoneID, CircleID, DivisionId, Convert.ToInt32(hdnSubDivisionCode.Value));
    }
    protected void ddlSubDivisionNew_SelectedIndexChanged(object sender, EventArgs e)
    {

    }


    protected void btnSearchSummary_Click(object sender, EventArgs e)
    {
        try
        {
           // if ((DateTime.ParseExact(txtConnToDate.Value.Trim(), "dd-MM-yyyy", CultureInfo.InvariantCulture) - DateTime.ParseExact(txtConnFromDate.Value.Trim(), "dd-MM-yyyy", CultureInfo.InvariantCulture)).TotalDays > 180)
           // {
           //     Page.ClientScript.RegisterStartupScript(this.GetType(), "aa", "<script language='javascript'>alert('Start Date and End Date must be within 180 days!');</script>");
           // }
           // else
           // {
                string DBName = "dhDemoTestApplicationForm";

                ReportViewer1.Visible = true;
                string con = System.Configuration.ConfigurationManager.AppSettings["reportsource"];
                ReportViewer1.ServerReport.ReportServerUrl = new Uri(con);
                ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
                ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;

                string FromDate = DateTime.ParseExact(txtConnFromDate.Value.Trim(), "dd-MM-yyyy", null).ToString("MM/dd/yyyy");
                string ToDate = DateTime.ParseExact(txtConnToDate.Value.Trim(), "dd-MM-yyyy", null).ToString("MM/dd/yyyy");
                List<ReportParameter> parms = new List<ReportParameter>();
                if (ddlReportType.SelectedValue == "0")
                {

                    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptTotalApplicationDetailNewConnection";//ConsumerTracking
                    parms.Add(new ReportParameter("Databasename", DBName));
                    parms.Add(new ReportParameter("Type", "0"));
                }
                else if (ddlReportType.SelectedValue == "2")
                {

                    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptCancelledConnectionDetail";//ConsumerTracking
                    parms.Add(new ReportParameter("Databasename", DBName));
                    parms.Add(new ReportParameter("Type", "2"));
                }
                else if (ddlReportType.SelectedValue == "1")
                {


                    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptConnectionDetailStatus";//ConsumerTracking
                    parms.Add(new ReportParameter("Databasename", DBName));
                }
                else if (ddlReportType.SelectedValue == "7")
                {


                    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptConnectionDetailStatusRapdrp";//ConsumerTracking
                    parms.Add(new ReportParameter("Databasename", DBName));
                }
                else if (ddlReportType.SelectedValue == "5")
                {

                    parms.Add(new ReportParameter("Type", "5"));
                    parms.Add(new ReportParameter("Databasename", DBName));
                    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptCancelledPaidConnectionDetail";//ConsumerTracking
                }
                else if (ddlReportType.SelectedValue == "4")
                {

                    parms.Add(new ReportParameter("Type", "6"));
                    parms.Add(new ReportParameter("Databasename", DBName));
                    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptOverduePendingApplication";//ConsumerTracking
                }
                else if (ddlReportType.SelectedValue == "3")
                {
                    parms.Add(new ReportParameter("Type", "102"));
                    parms.Add(new ReportParameter("Databasename", DBName));
                    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptPendingApplication";//ConsumerTracking
                }
                else if (ddlReportType.SelectedValue == "6")
                {
                    parms.Add(new ReportParameter("Type", "103"));
                    parms.Add(new ReportParameter("Databasename", DBName));
                    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptPendingApplication";//ConsumerTracking
                }

                else if (ddlReportType.SelectedValue == "8")
                {
                    parms.Add(new ReportParameter("Type", "104"));
                    parms.Add(new ReportParameter("Databasename", DBName));
                    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptPendingApplication";//ConsumerTracking
                }
                else if (ddlReportType.SelectedValue == "9")
                {
                    parms.Add(new ReportParameter("Type", ddlReportType.SelectedValue));
                    parms.Add(new ReportParameter("Databasename", DBName));
                    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptApMotorcostOfflineOnline";//ConsumerTracking
                }
                parms.Add(new ReportParameter("ZoneID", ddlZoneNew.SelectedValue));
                parms.Add(new ReportParameter("CircleCode", ddlCircleNew.SelectedValue));
                parms.Add(new ReportParameter("DivCode", ddlDivisionNew.SelectedValue));
                parms.Add(new ReportParameter("SubdivID", ddlSubDivisionNew.SelectedValue));
                parms.Add(new ReportParameter("FromDate", FromDate));
                parms.Add(new ReportParameter("ToDate", ToDate));
                parms.Add(new ReportParameter("category", ddlCategory.SelectedValue));
                parms.Add(new ReportParameter("AreaType", Session["AreaType"].ToString()));
                parms.Add(new ReportParameter("supplytype", ddlNewConnReConn.SelectedValue));
                parms.Add(new ReportParameter("OfficeType", Session["OfficeType"].ToString()));
                parms.Add(new ReportParameter("Agency", ddlAgency.SelectedValue));


                ReportViewer1.ServerReport.SetParameters(parms);
                ReportViewer1.ServerReport.Refresh();
           // }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }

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