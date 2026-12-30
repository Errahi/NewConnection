using System;
using System.Data;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Microsoft.Reporting.WebForms;
using System.Security.Principal;
using System.Net;
using System.IO;
using DatabaseLayer.Conn;
using Microsoft.ApplicationBlocks.Data;
using System.Security.Authentication;
using System.Net.Security;
using System.Collections.Generic;
using System.Globalization;

public partial class DBGAgeWiseReport : System.Web.UI.Page
{

    SqlConnection con = new SqlConnection();
    ListItem li = new ListItem();

    protected void Page_Load(object sender, EventArgs e)
    {
        li.Value = "0";
        li.Text = "ALL";
        if (Session["ConnectionString"] != null)
        {
            if (!IsPostBack)
            {
                if (Session["OfficeTypeCode"] != null)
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
                        


                    else
                    {
                        con = dbConnection.GetConnection();
                    }
                }
                else
                {
                    con = dbConnection.GetConnection();
                }

                //if (Request.QueryString["RType"] != null && Session["OfficeTypeCode"] != null)
                //{
                FillDistrict();
                FillSubDivision();
                ddDistrict.Visible = true;
                if (ddDistrict.SelectedItem.Text == " ALL")
                {
                    Session["distOffice"] = ddDistrict.SelectedItem.Text;
                }
                else
                {
                    Session["distOffice"] = ddDistrict.SelectedValue;
                }
                if (ddDistrict.SelectedValue != "0")
                {
                    DataSet dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName,Name FROM UHDemo..TblDBConnection WHERE DataBaseID=" + ddDistrict.SelectedValue + "");
                    Session["ConnectionString"] = null;
                    Session["DataBase"] = null;
                    Session["Server"] = null;
                    Session["Name"] = null;
                    if (dsConnection.Tables[0].Rows.Count > 0)
                    {
                        Session["ConnectionString"] = dsConnection.Tables[0].Rows[0]["ConectionString"];
                        Session["DataBase"] = dsConnection.Tables[0].Rows[0]["DataBaseName"];
                        Session["Server"] = dsConnection.Tables[0].Rows[0]["ServerName"];
                        Session["Name"] = dsConnection.Tables[0].Rows[0]["Name"];
                    }
                    con = dbConnection.GetConnection();
                }
                // }
            }
            else
            {
                //string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                //con = new SqlConnection(Databasename);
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




                if (ddDistrict.SelectedValue != "0")
                {
                    DataSet dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName,Name FROM UHDemo..TblDBConnection WHERE DataBaseID=" + ddDistrict.SelectedValue + "");
                    Session["ConnectionString"] = null;
                    Session["DataBase"] = null;
                    Session["Server"] = null;
                    Session["Name"] = null;
                    if (dsConnection.Tables[0].Rows.Count > 0)
                    {
                        Session["ConnectionString"] = dsConnection.Tables[0].Rows[0]["ConectionString"];
                        Session["DataBase"] = dsConnection.Tables[0].Rows[0]["DataBaseName"];
                        Session["Server"] = dsConnection.Tables[0].Rows[0]["ServerName"];
                        Session["Name"] = dsConnection.Tables[0].Rows[0]["Name"];
                    }
                    con = dbConnection.GetConnection();
                }
                else
                {
                   // con = new SqlConnection(Databasename);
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
            }
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }

    protected void ddDistrict_SelectedIndexChanged(object sender, EventArgs e)
    {
        FillSubDivision();
    }

    /// <summary>
    /// Fill Circles 
    /// </summary>
    private void FillDistrict()
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlCommand cmd = new SqlCommand("spfillDistrictsForShowReport", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(Session["AreaType"].ToString()));
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            adp.Fill(ds);

            ddDistrict.DataSource = ds;
            if (ds.Tables[0].Rows.Count > 0)
            {
                ddDistrict.DataTextField = "fsDistrictName";
                ddDistrict.DataValueField = "fanserialcode";
                ddDistrict.DataBind();

                //ddDistrict.Items.Insert(0, li);
                //ddDistrict.SelectedIndex = 0;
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

    /// <summary>
    /// Bind SubDivision
    /// </summary>
    private void FillSubDivision()
    {
        try
        {
            SqlParameter[] ParamsData = null;
            SqlParameter[] Params =   {
                                            new SqlParameter("@CircleCode",ddDistrict.SelectedValue)                                           
                                         };
            ParamsData = Params;
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCircleAndSubDivision", ParamsData);
            ddSubDivison.DataSource = dsData;
            ddSubDivison.DataValueField = "fanSubDivCode";
            ddSubDivison.DataTextField = "fsSubDivName";
            ddSubDivison.DataBind();

            ListItem li = new ListItem();
            li.Value = "0";
            li.Text = "ALL";

            ddSubDivison.Items.Insert(0, li);
            ddSubDivison.SelectedIndex = 0;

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

    [Serializable]
    public sealed class MyReportServerCredentials :
        IReportServerCredentials
    {
        public WindowsIdentity ImpersonationUser
        {
            get
            {
                // Use the default Windows user.  Credentials will be
                // provided by the NetworkCredentials property.
                return null;
            }
        }

        public ICredentials NetworkCredentials
        {
            get
            {
                // Read the user information from the Web.config file.  
                // By reading the information on demand instead of 
                // storing it, the credentials will not be stored in 
                // session, reducing the vulnerable surface area to the
                // Web.config file, which can be secured with an ACL.

                // User name
                //string userName =
                //    ConfigurationManager.AppSettings
                //        ["MyReportViewerUser"];

                //string userName = System.Configuration.ConfigurationSettings.AppSettings["usrname"];
                string userName = ConfigurationManager.AppSettings["usrname"];
                if (string.IsNullOrEmpty(userName)) throw new Exception("Missing user name from web.config file");

                string password = System.Configuration.ConfigurationManager.AppSettings["password"];

                if (string.IsNullOrEmpty(password)) throw new Exception("Missing password from web.config file");

                return new NetworkCredential(userName, password, "");
            }
        }

        public bool GetFormsCredentials(out Cookie authCookie, out string userName, out string password, out string authority)
        {
            authCookie = null;
            userName = null;
            password = null;
            authority = null;

            // Not using form credentials
            return false;
        }
    }

    /// <summary>
    /// Inconsistent Reading
    /// </summary>
    /// <param name="sender"></param>
    /// <param name="e"></param>
    protected void btnIR_Click(object sender, EventArgs e)
    {
        string conB;
        conB = System.Configuration.ConfigurationManager.AppSettings["reportsource"];
        ReportViewer1.ServerReport.ReportServerUrl = new Uri(conB);
        ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;
        ReportViewer1.ServerReport.ReportPath = "/UHVNL/RPTCommericialDBGNew";
        List<ReportParameter> parms = new List<ReportParameter>();
        parms.Add(new ReportParameter("Type", "0"));
        parms.Add(new ReportParameter("fsSubDiv", ddSubDivison.SelectedValue));
        parms.Add(new ReportParameter("Server", Session["Server"].ToString()));
        parms.Add(new ReportParameter("DataBase", Session["DataBase"].ToString()));
        parms.Add(new ReportParameter("Name", Session["Name"].ToString().ToUpper()));

        ReportViewer1.ServerReport.SetParameters(parms);
        ReportViewer1.ServerReport.Refresh();
    }
}