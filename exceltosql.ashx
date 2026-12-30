<%@ WebHandler Language="C#" Class="exceltosql" %>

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

public class exceltosql : IHttpHandler
{

    public void ProcessRequest(HttpContext context)
    {
        String sFileName, fname;
        //   sFileName = Convert.ToString(context.Request.QueryString["sFileName"]);
        sFileName = "A11_1_1_mst.xls";
        //String sub = Convert.ToString(context.Request.QueryString["SubDiv"]);
        //String group = Convert.ToString(context.Request.QueryString["group"]);
        //String Cycle = Convert.ToString(context.Request.QueryString["cycle"]);
        try
        {
            context.Response.ContentType = "text/plain";
            string strFile = ConfigurationManager.AppSettings["strFile1"].ToString() + "\\" + sFileName;

            SqlConnection con1 = new SqlConnection();
            SqlConnection con = new SqlConnection();

            if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "1")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
                con1 = new SqlConnection(Databasename);
            }
            else if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "2")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
                con1 = new SqlConnection(Databasename);

            }
            
            
            
            con1.Open();
            con.Open();
            SqlTransaction Trans = con.BeginTransaction(IsolationLevel.Serializable);
            SqlDataAdapter adp;
            SqlDataAdapter adpLedger;
            OleDbConnection conXsl;
            OleDbDataAdapter adp1;
            SqlCommand cmd;
            try
            {
                int tableFlag = 0;

                tableFlag = 2;

                string tablname = "";
                for (int i = 0; i <= 0; i++)
                {
                    tablname = "tbloldledger";
                    fname = tablname;
                    string OledbConnectionString = string.Empty;
                    DataSet ds = new DataSet();
                    ds = GET("H:\\A11_1_1_mst.xls");
                    cmd = new SqlCommand("select top 1 * from tbloldledger", con, Trans);
                    cmd.CommandType = CommandType.StoredProcedure;
                    //cmd.Transaction = Trans;
                    //cmd.Connection = con;
                    cmd.CommandText = "prconverledger";
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@CMPCODE", 101);
                    cmd.Parameters.AddWithValue("@CIRCLECODE", 101);
                    cmd.Parameters.AddWithValue("@DIVCODE", 101);
                    cmd.Parameters.AddWithValue("@Subdiv", 101);
                    cmd.Parameters.AddWithValue("@GROUP", 101);
                    cmd.Parameters.AddWithValue("@CYCLE", 1);
                    cmd.Parameters.AddWithValue("@flg", tableFlag);
                    cmd.Parameters.AddWithValue("@BCCode", 1);
                    cmd.CommandTimeout = 0;
                    cmd.ExecuteNonQuery();
                    context.Response.Write("Done");
                }

                Trans.Commit();
                //Trans.Rollback();
                //  Anthem.Manager.AddScriptForClientSideEval("Confirm();");
            }
            catch
            {
                Trans.Rollback();
                cmd = new SqlCommand("delete from tbloldl;delete from tbloldadvice71;delete from tbloldadvice73;delete from tbloldadvice74;delete from tbloldadvice75;delete from tbloldpay;delete from tbloldreading;", con);
                cmd.ExecuteNonQuery();
                cmd.CommandType = CommandType.StoredProcedure;
                Anthem.Manager.AddScriptForClientSideEval("IfExists('Error In Files ');");
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }

                if (con1.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

        }
        catch (Exception ex)
        {
            context.Response.Write("Error: " + ex.Message.ToString());
        }

    }
    public DataSet GET(string ExcelFilePath)
    {
    
        string selectcomand = "";

        SqlConnection con = new SqlConnection();
        if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "1")
        {
            string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            con = new SqlConnection(Databasename);
           
        }
        else if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "2")
        {
            string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            con = new SqlConnection(Databasename);
            

        }
        
        
        
       
        DataSet objDataset = new DataSet(); ;
        OleDbConnection objConn = null;
        try
        {
            string OledbConnectionString = string.Empty;
            //ExcelFilePath = ExcelFilePath;
            // ExcelFilePath = Server.MapPath("Reports/Sheet1.xlsx");
            OledbConnectionString = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + ExcelFilePath + ";Extended Properties=Excel 8.0";
            objConn = new OleDbConnection(OledbConnectionString);
            if (objConn.State == ConnectionState.Closed)
            {
                objConn.Open();
            }

            selectcomand = "select  *  from [sheet1$] ";

            OleDbCommand objCmdSelect = new OleDbCommand(selectcomand, objConn);
            //OleDbDataAdapter objAdapter = new OleDbDataAdapter();
            //objAdapter.SelectCommand = objCmdSelect;
            //objAdapter.Fill(objDataset);
            con.Open();
            OleDbDataReader reader = objCmdSelect.ExecuteReader();
            SqlBulkCopy sqlBulk = new SqlBulkCopy(con);
            sqlBulk.DestinationTableName = "tbloldledger";
            sqlBulk.WriteToServer(reader);
            objConn.Close();
            return objDataset;
        }
        catch
        {
        }
        finally
        {
            objConn.Close();
            con.Close();
        }
        return objDataset;
    }
    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}