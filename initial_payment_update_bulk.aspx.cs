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

public partial class initial_payment_update_bulk : System.Web.UI.Page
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
        string[] ss = txt_application_no.Text.Replace("\r", "").Split('\n');
        string application_nos = "";
        foreach (string s in ss)
        {
            application_nos += "'" + s + "',";
        }
        if (!string.IsNullOrEmpty(application_nos))
        {
            application_nos = application_nos.Remove(application_nos.Length - 1);
            CommonService op = new CommonService();
            try
            {
                DataSet ds = new DataSet();
                string appno = "";
                using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
                {
                    if (con.State == ConnectionState.Closed)
                        con.Open();
                    ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select id,ApplicationNumber from applicationform  with (nolock) where isnull(ApplicationFeePaymentMode,'')='' and Active=1 and ApplicationNumber in(" + application_nos + ")");
                    foreach (DataRow r in ds.Tables[0].Rows)
                    {
                        string response = op.UpdateInitialPaymentRemarks(Convert.ToInt32(r["id"]), txt_remark.Text.Trim(), txt_payment_date.Text.Trim(), txt_receipt_no.Text.Trim(), "1");//1 for manual payment mode                        
                    }
                    Literal1.Text = "<h3>Updated Record List</h3>";
                    ds.Tables[0].Columns.RemoveAt(0);
                    GridView1.DataSource = ds.Tables[0];
                    GridView1.DataBind();
                }
                txt_application_no.Text = appno;
                txt_remark.Text = txt_payment_date.Text = txt_receipt_no.Text = "";
                lbl_message.Text = "Payment Update Sucessfully";
            }
            catch (Exception c)
            {
                lbl_message.Text = c.Message;
            }
        }
    }
}