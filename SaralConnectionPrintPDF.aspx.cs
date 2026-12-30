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

public partial class SaralConnectionPrintPDF : System.Web.UI.Page
{
    private ReportingService2005 rs;
    private ReportExecutionService rsExec;
    protected void Page_Load(object sender, EventArgs e)
    {
        string CircleID = Request.QueryString["circleid"];

        if (Page.IsPostBack == false)
        {
            Reporting.ParameterValue[] parameters = new Reporting.ParameterValue[2];
            Reporting.ParameterValue[] parameters1 = new Reporting.ParameterValue[3];

            parameters[0] = new Reporting.ParameterValue();
            parameters[0].Name = "ID";
            parameters[0].Value = Request.QueryString["RegNum"].ToString();  //Session["usrcod"].ToString();  
            parameters[1] = new Reporting.ParameterValue();
            parameters[1].Name = "DataBase";
            if (Convert.ToInt32(CircleID) > 110)
            {
                parameters[1].Value = "dhdemotestapplicationform";
            }
            else
            {

                parameters[1].Value = "UhDemoTestApplicationForm";
            }



            parameters1[0] = new Reporting.ParameterValue();
            parameters1[1] = new Reporting.ParameterValue();
            parameters1[2] = new Reporting.ParameterValue();
            if (Request.QueryString["IsOldCustomer"] != null)
            {
                parameters1[0].Name = "ID";
                parameters1[0].Value = Request.QueryString["RegNum"].ToString();  //Session["usrcod"].ToString();
                parameters1[1].Name = "IsOldCustomer";
                parameters1[1].Value = Request.QueryString["IsOldCustomer"].ToString();
                parameters1[2].Name = "DataBase";
                if (Convert.ToInt32(CircleID) > 110)
                {
                    parameters1[2].Value = "dhdemotestapplicationform";
                }
                else
                {
                    parameters1[2].Value = "UhDemoTestApplicationForm";
                }
            }

           // if (Request.QueryString["RType"].ToString() == "0")
            {
                renderPDF("/UHVNL/SaralConsumerUHVNApplyFormNew", parameters);
            }
            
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
        rs.Url = "http://192.168.1.6/ReportServer/" +
                 "ReportService2005.asmx";
        rsExec.Url = "http://192.168.1.6/ReportServer/" +
                     "ReportExecution2005.asmx";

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
        //string folderpath = Server.MapPath(@"~\ReportsViewed\");   //jsy
        //string fileName = folderpath + "ApplyUHBVN" + "_" + DateTime.Now.Date.ToString("yyyy-MM-dd") + "_" + DateTime.Now.Hour.ToString() + "." + DateTime.Now.Minute.ToString() + "_" + DateTime.Now.Millisecond.ToString() + ".pdf";

        // Define variables needed for GetParameters() method
        // Get the report name
        // string _reportName = @"/UHVNL/ConsumerUHVNApplyFormNew";
        string _historyID = null;
        bool _forRendering = false;
        reportingService.ParameterValue[] _values = null;
        reportingService.DataSourceCredentials[] _credentials = null;
        string un = "administrator";
        string pwd = "Newconn@#123";

        //string un = "Administrator";
        //string pwd = ")w080bCr2aH$D,";
        //string un = "Administrator";
        //string pwd = "a";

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
       //     using (FileStream stream = File.OpenWrite(fileName))
       //     {
        //        stream.Write(results, 0, results.Length);
       //     }

        //    OpenPDF(fileName);

if (results != null)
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


}