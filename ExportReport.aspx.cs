using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using DatabaseLayer.Conn;

public partial class ExportReport : System.Web.UI.Page
{
    public String strData = "";
    SqlConnection con = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            con = dbConnection.GetConnection();
            hdnType.Value = Session["OfficeType"].ToString();
            hdnUserCode.Value = Session["SerialCode"].ToString();
            if (Session["OfficeType"].ToString() != "3")
            {
                GetExportReport();
            }
        }
        else
        {
            Response.Redirect("~/Login.aspx", true);
        }
    }

    private string GetExportReport()
    {
        try
        {
            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetExportReport");
            int j = 1;
            if (ds.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    strData += "<tr><td>" + j + "</td><td><span>" + ds.Tables[0].Rows[i]["AgencyName"].ToString().ToUpper() + "</span></td><td><span>" + ds.Tables[0].Rows[i]["Date"] + "</span></td><td><span>" + ds.Tables[0].Rows[i]["Group"].ToString().ToUpper() + "</span></td><td><span>" + ds.Tables[0].Rows[i]["Cycle"].ToString().ToUpper() + "</span></td><td><span>" + ds.Tables[0].Rows[i]["Category"].ToString().ToUpper() + "</span></td><td><span>" + ds.Tables[0].Rows[i]["Division"].ToString().ToUpper() + "</span></td><td><span>" + ds.Tables[0].Rows[i]["SubDivision"].ToString().ToUpper() + "</span></td></tr>";
                    j++;
                }
            }
            else
            {
                strData += "<span> No Record Found.</span>";
            }

            return strData;
        }
        catch (Exception ex)
        {
            throw ex;
        }
        finally
        {
            con.Close();
        }
    }
}