using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;
using System.Configuration;

public partial class BillDetail : System.Web.UI.Page
{
    public string strData = string.Empty;
    

    protected void Page_Load(object sender, EventArgs e)
    {
        BindData();
        
    }

    public void BindData()
    {
        if (Request.QueryString["CurBillUnit"] != null || Request.QueryString["PrevBillUnit"] != null || Request.QueryString["LastPrevBillUnit"] != null)
        {
            strData += "['Current Cycle'," + Convert.ToDecimal(Request.QueryString["CurBillUnit"]) + " ], ['Last Cycle'," + Convert.ToDecimal(Request.QueryString["PrevBillUnit"]) + "], ['Last Previous Cycle'," + Convert.ToDecimal(Request.QueryString["LastPrevBillUnit"]) + "]";
        }

    }

  
}