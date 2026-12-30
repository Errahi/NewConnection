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

public partial class HEPCPrintPDF : System.Web.UI.Page
{
    private ReportingService2005 rs;
    private ReportExecutionService rsExec;
    string ID;
    string RegistrationNumber;
    string ApplicationNumber;
    string HEPC_CAFPin;
    string RType;
    string IsNewCustomer;
    string folderpath;
    string fileName;
    string File1;
    string IsLoadLess50;
    string DiscardConnectionStatus;
    string RejectStatus;
    protected void Page_Load(object sender, EventArgs e)
    {

        if (Page.IsPostBack == false)
        {

            DataSet ds = new DataSet();
            if (Request.QueryString["projectid"] != null && Request.QueryString["serviceid"] != null)
            {

                ds = checkHEPCConnection(Request.QueryString["projectid"].ToString(), Request.QueryString["serviceid"].ToString());
                int I = Convert.ToInt32(Request.QueryString["reApplyCounter"]);
                if(I>0)
                {
                I = I - 1;
                }

                if (ds.Tables[0].Rows.Count > 0)
                {
                    HEPC_CAFPin = ds.Tables[0].Rows[I][0].ToString();
                    ApplicationNumber = ds.Tables[0].Rows[I][1].ToString();
                    RegistrationNumber = ds.Tables[0].Rows[I][2].ToString();
                    ID = ds.Tables[0].Rows[I][3].ToString();
                    IsNewCustomer = ds.Tables[0].Rows[I][5].ToString();
                    IsLoadLess50 = ds.Tables[0].Rows[I][6].ToString();
                    DiscardConnectionStatus = ds.Tables[0].Rows[I][7].ToString();
                    RejectStatus = ds.Tables[0].Rows[I][8].ToString();
                }

                else
                {


                }

                if (Request["serviceid"].ToString() == "ac042b18-6c28-44a9-aea3-5a841b5a01be" || Request["serviceid"].ToString() == "32d7ff3c-4347-4dc9-b558-65853108610f" || Request["serviceid"].ToString() == "04b2a851-70f2-4223-982e-3982f6f63ea4" || Request["serviceid"].ToString() == "57fa837c-0897-4c7a-8225-74323823c890" || Request["serviceid"].ToString() == "71866fad-2959-447a-93bd-bd94dab54dd0" || Request["serviceid"].ToString() == "0577cfbb-77e3-4022-8b13-ec100e7094e0" || Request["serviceid"].ToString() == "2d8fd723-bff1-4332-bbae-0d6ed600dd77"
                    || Request["serviceid"].ToString() == "88aadb31-3f6f-4f89-b39b-20478a0428ea" || Request["serviceid"].ToString() == "c0347070-4fb8-4d5b-ae26-b05ee70fe6c4" || Request["serviceid"].ToString() == "bf577a2d-2a9e-4039-9cec-1b5bd17bc079")
                {

                    RType = "20";
                }


                else if ((Request["serviceid"].ToString() == "82924c69-73fc-4071-a2a9-45e8e4fa20c5" || Request["serviceid"].ToString() == "363ecdcf-90ee-4700-9fe4-9a73081517b3") && (RejectStatus == "AfterDemandNotice"))
                {

                    RType = "1";
                }



                else if (Request["serviceid"].ToString() == "82924c69-73fc-4071-a2a9-45e8e4fa20c5" || Request["serviceid"].ToString() == "363ecdcf-90ee-4700-9fe4-9a73081517b3")
                {

                    RType = "20";
                }


                else if ((Request["serviceid"].ToString() == "553240db-9c19-45c8-b63a-beb3e6a1df41" || Request["serviceid"].ToString() == "fb721b52-b0ec-460d-820e-05b741f6c34b" || Request["serviceid"].ToString() == "b4bfdc90-c1cc-44f6-9a8d-35317930b58f") && RejectStatus == "BeforeDemandNotice")
                {

                    RType = "1";
                }



                else if (Request["serviceid"].ToString() == "553240db-9c19-45c8-b63a-beb3e6a1df41" || Request["serviceid"].ToString() =="fb721b52-b0ec-460d-820e-05b741f6c34b" || Request["serviceid"].ToString() == "b4bfdc90-c1cc-44f6-9a8d-35317930b58f")
                {

                    RType = "3";
                }






                if (!string.IsNullOrEmpty(ID))
                {

                    Reporting.ParameterValue[] parameters = new Reporting.ParameterValue[2];
                    Reporting.ParameterValue[] parameters1 = new Reporting.ParameterValue[3];
                    Reporting.ParameterValue[] parameters2 = new Reporting.ParameterValue[3];


                    parameters1[0] = new Reporting.ParameterValue();
                    parameters1[1] = new Reporting.ParameterValue();
                    parameters1[2] = new Reporting.ParameterValue();

                    parameters2[0] = new Reporting.ParameterValue();
                    parameters2[1] = new Reporting.ParameterValue();
                    parameters2[2] = new Reporting.ParameterValue();

                    parameters[0] = new Reporting.ParameterValue();
                    parameters[0].Name = "ID";
                    parameters[0].Value = ID.ToString();  //Session["usrcod"].ToString();  
                    parameters[1] = new Reporting.ParameterValue();
                    parameters[1].Name = "DataBase";


                    parameters1[0].Name = "ID";
                    parameters1[0].Value = ID.ToString();  //Session["usrcod"].ToString();
                    parameters1[1].Name = "IsOldCustomer";
                    parameters1[1].Value = IsNewCustomer.ToString();
                    parameters1[2].Name = "DataBase";



                    parameters[1].Value = "dhDemoTestApplicationForm";
                    parameters1[2].Value = "dhDemoTestApplicationForm";
                    



                    if (RType.ToString() == "1")
                    {

                        renderPDF("/UHVNL/RptCancelledConnection", parameters, RType);
                    }

                    else if (RType.ToString() == "20" && (Request["serviceid"].ToString() == "ac042b18-6c28-44a9-aea3-5a841b5a01be" || Request["serviceid"].ToString() == "2d8fd723-bff1-4332-bbae-0d6ed600dd77" || Request["serviceid"].ToString() == "32d7ff3c-4347-4dc9-b558-65853108610f" || Request["serviceid"].ToString() == "82924c69-73fc-4071-a2a9-45e8e4fa20c5" || Request["serviceid"].ToString() == "363ecdcf-90ee-4700-9fe4-9a73081517b3" || Request["serviceid"].ToString() == "04b2a851-70f2-4223-982e-3982f6f63ea4" || Request["serviceid"].ToString() == "57fa837c-0897-4c7a-8225-74323823c890" || Request["serviceid"].ToString() == "71866fad-2959-447a-93bd-bd94dab54dd0" || Request["serviceid"].ToString() == "0577cfbb-77e3-4022-8b13-ec100e7094e0"
                        || Request["serviceid"].ToString() == "88aadb31-3f6f-4f89-b39b-20478a0428ea" || Request["serviceid"].ToString() == "c0347070-4fb8-4d5b-ae26-b05ee70fe6c4" || Request["serviceid"].ToString() == "bf577a2d-2a9e-4039-9cec-1b5bd17bc079"))
                    {

                        renderPDF("/UHVNL/rptreleaseofconnection", parameters, RType);
                    }

                    else if (RType.ToString() == "3" && (Request["serviceid"].ToString() == "553240db-9c19-45c8-b63a-beb3e6a1df41" || (Request["serviceid"].ToString() == "fb721b52-b0ec-460d-820e-05b741f6c34b" || Request["serviceid"].ToString() == "b4bfdc90-c1cc-44f6-9a8d-35317930b58f") && IsLoadLess50.ToString() == "False"))
                    {
                        renderPDF("/UHVNL/rptDemandNoticeIssue", parameters1, RType);
                    }

                    else if (RType.ToString() == "3" && (Request["serviceid"].ToString() == "553240db-9c19-45c8-b63a-beb3e6a1df41" || (Request["serviceid"].ToString() == "fb721b52-b0ec-460d-820e-05b741f6c34b" || Request["serviceid"].ToString() == "b4bfdc90-c1cc-44f6-9a8d-35317930b58f") && IsLoadLess50.ToString() == "True"))
                    {
                        renderPDF("/UHVNL/rptPrintApplicationForm", parameters, RType);
                    }

                }

                else
                {


                }
            }

            else
            {


            }
        }
    }

