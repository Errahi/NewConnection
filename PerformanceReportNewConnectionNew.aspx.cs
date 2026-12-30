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

public partial class PerformanceReportNewConnectionNew : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;
    StringBuilder htmlTable = new StringBuilder();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            btnExport.Visible = false;
            pnk.Visible = false;
            con = dbConnection.GetConnection();

                hdnType.Value = Session["OfficeType"].ToString();
                hdnCircleCode.Value = Session["CircleOffice"].ToString();
                hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
                hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();

                UserName = Session["UserName"].ToString();
                ApplicationName = Session["Name"].ToString();
                hdnUserName.Value = Session["UserName"].ToString();
                if (!Page.IsPostBack)
                {
                    BindCircleSubDiv();
                    BindCircleWiseDivision(Convert.ToInt32(hdnCircleCode.Value), Convert.ToInt32(hdnDivisionCode.Value));
                    BindSubdivision(Convert.ToInt32(hdnCircleCode.Value), Convert.ToInt32(hdnDivisionCode.Value), Convert.ToInt32(hdnSubDivisionCode.Value));
                 
                }
                else
                {
                    //BindCircleSubDiv();
                }
               
                if (Request.QueryString["t"] != null)
                {
                    dbType.Value = Convert.ToString(Request.QueryString["t"]);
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
            Response.Redirect("login.aspx", true);
        }
    }

    public void GetLastLogin()
    {
       // spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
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
				                             new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",Session["SerialCode"].ToString())  
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew", Params);
            dbConnection.Dispose(con);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlCircleNew.DataSource = dsData.Tables[0];
                ddlCircleNew.DataValueField = "CircleOffice";
                ddlCircleNew.DataTextField = "fsCircleName";
                ddlCircleNew.DataBind();
                //ddlCircleNew.Items.Insert(0, new ListItem("ALL", "0"));
                if (Session["OfficeType"].ToString() == "2" || Session["OfficeType"].ToString() == "15" || Session["OfficeType"].ToString() == "25")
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

    public void BindCircleWiseDivision(int CircleID, int DivisionCode)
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
				                          
                                             new SqlParameter("@CircleCode",CircleID),
                                             new SqlParameter("@DivisionCode",DivisionCode)
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDivisionByCircleCodeForRefund", Params);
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

    public void BindSubdivision(int CircleID, int DivisionID, int SubdivisionID)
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
				                          
                                             new SqlParameter("@CircleCode",CircleID),
                                             new SqlParameter("@DivisionID",DivisionID),
                                              new SqlParameter("@SubDivCode",SubdivisionID)
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivisionByCircleCodeForRefund", Params);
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

    protected void ddlCircleNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindCircleWiseDivision(CircleID, Convert.ToInt32(hdnDivisionCode.Value));
    }
    protected void ddlDivisionNew_SelectedIndexChanged(object sender, EventArgs e)
    {
        int DivisionId = Convert.ToInt32(ddlDivisionNew.SelectedValue);
        int CircleID = Convert.ToInt32(ddlCircleNew.SelectedValue);
        BindSubdivision(CircleID, DivisionId, Convert.ToInt32(hdnSubDivisionCode.Value));
    }
    protected void ddlSubDivisionNew_SelectedIndexChanged(object sender, EventArgs e)
    {

    }


    protected void btnSearchSummary_Click(object sender, EventArgs e)
    {
        try
        {
            string month = hdnmonthfrom.Value;
            string year = hdnYearfrom.Value;

            string FromDate = year + "-" + month + "-01";
            string ToDate = hdnYearfrom1.Value + "-" + hdnmonthfrom1.Value + "-" + DateTime.DaysInMonth(Convert.ToInt32(hdnYearfrom1.Value), Convert.ToInt32(hdnmonthfrom1.Value));


            //string FromDate = DateTime.ParseExact(txtConnFromDate.Value.Trim(), "dd-MM-yyyy", null).ToString("MM/dd/yyyy");
            //string ToDate = DateTime.ParseExact(txtConnToDate.Value.Trim(), "dd-MM-yyyy", null).ToString("MM/dd/yyyy");

            FromDateToDate.Text = "From Date : "+ FromDate + " &nbsp;&nbsp;&nbsp;&nbsp; To Date : " + ToDate + "";
            lblApplicationType.Text = "ApplicationType : "+ ddlNewConnReConn.SelectedItem.Text + " &nbsp;&nbsp;&nbsp;&nbsp; Category : " + ddlCategory.Text + "";

            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            //SqlParameter[] Params =  {
            //                                 new SqlParameter("@CircleID",ddlCircleNew.SelectedValue),
            //                                 new SqlParameter("@DivisionID",ddlDivisionNew.SelectedValue),
            //                                  new SqlParameter("@SubdivisionID",ddlSubDivisionNew.SelectedValue),
            //                                  new SqlParameter("@Categoryname",ddlCategory.SelectedValue),
            //                                 new SqlParameter("@FromDate",FromDate),
            //                                  new SqlParameter("@ToDate",ToDate),
            //                                   new SqlParameter("@AppType",ddlNewConnReConn.SelectedValue),
            //                                 new SqlParameter("@Type",ddlType.SelectedValue),
            //                                  new SqlParameter("@OfficeType",hdnType.Value),
            //                                  new SqlParameter("@CatFilter",ddlCatFilter.SelectedValue)
            //                             };
            SqlCommand cmd = new SqlCommand("RptPerformanceNewConnectionNew", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add("@CircleID", SqlDbType.Int).Value = ddlCircleNew.SelectedValue;
            cmd.Parameters.Add("@DivisionID", SqlDbType.Int).Value = ddlDivisionNew.SelectedValue;
            cmd.Parameters.Add("@SubdivisionID", SqlDbType.Int).Value = ddlSubDivisionNew.SelectedValue;
            cmd.Parameters.Add("@Categoryname", SqlDbType.VarChar).Value = ddlCategory.SelectedValue;
            cmd.Parameters.Add("@FromDate", SqlDbType.Date).Value = FromDate;
            cmd.Parameters.Add("@ToDate", SqlDbType.Date).Value = ToDate;
            cmd.Parameters.Add("@AppType", SqlDbType.Int).Value = ddlNewConnReConn.SelectedValue;
            cmd.Parameters.Add("@Type", SqlDbType.Int).Value = ddlType.SelectedValue;
            cmd.Parameters.Add("@OfficeType", SqlDbType.Int).Value = hdnType.Value;
            cmd.Parameters.Add("@CatFilter", SqlDbType.Int).Value = ddlCatFilter.SelectedValue;
            cmd.CommandTimeout = Int32.MaxValue;
            cmd.ExecuteNonQuery();
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet dsData = new DataSet();
            adp.Fill(dsData);
           // DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "RptPerformanceNewConnection", Params);
            dbConnection.Dispose(con);

            if (dsData.Tables.Count > 0)
            {
                if (dsData.Tables[0].Rows.Count > 0)
                {
                    pnk.Visible = true;
                    btnExport.Visible = true;
                    for (int i = 0; i < dsData.Tables[0].Rows.Count; i++)
                    {
                        
                        
                            htmlTable.Append("<tr >");
                        if (ddlType.SelectedValue.ToString() == "1")
                        {
                            htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["CircleName"] + "</td>");
                        }
                        else if (ddlType.SelectedValue.ToString() == "2")
                        { htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["DivisionName"] + "</td>"); }
                        else 
                        { htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["SubdivisionName"] + "</td>"); }
                        
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["pendingdec2017"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["ReceivedConnection"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["RejectedConnectionDuetoNonPayment"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["RejectedConnectionWithOtherReason"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["TotalRejectedConnection"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["ReleaseConnectionWithIn7Days"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["ReleaseConnectionWithIn15Days"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["ReleaseConnectionWithIn30Days"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["ReleaseConnectionAfter30Days"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["TotalReleased"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["NoofPendingApplications"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["OverDuePendingApplications"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["PendingDueToSystemConstraint"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["ComplianceofDemandNotice"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["SCOGenerate"] + "</td>");
                        htmlTable.Append("<td>" + dsData.Tables[0].Rows[i]["StageofReleaseofConnection"] + "</td>");
                        //htmlTable.Append("<td style='font-size:22px;text-align:center;'> <a href='registeruser.aspx?id=" + dsData.Tables[0].Rows[i]["id"] + "'><i class='ft-edit'></i></a> &nbsp;&nbsp; <a href='deleteuser.aspx?id=" + dsData.Tables[0].Rows[i]["id"] + "'><i class='ft-trash-2 danger'></i></a> </td>");
                        htmlTable.Append("</tr>");
                        
                        
                    }

                    DBDataPlaceHolder.Controls.Add(new Literal { Text = htmlTable.ToString() });
                }
                else
                {
                    
                    htmlTable.Append("<tr>");
                    htmlTable.Append("<td align='center' colspan='" + dsData.Tables[0].Columns.Count + "'>There is no Record.</td>");
                    //htmlTable.Append("<td>Tiger Nixon</td><td>System Architect</td><td>Edinburgh</td><td>61</td><td style='font-size:22px;text-align:center;'> <a href='#'><i class='ft-download'></i></a> </td>");
                    htmlTable.Append("</tr>");
                    htmlTable.Append("</tbody>");
                    DBDataPlaceHolder.Controls.Add(new Literal { Text = htmlTable.ToString() });
                }
            }

            //ReportViewer1.Visible = true;
            //string con = System.Configuration.ConfigurationManager.AppSettings["reportsource"];
            //ReportViewer1.ServerReport.ReportServerUrl = new Uri(con);
            //ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
            //ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;

            //string FromDate = DateTime.ParseExact(txtConnFromDate.Value.Trim(), "dd-MM-yyyy", null).ToString("MM/dd/yyyy");
            //string ToDate = DateTime.ParseExact(txtConnToDate.Value.Trim(), "dd-MM-yyyy", null).ToString("MM/dd/yyyy");

            //if (Request.QueryString["Type"] == "DSS")
            //{
            //    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptPerformanceNewConnectionDssoLat";//ConsumerTracking
            //}
            //else
            //{
            //    ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptPerformanceNewConnectionLat";//ConsumerTracking
            //}
            //List<ReportParameter> parms = new List<ReportParameter>();
            //parms.Add(new ReportParameter("Databasename", DBName));
            //parms.Add(new ReportParameter("CircleID", ddlCircleNew.SelectedValue));
            //parms.Add(new ReportParameter("DivisionID", ddlDivisionNew.SelectedValue));
            //parms.Add(new ReportParameter("SubdivisionID", ddlSubDivisionNew.SelectedValue));
            //parms.Add(new ReportParameter("Categoryname", ddlCategory.SelectedValue));
            //parms.Add(new ReportParameter("FromDate", FromDate));
            //parms.Add(new ReportParameter("ToDate", ToDate));
            //parms.Add(new ReportParameter("AppType", ddlNewConnReConn.SelectedValue));
            //parms.Add(new ReportParameter("Type", ddlType.SelectedValue));
            //parms.Add(new ReportParameter("OfficeType", hdnType.Value));
            //parms.Add(new ReportParameter("CatFilter", ddlCatFilter.SelectedValue));
            //ReportViewer1.ServerReport.SetParameters(parms);
            //ReportViewer1.ServerReport.Refresh();
        }
        catch (Exception ex)
        { dbConnection.Dispose(con); }

    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        try
        {
            Response.Clear();
            Response.Buffer = true;
            Response.AddHeader("content-disposition", "attachment;filename=MonthWiseData.xls");
            Response.Charset = "";
            Response.ContentType = "application/vnd.ms-excel";
            Response.Output.Write(Request.Form[hfGridHtml.UniqueID]);
            Response.Flush();
            Response.End();
        }
        catch (Exception ex)
        {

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