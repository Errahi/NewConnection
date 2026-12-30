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
using DocumentFormat.OpenXml.Office2010.Excel;

public partial class applications_current_status : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = null;
    DataTable dtDemandRollBack=null;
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

    public bool chkApplicationExits(string application_nos) {

        bool AppExists = false;
        string str = "";
        DataSet dsApplicationNo = new DataSet();
        using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
        {
            if (con.State == ConnectionState.Closed)
                con.Open();
            dsApplicationNo = SqlHelper.ExecuteDataset(con, CommandType.Text, "select Count(*) from applicationform where ApplicationNumber ='" + application_nos.Trim().Replace("'", "''") + "'");
            if (dsApplicationNo.Tables[0].Rows.Count > 0)
            {
                if (int.Parse(dsApplicationNo.Tables[0].Rows[0][0].ToString()) == 0)
                {
                    AppExists = false;
                }

                else
                {
                    AppExists = true;
                }
            }
        }
        return AppExists;
    }
    protected void btn_submit_Click(object sender, EventArgs e)
    {
        try
        {
            SqlCommand cmd;
            CommonService op = new CommonService();
            if (txt_application_no.Text == string.Empty)
            {
                lbl_message.Text = "Kindly Enter the Appilcation Number";
                txtRemarks.Focus();
                return;
            }
            if (txtRemarks.Text == string.Empty)
            {
                lbl_message.Text = "Kindly Enter the Remarks ";
                txtRemarks.Focus();
                return;
            }
            DataRow dr = null;
            Createtable();
            string[] ss = txt_application_no.Text.Replace("\r", "").Split('\n');
            string application_nos = "";
            foreach (string s in ss)
            {
                application_nos +=   s ;
                application_nos = application_nos.Remove(application_nos.Length - 1);
                dr = dtDemandRollBack.NewRow();
                if (!string.IsNullOrEmpty(application_nos))
                {
                    //check the application
                    if (chkApplicationExits(application_nos) == true)
                    {
                        string msg = op.BulK_Demand_RollBackWithRemarks(application_nos.Replace("'", ""), txtRemarks.Text);
                        dr[0] = application_nos.Replace("'", "");
                        dr[1] = msg.ToString();
                    }
                    else
                    {
                        dr[0] = application_nos.Replace("'", "");
                        dr[1] = "ApplicationNo Not Exists";
                    }

                    dtDemandRollBack.Rows.Add(dr);
                }
                application_nos = "";
            }
            if (dtDemandRollBack.Rows.Count > 0)
            {
                grdDemandRollBack.DataSource = dtDemandRollBack;
                grdDemandRollBack.DataBind();


            }
            else {
                grdDemandRollBack.DataSource = null;
                grdDemandRollBack.DataBind();

            }

        }
        catch(Exception ex)
        {
            lbl_message.Text = ex.Message.ToString();
        }


    }
    private void Createtable() {
        dtDemandRollBack=new DataTable();
        dtDemandRollBack.Columns.Add("ApplicationNo", typeof(string));
        dtDemandRollBack.Columns.Add("Remarks", typeof(string));
    }
protected void butClear(object sender, EventArgs e)
    {
        txt_application_no.Text = "";
        txtRemarks.Text = "";
        grdDemandRollBack.DataSource = null;
        grdDemandRollBack.DataBind();

    }
}