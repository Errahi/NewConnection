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


public partial class MDDashBoard : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {


        Response.Redirect("ConnectionDashboard.aspx");
    }
            
    


}