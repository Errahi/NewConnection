using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Microsoft.Reporting.WebForms;
using Reporting;
using reportingService;
using System.IO;
using System.Data;
using System.Net;
using System.Data.SqlClient;
using System.Configuration;
using Microsoft.ApplicationBlocks.Data;
using DatabaseLayer.Conn;

public partial class ConnectionPrintPDF : System.Web.UI.Page
{
    private ReportingService2005 rs;
    private ReportExecutionService rsExec;
    SqlConnection con = null;
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (Page.IsPostBack == false)
          {
                Reporting.ParameterValue[] parameters = new Reporting.ParameterValue[2];
                Reporting.ParameterValue[] parameters1 = new Reporting.ParameterValue[3];
                Reporting.ParameterValue[] parameters2 = new Reporting.ParameterValue[3];

                string encryptedQueryString = Context.Request.Url.ToString();
                
                encryptedQueryString = encryptedQueryString.Split('&')[2];
                
                string ApplicationNumber = "";
                encryptedQueryString = encryptedQueryString.Replace("%2f", "/").Replace("%3d", "=").Replace("RegNum=", "");
                if (!string.IsNullOrEmpty(encryptedQueryString))
                {
                    
                    encryptedQueryString = encryptedQueryString.Replace("%", "/");
                    string decryptedQueryString = AESEncrytDecry.DecryptStringAES(encryptedQueryString);
                    
                    string[] decryptedQueryString1 = decryptedQueryString.Split('&');
                     ApplicationNumber = decryptedQueryString1[0].Split('=')[1];
                    
                   // ApplicationNumber = ApplicationNumber.Replace("Appid","");
                }

                parameters[0] = new Reporting.ParameterValue();
                parameters[0].Name = "ID";
                parameters[0].Value = ApplicationNumber;// Request.QueryString["RegNum"].ToString();  //Session["usrcod"].ToString(); 
				//Changes By Rahi 23.04.2025
				ViewState.Add("appno", ApplicationNumber.ToString());	
				//end				
                parameters[1] = new Reporting.ParameterValue();
                parameters[1].Name = "DataBase";
                parameters[1].Value = "dhDemoTestApplicationForm";


                parameters1[0] = new Reporting.ParameterValue();
                parameters1[1] = new Reporting.ParameterValue();
                parameters1[2] = new Reporting.ParameterValue();

                parameters2[0] = new Reporting.ParameterValue();
                parameters2[1] = new Reporting.ParameterValue();
                parameters2[2] = new Reporting.ParameterValue();


                if (Request.QueryString["IsOldCustomer"] != null)
                {
                    parameters1[0].Name = "ID";
                    parameters1[0].Value = ApplicationNumber;//Request.QueryString["RegNum"].ToString();  //Session["usrcod"].ToString();
                    parameters1[1].Name = "IsOldCustomer";
                    parameters1[1].Value = Request.QueryString["IsOldCustomer"].ToString();
                    parameters1[2].Name = "DataBase";
                    parameters1[2].Value = "dhDemoTestApplicationForm";
                }


                if (Request.QueryString["RType"].ToString() == "21")
                {
                    parameters2[0].Name = "ID";
                    parameters2[0].Value = ApplicationNumber;// Request.QueryString["RegNum"].ToString();  //Session["usrcod"].ToString(); 
                    parameters2[1].Name = "DataBase";
                    parameters2[1].Value = "dhDemoTestApplicationForm";
                    parameters2[2].Name = "PaymentType";
                    parameters2[2].Value = Request.QueryString["PaymentType"].ToString();
                }

                //if (Request.QueryString["RType"].ToString() == "100")
                //{
                //    // renderPDF("/UHVNL/ConsumerUHVNApplyFormNew", parameters);
                //    renderPDF("/UHVNL/RptPrintPayPrincipalAmount", parameters);
                //}





			//Changes By Rahi 23.04.2025
                if (Request.QueryString["RType"].ToString() == "0")
                {
                    if (ViewState["appno"] != null)
                    {
                        Response.Redirect("downloadApplication.aspx?RegNum=" + ViewState["appno"].ToString());
                    }
                    // renderPDF("/UHVNL/ConsumerUHVNApplyFormNew", parameters);
                    // renderPDF("/UHVNL/rptPrintApplicationFormSubdiv_DHBVN", parameters);
                }
              //  if (Request.QueryString["RType"].ToString() == "0")
              //////  {
                    // renderPDF("/UHVNL/ConsumerUHVNApplyFormNew", parameters);
                  //  renderPDF("/UHVNL/rptPrintApplicationFormSubdiv_DHBVN", parameters);
                //}
				//End
                else if (Request.QueryString["RType"].ToString() == "1" && Request.QueryString["IsOldCustomer"].ToString() == "0")
                {
                    if (GetNewConnecitonDetail(ApplicationNumber, Session["DB"].ToString()) <= 50)
                    {
                        //renderPDF("/UHVNL/rptApplicationFormatDemand", parameters);
                        renderPDF("/UHVNL/rptPrintApplicationForm_DHBVN", parameters);
                    }
                    else
                    {
                        renderPDF("/UHVNL/rptApplicationFormat1_DHBVN", parameters);
                    }

                    //renderPDF("/UHVNL/rptApplicationFormat1", parameters);
                }

                else if (Request.QueryString["RType"].ToString() == "1" && Request.QueryString["IsOldCustomer"].ToString() == "1")
                    renderPDF("/UHVNL/rptOldCustomerApplicationFormat_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "2")
                    renderPDF("/UHVNL/rptInspectionOfSite_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "3")
                    renderPDF("/UHVNL/rptDemandNoticeIssue_DHBVN", parameters1);
                else if (Request.QueryString["RType"].ToString() == "4")
                    renderPDF("/UHVNL/rptPaymentMadeCompilenceDemandNotice_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "5")
                    renderPDF("/UHVNL/rptCertificationOfSiteVerification_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "6")
                    renderPDF("/UHVNL/rptSanctionedofAppliedLoad_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "7")
                    renderPDF("/UHVNL/NOC_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "9")
                    renderPDF("/UHVNL/ConsumerUHVNApplyFormNewmanual_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "8")
                    renderPDF("/UHVNL/ConsumerUHVNApplyFormNewOnline_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "10")
                    renderPDF("/UHVNL/rptCEICompleteInspection_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "11")
                    renderPDF("/UHVNL/rptServiceConnectionOrder_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "12")
                    renderPDF("/UHVNL/rptApplicationCEI_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "13")
                    renderPDF("/UHVNL/ConsumerUHVNApplyFormNetMetering", parameters);
                else if (Request.QueryString["RType"].ToString() == "20")
                    renderPDF("/UHVNL/rptreleaseofconnection_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "15")
                    renderPDF("/UHVNL/rptDemandNoticePaymentOnline_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "16")
                    renderPDF("/UHVNL/ConsumerUHVNApplyFormOtherPaymentOnline_DHBVN", parameters);
                else if (Request.QueryString["RType"].ToString() == "17")
                    renderPDF("/UHVNL/ReconnectionNewMeterPaymentOnline", parameters);
                else if (Request.QueryString["RType"].ToString() == "21")
                    renderPDF("/UHVNL/RptGenerateRefundOrder_DHBVN", parameters2);
                else if (Request.QueryString["RType"].ToString() == "22")
                    renderPDF("/UHVNL/RptAPOnlineEnergyPumpCostPaymentReceipt", parameters);
                else if (Request.QueryString["RType"].ToString() == "23")
                    renderPDF("/UHVNL/RptAPOfflineEnergyPumpCostPaymentReceipt", parameters);
                
            }
        }
        catch(Exception ex)
        {
            dbConnection.Dispose(con);
            // Response.Redirect("login.aspx");
        }
        finally
        {

            

        }
    }

    public void renderPDF(string reportname, Reporting.ParameterValue[] param)
    {

        // Create a new proxy to the web service
        rs = new ReportingService2005();
        rsExec = new ReportExecutionService();

        // Authenticate to the Web service using Windows credentials
        rs.Credentials = System.Net.CredentialCache.DefaultCredentials;
        rsExec.Credentials = System.Net.CredentialCache.DefaultCredentials;

        // Assign the URL of the Web service
		string reportsource =ConfigurationManager.AppSettings["reportsource"];
		string un = ConfigurationManager.AppSettings["usrname"];
        string pwd = ConfigurationManager.AppSettings["password"];
		
		rs.Url = reportsource + "/ReportService2005.asmx";
        rsExec.Url = reportsource + "/ReportExecution2005.asmx";
		
        // Prepare Render arguments
        string historyID = null;
        string deviceInfo = null;
        string format = "PDF";
        Byte[] results;
        string encoding = String.Empty;
        string mimeType = String.Empty;
        string extension = String.Empty;
        Reporting.Warning[] warnings = null;
        string[] streamIDs = null;

        // Default Path;
        //string fileName = @"c:\samplereport.pdf";
        //JSY// string folderpath = Server.MapPath(@"~\ReportsViewed\");
         //JSY// string fileName = folderpath + "ApplyUHBVN" + "_" + DateTime.Now.Date.ToString("yyyy-MM-dd") + "_" + DateTime.Now.Hour.ToString() + "." + DateTime.Now.Minute.ToString() + "_" + DateTime.Now.Millisecond.ToString() + ".pdf";

        // Define variables needed for GetParameters() method
        // Get the report name
       // string _reportName = @"/UHVNL/ConsumerUHVNApplyFormNew";
        string _historyID = null;
        bool _forRendering = false;
        reportingService.ParameterValue[] _values = null;
        reportingService.DataSourceCredentials[] _credentials = null;
     
        rs.Credentials = new System.Net.NetworkCredential(un, pwd, "");
        rsExec.Credentials = new System.Net.NetworkCredential(un, pwd, "");
        reportingService.ReportParameter[] _parameters = null;

        try
        {
            // Get if any parameters needed.
            _parameters = rs.GetReportParameters(reportname, _historyID,
                          _forRendering, _values, _credentials);

            // Load the selected report.
            ExecutionInfo ei =
                  rsExec.LoadReport(reportname, historyID);

            // Prepare report parameter.
            // Set the parameters for the report needed.
            Reporting.ParameterValue[] parameters =
                    new Reporting.ParameterValue[1];

            // Place to include the parameter.
            //if (_parameters.Length > 0)
            //{
            //    parameters[0] = new Reporting.ParameterValue();
            //    parameters[0].Label = "StudentId";
            //    parameters[0].Name = "StudentId";
            //    parameters[0].Value = "149";
            //}
            rsExec.SetExecutionParameters(param, "en-us");
            results = rsExec.Render(format, deviceInfo,
                             out extension, out encoding,
                             out mimeType, out warnings, out streamIDs);
       //JSY//     using (FileStream stream = File.OpenWrite(fileName))
       //JSY//     {
        //JSY//        stream.Write(results, 0, results.Length);
       //JSY//     }

       //JSY//    OpenPDF(fileName);

if (results != null)   //JSY//
{
	Response.ContentType="application/pdf";
	Response.AddHeader("content-length",results.Length.ToString());
	Response.Clear();
	Response.BinaryWrite(results);
	Response.Flush();
	Response.End();
}

        }
        catch (Exception ex)
        {
            Response.Write(ex.Message);
        }

    }

   public void OpenPDF(string filename)
    {
        WebClient client = new WebClient();
        Byte[] buffer = client.DownloadData(filename);
        if (buffer != null)
        {
			Response.Clear();        //jsy
            Response.ContentType = "application/pdf";
            Response.AddHeader("content-length", buffer.Length.ToString());
            Response.BinaryWrite(buffer);
			Response.End();          //jsy  
        }
    }

    //public void OpenPDF(string filename)
    //{
    //    Context.Response.Buffer = false;
    //    FileStream file = null;
    //    byte[] mybuff = new byte[1024];
    //    long count;

    //    file = File.OpenRead(filename);

    //    while ((count = file.Read(mybuff, 0, mybuff.Length)) > 0)
    //    {
    //        if (Context.Response.IsClientConnected)
    //        {

    //            Context.Response.ContentType = "application/pdf";
    //            Context.Response.Buffer = false;
             
    //            Context.Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
    //            Context.Response.OutputStream.Write(mybuff, 0, mybuff.Length);
                
    //            Context.Response.Flush();



               
    //            //Context.Response.ContentType = "application/pdf";
               
               
    //            //Context.Response.OutputStream.Write(mybuff, 0, mybuff.Length);
    //            //Context.Response.Flush();
                
    //        }
    //    }
    //    file.Dispose();
    //}

    public int GetNewConnecitonDetail(string ID, string dbType)
    {
        int strData = 0;
        SqlConnection con;

        if (dbType == "dhDemoTestApplicationForm")
        {
            con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);
        }
        else
        {
            con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
        }






        // SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
        System.Text.StringBuilder strCities = new System.Text.StringBuilder();
        string EmailID = string.Empty;
        try
        {
            if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
            {
                con.Open();
            }


            SqlParameter[] Params = 
            {                              
                new SqlParameter("@id",ID),                                
           };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "getload", Params);
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            strData = Convert.ToInt32(dsData.Tables[0].Rows[0]["load"]);



        }
        catch (Exception ex)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            throw new Exception(ex.ToString());
        }
        finally
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
        }
        return strData;
    }
}