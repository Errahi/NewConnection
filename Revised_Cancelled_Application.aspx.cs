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

public partial class Revised_Cancelled_Application : System.Web.UI.Page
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
    public string RevisedCancelledApplication(string ApplicationNo,string sp_name)
    {
        //SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
        System.Text.StringBuilder strCities = new System.Text.StringBuilder();
        string strMsg = "";
        try
        {
            if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
                con.Open();
            SqlParameter[] Params =
            {
                new SqlParameter("@Applicationnumber",ApplicationNo),
               
                //new SqlParameter("@SendBy",Convert.ToInt32(Session["SerialCode"])),     // User Code 
           };
            DataSet dsetApplicationNo = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, sp_name, Params);
            dbConnection.Dispose(con);
            if (dsetApplicationNo.Tables[0].Rows.Count > 0)
            {

                strMsg = strMsg + dsetApplicationNo.Tables[0].Rows[0][0].ToString();
            }
            else
            {
                strMsg = strMsg + dsetApplicationNo.Tables[0].Rows[0][0].ToString();
            }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        return strMsg.ToString();
    }



    protected void btn_update_Click(object sender, EventArgs e)
    {
        try
        {
            if (string.IsNullOrEmpty(txtApplicationNo.Text)) {
                lbl_message.Text = "Application  Not Found";
                txtApplicationNo.Focus();
                return;
            }




            if (!string.IsNullOrEmpty(txtApplicationNo.Text))
            {
                DataSet ds = new DataSet();
                using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
                {
                    if (con.State == ConnectionState.Closed)
                        con.Open();
                    ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select Count(*) from applicationform where ApplicationNumber ='" + txtApplicationNo.Text.Trim().Replace("'", "''") + "'");
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                    }
                    else
                    {
                        lbl_message.Text = "Application No Not Found";
                        txtApplicationNo.Focus();
                    }
                }

            }
            if (drpPaymentMode.SelectedValue == "0")
            {
                lbl_message.Text = "Select Payment Mode";
                drpPaymentMode.Focus();
                return;
            }

            switch (drpPaymentMode.SelectedValue.ToString()) {
                case "1":
                    RevisedCancelledApplication(txtApplicationNo.Text, "RevisedCancelledApplication");
                    lbl_message.Text = "Revised";
                    break;
                case "2":
                    RevisedCancelledApplication(txtApplicationNo.Text, "RevisedSiteVerifiedApplication");
                    lbl_message.Text = "Demand RollBack";
                    break;
                case "3":
                    RevisedCancelledApplication(txtApplicationNo.Text, "RevisedSiteVerifiedApplication");
                    break;
                case "4":
                    RevisedCancelledApplication(txtApplicationNo.Text, "DemandNoticeRollback");
                    lbl_message.Text = "Demand RollBack";
                    break;
                case "5":
                    RevisedCancelledApplication(txtApplicationNo.Text, "RollbackTestReport");
                    lbl_message.Text = "Rollback Test Report";
                    break;
                case "6":
                    RevisedCancelledApplication(txtApplicationNo.Text, "RollbackSCOGenerate");
                    lbl_message.Text = "Rollback Back SCOGenerate";
                    break;
                case "7":
                    RevisedCancelledApplication(txtApplicationNo.Text, "RollbackReleaseofConnection");
                    lbl_message.Text = "Rollback Releaseof Connection ";
                    break;

            }

            
        }
        catch (Exception ex)
        {
            lbl_message.Text=ex.ToString();
        }
    }
}