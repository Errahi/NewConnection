using System;
using System.Collections.Generic;
using System.Web;
using System.Web.Services;
using System.Web.Script.Services;
using System.Web.Script.Serialization;
using System.Data;
using System.Text;
using System.IO;
using System.EnterpriseServices;
using System.Configuration;
using System.Net;
using System.Security.Principal;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;

public partial class HEPCConnectionDashBoardDetail : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    public String UserName = String.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;

    protected void Page_Load(object sender, EventArgs e)
    {
        SetTooltip();
        
        if (Session["UserName"] != null && Session["SessionCode"] != null && HttpContext.Current.Session["ConnectionString"] != null)
        {
            UserName = Session["UserName"].ToString().ToUpper();
            hdnType.Value = Session["OfficeType"].ToString();
            ApplicationName = Session["Name"].ToString();
            hdnOfficeName.Value = Session["Name"].ToString();
            if (ApplicationName == "DAKSHIN" || ApplicationName == "Dakshin")
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
            }
            else
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            }
            string ApplicationNumber = Request.QueryString["ApplicationNo"];
            hdnApplicationNumber.Value = ApplicationNumber;
            GetLastLogin();
        }
        else
        {
            Response.Redirect("Login.aspx", false);
        }

    }

    protected void SetTooltip()
    {
        //ankds.Attributes["Data-content"] = "Feb-March";
        //a2.Attributes["Data-content"] = "Feb-March";
        //a3.Attributes["Data-content"] = "Feb";
        //a4.Attributes["Data-content"] = "Feb";
        //a5.Attributes["Data-content"] = "Feb";

    }

    public void GetLastLogin()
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

        //con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ToString());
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
            throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
    }
}