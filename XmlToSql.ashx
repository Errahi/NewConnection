<%@ WebHandler Language="C#" Class="XmlToSql" %>

using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.IO;        //for creation of text files
using System.Data.SqlClient;
using System.Net;
using System.Web.Services;
using System.Security.Cryptography;
using System.Data.OleDb;
public class XmlToSql : IHttpHandler
{
    public void ProcessRequest(HttpContext context)
    {
        String sFileName = "";
        String Db_key = "";
        String constr = "";
        String Db_Name = "";
        if (context.Request.QueryString.Count > 0)
        {
            sFileName = Convert.ToString(context.Request.QueryString["sFileName"]);
            Db_key = Convert.ToString(context.Request.QueryString["db_Key"]);
        }
        else
        {
            context.Response.Write("Error: No File Uploaded");
        }

        if (@Db_key == "101")
        {
            Db_Name = System.Configuration.ConfigurationManager.ConnectionStrings["cn"].ConnectionString;
        }
        if (@Db_key == "102")
        {
            Db_Name = System.Configuration.ConfigurationManager.ConnectionStrings["cnkarnal"].ConnectionString;
        }
        if (@Db_key == "103")
        {
            Db_Name = System.Configuration.ConfigurationManager.ConnectionStrings["cnpanipat"].ConnectionString;
        }
        if (@Db_key == "104")
        {
            Db_Name = System.Configuration.ConfigurationManager.ConnectionStrings["cnsonipat"].ConnectionString;
        }

        SqlConnection con = new SqlConnection(Db_Name);        
        
        try
        {

            
           context.Response.ContentType = "text/plain";
           //context.Response.Write("Hello World");
           string file = "";

           //string path = context.Server.MapPath("Updation File");
           //String strFile = context.Server.MapPath(@"C:\a\" + sFileName);
             string strFile = ConfigurationManager.AppSettings["strFile1"].ToString() + "\\" + sFileName;
           //string strFile = @"E:\ftp\" + sFileName;
           //string  strFile1 = "C:\\a\\A11-01-5-3_17_2012.xml";
             
            String baseDir = Path.GetDirectoryName(@strFile);
            String foldername = @strFile.Replace(Path.GetExtension(@strFile), "");
            foldername = foldername.Substring(foldername.LastIndexOf(@"\") + 1);
            ZipUtil.UnZipFiles(strFile, baseDir + @"\" +foldername,"", false);
            //lblMsg.Text = @baseDir + @"\" + foldername;

            
            
            if (context.Request.QueryString.Count > 0)
            {
                file = context.Request.QueryString["sFileName"];
                file=  file.Replace(".rar","") + ".xml";
            }
            // context.Response.Write("Error1111111111: " + ConfigurationManager.AppSettings["strFile1"].ToString());
            file = ConfigurationManager.AppSettings["strFile1"].ToString() + "\\" + foldername + "\\" + file;
            //file = @"E:\ftp\" + foldername + "\\" + file;
            // file = ConfigurationManager.AppSettings["strFile1"].ToString()+ foldername + "\\" + file;
            //file = @"E:\a\" + foldername + "\\"+file;
            // file = @"C:\a\A11-01-5-3_17_2012\A11-01-5-3_17_2012.xml";
            DataSet Getdata = new DataSet("MYTable");

                //"select fanBatchCode,fsBatchNo,fanSubDivCode,fdDateOfPayment,fnStubsInBatch,fnAmtPaidInBatch from  tblBatchMasternew;" +
            string strcommand =
                             "select * from tblledgernew;" +
                              "select * from  tblBatchMasternew;" +
                              "select * from  tblPaymentHeader;" +
                              "select fanSerialCode,fnLedgerCode,fnAccNo,fnAmount ,fsPageNo,fsItemNo,fnCycleCode ,fdUpdationDate,fnUpdated,fsSessionId,fnUserId,fnRowNo,fnPaidSOP,fnPaidFSA,fnPaidED,fnPaidMCT,fnPaidSURC,fnGroup,fdPaymentDate,fnBatchNo,fsCCRNo from tblPaymentDetail;" +
                              "select * from tblReadingHeader;" +
                              "select * from tblReadingDetail";


                System.Data.SqlClient.SqlDataAdapter adp = new System.Data.SqlClient.SqlDataAdapter(strcommand,Db_Name);

            con.Open();
            SqlCommandBuilder cb;
            adp.Fill(Getdata);
            Getdata.ReadXml(file);
            int cbf = strcommand.Split(';').Length;

            for (int i = 0; i < strcommand.Split(';').Length; i++)
            {
                adp.SelectCommand = new SqlCommand(strcommand.Split(';')[i], con);
                cb = new SqlCommandBuilder(adp);
                adp.Update(Getdata.Tables[i]);
            }
            con.Close();
            context.Response.Write("Done");
        }
        catch (Exception ex)
        {
            context.Response.Write("Error: " + ex.Message.ToString());
        }
        finally {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
        }

    }



    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}