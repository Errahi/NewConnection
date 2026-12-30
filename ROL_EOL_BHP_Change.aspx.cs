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

public partial class ROL_EOL_BHP_Change : System.Web.UI.Page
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
    protected void btn_check_application_Click(object sender, EventArgs e)
    {
        lbl_message.Text = "";
        
        //txt_application_no.Text = "";
        try
        {
            
            if (!string.IsNullOrEmpty(txt_application_no.Text))
            {
                CommonService op = new CommonService();
                DataSet ds = new DataSet();
                using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
                {
                    if (con.State == ConnectionState.Closed)
                        con.Open();

                    if (drpType.SelectedValue == "2")
                    {
                        ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select ID,NAME,PhoneNumberPermanent,HousePermanent,StreetNamePermanent,ColonyPermanent,CityPermanent,PinCodePermanent,FatherName,OldPermanentAddress,ExistingAccountNumber,TenantName,BHP,BHPTO from applicationformApoffline where ApplicationNumber ='" + txt_application_no.Text.Trim().Replace("'", "''") + "'");
                    }
                    else {
                        ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select ID,NAME,PhoneNumberPermanent,HousePermanent,StreetNamePermanent,ColonyPermanent,CityPermanent,PinCodePermanent,FatherName,OldPermanentAddress,ExistingAccountNumber,TenantName,BHP,BHPTO from applicationform where ApplicationNumber ='" + txt_application_no.Text.Trim().Replace("'", "''") + "'");
                    }






                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        txt_FatherName.Text = ds.Tables[0].Rows[0]["FatherName"].ToString();
                        txt_CorrectTheFullAddress.Text = ds.Tables[0].Rows[0]["OldPermanentAddress"].ToString();
                        txt_BHP.Text= ds.Tables[0].Rows[0]["BHP"].ToString();
                        lblName.Text= ds.Tables[0].Rows[0]["NAME"].ToString();
                        lblName.Visible = false;
                        tName.Text= ds.Tables[0].Rows[0]["NAME"].ToString();
                        tName.Enabled = false;
                        lblBHPForm.Text= ds.Tables[0].Rows[0]["BHP"].ToString();
                        hndApplicationID.Value= ds.Tables[0].Rows[0]["ID"].ToString();
                    }
                    else
                    {
                        lbl_message.Text = "Application No Not Found";
                        txt_application_no.Focus();
                    }
                }

            }
        }
        catch (Exception c)
        {
            lbl_message.Text = c.Message;
        }
    }
    protected void btn_submit_Click(object sender, EventArgs e)
    {

        float bhp = 0;

        if (txtRemarks.Text.Trim() == "".Trim()) {
            lbl_message.Text = "Enter the Remarks";
            txtRemarks.Focus();
            return;
        }
        try
        {
            if (!string.IsNullOrEmpty(txt_application_no.Text))
            {
                
                DataSet ds = new DataSet();
                string sQry = "";
                using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
                {
                    if (con.State == ConnectionState.Closed)
                        con.Open();
                    ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select id,ApplicationNumber from applicationform  with (nolock) where ApplicationNumber ='" + txt_application_no.Text.Trim().Replace("'", "''") + "'");

                    if (drpType.SelectedValue == "2")
                    {
                        ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select ID,NAME,PhoneNumberPermanent,HousePermanent,StreetNamePermanent,ColonyPermanent,CityPermanent,PinCodePermanent,FatherName,OldPermanentAddress,ExistingAccountNumber,TenantName,BHP,BHPTO from applicationformApoffline where ApplicationNumber ='" + txt_application_no.Text.Trim().Replace("'", "''") + "'");
                    }
                    else
                    {
                        ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select ID,NAME,PhoneNumberPermanent,HousePermanent,StreetNamePermanent,ColonyPermanent,CityPermanent,PinCodePermanent,FatherName,OldPermanentAddress,ExistingAccountNumber,TenantName,BHP,BHPTO from applicationform where ApplicationNumber ='" + txt_application_no.Text.Trim().Replace("'", "''") + "'");
                    }

                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        string sss = ds.Tables[0].Rows[0]["id"].ToString();
                        if (drpType.SelectedValue == "1") {
                            SqlHelper.ExecuteNonQuery(con, CommandType.Text, "update applicationform set ConnectedLoad='" + txt_ConvertLoad.Text + "',BHP='" + txt_BHP.Text +  "' where ApplicationNumber='" + txt_application_no.Text.Trim().Replace("'", "''") + "'");
                        }
                        else {
                            SqlHelper.ExecuteNonQuery(con, CommandType.Text, "update ApplicationFormAPOffline set ConnectedLoad='" + txt_ConvertLoad.Text + "',BHP='" + txt_BHP.Text + "' where ApplicationNumber='" + txt_application_no.Text.Trim().Replace("'", "''") + "'");
                        }

                        sQry = "";
                        sQry = "Insert into tblBhpChange(ApplicationNumber,CurrentBHP,ChangeBHP,ConnectedLoad,ApplicationMessage,UserType,CreatedDate)";
                        sQry = sQry + " values('" + txt_application_no.Text.ToString() + "','";
                        if (string.IsNullOrEmpty(lblBHPForm.Text))
                        {
                            bhp = 0;
                        }
                        else {
                            bhp = float.Parse(lblBHPForm.Text);
                        }
                         sQry  =sQry  +  bhp.ToString() + "','" + txt_BHP.Text + "','" + txt_ConvertLoad.Text + "','" + txtRemarks.Text + "'," + hdnType.Value + ",'" + System.DateTime.Now.Date.ToString() + "')";
                         SqlHelper.ExecuteNonQuery(con, CommandType.Text, sQry);


                        sQry = "";
                        sQry = "Insert into ApplicationMessage(ApplicationFormId,MessageId,Remarks,Date,SendBy)";
                        sQry = sQry + " values(" + hndApplicationID.Value + ",109,'";
                        sQry = sQry + txtRemarks.Text + "','" + System.DateTime.Now.Date.ToString() +  "'," + hdnType.Value + ")";
                        SqlHelper.ExecuteNonQuery(con, CommandType.Text, sQry);

                        txt_application_no.Text = "";
                        txt_BHP.Text = "";
                        txt_CorrectTheFullAddress.Text = "";
                        txt_FatherName.Text = "";
                        txt_ConvertLoad.Text = "";
                        lblName.Text = "";
                        txtRemarks.Text = "";
                        tName.Text = "";
                        
                        lbl_message.Text = "Update Sucessfully";
                        txt_application_no.Focus();
                    }
                    else
                    {
                        lbl_message.Text = "Application No Not Found";
                        txt_application_no.Focus();
                    }
                }
                
            }
        }
        catch (Exception c)
        {
            lbl_message.Text = c.Message;
        }
    }

    protected void butBhp_Click(object sender, EventArgs e)
    {

        if (txt_BHP.Text.ToString() != "")
        {
            var convertload = float.Parse(txt_BHP.Text) * 0.7457;
            txt_ConvertLoad.Text = convertload.ToString();
        }
    }
}