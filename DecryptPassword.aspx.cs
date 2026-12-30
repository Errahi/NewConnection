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

public partial class DecryptPassword : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    //public string Type = "dh";
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    [WebMethod]
    public static String DecryptHashPassword(string Password)
    {
        System.Text.StringBuilder strCities = new System.Text.StringBuilder();
        string epassword = string.Empty;
        Base obj = new Base();
        epassword = obj.Decrypt(Password);
        strCities.Append("{Decrypt:[");
        strCities.Append("{");
        strCities.Append("\"Password\":\"" + epassword + "\"");
        strCities.Append("}");
        strCities.Append("]}");
        return strCities.ToString();
    }


}