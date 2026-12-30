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

public partial class ImportBilldeskUHData : System.Web.UI.Page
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

    protected void btnchargeback_Click(object sender, EventArgs e)
    {
        if (FileUpload2.HasFile)
        {
            string FileName = Path.GetFileName(FileUpload2.PostedFile.FileName);
            string Extension = Path.GetExtension(FileUpload2.PostedFile.FileName);
            string FolderPath = ConfigurationManager.AppSettings["BilldeskFiles"];
            string FilePath = Server.MapPath(FolderPath + FileName);
            FileUpload2.SaveAs(FilePath);
            exportchargeback(FilePath);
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

    public void exportcRefundback(string excelfilepath)
    {

        string ssqltable = "BillDeskRefundsPayment";

        string myexceldataquery = "select * from [Sheet1$]";
        try
        {
            //create our connection strings
            string Extension = Path.GetExtension(FileUpload3.PostedFile.FileName);
            string sexcelconnectionstring = string.Empty;
            //create our connection strings
            switch (Extension)
            {

                case ".xls": //Excel 97-03

                    sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + excelfilepath + ";extended properties=" + "\"excel 8.0;hdr=yes;\"";
                    break;

                case ".xlsx": //Excel 07
                    sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + excelfilepath + ";extended properties=" + "\"excel 8.0;hdr=yes;\"";
                    break;

            }
            string ssqlconnectionstring = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;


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

            //  tr_Process.Visible = true;
            System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('Data inserted successfully.');", true);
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


    public void exportchargeback(string excelfilepath)
    {

        string ssqltable = "BillDeskChargeback";

        string myexceldataquery = "select * from [Sheet1$]";
        try
        {
            //create our connection strings
            string Extension = Path.GetExtension(FileUpload2.PostedFile.FileName);
            string sexcelconnectionstring = string.Empty;
            //create our connection strings
            switch (Extension)
            {

                case ".xls": //Excel 97-03

                    sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + excelfilepath + ";extended properties=" + "\"excel 8.0;hdr=yes;\"";

                    break;

                case ".xlsx": //Excel 07
                    sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + excelfilepath + ";extended properties=" + "\"excel 8.0;hdr=yes;\"";
                    break;

            }
            SqlConnection son ;

            if (Session["AreaType"].ToString() == "1")
            {
                son = new SqlConnection ( ConfigurationManager.ConnectionStrings["cnnew"].ToString());
               
            }
            else if (Session["AreaType"].ToString() == "2")
            {

                son = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ToString());


            }
            else
            {
                son = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ToString());
            
            }

            //series of commands to bulk copy data from the excel file into our sql table
            OleDbConnection oledbconn = new OleDbConnection(sexcelconnectionstring);
            OleDbCommand oledbcmd = new OleDbCommand(myexceldataquery, oledbconn);
            oledbconn.Open();
            OleDbDataAdapter oda = new OleDbDataAdapter(oledbcmd);
            DataTable DT = new DataTable(); 
            oda.Fill(DT);

          
            SqlCommand cmdProc = new SqlCommand("SavechargerbackData", son);
            son.Open();
            cmdProc.CommandType = CommandType.StoredProcedure;
            cmdProc.Parameters.AddWithValue("@Details", DT);
            cmdProc.ExecuteNonQuery();

            son.Close();

            //OleDbDataReader dr = oledbcmd.ExecuteReader();


            //SqlBulkCopy bulkcopy = new SqlBulkCopy(ssqlconnectionstring);
            //bulkcopy.DestinationTableName = ssqltable;

            //while (dr.Read())
            //{
            //    bulkcopy.WriteToServer(dr);
            //}

            //  tr_Process.Visible = true;
            System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('Data inserted successfully.');", true);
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

    public void exportRefundData(string excelfilepath)
    {

       
        string myexceldataquery = "select * from [Sheet1$]";
        
            //create our connection strings
            string Extension = Path.GetExtension(FileUpload3.PostedFile.FileName);
            string sexcelconnectionstring = string.Empty;
            //create our connection strings
            switch (Extension)
            {

                case ".xls": //Excel 97-03

                    sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + excelfilepath + ";extended properties=" + "\"excel 8.0;hdr=yes;\"";

                    break;

                case ".xlsx": //Excel 07
                    sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + excelfilepath + ";extended properties=" + "\"excel 8.0;hdr=yes;\"";
                    break;

            }
          


            //series of commands to bulk copy data from the excel file into our sql table
            OleDbConnection oledbconn = new OleDbConnection(sexcelconnectionstring);
            SqlConnection son = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnewdh"].ToString());
            try
            {
            OleDbCommand oledbcmd = new OleDbCommand(myexceldataquery, oledbconn);
            oledbconn.Open();
            OleDbDataAdapter oda = new OleDbDataAdapter(oledbcmd);
            DataTable DT = new DataTable();
            oda.Fill(DT);


            SqlCommand cmdProc = new SqlCommand("SavecRefunData", son);
            son.Open();
            cmdProc.CommandType = CommandType.StoredProcedure;
            cmdProc.Parameters.AddWithValue("@Details", DT);
            cmdProc.ExecuteNonQuery();

            son.Close();

            //OleDbDataReader dr = oledbcmd.ExecuteReader();


            //SqlBulkCopy bulkcopy = new SqlBulkCopy(ssqlconnectionstring);
            //bulkcopy.DestinationTableName = ssqltable;

            //while (dr.Read())
            //{
            //    bulkcopy.WriteToServer(dr);
            //}

            //  tr_Process.Visible = true;
            System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('Data inserted successfully.');", true);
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
        finally
        {
            son.Close();
            oledbconn.Close();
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


            SqlCommand cmd = new SqlCommand("ImportBilldeskData_DHBVN", con);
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

    protected void btnRefund_Click(object sender, EventArgs e)
    {
        if (FileUpload3.HasFile)
        {

            string FileName = Path.GetFileName(FileUpload3.PostedFile.FileName);
            string Extension = Path.GetExtension(FileUpload3.PostedFile.FileName);
            string FolderPath = ConfigurationManager.AppSettings["BilldeskFiles"];
            string FilePath = Server.MapPath(FolderPath + FileName);
            FileUpload3.SaveAs(FilePath);
            exportRefundData(FilePath);
        }
        else
        {
            System.Web.UI.ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('Please select a file to upload.');", true);
            //lblMessage.ForeColor = System.Drawing.Color.Red;
            //lblMessage.Text = "Please upload file";
        }
    }
	 //By pardeep
    protected void btn_payment_update_new_connection_Click(object sender, EventArgs e)
    {
        try
        {
            if (file_payment_update_new_connection.HasFile)
            {
                string FileName = Path.GetFileName(file_payment_update_new_connection.PostedFile.FileName);
                string Extension = Path.GetExtension(file_payment_update_new_connection.PostedFile.FileName);
                string FolderPath = ConfigurationManager.AppSettings["BilldeskFiles"];
                string FilePath = Server.MapPath(FolderPath + FileName);
                file_payment_update_new_connection.SaveAs(FilePath);
                import_bill_desk_from_pg(FilePath);
            }
            else
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('Please select a file to upload.');", true);
            }
        }
        catch (Exception c)
        {
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('" + c.Message + "');", true);
        }
    }
	
    public void import_bill_desk_from_pg(string excelfilepath)
    {
        string econnection_tbl_name = "payment_update_new_connection_excel";
        string solar_tbl_name = "payment_update_solar_excel";
        string myexceldataquery = "select * from [Sheet1$]";
        try
        {
            //create our connection strings
            //string sexcelconnectionstring = @"provider=microsoft.jet.oledb.4.0;data source=" + excelfilepath +
            //";extended properties=" + "\"excel 8.0;hdr=yes;\"";
            // string sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + excelfilepath +";extended properties=" + "\"excel 8.0;hdr=yes;\"";
            string Extension = Path.GetExtension(file_payment_update_new_connection.PostedFile.FileName);
            string sexcelconnectionstring = string.Empty;
            //create our connection strings
            switch (Extension)
            {
                case ".xls": //Excel 97-03
                    sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + excelfilepath + ";extended properties=" + "\"excel 8.0;hdr=yes;\"";
                    break;
                case ".xlsx": //Excel 07
                    sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + excelfilepath + ";extended properties=" + "\"excel 8.0;hdr=yes;\"";
                    break;
            }
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            SqlCommand cmd = new SqlCommand("truncate table " + econnection_tbl_name, con);
            cmd.ExecuteNonQuery();
            con.Close();

            //series of commands to bulk copy data from the excel file into our sql table
            OleDbConnection oledbconn = new OleDbConnection(sexcelconnectionstring);
            OleDbCommand oledbcmd = new OleDbCommand(myexceldataquery, oledbconn);
            oledbconn.Open();
            OleDbDataReader dr = oledbcmd.ExecuteReader();
            DataTable dt = new DataTable();
            dt.Load(dr);
            oledbconn.Close();

            //new connection payment update
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            SqlBulkCopy bulkcopy = new SqlBulkCopy(con);
            bulkcopy.DestinationTableName = econnection_tbl_name;

            DataRow[] r = dt.Select("Type not in('Net Metering','')");
            bulkcopy.WriteToServer(r);

            cmd = new SqlCommand("payment_update_new_connection_excel_proc", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandTimeout = 1500000;
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            //solar payment update
            con.ConnectionString = dbConnection.GetSolarConnection();
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            cmd = new SqlCommand("truncate table " + solar_tbl_name, con);
            cmd.ExecuteNonQuery();

            bulkcopy = new SqlBulkCopy(con);
            bulkcopy.DestinationTableName = solar_tbl_name;
            r = dt.Select("Type='Net Metering' or Type='' or Type='{}' or type is null");
            bulkcopy.WriteToServer(r);

            cmd = new SqlCommand("payment_update_solar_excel_proc", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandTimeout = 1500000;
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            cmd.ExecuteNonQuery();

            con.Close();
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('Data uploaded successfully.');", true);
        }
        catch (Exception ex)
        {
            ex.ToString();
            //lblMessage.ForeColor = System.Drawing.Color.Red;
            //lblMessage.Text = ex.Message;
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "AlertBox", "alert('" + ex.ToString() + "');", true);
            tr_Process.Visible = false;
            con.Close();
        }
        finally
        {
            con.Close();
        }
    }
    //end pardeep

}
