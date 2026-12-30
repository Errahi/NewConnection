using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class RankingDetail : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            //hdnType.Value = Session["OfficeType"].ToString();
        }
        else
        {
            Response.Redirect("~/Login.aspx", true);
        }
    }
}