    //protected void Page_Load(object sender, EventArgs e)
    //{


    //    LBLMESSAGE.Text = "projectid:" + Request.QueryString["projectid"] + "sERVICEiD:" + Request.QueryString["serviceid"] + "reApplyCounter" + Request.QueryString["reApplyCounter"];
    //}
    public void renderPDF(string reportname, Reporting.ParameterValue[] param, string RType)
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
        //string folderpath = Server.MapPath(@"~\Apply\");


        if (RType == "20")
        {
            folderpath = Server.MapPath(@"~\Apply\HEPCReleaseofConnection\");
            fileName = folderpath + "HEPCReleaseofConnection_Certificate" + "_" + DateTime.Now.Date.ToString("yyyy-MM-dd") + "_" + DateTime.Now.Hour.ToString() + "." + DateTime.Now.Minute.ToString() + "_" + DateTime.Now.Millisecond.ToString() + ".pdf";

            File1 = "HEPCReleaseofConnection_Certificate" + "_" + DateTime.Now.Date.ToString("yyyy-MM-dd") + "_" + DateTime.Now.Hour.ToString() + "." + DateTime.Now.Minute.ToString() + "_" + DateTime.Now.Millisecond.ToString() + ".pdf";

        }

        else if (RType == "3")
        {
            folderpath = Server.MapPath(@"~\Apply\HEPCReleaseofConnection\");
            fileName = folderpath + "HEPCDemandNoticeIssue_Certificate" + "_" + DateTime.Now.Date.ToString("yyyy-MM-dd") + "_" + DateTime.Now.Hour.ToString() + "." + DateTime.Now.Minute.ToString() + "_" + DateTime.Now.Millisecond.ToString() + ".pdf";

            File1 = "HEPCDemandNoticeIssue_Certificate" + "_" + DateTime.Now.Date.ToString("yyyy-MM-dd") + "_" + DateTime.Now.Hour.ToString() + "." + DateTime.Now.Minute.ToString() + "_" + DateTime.Now.Millisecond.ToString() + ".pdf";

        }


        else if (RType == "1")
        {
            folderpath = Server.MapPath(@"~\Apply\HEPCReleaseofConnection\");
            fileName = folderpath + "HEPCRejectedApplication_Certificate" + "_" + DateTime.Now.Date.ToString("yyyy-MM-dd") + "_" + DateTime.Now.Hour.ToString() + "." + DateTime.Now.Minute.ToString() + "_" + DateTime.Now.Millisecond.ToString() + ".pdf";

            File1 = "HEPCRejectedApplication_Certificate" + "_" + DateTime.Now.Date.ToString("yyyy-MM-dd") + "_" + DateTime.Now.Hour.ToString() + "." + DateTime.Now.Minute.ToString() + "_" + DateTime.Now.Millisecond.ToString() + ".pdf";

        }


        //string fileName = folderpath + "ApplyUHBVN" + "_" + DateTime.Now.Date.ToString("yyyy-MM-dd") + "_" + DateTime.Now.Hour.ToString() + "." + DateTime.Now.Minute.ToString() + "_" + DateTime.Now.Millisecond.ToString() + ".pdf";

        //string File1 = "ApplyUHBVN" + "_" + DateTime.Now.Date.ToString("yyyy-MM-dd") + "_" + DateTime.Now.Hour.ToString() + "." + DateTime.Now.Minute.ToString() + "_" + DateTime.Now.Millisecond.ToString() + ".pdf";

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
            using (FileStream stream = File.OpenWrite(fileName))
            {
                stream.Write(results, 0, results.Length);
				stream.Close();    //jsy
            }


            if (!string.IsNullOrEmpty(File1) && File.Exists(fileName))
            {
                Response.Clear();
                Response.ContentType = "application/octet-stream";
                Response.AddHeader("content-disposition", "attachment;filename=" + Path.GetFileName(File1));
                Response.WriteFile(fileName);
                // This would be the ideal spot to collect some download statistics and / or tracking  
                // also, you could implement other requests, such as delete the file after download  
                Response.End();

            }
            else
            {
                Response.ContentType = "text/plain";
                Response.Write("File not be found!");

            }


            OpenPDF(fileName);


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
			Response.Clear();     //jsy
            Response.ContentType = "application/pdf";
            Response.AddHeader("content-length", buffer.Length.ToString());
            Response.BinaryWrite(buffer);
			Response.End();         //jsy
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



    public DataSet checkHEPCConnection(string projectID, string serviceID)
    {
        DataSet dsData;

        SqlConnection con = new SqlConnection();

        con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString);
        

        string applicationnumber = string.Empty;
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }


            if (serviceID == "32d7ff3c-4347-4dc9-b558-65853108610f")
            {

                serviceID = "b4bfdc90-c1cc-44f6-9a8d-35317930b58f";
            }

            else if (serviceID == "ac042b18-6c28-44a9-aea3-5a841b5a01be")
            {

                serviceID = "553240db-9c19-45c8-b63a-beb3e6a1df41";

            }
            else if (serviceID == "2d8fd723-bff1-4332-bbae-0d6ed600dd77")
            {

                serviceID = "fb721b52-b0ec-460d-820e-05b741f6c34b";

            }



            SqlParameter[] Params = 
            { 
                new SqlParameter("@PROJECTID",projectID),
                new SqlParameter("@SERVICEID",serviceID)
            };



            dsData = new System.Data.DataSet();

            dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetHEPCDownloadCertificateDetail", Params);
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            //if (dsData.Tables[0].Rows.Count > 0)
            //{

            //    applicationnumber = Convert.ToString(dsData.Tables[0].Rows[0][0]) + "_" + Convert.ToString(dsData.Tables[0].Rows[0][1]);
            //}
            //else
            //{
            //    applicationnumber = "";
            //}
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
        return dsData;

    }
}