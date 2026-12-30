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

public partial class Transfer_Subdivision : System.Web.UI.Page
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
            if (!string.IsNullOrEmpty(txtApplicationNo.Text))
            {
                CommonService op = new CommonService();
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
                    }                }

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

            if (string.IsNullOrEmpty(txtApplicationNo.Text))
            {
                lbl_message.Text = "Enter the ApplicationNo";
                txtApplicationNo.Focus();
                return;
            }
            if (string.IsNullOrEmpty(txtSubDivison.Text))
            {
                lbl_message.Text = "Enter the Sub Divison Code";
                txtSubDivison.Focus();
                return;
            }
            //if (!string.IsNullOrEmpty(txtApplicationNo.Text))
            //{
            //    CommonService op = new CommonService();
            //    DataSet ds = new DataSet();
            //    using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
            //    {
            //        if (con.State == ConnectionState.Closed)
            //            con.Open();
            //        ds = SqlHelper.ExecuteDataset(con, CommandType.Text, "select Count(*) from applicationform where ApplicationNumber ='" + txtApplicationNo.Text.Trim().Replace("'", "''") + "'");
            //        if (ds.Tables[0].Rows.Count > 0)
            //        {

            //        }
            //        else
            //        {
            //            lbl_message.Text = "Application No Not Found";
            //            txtApplicationNo.Focus();
            //            return;
            //        }
            //    }
            CommonService op = new CommonService();
            if (!string.IsNullOrEmpty(txtSubDivison.Text))
            {

                DataSet dsSubDivision = new DataSet();
                using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
                {
                    if (con.State == ConnectionState.Closed)
                        con.Open();
                    dsSubDivision = SqlHelper.ExecuteDataset(con, CommandType.Text, "select Count(*) from tblSubDivision where fsSubDivName ='" + txtSubDivison.Text.Trim().Replace("'", "''") + "'");
                    if (dsSubDivision.Tables[0].Rows.Count > 0)
                    {

                    }
                    else
                    {
                        lbl_message.Text = "Sub Division No Not Found";
                        txtSubDivison.Focus();
                        return;
                    }
                }
            }







                    if (!string.IsNullOrEmpty(txtApplicationNo.Text))
            {
                
                DataSet dsupdate = new DataSet();
                using (SqlConnection con = new SqlConnection(dbConnection.ConString()))
                {
                    if (con.State == ConnectionState.Closed)
                        con.Open();
                    /*  dsupdate = SqlHelper.ExecuteDataset(con, CommandType.Text, "select id,ApplicationNumber from applicationform  with (nolock) where ApplicationNumber ='" + txtApplicationNo.Text.Trim().Replace("'", "''") + "'");*/
                    string msg = op.ApplicationTransferToSubDivision(txtApplicationNo.Text.Replace("'", ""), txtSubDivison.Text);

                    lbl_message.Text = msg.ToString();

                //    if (dsupdate.Tables[0].Rows.Count > 0)
                //    {
                //           }
                //    else
                //    {
                //        lbl_message.Text = "Application No Not Found";
                //        txtApplicationNo.Focus();
                //    }
               }
                
            }
        }
        catch (Exception c)
        {
            lbl_message.Text = c.Message;
        }
    }

   
}