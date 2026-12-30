<%@ WebService Language="C#" Class="WebService1" %>

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.Script.Services;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using DatabaseLayer.Conn;
using System.Text;
using System.Text.RegularExpressions;
using System.IO;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using iTextSharp.text;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.pdf;
using System.Configuration;
using System.Net.Mail;
using System.Net;
using System.Globalization;
using System.Threading;
using DatabaseLayer.Conn;
using System.Web.Script.Serialization;
using Microsoft.ApplicationBlocks.Data;
using DatabaseLayer.Conn;
using System.Web.Script.Serialization;
using System.Net.Http;
using System.Globalization;
using APINew;
using System.Net.Http.Headers;
using Citizen.EncriptDataRepository;
using System.Net.Mime;
using RestSharp;

//[WebService(Namespace = "http://tempuri.org/")]
[WebService(Namespace = "https://econnection.uhbvn.org.in/EolRol")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
// [System.Web.Script.Services.ScriptService]
public class WebService1 : System.Web.Services.WebService
{
    SqlConnection con = dbConnection.GetConnection();
    public WebService1()
    {
        //
        // TODO: Add any constructor code required
        //
    }

    // WEB SERVICE EXAMPLE
    // The HelloWorld() example service returns the string Hello World.

    [WebMethod]
    public string HelloWorld()
    {
        return "Hello World";
    }




    [WebMethod]

    public  string EolRolService (string statusFlg, string meterChangeFlg, string meterMake, string dateOfConnectionRelease, string Remarks, string mtrSerialNbr, string acctId, string applicationNumber, string caseId, string mtrId, string mtrTypeCd)
    {

        int tt = 0;
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            SqlCommand cmdReport = new SqlCommand("spEOLCCBInsert",con);

            cmdReport.CommandType = CommandType.StoredProcedure;
            cmdReport.Parameters.Clear();
            cmdReport.Parameters.AddWithValue("@statusFlg", statusFlg);
            cmdReport.Parameters.AddWithValue("@meterChangeFlg",meterChangeFlg);
            cmdReport.Parameters.AddWithValue("@meterMake", meterMake);
            cmdReport.Parameters.AddWithValue("@dateOfConnectionRelease", dateOfConnectionRelease);
            cmdReport.Parameters.AddWithValue("@Remarks", Remarks);
            cmdReport.Parameters.AddWithValue("@mtrSerialNbr", mtrSerialNbr);
            cmdReport.Parameters.AddWithValue("@acctId", acctId);
            cmdReport.Parameters.AddWithValue("@applicationNumber", applicationNumber);
            cmdReport.Parameters.AddWithValue("@caseId", caseId);
            cmdReport.Parameters.AddWithValue("@mtrId", mtrId);
            cmdReport.Parameters.AddWithValue("@mtrTypeCd", mtrTypeCd);




            tt= cmdReport.ExecuteNonQuery();
            con.Close();



        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        finally
        {

        }

        if (tt > 0)
        {
            return "success";
        }else
        {
            return "failure";
        }



    }



}
