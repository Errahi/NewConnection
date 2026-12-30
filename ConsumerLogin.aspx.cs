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

public partial class ConsumerLogin : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    protected void Page_Load(object sender, EventArgs e)
    {
        con.ConnectionString = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;
        Response.Redirect("Login.aspx", false);
    }
    protected void lnkLogin_Click(object sender, EventArgs e)
    {
        DataSet ds = new DataSet();
        try
        {
            SqlParameter[] Params = {   new SqlParameter("@UserName", txtUser.Value),
                                        new SqlParameter("@Password", txtPassword.Value)
                                  };
            ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "sp_UHBVN_HTValidUser", Params);
            if (ds != null && ds.Tables[0].Rows.Count>0)
            {
                if (ds.Tables[0].Rows[0]["UserName"].ToString() != "0")
                {
                    Session["UserName"] = ds.Tables[0].Rows[0]["UserName"];
                    Session["UserID"] = ds.Tables[0].Rows[0]["UserID"];
                    Session["ApplicationID"] = ds.Tables[0].Rows[0]["AppID"];
                    Session["RegNum"] = ds.Tables[0].Rows[0]["RegistrationNumber"];
                    Response.Redirect("~/Consumer/UserDashBoard.aspx", false);
                }
                else
                {
                    String st = "<script language='javascript' type=text/javascript>alert('Invalid UserName/Password')</script>";
                    ClientScript.RegisterStartupScript(GetType(), "popup", "" + st + "");
                    txtPassword.Focus();
                }
            }
            else
            {
                String st = "<script language='javascript' type=text/javascript>alert('Invalid UserName/Password')</script>";
                ClientScript.RegisterStartupScript(GetType(), "popup", "" + st + "");
                txtUser.Value = string.Empty;
                txtPassword.Value = string.Empty;
                txtUser.Focus();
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
}