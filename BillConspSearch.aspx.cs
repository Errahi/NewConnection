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

public partial class BillConspSearch : System.Web.UI.Page
{
    public String strData = "";

    public string ConsumptionDetailGraph = string.Empty;
    SqlConnection con = null;//new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            con = dbConnection.GetConnection();
            if (Request.QueryString.Keys.Count > 0)
            {
                DataSet dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName FROM UHDemo..TblDBConnection WHERE DataBaseID=" + Request.QueryString["CircleId"].ToString() + "");
                if (dsConnection.Tables[0].Rows.Count > 0)
                {
                    Session["ConnectionString"] = dsConnection.Tables[0].Rows[0]["ConectionString"];
                    Session["DataBase"] = dsConnection.Tables[0].Rows[0]["DataBaseName"];
                    Session["Server"] = dsConnection.Tables[0].Rows[0]["ServerName"];
                    con = dbConnection.GetConnection();

                }
            }

            if (!IsPostBack)
            {
                if (Session["OfficeType"].ToString() == "2")
                {
                    BindCircle();
                    BindDivision();
                    BindSubDiv();
                    //DataSet dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName FROM UHDemo..TblDBConnection WHERE DataBaseID=" + ddlCircle.SelectedValue + "");
                    //Session["ConnectionString"] = null;
                    //Session["DataBase"] = null;
                    //Session["Server"] = null;
                    //if (dsConnection.Tables[0].Rows.Count > 0)
                    //{
                    //    Session["ConnectionString"] = dsConnection.Tables[0].Rows[0]["ConectionString"];
                    //    Session["DataBase"] = dsConnection.Tables[0].Rows[0]["DataBaseName"];
                    //    Session["Server"] = dsConnection.Tables[0].Rows[0]["ServerName"];
                    //}
                    //con = dbConnection.GetConnection();
                }
                else
                {
                    hdnType.Value = Session["OfficeType"].ToString();
                    hdnUserCode.Value = Session["SerialCode"].ToString();
                    BindCircleSubDiv();
                }

            }
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }
    public void BindCircleSubDiv()
    {
        try
        {
            SqlParameter[] ParamsData = null;
            if (Request.QueryString.Keys.Count > 0)
            {
                if (Request.QueryString["Type"].ToString() == "S" && Request.QueryString["DistId"] != null)
                {
                    SqlParameter[] Params =   { 
				                            new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                            new SqlParameter("@CircleCode",Request.QueryString["CircleId"].ToString()),
                                            new SqlParameter("@DivCode",Request.QueryString["DivsionId"].ToString()),
                                            new SqlParameter("@fanSubDivCode",Request.QueryString["DistId"].ToString())
                                         };
                    ParamsData = Params;
                }

                if (Request.QueryString["Type"].ToString() == "M" && Request.QueryString["DistId"] != null)
                {
                    SqlParameter[] Params =   { 
				                            new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                            new SqlParameter("@CircleCode",Request.QueryString["CircleId"].ToString()),
                                            new SqlParameter("@DivCode",Request.QueryString["DivsionId"].ToString()),
                                            new SqlParameter("@fanSubDivCode",Request.QueryString["DistId"].ToString())
                                         };
                    ParamsData = Params;
                }
            }
            else
            {
                SqlParameter[] Params =   { 
				                            new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                            new SqlParameter("@CircleCode",Session["CircleOffice"].ToString()),
                                            new SqlParameter("@DivCode",Session["DivisonOffice"].ToString()),
                                            new SqlParameter("@fanSubDivCode",Session["SubDivisionOffice"].ToString())
                                         };
                ParamsData = Params;
            }
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCircleAndDivision", ParamsData);
            if (dsData.Tables.Count != 0)
            {
                if (dsData.Tables[0].Rows.Count > 0)
                {
                    ddlCircle.DataSource = dsData.Tables[0];
                    ddlCircle.DataValueField = "fanCircleCode";
                    ddlCircle.DataTextField = "fsCircleName";
                    ddlCircle.DataBind();
                    ddlCircle.Enabled = false;
                    /////////////////Bind Division DropDOwnlist////////////////////////////////////////
                    if (dsData.Tables[1].Rows.Count > 0)
                    {
                        ddlDivision.DataSource = dsData.Tables[1];
                        ddlDivision.DataValueField = "fanDivCode";
                        ddlDivision.DataTextField = "fsDivName";
                        ddlDivision.DataBind();
                        if (Session["OfficeType"].ToString() != "3")
                        {
                            ListItem li = new ListItem();
                            li.Value = "0";
                            li.Text = "All";
                            ddlDivision.Items.Insert(0, li);
                            // ddlDivision.Items.Insert(0, li);
                        }
                        else
                        {
                            ddlDivision.Enabled = false;
                        }
                        //ddlDivision.Enabled = false;
                    }
                    if (dsData.Tables[2].Rows.Count > 0)
                    {
                        ddlSubDivision.DataSource = dsData.Tables[2];
                        ddlSubDivision.DataValueField = "fanSubDivCode";
                        ddlSubDivision.DataTextField = "fsSubDivName";
                        ddlSubDivision.DataBind();
                        // ddlSubDivision.Enabled = false;
                    }

                    if (Request.QueryString["DistId"] != null)
                    {
                        ddlSubDivision.SelectedValue = Request.QueryString["DistId"].ToString();
                    }
                    else
                    {
                        ddlSubDivision.SelectedValue = Session["SubDivisionOffice"].ToString();
                    }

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
    }
    protected void btn_Click(object sender, EventArgs e)
    {
    }
    public void BindCircle()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();
        try
        {

            //DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "spfillDistricts");
            SqlParameter[] Params =  { 
				                             new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                             new SqlParameter("@UserCode",Session["SerialCode"].ToString())  
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew", Params);
            ddlCircle.DataSource = dsData.Tables[0];
            ddlCircle.DataTextField = "fsCircleName";
            ddlCircle.DataValueField = "CircleOffice";

            ddlCircle.DataBind();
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
    public void BindDivision()
    {
        // Set Database Connection here 
        DataSet dsConnection = new DataSet();
        SqlCommand sqlCmd = new SqlCommand("GetConnecitonStrinDetailDetail", con);
        sqlCmd.CommandType = CommandType.StoredProcedure;
        sqlCmd.CommandTimeout = Int32.MaxValue;
        sqlCmd.Parameters.AddWithValue("@CircleID", ddlCircle.SelectedValue);
        sqlCmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(HttpContext.Current.Session["Areatype"].ToString()));
        SqlDataAdapter sqlAdp = new SqlDataAdapter(sqlCmd);
        sqlAdp.Fill(dsConnection);
        if (dsConnection.Tables[0].Rows.Count > 0)
        {
            con = new SqlConnection(dsConnection.Tables[0].Rows[0]["ConectionString"].ToString());
        }

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();
        try
        {
            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "spfillSubDistricts", new SqlParameter("@fanCirCode", ddlCircle.SelectedValue));
            ddlDivision.DataSource = ds.Tables[0];
            ddlDivision.DataTextField = "fsDivName";
            ddlDivision.DataValueField = "fanDivCode";
            ddlDivision.DataBind();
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
    public void BindSubDiv()
    {
        // Set Database Connection here 
        DataSet dsConnection = new DataSet();
        SqlCommand sqlCmd = new SqlCommand("GetConnecitonStrinDetailDetail", con);
        sqlCmd.CommandType = CommandType.StoredProcedure;
        sqlCmd.CommandTimeout = Int32.MaxValue;
        sqlCmd.Parameters.AddWithValue("@CircleID", ddlCircle.SelectedValue);
        sqlCmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(HttpContext.Current.Session["Areatype"].ToString()));
        SqlDataAdapter sqlAdp = new SqlDataAdapter(sqlCmd);
        sqlAdp.Fill(dsConnection);
        if (dsConnection.Tables[0].Rows.Count > 0)
        {
            con = new SqlConnection(dsConnection.Tables[0].Rows[0]["ConectionString"].ToString());
        }

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();
        try
        {
            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "fillSubDivision", new SqlParameter("@fanDivCode", ddlDivision.SelectedValue));
            ddlSubDivision.DataSource = ds.Tables[0];
            ddlSubDivision.DataTextField = "fsSubDivName";
            ddlSubDivision.DataValueField = "fanSubDivCode";
            ddlSubDivision.DataBind();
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
    // Meter Wise Detail
    protected void ddlCircle_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindSubDiv();
        DataSet dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName FROM UHDemo..TblDBConnection WHERE DataBaseID=" + ddlCircle.SelectedValue + "");
        Session["ConnectionString"] = null;
        Session["DataBase"] = null;
        Session["Server"] = null;
        if (dsConnection.Tables[0].Rows.Count > 0)
        {
            Session["ConnectionString"] = dsConnection.Tables[0].Rows[0]["ConectionString"];
            Session["DataBase"] = dsConnection.Tables[0].Rows[0]["DataBaseName"];
            Session["Server"] = dsConnection.Tables[0].Rows[0]["ServerName"];
        }
        con = dbConnection.GetConnection();
    }
}