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

public partial class ConnectionConsumerDashBoard : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection();
        string ApplicationNumber = Request.QueryString["ApplicationNo"];
        string dbTyp1e = Request.QueryString["t"];
        hdnApplicationNumber.Value = ApplicationNumber;
        if (!Page.IsPostBack)
        {
            int circleid = checkConnection(ApplicationNumber, Convert.ToString(dbTyp1e));
            hdnCircle.Value = Convert.ToString(circleid);

            if (circleid > 110)
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
                Session["Databasename"] = Databasename;
                Session["DB"] = "dhDemoTestApplicationForm";

            }
            else
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
                Session["Databasename"] = Databasename;
                Session["DB"] = "UhDemoTestApplicationForm";
            }

            if (Request.QueryString["t"] != null)
            {
                string db = Convert.ToString(Request.QueryString["t"]);
                dbType.Value = Convert.ToString(Request.QueryString["t"]);
                if (db == "uh")
                {
                    string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                    con = new SqlConnection(Databasename);
                    Session["Databasename"] = Databasename;
                    Session["DB"] = "UhDemoTestApplicationForm";
                }
                else
                {
                    string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                    con = new SqlConnection(Databasename);
                    Session["Databasename"] = Databasename;
                    Session["DB"] = "dhDemoTestApplicationForm";
                }
            }


            if (Request.QueryString["FinalApproveStatus"] != null)
            {
                if (Request.QueryString["FinalApproveStatus"].ToString() == "2")
                {
                    hdnFinalStatus.Value = Request.QueryString["FinalApproveStatus"].ToString();
                }
            }
        }

    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["projectid"] != null)
        {
            string url = "https://investharyana.in/#/serviceclearanceaction/" + Request.QueryString["projectid"];
            Response.Redirect(url);
        }
    }
    public int checkConnection(string Appno)
    {
        DataSet dsData;
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
        int strData1 = 0;
        Appno = Appno.Substring(0, 3);
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            SqlParameter[] Params = 
            { 
                new SqlParameter("@Appno",Appno)
            };
            dsData = new System.Data.DataSet();

            dsData = SqlHelper.ExecuteDataset(con, CommandType.Text, "select fanCircleCode from tblSubDivision where fsSubDivName=@Appno", Params);

            if (dsData.Tables[0].Rows.Count > 0)
            {

                strData1 = Convert.ToInt32(dsData.Tables[0].Rows[0]["fanCircleCode"]);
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
        return strData1;

    }
    public int checkConnection(string Appno, string dbType)
    {
        DataSet dsData;
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
        int strData1 = 0;
        Appno = Appno.Substring(0, 3);
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            SqlParameter[] Params = 
            { 
                new SqlParameter("@Appno",Appno)
            };
            dsData = new System.Data.DataSet();

            dsData = SqlHelper.ExecuteDataset(con, CommandType.Text, "select fanCircleCode from tblSubDivision where fsSubDivName=@Appno", Params);

            if (dsData.Tables[0].Rows.Count > 0)
            {

                if (dbType == "dh")
                {

                    if (dsData.Tables[0].Rows.Count > 1)
                    {
                        strData1 = Convert.ToInt32(dsData.Tables[0].Rows[1]["fanCircleCode"]);
                    }
                    else
                    {
                        strData1 = Convert.ToInt32(dsData.Tables[0].Rows[0]["fanCircleCode"]);

                    }

                }
                else
                {
                    strData1 = Convert.ToInt32(dsData.Tables[0].Rows[0]["fanCircleCode"]);
                }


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
        return strData1;

    }
}