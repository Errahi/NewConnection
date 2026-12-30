using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.Script.Services;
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
using System.Web.Script.Serialization;
using System.Net.Http.Headers;

public partial class viewFeedback : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
        con = new SqlConnection(Databasename);
        try
        {

            SqlParameter[] Params = {

              };

            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "FeedbackPieChartData", Params);
            dbConnection.Dispose(con);
            Int64 total = 0;
            lblTotalClosedApplication.Text = dsData.Tables[1].Rows[0]["appcount"].ToString();
            if (dsData.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < dsData.Tables[0].Rows.Count; i++)
                {
                    if (dsData.Tables[0].Rows[i]["rate"].ToString() == "Excellent")
                    {
                        lblExcellent.Text = dsData.Tables[0].Rows[i]["appcount"].ToString();
                    }
                    if (dsData.Tables[0].Rows[i]["rate"].ToString() == "Very Good")
                    {
                        lblVeryGood.Text = dsData.Tables[0].Rows[i]["appcount"].ToString();
                    }
                    if (dsData.Tables[0].Rows[i]["rate"].ToString() == "Good")
                    {
                        lblGood.Text = dsData.Tables[0].Rows[i]["appcount"].ToString();
                    }
                    if (dsData.Tables[0].Rows[i]["rate"].ToString() == "Average")
                    {
                        lblBad.Text = dsData.Tables[0].Rows[i]["appcount"].ToString();
                    }
                    if (dsData.Tables[0].Rows[i]["rate"].ToString() == "Unsatisfactory")
                    {
                        lblVeryBad.Text = dsData.Tables[0].Rows[i]["appcount"].ToString();
                    }
                    total = total + Convert.ToInt64(dsData.Tables[0].Rows[i]["appcount"].ToString());
                }
            }
            lblTotalFeedback.Text = total.ToString();
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public string GetPiechartData()
    {
        string Resultdata = string.Empty;
        System.Text.StringBuilder strData = new System.Text.StringBuilder();

        string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
        con = new SqlConnection(Databasename);
        try
        {

            SqlParameter[] Params = {
              
              };

           DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "FeedbackPieChartData", Params);
            dbConnection.Dispose(con);
            

            strData.Append("{[");
            if (dsData.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < dsData.Tables[0].Rows.Count; i++)
                {
                    strData.Append("{");
                    strData.Append("\"name\":\"" + dsData.Tables[0].Rows[i]["rate"].ToString() + "\",");
                    strData.Append("\"y\":\"" + dsData.Tables[0].Rows[i]["appcount"].ToString() + "\"");
                    strData.Append("},");
                }
                strData.Remove(strData.Length - 1, 1);
                strData.Append("]}");
            }
            else
            {
                strData.Append("]}");
            }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }

        return Resultdata;
    }





    protected void btnSearchSummary_Click(object sender, EventArgs e)
    {
        //try
        //{
        //    string DBName = string.Empty;

        //    if (Session["AreaType"].ToString() == "1")
        //    {
        //        DBName = "UhDemoTestApplicationForm";
        //    }
        //    else if (Session["AreaType"].ToString() == "2")
        //    {
        //        DBName = "dhDemoTestApplicationForm";
        //    }


        //    ReportViewer1.Visible = true;
        //    string con = System.Configuration.ConfigurationManager.AppSettings["reportsource"];
        //    ReportViewer1.ServerReport.ReportServerUrl = new Uri(con);
        //    ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        //    ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;

        //    string FromDate = DateTime.ParseExact(txtConnFromDate.Value.Trim(), "dd-MM-yyyy", null).ToString("MM/dd/yyyy");
        //    string ToDate = DateTime.ParseExact(txtConnToDate.Value.Trim(), "dd-MM-yyyy", null).ToString("MM/dd/yyyy");

        //    if (Request.QueryString["Type"] == "DSS")
        //    {
        //        ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptPerformanceNewConnectionDssoLat";//ConsumerTracking
        //    }
        //    else
        //    {
        //        ReportViewer1.ServerReport.ReportPath = "/UHVNL/RptPerformanceNewConnectionLat";//ConsumerTracking
        //    }
        //    List<ReportParameter> parms = new List<ReportParameter>();
        //    parms.Add(new ReportParameter("Databasename", DBName));
        //    parms.Add(new ReportParameter("CircleID", ddlCircleNew.SelectedValue));
        //    parms.Add(new ReportParameter("DivisionID", ddlDivisionNew.SelectedValue));
        //    parms.Add(new ReportParameter("SubdivisionID", ddlSubDivisionNew.SelectedValue));
        //    parms.Add(new ReportParameter("Categoryname", ddlCategory.SelectedValue));
        //    parms.Add(new ReportParameter("FromDate", FromDate));
        //    parms.Add(new ReportParameter("ToDate", ToDate));
        //    parms.Add(new ReportParameter("AppType", ddlNewConnReConn.SelectedValue));
        //    parms.Add(new ReportParameter("Type", ddlType.SelectedValue));
        //    parms.Add(new ReportParameter("OfficeType", hdnType.Value));
        //    parms.Add(new ReportParameter("CatFilter", ddlCatFilter.SelectedValue));
        //    ReportViewer1.ServerReport.SetParameters(parms);
        //    ReportViewer1.ServerReport.Refresh();
        //}
        //catch (Exception ex)
        //{ dbConnection.Dispose(con); }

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