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
using UploadFTPFile;
public partial class RapdrpReleaseConnection : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;

    protected void Page_Load(object sender, EventArgs e)
    {
       
    }

    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }
    //protected void btnSearchSummary_Click(object sender, EventArgs e)
    //{
    //    string FromDate = string.Empty;// DateTime.ParseExact(txtStartDate.Text == "" ? "01-01-1900" : txtStartDate.Text, "dd-MM-yyyy", null).ToString("dd/MM/yyyy");
    //    string ToDate = string.Empty;
    //    string StartDate = txtStartDate.Text;
       
    //    string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
    //    SqlConnection con = new SqlConnection(Databasename);

    //    if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
    //        con.Open();
    //    DataSet ds = new DataSet();
    //    SqlCommand cmdNew = new SqlCommand("GetRapdrpPAyment", con);
    //    cmdNew.CommandType = CommandType.StoredProcedure;
    //    cmdNew.Parameters.AddWithValue("@StartDate", StartDate);
     
    //    cmdNew.CommandTimeout = Int32.MaxValue;
    //    SqlDataAdapter daa = new SqlDataAdapter(cmdNew);

    //    daa.Fill(ds);

    //    string csv = string.Empty;

    //    foreach (DataColumn column in ds.Tables[0].Columns)
    //    {
    //        //Add the Header row for CSV file.
    //        csv += column.ColumnName + ',';
    //    }

    //    //Add new line.
    //    csv += "\r\n";

    //    foreach (DataRow row in ds.Tables[0].Rows)
    //    {
    //        foreach (DataColumn column in ds.Tables[0].Columns)
    //        {
    //            //Add the Data rows.
    //            csv += row[column.ColumnName].ToString().Replace(",", ";") + ',';
    //        }

    //        //Add new line.
    //        csv += "\r\n";
    //    }


    //        Response.Clear();
    //        Response.Buffer = true;
    //        Response.AddHeader("content-disposition", "attachment;filename=RapdrpReleaseConsumer.csv");
    //        Response.Charset = "";
    //        Response.ContentType = "application/text";
    //        Response.Output.Write(csv.ToString());
    //        Response.Flush();
    //        Response.End();

    //    }


    protected void btnSearchSummary_Click(object sender, EventArgs e)
    {
        string FromDate = string.Empty;// DateTime.ParseExact(txtStartDate.Text == "" ? "01-01-1900" : txtStartDate.Text, "dd-MM-yyyy", null).ToString("dd/MM/yyyy");
        string ToDate = string.Empty;
        string StartDate = txtStartDate.Text;

        string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
        SqlConnection con = new SqlConnection(Databasename);

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();
        DataSet ds = new DataSet();
        SqlCommand cmdNew = new SqlCommand("GetRapdrpPAyment", con);
        cmdNew.CommandType = CommandType.StoredProcedure;
        cmdNew.Parameters.AddWithValue("@StartDate", StartDate);
        cmdNew.Parameters.AddWithValue("@Type", ddlType.SelectedValue);
        cmdNew.CommandTimeout = Int32.MaxValue;
        SqlDataAdapter daa = new SqlDataAdapter(cmdNew);

        daa.Fill(ds);

        createcsv(ds, StartDate);

        //string csv = string.Empty;
        //csv += "syncNewConnection" + ';' + ds.Tables[0].Rows.Count + ";WX;" + 46;
        //csv += "\r\n";
        //foreach (DataColumn column in ds.Tables[0].Columns)
        //{
        //    //Add the Header row for CSV file.
        //    csv += column.ColumnName + ';';
        //}

        ////Add new line.
        //csv += "\r\n";

        //foreach (DataRow row in ds.Tables[0].Rows)
        //{
        //    foreach (DataColumn column in ds.Tables[0].Columns)
        //    {
        //        //Add the Data rows.
        //        csv += row[column.ColumnName].ToString().Replace(",", ";") + ';';
        //    }

        //    //Add new line.
        //    csv += "\r\n";
        //}

        //String[] substrings = StartDate.Split('-');
        //string filename = "";
        //if (ddlType.SelectedValue == "DHBVN")
        //{
        //    filename = "DH_RAPDRPNewCon_" + substrings[0] + "_" + substrings[1] + "_" + substrings[2] + ".csv";
        //}
        //else
        //{
        //    filename = "UH_RAPDRPNewCon_" + substrings[0] + "_" + substrings[1] + "_" + substrings[2] + ".csv";
        //}
        
        //Response.Clear();
        //Response.Buffer = true;
       
        //Response.AddHeader("content-disposition", "attachment;filename=" + filename);
        ////Response.AddHeader("content-disposition", "attachment;filename=RapdrpReleaseConsumer.csv");
        //Response.Charset = "";
        //Response.ContentType = "application/text";
        //Response.Output.Write(csv.ToString());
        //Response.Flush();
        //Response.End();

    }



    public void createcsv(DataSet ds, string StartDate)
    {
        string csv = string.Empty;
        csv += "syncNewConnection" + ';' + ds.Tables[0].Rows.Count + ";WX;" + 46;
        csv += "\r\n";
        foreach (DataColumn column in ds.Tables[0].Columns)
        {
            //Add the Header row for CSV file.
            csv += column.ColumnName + ';';
        }

        //Add new line.
        csv += "\r\n";

        foreach (DataRow row in ds.Tables[0].Rows)
        {
            foreach (DataColumn column in ds.Tables[0].Columns)
            {
                //Add the Data rows.
                csv += row[column.ColumnName].ToString().Replace(",", ";") + ';';
            }

            //Add new line.
            csv += "\r\n";
        }


        Response.Clear();
        Response.Buffer = true;

        String[] substrings = StartDate.Split('-');
        string filename = "";
        if (ddlType.SelectedValue == "DHBVN")
        {
            filename = "DH_RAPDRPNewCon_" + substrings[0] + "_" + substrings[1] + "_" + substrings[2] + ".csv";
        }
        else
        {
            filename = "UH_RAPDRPNewCon_" + substrings[0] + "_" + substrings[1] + "_" + substrings[2] + ".csv";
        }

      //  string filename = "RAPDRPNewCon" + substrings[0] + "_" + substrings[1] + "_" + substrings[2] + ".csv";
        //Response.AddHeader("content-disposition", "attachment;filename=" + filename);
        //Response.Charset = "";
        //Response.ContentType = "application/text";
        string result = Server.MapPath("~/App_Data/");
        System.IO.File.WriteAllText(result + filename, csv.ToString());


        UploadFTPFile.UploadFTPFile.uploadFile(result + filename, filename);
        Response.Clear();
        Response.Flush();
        Response.End();

        // Return the status of the upload.
        File.Delete(result + filename);
        //Response.Flush();
        //Response.End();

    }








        //string appPath = Request.PhysicalApplicationPath;
        //string filePath = appPath + "CSCPayment.txt";
        //StreamWriter w;
        //w = File.CreateText(filePath);
        //w.WriteLine("MID|MTXN|CSCTXN|PID|DateTime|DateFormat|Amount|CSCID|Status|MerchantReceiptNumber|AddInfo1|AddInfo2");
        //for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
        //{
        //    w.WriteLine(ds.Tables[0].Rows[i][0]);  
        //}
       
        //w.Flush();
        //w.Close();
        //System.IO.FileStream fs = null;
        //fs = System.IO.File.Open(filePath, System.IO.FileMode.Open);
        //byte[] btFile = new byte[fs.Length];
        //fs.Read(btFile, 0, Convert.ToInt32(fs.Length));
        //fs.Close();
        //Response.AddHeader("Content-disposition", "attachment; filename=" +
        //                   "CSCPayment.dat");
        //Response.ContentType = "application/octet-stream";
        //Response.BinaryWrite(btFile);
        //Response.End();
        //con.Close();
    



    

}