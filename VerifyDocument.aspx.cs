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

public partial class VerifyDocument : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!IsPostBack)
        {
            if (Request.QueryString["VerID"] != null)
            {
                int verifyid = Convert.ToInt32(Request.QueryString["VerID"].ToString());
                GetDocumentsForVerification(verifyid);
            }
        }
    }

    public void GetDocumentsForVerification(Int32 ApplicationID)
    {
       SqlConnection con = new SqlConnection();

       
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
        }


             HttpContext.Current.Response.Redirect("Login.aspx", false);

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

            DataSet DTExceptionDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDocumentsForVerification ", Params);

            rptVerify.DataSource = DTExceptionDetail;
            rptVerify.DataBind();

        }
        catch (Exception ex)
        { }
        finally {
            con.Close();
        }
        
        
    }
}