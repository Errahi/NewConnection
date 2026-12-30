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

public partial class DocVerification : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserName"] != null && Request.QueryString["DocID"] != null)
            {

                int verifyid = Convert.ToInt32(Request.QueryString["DocID"].ToString());
                GetDocumentsForVerification(verifyid);
                lblUserName.Text = Session["UserName"].ToString();
                lblHeader.Text = "Documents";
            }
            else if (Session["UserName"] != null && Request.QueryString["FeeID"] != null)
            {
                int verifyid = Convert.ToInt32(Request.QueryString["FeeID"].ToString());
                GetFeeImageForVerification(verifyid);
                lblUserName.Text = Session["UserName"].ToString();
                lblHeader.Text = "Fee Image";
            }
            else if (Session["UserName"] != null && Request.QueryString["DemID"] != null)
            {
                int verifyid = Convert.ToInt32(Request.QueryString["DemID"].ToString());
                GetDemandImage(verifyid);
                lblUserName.Text = Session["UserName"].ToString();
                lblHeader.Text = "Demand Image";
            }
            else if (Session["UserName"] != null && Request.QueryString["TestID"] != null)
            {
                int verifyid = Convert.ToInt32(Request.QueryString["TestID"].ToString());
                GetTestReportImage(verifyid);
                lblUserName.Text = Session["UserName"].ToString();
                lblHeader.Text = "Test Report Image";
            }
            else if (Session["UserName"] != null && Request.QueryString["Receipt"] != null)
            {
                int CEReceiptID = Convert.ToInt32(Request.QueryString["Receipt"].ToString());
                CEReceiptImage(CEReceiptID);
                lblUserName.Text = Session["UserName"].ToString();
                lblHeader.Text = "Chief Electrical Receipt Image";
            }

        }
    }

    public void GetDocumentsForVerification(Int32 ApplicationID)
    {
        SqlConnection con = new SqlConnection();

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


        System.Text.StringBuilder strCities = new System.Text.StringBuilder();
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }
            SqlParameter[] Params = 
            { 
                
                new SqlParameter("@ApplicationID",ApplicationID)

            };

            DataSet DTExceptionDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetVerifiedDocuments", Params);// Old SP  [ GetDocumentsForVerification ]

            rptVerify.DataSource = DTExceptionDetail;
            rptVerify.DataBind();

        }
        catch (Exception ex)
        { }
        finally
        {
            con.Close();
        }
    }

    public void GetFeeImageForVerification(Int32 ApplicationID)
    {
        SqlConnection con = new SqlConnection();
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
        
        
        System.Text.StringBuilder strCities = new System.Text.StringBuilder();
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }
            SqlParameter[] Params = 
            { 
                
                new SqlParameter("@ApplicationID",ApplicationID)

            };

            DataSet DTExceptionDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "sp_UHBVN_GetFeeImage ", Params);

            rptVerify.DataSource = DTExceptionDetail;
            rptVerify.DataBind();

        }
        catch (Exception ex)
        { }
        finally
        {
            con.Close();
        }


    }

    public void GetDemandImage(Int32 ApplicationID)
    {
        SqlConnection con = new SqlConnection();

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
        
        System.Text.StringBuilder strCities = new System.Text.StringBuilder();
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }
            SqlParameter[] Params = 
            { 
                
                new SqlParameter("@ApplicationID",ApplicationID)

            };

            DataSet DTExceptionDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDemandNoticeImage ", Params);

            rptVerify.DataSource = DTExceptionDetail;
            rptVerify.DataBind();

        }
        catch (Exception ex)
        { }
        finally
        {
            con.Close();
        }


    }

    public void GetTestReportImage(Int32 ApplicationID)
    {
    SqlConnection con = new SqlConnection();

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
        System.Text.StringBuilder strCities = new System.Text.StringBuilder();
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }
            SqlParameter[] Params = 
            { 
                
                new SqlParameter("@ApplicationID",ApplicationID)

            };

            DataSet DTExceptionDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetTestReportImage ", Params);

            rptVerify.DataSource = DTExceptionDetail;
            rptVerify.DataBind();

        }
        catch (Exception ex)
        { }
        finally
        {
            con.Close();
        }


    }

    public void CEReceiptImage(Int32 ApplicationID)
    {
        SqlConnection con = new SqlConnection();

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
        
        System.Text.StringBuilder strCities = new System.Text.StringBuilder();
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }
            SqlParameter[] Params = 
            { 
                
                new SqlParameter("@ApplicationID",ApplicationID)

            };

            DataSet DTExceptionDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCEReceiptImage ", Params);

            rptVerify.DataSource = DTExceptionDetail;
            rptVerify.DataBind();

        }
        catch (Exception ex)
        { }
        finally
        {
            con.Close();
        }


    }

    
}