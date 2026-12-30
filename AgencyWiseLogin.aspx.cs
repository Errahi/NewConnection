using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.Xml;
using System.Security.Cryptography;
using System.Security;
using System.Text;
using NSNA.Utility;
using Microsoft.ApplicationBlocks.Data;
using System.Web.Services;



public partial class Login : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            lblaccess.Text = "";
        }
        con.ConnectionString = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;
        if (Page.IsPostBack == true)
        {
            Session["ConnectionString"] = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;
        }

    }

    protected void lnkLogin_Click(object sender, EventArgs e)
    {
        lblError.Text = "";
        DataSet ds = new DataSet();
        try
        {
            SqlParameter[] Params = { new SqlParameter("@UserName", txtUser.Value),
                                  new SqlParameter("@Password", txtPassword.Value)
                                  };
            if (pnlCaptcha.Visible == true)
            {
                string captchavalue = txtCaptcha.Text.Trim();
                Captcha1.ValidateCaptcha(captchavalue);
                if (Captcha1.UserValidated)
                {

                    ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "Isvaliduser", Params);
                    GetValues(ds);
                }
                else
                {
                    lblError.Text = "Re-enter captcha.";                    
                    txtCaptcha.Text = "";
                    return;
                }
            }
            else
            {
                this.Page.Cache["UserKey_" + this.txtUser.Value] = 0;
                ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "Isvaliduser", Params);
                GetValues(ds);
            }
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
    }

    protected void GetValues(DataSet ds)
    {
        if (ds != null && ds.Tables[0].Rows.Count > 0)
        {
            if (ds.Tables[0].Rows[0][0] != "")
            {
                this.Page.Cache["UserKey_" + this.txtUser.Value] = 0;
                Session["CmpCode"] = ds.Tables[0].Rows[0]["fanCmpCode"].ToString();
                Session["DataBase"] = ds.Tables[0].Rows[0]["DataBaseName"];
                Session["Name"] = ds.Tables[0].Rows[0]["Name"];
                Session["OfficeType"] = ds.Tables[0].Rows[0]["UserType"];
                Session["OfficeTypeCode"] = ds.Tables[0].Rows[0]["UserType"];
                Session["DataBaseID"] = ds.Tables[0].Rows[0]["DataBaseID"];
                Session["CircleOffice"] = ds.Tables[0].Rows[0]["CircleOffice"];
                Session["DivisonOffice"] = ds.Tables[0].Rows[0]["DivisonOffice"];
                Session["SubDivisionOffice"] = ds.Tables[0].Rows[0]["SubDivisionOffice"];
                Session["SerialCode"] = ds.Tables[0].Rows[0]["fanSerialCode"];
                Session["ConnectionString"] = ds.Tables[0].Rows[0]["ConectionString"];
                Session["UserName"] = txtUser.Value;
                Session["Server"] = ds.Tables[0].Rows[0]["ServerName"];               
                Session["DateFormat"] = System.Globalization.CultureInfo.CurrentCulture.DateTimeFormat.ShortDatePattern.ToString();
                Session["SessionCode"] = ds.Tables[1].Rows[0]["fanSerialCode"];
                Session["SStartDate"] = ds.Tables[1].Rows[0]["fdStartDate"].ToString().Substring(0, 10);
                Session["SEndDate"] = ds.Tables[1].Rows[0]["fdEndDate"].ToString().Substring(0, 10);

                if (Convert.ToInt16(Session["OfficeType"]) == 8)
                {
                    Response.Redirect("ExportDataUHVNL.aspx", false);
                }                
            }
            else
            {
                if (((int)this.Page.Cache["UserKey_" + this.txtUser.Value]) < 2)
                {
                    lblMessage.Text = "Invalid username/password.";
                    System.Web.UI.ScriptManager.RegisterStartupScript(Page, typeof(Page), "Script", "show();", true);
                    pnlCaptcha.Visible = true;
                }
                txtPassword.Focus();
                checkuserLimit();
                txtCaptcha.Text = "";
            }
        }
        else
        {
            if (((int)this.Page.Cache["UserKey_" + this.txtUser.Value]) < 2)
            {
                lblMessage.Text = "Invalid username/password.";
                System.Web.UI.ScriptManager.RegisterStartupScript(Page, typeof(Page), "Script", "show();", true);
                pnlCaptcha.Visible = true;
            }
            txtPassword.Focus();
            checkuserLimit();
            txtCaptcha.Text = "";

        }
    }

    public void checkuserLimit()
    {
        object FailedLoginCounter = this.Page.Cache["UserKey_" + this.txtUser.Value];
        if (FailedLoginCounter == null)
        {
            FailedLoginCounter = 0;
        }
        this.Page.Cache["UserKey_" + this.txtUser.Value] = (int)FailedLoginCounter + 1;

        if (((int)this.Page.Cache["UserKey_" + this.txtUser.Value]) == 3)
        {
            try
            {
                SqlCommand mycomm1 = new SqlCommand("IsBlockedUser", con);
                mycomm1.CommandType = CommandType.StoredProcedure;
                con.Open();
                mycomm1.Parameters.Add("@UserName", SqlDbType.VarChar).Value = txtUser.Value;
                mycomm1.Parameters.Add("@IsBlocked", SqlDbType.Int).Value = 1;
                mycomm1.ExecuteNonQuery();
                lnkLogin.Enabled = false;
                pnlCaptcha.Visible = false;
                lblaccess.Text = "Now you have not login.";         
                lblMessage.Text = "You exceeded the maximum login attempts of 3,you are blocked for now....<br/>please contact your admin for reuse of your account.";
                System.Web.UI.ScriptManager.RegisterStartupScript(Page, typeof(Page), "Script", "show();", true);

                lblFinalError.Text = "Now you should contact administrater.";
                lblaccess.Visible = false;

            }
            catch (Exception ex)
            {
                throw new Exception(ex.ToString());
            }
            finally
            {
                con.Close();
            }
        }
        lblaccess.Text = "Now you can access only:" + (3 - Convert.ToInt32(this.Page.Cache["UserKey_" + this.txtUser.Value])).ToString() + " times.";
    }



}