using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using Microsoft.ApplicationBlocks.Data;

public partial class AdvanceSearch : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {



        if (con == null)
        {
            HttpContext.Current.Response.Redirect("Login.aspx", false);
        }
        else if (Session["OfficeTypeCode"] != null)
        {
            if (Session["AreaType"].ToString() == "1")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
            }
            else if (Session["AreaType"].ToString() == "2")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
            }
        }


        if (Session["UserName"] != null)
        {
            UserName = Session["UserName"].ToString();
            ApplicationName = Session["Name"].ToString();
            if (ApplicationName == "DAKSHIN")
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
            }
            else
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            }

            hdnType.Value = Session["OfficeType"].ToString();
            hdnUserCode.Value = Session["SerialCode"].ToString();
            hdnSubDivision.Value = Session["SubDivisionOffice"].ToString();
            hdnCompCode.Value = Session["CmpCode"].ToString();
            GetLastLogin();
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }

    public void GetLastLogin()
    {
       // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ToString());
        try
        {
            if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
                con.Open();

            DataSet dsData = new DataSet();
            dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetLastLogin", new SqlParameter("@SerialCode", Session["SerialCode"]));
            if (dsData.Tables[0].Rows.Count > 0)
            {

                spnLastLogin.InnerText = dsData.Tables[0].Rows[0]["LastLoginDate"].ToString();
            }
            else
            {
                spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
            }
        }
        catch (Exception ex)
        {
            con.Close();
            throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
    }
}