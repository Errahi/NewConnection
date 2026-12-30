
using System;  
using System.Web;  
using System.Web.Security;  
using System.Web.UI;  
using System.Web.UI.WebControls;  
using System.Web.UI.WebControls.WebParts;  
using System.Web.UI.HtmlControls;  
using System.IO;  
using System.Data;  
using System.Data.SqlClient;  
using System.Configuration;
using Microsoft.ApplicationBlocks.Data;

public partial class ViewReport : System.Web.UI.Page
{
    string constr = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
    DataSet ds = new DataSet();
    SqlConnection con = new SqlConnection();
    public String UserName = String.Empty;
   
    

    protected void Page_Load(object sender, EventArgs e)
    {
       
        if (Session["UserName"] != null && Session["SessionCode"] != null && HttpContext.Current.Session["ConnectionString"] != null && Session["OfficeType"]!=null)
        {
            UserName = Session["UserName"].ToString().ToUpper();
            hdnType.Value = Session["OfficeType"].ToString();
        }

           
        else
        {
            Response.Redirect("Login.aspx", false);
        }
        if (!IsPostBack)  
        {  
            BindGrid();  
        } 
    }
//public partial class ViewReport : System.Web.UI.Page  
//{
//    string constr = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
//    DataSet ds = new DataSet();
//    protected void Page_Load(object sender, EventArgs e)  
//    {
//        if (Session["UserName"] == null)
//        {

//            Response.Redirect("responce.aspx");

//        }
//        else
//        {

//            //

//        }
//        if (!IsPostBack)  
//        {  
//            BindGrid();  
//        }  
//    }
    
    private void BindGrid()  
    {
        string User = Session["UserName"].ToString().ToUpper();
        string OfficeType = Session["OfficeType"].ToString();

        using (SqlConnection con = new SqlConnection(constr))  
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();

            SqlParameter[] Params =
                  {
                new SqlParameter("@User",User),
                new SqlParameter("@OfficeType",OfficeType)

               } ;

            ds = Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "File_DeclarationFormNC", Params);
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            if (ds.Tables[0].Rows.Count > 0)
            {
                GridView1.DataSource = ds;
                GridView1.DataBind();
                con.Close();
            }
            else {

               // No Data
            }
        }  
    }


    protected void DownloadFile(object sender, EventArgs e)
    {
        string User = Session["UserName"].ToString().ToUpper();
        using (SqlConnection con = new SqlConnection(constr))
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =
                  {
                new SqlParameter("@User",User)
               };

            ds = Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "File_DeclarationFormNC", Params);
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            if (ds.Tables[0].Rows.Count > 0)
            {
                string filename = ds.Tables[0].Rows[0]["FileName"].ToString();
                System.Web.HttpResponse Response = System.Web.HttpContext.Current.Response;
                Response.Clear();
                Response.ClearHeaders();
                Response.ClearContent();
                Response.ContentType = "Application/pdf";
                string savePath = "~\\Files\\";
                //string savePath = "https://itdeclaration.dhbvn.org.in/Files\\";
                string filePath = savePath + filename;
               // string filePath = (sender as LinkButton).CommandArgument;

                Response.AppendHeader("Content-Disposition", "attachment; filename=" + filePath);
                Response.TransmitFile(Server.MapPath(filePath));
               
                Response.End();
            }
        }
    }
} 