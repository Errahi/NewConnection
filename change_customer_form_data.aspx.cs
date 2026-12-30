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

public partial class change_customer_form_data : System.Web.UI.Page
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
        try
        {
            txt_CityPermanent.Text = txt_ColonyPermanent.Text = txt_CorrectTheFullAddress.Text = txt_FatherName.Text = txt_HousePermanent.Text = txt_PhoneNumberPermanent.Text = txt_pincode.Text = txt_StreetNamePermanent.Text = txt_account_holder.Text = txt_account_no.Text = "";
            if (!string.IsNullOrEmpty(txt_application_no.Text))
            {
                CommonService op = new CommonService();
                DataSet ds = new DataSet();
                using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
                {
                    if (con.State == ConnectionState.Closed)
                        con.Open();
                    ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select PhoneNumberPermanent,HousePermanent,StreetNamePermanent,ColonyPermanent,CityPermanent,PinCodePermanent,FatherName,OldPermanentAddress,ExistingAccountNumber,TenantName from applicationform where ApplicationNumber ='" + txt_application_no.Text.Trim().Replace("'", "''") + "'");
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        txt_PhoneNumberPermanent.Text = ds.Tables[0].Rows[0]["PhoneNumberPermanent"].ToString();
                        txt_HousePermanent.Text = ds.Tables[0].Rows[0]["HousePermanent"].ToString();
                        txt_StreetNamePermanent.Text = ds.Tables[0].Rows[0]["StreetNamePermanent"].ToString();
                        txt_ColonyPermanent.Text = ds.Tables[0].Rows[0]["ColonyPermanent"].ToString();
                        txt_CityPermanent.Text = ds.Tables[0].Rows[0]["CityPermanent"].ToString();
                        txt_pincode.Text = ds.Tables[0].Rows[0]["PinCodePermanent"].ToString();
                        txt_FatherName.Text = ds.Tables[0].Rows[0]["FatherName"].ToString();
                        txt_CorrectTheFullAddress.Text = ds.Tables[0].Rows[0]["OldPermanentAddress"].ToString();

                        txt_account_no.Text = ds.Tables[0].Rows[0]["ExistingAccountNumber"].ToString();
                        txt_account_holder.Text = ds.Tables[0].Rows[0]["TenantName"].ToString();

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
                    ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select id,ApplicationNumber from applicationform  with (nolock) where ApplicationNumber ='" + txt_application_no.Text.Trim().Replace("'", "''") + "'");
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        string OldPermanentAddress = txt_CorrectTheFullAddress.Text.Trim().Replace("'", "''");
                        if (chk_same_abow.Checked)
                        {
                            OldPermanentAddress = txt_HousePermanent.Text + " " + txt_StreetNamePermanent.Text + " " + txt_ColonyPermanent.Text + " " + txt_CityPermanent.Text + " " + txt_pincode.Text;
                        }
                        string sss = ds.Tables[0].Rows[0]["id"].ToString();
                        SqlHelper.ExecuteNonQuery(con, CommandType.Text, "update applicationform set PhoneNumberPermanent='" + txt_PhoneNumberPermanent.Text.Trim().Replace("'", "''") + "',HousePermanent='" + txt_HousePermanent.Text.Trim().Replace("'", "''") + "',StreetNamePermanent='" + txt_StreetNamePermanent.Text.Trim().Replace("'", "''") + "',ColonyPermanent='" + txt_ColonyPermanent.Text.Trim().Replace("'", "''") + "',CityPermanent='" + txt_CityPermanent.Text.Trim().Replace("'", "''") + "',PinCodePermanent='" + txt_pincode.Text.Trim().Replace("'", "''") + "',FatherName='" + txt_FatherName.Text.Trim().Replace("'", "''") + "',OldPermanentAddress='" + OldPermanentAddress + "',TenantName='" + txt_account_holder.Text.Trim().Replace("'", "''") + "',ExistingAccountNumber='" + txt_account_no.Text.Trim().Replace("'", "''") + "' where id=" + ds.Tables[0].Rows[0]["id"].ToString() + "");
                        lbl_message.Text = "Update Sucessfully";
                        txt_application_no.Text = txt_CityPermanent.Text = txt_ColonyPermanent.Text = txt_CorrectTheFullAddress.Text = txt_FatherName.Text = txt_HousePermanent.Text = txt_PhoneNumberPermanent.Text = txt_pincode.Text = txt_StreetNamePermanent.Text = txt_account_holder.Text = txt_account_no.Text = "";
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

   
}