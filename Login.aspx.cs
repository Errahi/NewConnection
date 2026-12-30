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
using DatabaseLayer.Conn;

public partial class Login : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    //public string Type = "dh";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            //Response.Cache.SetExpires(DateTime.UtcNow.AddDays(-1));
            //Response.Cache.SetValidUntilExpires(false);
            //Response.Cache.SetRevalidation(HttpCacheRevalidation.AllCaches);
            //Response.Cache.SetCacheability(HttpCacheability.NoCache);
            //Response.Cache.SetNoStore();
            //Response.Cache.AppendCacheExtension("no-cache");
            //Response.Expires = 0;
            //Response.Cache.SetExpires(DateTime.Now.AddSeconds(-1));
            //FormsAuthentication.SignOut();
            //Session.Abandon();
            //if (Request.Cookies["ASP.NET_SessionId"] != null)
            //{
            //    Response.Cookies["ASP.NET_SessionId"].Value = string.Empty;
            //    Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddMonths(-20);
            //}
            //if (Request.Cookies["__AntiXsrfToken"] != null)
            //{
            //    Response.Cookies["__AntiXsrfToken"].Value = string.Empty;
            //    Response.Cookies["__AntiXsrfToken"].Expires = DateTime.Now.AddMonths(-20);
            //}



            lblaccess.Text = "";
            if (Request.QueryString["Logo"] == "0")
            {
                Session.Abandon();
            }
        }


        
    }

    protected void lnkLogin_Click(object sender, EventArgs e)
    {
        con.ConnectionString = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
        //lblError.Text = "";
        DataSet ds = new DataSet();
        try
        {
            //if (txtPassword.Value == "md@123#")
            //{
            //    lblMessage.Text = "This User already Login in another location.";
            //    System.Web.UI.ScriptManager.RegisterStartupScript(Page, typeof(Page), "Script", "show();", true);
            //}
            //else
            //{
                SqlParameter[] Params = { 
                                            new SqlParameter("@UserName", txtUser.Value),
                                            new SqlParameter("@Password", txtPassword.Value),
                                            new SqlParameter("@IPAddress", GetIPAddress()),
                                  };

                if (pnlCaptcha.Visible == true)
                {
                    string captchavalue = txtCaptcha.Text.Trim();
                    Captcha1.ValidateCaptcha(captchavalue);
                    if (Captcha1.UserValidated)
                    {

                        ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "Isvaliduser2021", Params);
                        dbConnection.Dispose(con);
                        GetValues(ds);
                    }
                    else
                    {
                        ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Please enter correct image text.');</script>");
                        //lblError.Text = "Re-enter captcha.";
                        //txtCaptcha.Text = "";
                        txtCaptcha.Focus();
                        return;
                    }
                }               
           // }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        

    }

    // Get IP Address
    public string GetIPAddress()
    {
        string _IP = Request.ServerVariables["REMOTE_ADDR"].ToString();
        return _IP;
    }

    protected void GetValues(DataSet ds)
    {
        //if (ds.Tables[0].Rows.Count > 0)
        //{
        if (ds.Tables[0].Rows[0][0].ToString() != "")
        {
            Session["AreaType"] = ds.Tables[0].Rows[0]["AreaType"];
            //if (Session["AreaType"].ToString() == "1")
            //{
            //    Databasename1 = "UhDemoTestApplicationForm";
            //    Session["ConnectionString"] = ds.Tables[0].Rows[0]["ConectionString"];
            //    Session["Server"] = ds.Tables[0].Rows[0]["ServerName"];
            //}
            //else if (Session["AreaType"].ToString() == "2")
            //{
            //Session["ConnectionString"] = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            //Session["Server"] = "192.168.51.84";
            //}
            // Session["DataBase"] = ds.Tables[0].Rows[0]["DataBaseName"];


            Session["ConnectionString"] = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            Session["Server"] = "192.168.51.84";
            Session["DataBase"] = "dhDemoTestApplicationForm";

            Session["DB"] = "dhDemoTestApplicationForm";
            Session["Databasename"] = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();

            Int32 office_type = Convert.ToInt32(ds.Tables[0].Rows[0]["UserType"]);

            this.Page.Cache["UserKey_" + this.txtUser.Value] = 0;

            Session["CmpCode"] = ds.Tables[0].Rows[0]["fanCmpCode"].ToString();
            Session["Name"] = ds.Tables[0].Rows[0]["Name"].ToString().ToUpper();
            Session["OfficeType"] = office_type;
            Session["OfficeTypeCode"] = office_type;
            Session["DataBaseID"] = ds.Tables[0].Rows[0]["DataBaseID"];

            Session["ZoneOffice"] = ds.Tables[0].Rows[0]["ZoneOffice"];
            Session["CircleOffice"] = ds.Tables[0].Rows[0]["CircleOffice"];

            Session["DivisonOffice"] = ds.Tables[0].Rows[0]["DivisonOffice"];
            Session["SubDivisionOffice"] = ds.Tables[0].Rows[0]["SubDivisionOffice"];
            Session["SerialCode"] = ds.Tables[0].Rows[0]["fanSerialCode"];
            Session["DBConID"] = ds.Tables[0].Rows[0]["DBConID"];
            //  Session["ConnectionString"] = ds.Tables[0].Rows[0]["ConectionString"];
            Session["UserName"] = txtUser.Value;
            // Session["Server"] = ds.Tables[0].Rows[0]["ServerName"];
            Session["AreaType"] = ds.Tables[0].Rows[0]["AreaType"];
            // Code dd/MM/yyyy will be sent  or dd/MM/yyyy will be sent 
            Session["DateFormat"] = System.Globalization.CultureInfo.CurrentCulture.DateTimeFormat.ShortDatePattern.ToString();
            Session["SessionCode"] = ds.Tables[1].Rows[0]["fanSerialCode"];
            Session["SStartDate"] = ds.Tables[1].Rows[0]["fdStartDate"].ToString().Substring(0, 10);
            Session["SEndDate"] = ds.Tables[1].Rows[0]["fdEndDate"].ToString().Substring(0, 10);
            if (office_type == 3 || office_type == 2 || office_type == 0 || office_type == 15)
                Response.Redirect("ConnectionDashBoard.aspx?t=" + hdType.Value, false);
            else if (office_type == 7)
                Response.Redirect("TrackingDashBoard.aspx?t=" + hdType.Value, false);

            //int Dbid = Convert.ToInt32(ds.Tables[0].Rows[0]["DataBaseID"]);
            //if (Dbid == 1)
            //{
            //   Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            //   Session["DB"] = "UhDemoTestApplicationForm";
            //}
            //else if (Dbid == 2)
            //{
            //}
            //else if (Dbid > 110)
            //{
            //    Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            //    Session["DB"] = "dhDemoTestApplicationForm";
            //}
            //else
            //{
            //    Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            //    Session["DB"] = "UhDemoTestApplicationForm";
            //}
            //if (Session["SerialCode"].ToString() == "151598" && Convert.ToInt16(Session["OfficeType"]) == 2)
            //{
            //    Response.Redirect("EnergyAuditConnectionDashBoard.aspx?t=" + hdType.Value, false);
            //}
            //else 
            //else if (office_type == 6)
            //{
            //    Response.Redirect("SubdivisionReceiveUnit.aspx?t=" + hdType.Value, false);
            //}
            //else if (office_type == 8 && (Session["CircleOffice"].ToString().Equals("112") || Session["CircleOffice"].ToString().Equals("111") || Session["CircleOffice"].ToString().Equals("115") || Session["CircleOffice"].ToString().Equals("116")))
            //{
            //    Response.Redirect("DHBNLconnectionfile.aspx?t=" + hdType.Value, false);
            //}
            //else if (office_type == 8)
            //{
            //    Response.Redirect("ExportDataUHVNL.aspx?t=" + hdType.Value, false);
            //    //Response.Redirect("DHBNLconnectionfile.aspx", false);
            //}
            else if (office_type == 9 || office_type == 10)
                Response.Redirect("~/Consumer/MPDashBoard.aspx?t=" + hdType.Value, false);
            else if (office_type == 11)
                Response.Redirect("~/Consumer/CEIDashBoard.aspx?t=" + hdType.Value, false);
            else if (office_type == 12)
                Response.Redirect("AreaWiseDashBoard.aspx?t=" + hdType.Value, false);
            //else if (office_type == 4 && Session["CmpCode"].ToString() == "102")  // New Logins Vigilance (CircleCode=118 and OfficeType=2)
            //{
            //    Response.Redirect("VigilanceDashBoard.aspx?t=" + hdType.Value, false);
            //}
            else if (office_type == 16)
                Response.Redirect("PerformanceReportNewConnection.aspx?t=" + hdType.Value, false);
            else if (office_type == 20)
                Response.Redirect("HEPCConnectionDashBoard.aspx?t=" + hdType.Value, false);
            else if (office_type == 21)
                Response.Redirect("DSSConnectionDashBoard.aspx?t=" + hdType.Value, false);
            else if (office_type == 22)
                Response.Redirect("SearchApplication.aspx", false);
            else if (office_type == 25)
                Response.Redirect("ConnectionDashBoardDH.aspx", false);
            else if (office_type == 26)
                Response.Redirect("ConnectionDashBoardDHBVN.aspx", false);
            else if (office_type == 27)
                Response.Redirect("working/public_health.aspx", false);
            else
            {
                // Remove if else statement later [DHSirsa] under recovery
                //if (Session["DataBase"].ToString() == "DHSirsa")
                //{
                //    ClientScript.RegisterClientScriptBlock(typeof(Page), "Script", "alert('under maintenance.')", true);
                //}
                //else
                //{
                //Response.Redirect("SCDashBoard.aspx", false);
                Response.Redirect("ConnectionDashBoard.aspx", false);
                //}
                //Response.Redirect("SCDashBoardDate.aspx", false);
            }
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Invalid username/password');</script>");
            txtPassword.Value = "";
            txtPassword.Focus();
            //if (((int)this.Page.Cache["UserKey_" + this.txtUser.Value]) < 2)
            //{

            //    lblMessage.Text = "Invalid username/password.";
            //    System.Web.UI.ScriptManager.RegisterStartupScript(Page, typeof(Page), "Script", "show();", true);
            //    pnlCaptcha.Visible = true;
            //}
            //txtPassword.Focus();
            //checkuserLimit();
            //txtCaptcha.Text = "";
        }
        //}
        //else
        //{
        //    ClientScript.RegisterStartupScript(Page.GetType(), "validation", "<script language='javascript'>alert('Invalid username/password');</script>");
        //    txtPassword.Value = "";
        //    txtPassword.Focus();

        //    //if (((int)this.Page.Cache["UserKey_" + this.txtUser.Value]) < 2)
        //    //{
        //    //    lblMessage.Text = "Invalid username/password.";
        //    //    System.Web.UI.ScriptManager.RegisterStartupScript(Page, typeof(Page), "Script", "show();", true);
        //    //    pnlCaptcha.Visible = true;
        //    //}
        //    //txtPassword.Focus();
        //    //checkuserLimit();
        //    //txtCaptcha.Text = "";

        //}
    }

    //public void checkuserLimit()
    //{
    //    object FailedLoginCounter = this.Page.Cache["UserKey_" + this.txtUser.Value];
    //    if (FailedLoginCounter == null)
    //    {
    //        FailedLoginCounter = 0;
    //    }
    //    this.Page.Cache["UserKey_" + this.txtUser.Value] = (int)FailedLoginCounter + 1;

    //    if (((int)this.Page.Cache["UserKey_" + this.txtUser.Value]) == 3)
    //    {
    //        try
    //        {
    //            SqlCommand mycomm1 = new SqlCommand("IsBlockedUser", con);
    //            mycomm1.CommandType = CommandType.StoredProcedure;
    //            con.Open();
    //            mycomm1.Parameters.Add("@UserName", SqlDbType.VarChar).Value = txtUser.Value;
    //            mycomm1.Parameters.Add("@IsBlocked", SqlDbType.Int).Value = 1;
    //            mycomm1.ExecuteNonQuery();
    //            dbConnection.Dispose(con);
    //            lnkLogin.Enabled = false;
    //            pnlCaptcha.Visible = false;
    //            lblaccess.Text = "Now you have not login.";
    //            //String st = "<script language='javascript' type=text/javascript>alert('You Exceeded The Maximum Login Attempts of 3,You are Blocked for now....Please Contact your Admin for Reuse Of Your Account')</script>";
    //            //ClientScript.RegisterStartupScript(GetType(), "popup", "" + st + "");

    //            lblMessage.Text = "You exceeded the maximum login attempts of 3,you are blocked for now....<br/>please contact your admin for reuse of your account.";
    //            System.Web.UI.ScriptManager.RegisterStartupScript(Page, typeof(Page), "Script", "show();", true);

    //            //lblFinalError.Text = "Now you should contact administrater.";
    //            lblaccess.Visible = false;

    //        }
    //        catch (Exception ex)
    //        {
    //            dbConnection.Dispose(con);
    //        }
            
    //    }
    //    lblaccess.Text = "Now you can access only:" + (3 - Convert.ToInt32(this.Page.Cache["UserKey_" + this.txtUser.Value])).ToString() + " times.";
    //}



    [WebMethod]
    public static string DecryptHashPassword(string Password)
    {
        Base obj = new Base();
        string epassword = string.Empty;
        epassword = obj.Encrypt(Password);
        return epassword;
    }

}