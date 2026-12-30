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

public partial class GeneralConsumerTracking : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection();
        string ApplicationNumber = string.Empty;
        string decryptedQueryString = string.Empty;
        string[] decryptedQueryString1 = { };
        string encryptedQueryString = Context.Request.Url.ToString();
        encryptedQueryString = encryptedQueryString.Split('?')[1];
        encryptedQueryString = encryptedQueryString.Replace("%2f", "/").Replace("%3d", "=");
        if (!string.IsNullOrEmpty(encryptedQueryString))
        {
            encryptedQueryString = encryptedQueryString.Replace("%", "/");
            decryptedQueryString = AESEncrytDecry.DecryptStringAES(encryptedQueryString);
            decryptedQueryString1 = decryptedQueryString.Split('&');
            ApplicationNumber = decryptedQueryString1[1].Split('=')[1];
        }
        //ApplicationNumber = Request.QueryString["ApplicationNo"];
        //string dbTyp1e= Request.QueryString["t"];
        string dbTyp1e = decryptedQueryString1[2].Split('=')[1];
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
            if (dbTyp1e != null)
            {
                //dbType.Value = Convert.ToString(Request.QueryString["t"]);
                dbType.Value = dbTyp1e;
                string db = decryptedQueryString1[2].Split('=')[1];
                dbType.Value = decryptedQueryString1[2].Split('=')[1];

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
                    hdnCircle.Value = Session["CircleOffice"].ToString();
                    if (Convert.ToInt32(hdnCircle.Value) < 111)
                    {
                        string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                        con = new SqlConnection(Databasename);
                        Session["Databasename"] = Databasename;
                        Session["DB"] = "UhDemoTestApplicationForm";
                        dbType.Value = "uh";
                    }
                    else
                    {
                        string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                        con = new SqlConnection(Databasename);
                        Session["Databasename"] = Databasename;
                        Session["DB"] = "dhDemoTestApplicationForm";
                        dbType.Value = "dh";
                    }

                    hdnFinalStatus.Value = Request.QueryString["FinalApproveStatus"].ToString();
                }
            }
        }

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
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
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
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            throw new Exception(ex.ToString());
        }
        finally
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
        }
        return strData1;

    }
}