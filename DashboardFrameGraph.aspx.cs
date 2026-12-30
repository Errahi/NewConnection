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

public partial class DashboardFrameGraph : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    protected void Page_Load(object sender, EventArgs e)
    {
        con.ConnectionString = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;
        GetData();
        string script;
        script = @"<SCRIPT language='javascript'>chartbind();</SCRIPT>";
        this.RegisterStartupScript("chartbind()", script);
    }
    private void GetData()
    {
        Int32 DCode = 0, ComCode = 0, SessionCode = 0;
        SessionCode = Convert.ToInt32(Session["SessionCode"]);
        ComCode = Convert.ToInt32(Session["ComCode"]);
        DCode = Convert.ToInt32(Session["CmpCode"]) == 1 ? 0 : Convert.ToInt32(Session["CmpCode"]) + 100;
        if (Request.QueryString["pid"] == null)
            return;
        if (Request.QueryString["pid"].ToString() == "1")
        {
            if (Request.QueryString["dtype"].ToString() == "proccomparison")
            {
                SqlParameter[] p ={ 
                                new SqlParameter("DistCode",DCode),
                                new SqlParameter("MandiCode","0"),                                
                                new SqlParameter("ComCode",ComCode),
                                new SqlParameter("StartDate","01/10/2011"),
                                new SqlParameter("EndDate",DateTime.Now.ToString("dd/MM/yyyy")),
                                new SqlParameter("SessionCode",SessionCode)
            };
                DataSet ds = connectionMethod.SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "rptComaprisionReportDB", p);
                DataTable tblData = ds.Tables[0];
                for (int i = 0; i < tblData.Rows.Count; i++)
                {
                    ClientScript.RegisterArrayDeclaration("district", "'" + tblData.Rows[i]["District"].ToString() + "'");
                    ClientScript.RegisterArrayDeclaration("year1", tblData.Rows[i]["Progressive"].ToString());
                    ClientScript.RegisterArrayDeclaration("year2", tblData.Rows[i]["Last year prog"].ToString());
                }
                if (tblData.Rows.Count != 0)
                {
                    Int32 cr1 = Convert.ToInt32(tblData.Rows[0]["Session"]);
                    ClientScript.RegisterArrayDeclaration("cr1", "'" + cr1.ToString() + "'");
                    ClientScript.RegisterArrayDeclaration("cr2", "'" + Convert.ToString(cr1 - 1) + "'");
                    if (Convert.ToInt32(Session["DistOffice"]) == 1)
                    {
                        ClientScript.RegisterArrayDeclaration("title", "'" + "Mandi wise procurement comparison" + "'");
                    }
                    else
                    {
                        ClientScript.RegisterArrayDeclaration("title", "'" + "District wise procurement comparison" + "'");
                    }
                    ClientScript.RegisterArrayDeclaration("yaxis", "'" + "Purchase (MT)" + "'");
                    ClientScript.RegisterArrayDeclaration("unit", "'" + " MT" + "'");
                }
            }
        }
        else if (Request.QueryString["pid"].ToString() == "2")
        {
            if (Request.QueryString["dtype"].ToString() == "proccomparison")
            {
                SqlParameter[] p ={ 
                                new SqlParameter("DistCode",DCode)
            };
                DataSet ds = connectionMethod.SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "rptCount_hafedDdb", p);
                DataTable tblData = ds.Tables[0];
                for (int i = 0; i < tblData.Rows.Count; i++)
                {
                    ClientScript.RegisterArrayDeclaration("district", "'" + tblData.Rows[i]["fsdistrictname"].ToString() + "'");
                    ClientScript.RegisterArrayDeclaration("year1", tblData.Rows[i]["NoOfWarehouse"].ToString());
                    ClientScript.RegisterArrayDeclaration("year2", tblData.Rows[i]["NoOfWarehouseH"].ToString());
                }
                if (tblData.Rows.Count != 0)
                {
                    ClientScript.RegisterArrayDeclaration("cr1", "'" + "Own" + "'");
                    ClientScript.RegisterArrayDeclaration("cr2", "'" + "Hired" + "'");
                    ClientScript.RegisterArrayDeclaration("title", "'" + "District wise no. of locations" + "'");
                    ClientScript.RegisterArrayDeclaration("yaxis", "'" + "No. of locations" + "'");
                    ClientScript.RegisterArrayDeclaration("unit", "'" + "" + "'");
                }
            }
        }
    }
}
