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

public partial class Tracking : System.Web.UI.MasterPage
{
    SqlConnection con = new SqlConnection();
    public String UserName = "";
    public String ApplicationName = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserName"] != null && Session["OfficeType"] != null)
        {
            ApplicationName = Session["Name"].ToString();
            UserName = Session["UserName"].ToString().ToUpper();
            if (Session["OfficeType"].ToString() == "7")
            {
                lnkhome.HRef = "TrackingDashBoard.aspx";
                lnkReports.HRef = "Tracking.aspx";
            }
            else
            {
                lnkhome.HRef = "AreaWiseDashBoard.aspx";
                lnkReports.HRef = "Tracking.aspx";
            }
            GetLastLogin();
        }
        else
        {
            Response.Redirect("Login.aspx");
        }
    }

    public void GetLastLogin()
    {
       // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ToString());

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
