using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ConnectionMaster : System.Web.UI.MasterPage
{
    public string UserName = string.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserName"] != null && Session["SessionCode"] != null && HttpContext.Current.Session["ConnectionString"] != null)
        {
            UserName = Session["UserName"].ToString().ToUpper();
            hdnType.Value = Session["OfficeType"].ToString();

        }
        else
        {
            Response.Redirect("Login.aspx", false);
        }

    }

}
