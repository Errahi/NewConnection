using System;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data;
using System.Data.OleDb;
using System.IO;
using System.Configuration;
using System.Data.SqlClient;
using DatabaseLayer.Conn;
using Microsoft.ApplicationBlocks.Data;
using System.Threading;

public partial class ImportBilldeskAPOfflineData : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            con = dbConnection.GetConnection();

            hdnType.Value = Session["OfficeType"].ToString();
            hdnCircleCode.Value = Session["CircleOffice"].ToString();
            hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
            hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();

            UserName = Session["UserName"].ToString();
            ApplicationName = Session["Name"].ToString();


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
            Response.Redirect("Login.aspx", true);
        }
    }

    public void GetLastLogin()
    {
       // spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }


    protected void btnUpload_Click(object sender, EventArgs e)
    {
        if (FileUpload1.HasFile)
        {
            string FileName = Path.GetFileName(FileUpload1.PostedFile.FileName);
            string Extension = Path.GetExtension(FileUpload1.PostedFile.FileName);
            string FolderPath = ConfigurationManager.AppSettings["BilldeskFiles"];
            string FilePath = Server.MapPath(FolderPath + FileName);
            FileUpload1.SaveAs(FilePath);
            export(FilePath);
        }
        else
        {
            System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('Please select a file to upload.');", true);
            //lblMessage.ForeColor = System.Drawing.Color.Red;
            //lblMessage.Text = "Please upload file";
        }
    }

    public void export(string excelfilepath)
    {

        string ssqltable = "Billdeskentriesnotindb";

        string myexceldataquery = "select * from [TransactionRecords$]";
        try
        {
            //create our connection strings
            //string sexcelconnectionstring = @"provider=microsoft.jet.oledb.4.0;data source=" + excelfilepath +
            //";extended properties=" + "\"excel 8.0;hdr=yes;\"";
            string sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + excelfilepath +
            ";extended properties=" + "\"excel 8.0;hdr=yes;\"";

            string ssqlconnectionstring = ConfigurationManager.ConnectionStrings["cnnewdh"].ConnectionString;


            //series of commands to bulk copy data from the excel file into our sql table
            OleDbConnection oledbconn = new OleDbConnection(sexcelconnectionstring);
            OleDbCommand oledbcmd = new OleDbCommand(myexceldataquery, oledbconn);
            oledbconn.Open();
            OleDbDataReader dr = oledbcmd.ExecuteReader();


            SqlBulkCopy bulkcopy = new SqlBulkCopy(ssqlconnectionstring);
            bulkcopy.DestinationTableName = ssqltable;

            while (dr.Read())
            {
                bulkcopy.WriteToServer(dr);
            }

            tr_Process.Visible = true;
            System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('Data uploaded successfully.');", true);
            //lblMessage.ForeColor = System.Drawing.Color.Green;
            //lblMessage.Text = "Records inserted successfully";
            oledbconn.Close();
        }
        catch (Exception ex)
        {
            ex.ToString();
            //lblMessage.ForeColor = System.Drawing.Color.Red;
            //lblMessage.Text = ex.Message;
            System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('" + ex.ToString() + "');", true);
            tr_Process.Visible = false;
        }
    }



    protected void btnCancel_Click(object sender, EventArgs e)
    {

    }
    protected void btnProcess_Click(object sender, EventArgs e)
    {
            string result = string.Empty;
            string ProcessDate = DateTime.ParseExact(txtStartDate.Value.Trim(), "dd-MM-yyyy", null).ToString("dd/MM/yyyy");

            
            string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            con = new SqlConnection(Databasename);


            SqlCommand cmd = new SqlCommand("ImportBilldeskDataAPOffline_DHBVN", con);
            try
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@Date", SqlDbType.Date).Value = ProcessDate;
                cmd.CommandTimeout = 1500000;
                if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                    con.Open();
                string getValue = cmd.ExecuteScalar().ToString();

                if (getValue != null)
                {
                    result = getValue.ToString();
                }

                if (result == "0")
                {

                    System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('Data processed successfully');", true);
                }

                else if (result == "-1")
                {

                    System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('Data is processing please wait.');", true);
                }

                else
                {

                    System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('No data found for processing.');", true);
                }
            }

            catch (Exception ex)
            {

                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = ex.Message;
            }
            finally
            {
                if (result == "0" || result == "1")
                {
                    con.Close();
                }
            }
        }


}
