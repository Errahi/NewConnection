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
using Anthem;
using System.Data.OleDb;
using APINew;
using System.Xml;

public partial class demand_payment_receipt_update_bulk : System.Web.UI.Page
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
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }
    protected void btn_submit_Click(object sender, EventArgs e)
    {

        try
        {
            if (drpPaymentMode.SelectedValue == "0")
            {
                lbl_message.Text = "Select Payment Mode   ";
                drpPaymentMode.Focus();
                return;
            }
            
            if (FileUpload1.HasFile)
            {
                string FileName = Path.GetFileName(FileUpload1.PostedFile.FileName);
                string Extension = Path.GetExtension(FileUpload1.PostedFile.FileName);
                string FolderPath = ConfigurationManager.AppSettings["BilldeskFiles"];
                string FilePath = Server.MapPath(FolderPath + Guid.NewGuid().ToString() + Extension);
                FileUpload1.SaveAs(FilePath);

                string sexcelconnectionstring = string.Empty;
                //create our connection strings
                switch (Extension)
                {
                    case ".xls": //Excel 97-03
                        sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + FilePath + ";extended properties='excel 8.0;hdr=yes;';";
                        break;
                    case ".xlsx": //Excel 07
                        sexcelconnectionstring = @"provider=Microsoft.ACE.OLEDB.12.0;data source=" + FilePath + ";extended properties='excel 8.0;hdr=yes;';";
                        break;
                }
                //series of commands to bulk copy data from the excel file into our sql table
                OleDbConnection oledbconn = new OleDbConnection(sexcelconnectionstring);
                OleDbCommand oledbcmd = new OleDbCommand("select * from [Sheet1$]", oledbconn);
                oledbconn.Open();
                OleDbDataReader dr = oledbcmd.ExecuteReader();
                //DataTable dt = new DataTable();
                //dt.Load(dr);
                string ssqlconnectionstring = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
                SqlConnection con = new SqlConnection(ssqlconnectionstring);

                //delete from temp file
                SqlCommand cmd = new SqlCommand("delete from bulk_update_demand_notice_receipt", con);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                //add to temp file
                SqlBulkCopy bulkcopy = new SqlBulkCopy(ssqlconnectionstring);
                bulkcopy.DestinationTableName = "bulk_update_demand_notice_receipt";//sql table name
                bulkcopy.WriteToServer(dr);
                
                SqlCommand cmd1 = null;
                oledbconn.Close();
                //b.[BA/16 Amount]
                //show data temp and application
                // fOR 

                switch (int.Parse(drpPaymentMode.SelectedValue)) {
                    case 1:
                        cmd1 = new SqlCommand("select af.ID,b.*,af.TotalInitialPaymentAmount,(case when b.[Amount]=af.TotalInitialPaymentAmount then 'Match' else 'Mis Match' end) as PaymentStatus,(case when (AF.ApplicationStatus=1 or AF.ApplicationStatus=0) and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 then 'Initial payment ' else '' end) as 'InitialStatus',(case when b.Name=af.Name then 'Match' else 'Mis Match' end) as NameStatus from bulk_update_demand_notice_receipt as b with(nolock) left join applicationform as af with(nolock) on b.[ApplicationNo]=af.ApplicationNumber", con);
                        break;
                        case 2:
                        cmd1 = new SqlCommand("select af.ID,b.*,af.AdditionalPayment,(case when b.[Amount]=af.AdditionalPayment then 'Match' else 'Mis Match' end) as Status,(case when (AF.ApplicationStatus=1 or AF.ApplicationStatus=0) and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0  then 'Additional Payment' else '' end) as DemandStatus,(case when b.Name=af.Name then 'Match' else 'Mis Match' end) as NameStatus from bulk_update_demand_notice_receipt as b with(nolock) left join applicationform as af with(nolock) on b.[ApplicationNo]=af.ApplicationNumber", con);
                        break;
                        case 3:
                        cmd1 = new SqlCommand("select af.ID,b.*,af.DemandNoticeAmount,(case when b.[Amount]=af.DemandNoticeAmount then 'Match' else 'Mis Match' end) as Status,(case when (AF.LoadApproved=1 OR AF.LoadApproved=0) AND AF.SanctionLoadStatus=2 AND AF.SiteverificationStatus=2 AND AF.ApplicationStatus=2 and isnull(IsTestingConnection,0)=0 and isnull(DiscardConnectionStatus,0)=0 then 'Demand Notice' else '' end) as DemandStatus,(case when b.Name=af.Name then 'Match' else 'Mis Match' end) as NameStatus from bulk_update_demand_notice_receipt as b with(nolock) left join applicationform as af with(nolock) on b.[ApplicationNo]=af.ApplicationNumber", con);
                        break;
                }
                con.Open();
                SqlDataReader dr1 = cmd1.ExecuteReader();
                DataTable dt = new DataTable();
                dt.Load(dr1);
                dr1.Close();
                con.Close();
                GridView1.DataSource = dt;
                GridView1.DataBind();
                lbl_message.Text = "";
            }
            else
            {
                lbl_message.Text = "Please select a file to upload.";
            }
        }
        catch (Exception c)
        {
            lbl_message.Text = c.Message;
        }
    }

    protected void btn_update_Click(object sender, EventArgs e)
    {

        //r.Cells[10].Text.ToString() == "Demand Notice" &&
        try
        {
            if (GridView1.Rows.Count > 0)
            {
                string ssqlconnectionstring = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
                SqlConnection con = new SqlConnection(ssqlconnectionstring);
                SqlCommand cmd;
                CommonService op = new CommonService();
                int i = 0;
                foreach (GridViewRow r in GridView1.Rows)
                {
                    string id= r.Cells[0].Text.ToString();//application id
                    if (!string.IsNullOrEmpty(id))
                    {
                        if ( r.Cells[8].Text.ToString() == "Match" && r.Cells[10].Text.ToString() == "Match")
                        {
                            string remark = r.Cells[3].Text.ToString();
                            string paymentDate = r.Cells[4].Text.ToString();//DateTime.ParseExact(, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
                            string receipt = r.Cells[5].Text.ToString();//remark
                            float pymt=Convert.ToSingle (r.Cells[6].Text.ToString());
                            string paymentMode = "2";
                            if (r.Cells[8].Text.ToString() == "Manual")
                                paymentMode = "1";
                               ///Statement 1initial  2.Additional 3.Demand 
                            string response = op.UpdateDemandPaymentRemarks(Convert.ToInt32(id), remark, paymentDate, pymt, receipt, int.Parse(drpPaymentMode.SelectedValue));//1 for manual payment mode
                            cmd = new SqlCommand("insert into bulk_update_demand_notice_receipt_log values('" + r.Cells[1].Text.ToString() + "','" + r.Cells[6].Text.ToString() + "','" + paymentMode + "','" + DateTime.Now.ToString() + "','" + remark.Trim().Replace("'", "''") + "')", con);
                            con.Open();
                            cmd.ExecuteNonQuery();
                            con.Close();
                            i++;
                        }
                    }
                }
                lbl_message.Text = i + " Record Submit Successfully";
            }
            else
            {
                lbl_message.Text = "Plz first upload file";
            }
        }
        catch (Exception ex)
        {
            lbl_message.Text = ex.Message;
        }
    }
}