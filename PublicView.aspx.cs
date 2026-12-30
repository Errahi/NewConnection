using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Text;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;
using System.Configuration;
using DatabaseLayer.Conn;
using System.Globalization;
using System.Net;
using System.Security.Principal;
using Microsoft.Reporting.WebForms;
using System.Web.Services;
using System.Web.Script.Services;

public partial class PublicView : System.Web.UI.Page
{
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["t"] != null)
            {
                dbType.Value = Convert.ToString(Request.QueryString["t"]);
            }
            if (dbType.Value == "uh")
            {
                ApplicationName = "UTTAR";
                Logo = "<img alt='' style='height: 50px; width: 50px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
                Session["DataBaseID"] = 1;
                Session["AreaType"] = 1;
            }
            else
            {
                ApplicationName = "DAKSHIN";
                Logo = "<img alt='' style='height: 50px; width: 50px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
                Session["DataBaseID"] = 2;
                Session["AreaType"] = 2;
            }


        }
           
    }
    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string BindCircle()
    {
        System.Text.StringBuilder circle = new System.Text.StringBuilder();
        SqlConnection con = new SqlConnection();
        try
        {
            if (HttpContext.Current.Session["AreaType"].ToString() == "1")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
            }
            else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
            }



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
				                             new SqlParameter("@Type",13) ,
                                             new SqlParameter("@CircleType",HttpContext.Current.Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",100)  
                                         };
            DataTable  dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew", Params).Tables[0];
            dbConnection.Dispose(con);
            if (dt.Rows.Count > 0)
            {
                circle.Append("{district:[");
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    circle.Append("{");
                    circle.Append("\"id\":\"" + dt.Rows[i]["CircleOffice"].ToString() + "\",");
                    circle.Append("\"name\":\"" + dt.Rows[i]["fsCircleName"].ToString() + "\",");
                    circle.Append("},");
                }
                circle.Remove(circle.Length - 1, 1);
                circle.Append("]}");
            }
            else
            {
                circle.Append("{district:[]}");
            }
            
        }
        catch (Exception ex)
        {

            dbConnection.Dispose(con);
        }
        return circle.ToString();
    }

    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string BindDivision(Int32 circleCode)
    {
        System.Text.StringBuilder division = new System.Text.StringBuilder();
        SqlConnection con = new SqlConnection();
        try
        {
            if (HttpContext.Current.Session["AreaType"].ToString() == "1")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
            }
            else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
            }



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            SqlParameter[] Params =  { 
				                          
                                             new SqlParameter("@CircleId",circleCode)  
                                         };
            DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetDivisionByCircleID", Params).Tables[0];
            dbConnection.Dispose(con);
            if (dt.Rows.Count > 0)
            {
                division.Append("{division:[");
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    division.Append("{");
                    division.Append("\"id\":\"" + dt.Rows[i]["DivisonOffice"].ToString() + "\",");
                    division.Append("\"name\":\"" + dt.Rows[i]["fsDivName"].ToString() + "\",");
                    division.Append("},");
                }
                division.Remove(division.Length - 1, 1);
                division.Append("]}");
            }
            else
            {
                division.Append("{division:[]}");
            }
            
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        return division.ToString();
    }
    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string BindSubDivision(Int32 divCode)
    {
        System.Text.StringBuilder division = new System.Text.StringBuilder();
        SqlConnection con = new SqlConnection();
        try
        {
            if (HttpContext.Current.Session["AreaType"].ToString() == "1")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
            }
            else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
            }



            // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();
            SqlParameter[] Params =  { 
				                          
                                             new SqlParameter("@DivisionId",divCode)
                                         };
            DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivisionByDivisionID", Params).Tables[0];
            dbConnection.Dispose(con);
            if (dt.Rows.Count > 0)
            {
                division.Append("{subdivision:[");
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    division.Append("{");
                    division.Append("\"id\":\"" + dt.Rows[i]["SubDivisionOffice"].ToString() + "\",");
                    division.Append("\"name\":\"" + dt.Rows[i]["fsSubDivName"].ToString() + "\",");
                    division.Append("},");
                }
                division.Remove(division.Length - 1, 1);
                division.Append("]}");
            }
            else
            {

                division.Append("{subdivision:[]}");
            }
            
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        
        return division.ToString();
    }

    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string bindDate(Int32 CircleCode, Int32 DivCode, Int32 SubDivCode, int newconnectionType, string fromdate, string todate)
    {
        SqlConnection con = new SqlConnection();
        System.Text.StringBuilder data = new System.Text.StringBuilder();
        try
        {
            
            if (HttpContext.Current.Session["AreaType"].ToString() == "1")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
            }
            else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
            }


            
            SqlParameter[] Params =  {

                                             new SqlParameter("@CircleCode",CircleCode),
                                             new SqlParameter("@DivCode",DivCode),
                                             new SqlParameter("@SubDivCode",SubDivCode),
                                             new SqlParameter("@newconnectionType",newconnectionType),
                                             new SqlParameter("@fromdate",DateTime.ParseExact(fromdate, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture)),
                                             new SqlParameter("@todate",DateTime.ParseExact(todate, "dd-MM-yyyy", CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture))
                                         };
            DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "getConnectionDetailPublicView_BackUp", Params).Tables[0];
            dbConnection.Dispose(con);
            if (dt.Rows.Count > 0)
            {
                data.Append("{data:[");
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    data.Append("{");
                    data.Append("\"Category\":\"" + dt.Rows[i]["Category"].ToString() + "\",");
                    data.Append("\"PreviousPending\":\"" + dt.Rows[i]["pendingdec2017"].ToString() + "\",");
                    data.Append("\"TotalConnection\":\"" + dt.Rows[i]["TotalConnection"].ToString() + "\",");
                    data.Append("\"ApprovedConnection\":\"" + dt.Rows[i]["ApprovedConnection"].ToString() + "\",");
                    data.Append("\"RejectedConnection\":\"" + dt.Rows[i]["RejectedConnection"].ToString() + "\",");
                    data.Append("\"OnTimeApproved\":\"" + dt.Rows[i]["OnTimeApproved"].ToString() + "\",");
                    data.Append("\"Aftertimeapproved\":\"" + dt.Rows[i]["Aftertimeapproved"].ToString() + "\",");
                    data.Append("\"PendingConnection\":\"" + dt.Rows[i]["PendingConnection"].ToString() + "\",");
                    data.Append("\"InTimePending\":\"" + dt.Rows[i]["InTimePending"].ToString() + "\",");
                    data.Append("\"AfterTimePending\":\"" + dt.Rows[i]["AfterTimePending"].ToString() + "\",");
                    data.Append("},");
                }
                data.Remove(data.Length - 1, 1);
                data.Append("]}");
            }
            else
            {
                data.Append("{data:[]}");
            }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        return data.ToString();
    }

    [WebMethod(true)]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static string bindDatawithtype(Int32 CircleCode, Int32 DivCode, Int32 SubDivCode, string Category, string fromdate, string todate,int Type,int categorytype)
    {
        SqlConnection con = new SqlConnection();
        System.Text.StringBuilder data = new System.Text.StringBuilder();
        try
        {
            if (HttpContext.Current.Session["AreaType"].ToString() == "1")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);
            }
            else if (HttpContext.Current.Session["AreaType"].ToString() == "2")
            {
                string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);
            }


            SqlParameter[] Params =  {

                                             new SqlParameter("@CircleCode",CircleCode),
                                             new SqlParameter("@DivCode",DivCode),
                                             new SqlParameter("@SubDivCode",SubDivCode),
                                             new SqlParameter("@Category",Category),
                                             new SqlParameter("@fromdate",fromdate),
                                             new SqlParameter("@todate",todate),
                                             new SqlParameter("@Type",Type),
                                              new SqlParameter("@ConnectionType",categorytype)
                                         };
            DataTable dt = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "getConnectionDetailByCategory", Params).Tables[0];
            dbConnection.Dispose(con);
            if (dt.Rows.Count > 0)
            {
                data.Append("{data:[");
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    data.Append("{");
                    data.Append("\"ApplicationNumber\":\"" + dt.Rows[i]["ApplicationNumber"].ToString() + "\",");
                    data.Append("\"Name\":\"" + dt.Rows[i]["Name"].ToString() + "\",");
                    data.Append("\"PhoneNumberPermanent\":\"" + dt.Rows[i]["PhoneNumberPermanent"].ToString() + "\",");
                    data.Append("\"CategoryConnection\":\"" + dt.Rows[i]["CategoryConnection"].ToString() + "\",");
                    data.Append("\"ConnectedLoad\":\"" + dt.Rows[i]["ConnectedLoad"].ToString() + "\",");
                    data.Append("\"ApplyDate\":\"" + dt.Rows[i]["ApplyDate"].ToString() + "\",");
                    data.Append("\"DateOfConnectionRelease\":\"" + dt.Rows[i]["DateOfConnectionRelease"].ToString() + "\",");
                    data.Append("\"Status\":\"" + dt.Rows[i]["Status"].ToString() + "\",");
                    data.Append("\"Pending\":\"" + dt.Rows[i]["pending"].ToString() + "\",");
                    data.Append("},");
                }
                data.Remove(data.Length - 1, 1);
                data.Append("]}");
            }
            else
            {
                data.Append("{data:[]}");
            }
        }
        catch (Exception ex)
        {
            dbConnection.Dispose(con);
        }
        return data.ToString();
    }
 
}