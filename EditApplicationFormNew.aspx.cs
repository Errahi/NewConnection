using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class EditApplicationFormNew : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["ConnectionString"] != null)
        {
            con.ConnectionString = Session["ConnectionString"].ToString();
            if (Page.IsPostBack == false)
            {
               
            }
        }
        else
        {
            Response.Redirect("Login.aspx");
        }

      
         




    }
   
    
}