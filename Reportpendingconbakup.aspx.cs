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
        



    }

    protected void lnkLogin_Click(object sender, EventArgs e)
    {
        if (txtCaptcha.Text == "wwruuir434")
        {
            Response.Redirect("Reportpendingbackup.aspx");
        }
    }

  

   

}