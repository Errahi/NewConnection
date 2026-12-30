using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using DatabaseLayer.Conn;
using System.Text;
using System.Configuration;
using System.Collections;

public partial class ExceptionArea : System.Web.UI.Page
{
    public String strExceptionArea = string.Empty;
    public String ExceptionType = string.Empty;
    StringBuilder strData = new StringBuilder();
    public string CircleName = string.Empty;
    public int MinValue = 0;
    public string ExceptionSummary = string.Empty;
    public int MaxValue = 0;
    public int unitinterval = 1;
    SqlConnection con = null;
    SqlCommand cmd;
    protected void Page_Load(object sender, EventArgs e)
    {
        //string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
        if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "1")
        {
            string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            con = new SqlConnection(Databasename);

        }
        else if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "2")
        {
            string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            con = new SqlConnection(Databasename);


        }
     
        if (!IsPostBack)
        {
            fillcategory();
            FillTotalNoOfExceptionArea(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue));
        }
        else
        {
            string passedArgument = Request.Params.Get("__EVENTARGUMENT");
            if (!string.IsNullOrEmpty(passedArgument) && hdnCirclevalue.Value == "0")
            {
                ddlCircle.SelectedIndex = Convert.ToInt32(passedArgument);
                hdnCirclevalue.Value = ddlCircle.SelectedValue;
                FillTotalNoOfSubdivisionDefaulterByCircleCode(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue), Convert.ToInt32(hdnCirclevalue.Value));
                lnkHome.Visible = true;
                lnkHome.Text = "Home";
            }
            else
            {
                if (!string.IsNullOrEmpty(passedArgument))
                {                    
                    FillTotalNoOfSubdivisionDefaulterByCircleCode(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue),Convert.ToInt32(ddlCategory.SelectedValue), Convert.ToInt32(hdnCirclevalue.Value));
                    ScriptManager.RegisterStartupScript(Page, Page.GetType(), Guid.NewGuid().ToString(), "HideLoader();", true);
                }
            }
        }
    }
    protected void lnkHome_Click(object sender, EventArgs e)
    {
        FillTotalNoOfExceptionArea(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue));
    }
    protected void lnkCircle_Click(object sender, EventArgs e)
    {
        FillTotalNoOfSubdivisionDefaulterByCircleCode(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue), Convert.ToInt32(hdnCirclevalue.Value));
    }
    public String FillTotalNoOfExceptionArea(int Type, int Cycle,int Categorycode)
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
               con.Open();
            
            SqlCommand cmd = new SqlCommand("GraphCircleWiseExceptionList", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add("@AreaType", SqlDbType.Int).Value = Session["AreaType"]; // Pass this parameter in sp
            cmd.Parameters.Add("@Type", SqlDbType.Int).Value = Type;
            cmd.Parameters.Add("@Cycle", SqlDbType.Int).Value = Cycle;
            cmd.Parameters.Add("@CategoryCode", SqlDbType.Int).Value = Categorycode;
            cmd.CommandTimeout = int.MaxValue;            
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            adp.Fill(ds);
            ExceptionType = "'Exception Area"+"("+ ddlExceptionType.SelectedItem.Text+")'";


            if (ds.Tables[0].Rows.Count > 0)
            {
                strData.Append("[");
                MaxValue = Convert.ToInt32(ds.Tables[0].AsEnumerable().Max(row => row["TotalExpList"]));
                MinValue = Convert.ToInt32(ds.Tables[0].AsEnumerable().Min(row => row["TotalExpList"]));
                string checkvalues = ds.Tables[0].AsEnumerable().Max(row => row["TotalExpList"]).ToString();

                string createUnitInterval = "5";
                for (int j = 0; j < checkvalues.Length - 2; j++)
                {
                    createUnitInterval = createUnitInterval + "0";
                }
                unitinterval = Convert.ToInt32(createUnitInterval);
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    strData.Append("{");
                    strData.Append("\"City\":\"" + ds.Tables[0].Rows[i]["fsCircleName"] + " (" + "C:" + ds.Tables[0].Rows[i]["NoofCons"] + ")" + "\",");
                    strData.Append("\"AllPer\":\"" + ds.Tables[0].Rows[i]["AllPer"] + "\",");
                    strData.Append("\"TotalExpList\":\"" + ds.Tables[0].Rows[i]["TotalExpList"] + "\"");
                    strData.Append("},");
                }

                strData.Remove(strData.Length - 1, 1);
                strData.Append("]");
                CircleName = "'Circle'";
            }
            else
            {
                CircleName = "'Circle'";
                strData.Append("[{}]");
            }           

            ddlCircle.DataSource = ds;
            ddlCircle.DataTextField = "fsCircleName";
            ddlCircle.DataValueField = "fanCircleCode";
            ddlCircle.DataBind();
            lnkHome.Visible = false;
            lnkCircle.Visible = false;
            space.Visible = false;
            hdnCirclevalue.Value = "0";
            Summary(ds, 0);
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
        return strExceptionArea = strData.ToString();
    }

    public String FillTotalNoOfSubdivisionDefaulterByCircleCode(int Type, int Cycle,int Categorycode,int CircleCode)
    {
        try
        {
            DataSet dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName FROM UHDemo..TblDBConnection WHERE DataBaseID=" + CircleCode + "");
            Session["ConnectionString"] = null;
            Session["DataBase"] = null;
            Session["Server"] = null;
            if (dsConnection.Tables[0].Rows.Count > 0)
            {
                Session["ConnectionString"] = dsConnection.Tables[0].Rows[0]["ConectionString"];
                Session["DataBase"] = dsConnection.Tables[0].Rows[0]["DataBaseName"];
                Session["Server"] = dsConnection.Tables[0].Rows[0]["ServerName"];
            }
            con = new SqlConnection(Session["ConnectionString"].ToString());
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)            
                con.Open();

            DataSet ds = new DataSet();
            SqlCommand cmd = new SqlCommand("GraphCircleWiseExceptionListForSubDivision", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandTimeout = int.MaxValue;
            cmd.Parameters.Add("@Type", SqlDbType.Int).Value = Type;
            cmd.Parameters.Add("@Cycle", SqlDbType.Int).Value = Cycle;
            cmd.Parameters.Add("@CategoryCode", SqlDbType.Int).Value = Categorycode;
            ExceptionType = ddlExceptionType.SelectedItem.Text;
           
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            
            adp.Fill(ds);
            ExceptionType = "'Exception Area" + "(" + ddlExceptionType.SelectedItem.Text + ")'";
                     
            if (ds.Tables[0].Rows.Count > 0)
            {
                strData.Append("[");
                MaxValue = Convert.ToInt32(ds.Tables[0].AsEnumerable().Max(row => row["TotalExpList"]));
                MinValue = Convert.ToInt32(ds.Tables[0].AsEnumerable().Min(row => row["TotalExpList"]));
                string checkvalues = ds.Tables[0].AsEnumerable().Max(row => row["TotalExpList"]).ToString();

                //unitinterval = 10;
                string createUnitInterval = "5";
                for (int j = 0; j < checkvalues.Length - 2; j++)
                {
                    createUnitInterval = createUnitInterval + "0";
                }
                unitinterval = Convert.ToInt32(createUnitInterval);
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {                    
                    strData.Append("{");
                    strData.Append("\"City\":\"" + ds.Tables[0].Rows[i]["fsSubDivName"] + " (" + "C:" + ds.Tables[0].Rows[i]["NoofCons"] + " )" + "\",");
                    strData.Append("\"AllPer\":\"" + ds.Tables[0].Rows[i]["AllPer"] + "\",");
                    strData.Append("\"TotalExpList\":\"" + ds.Tables[0].Rows[i]["TotalExpList"] + "\"");
                    strData.Append("},");
                }
                strData.Remove(strData.Length - 1, 1);
                strData.Append("]");
                CircleName = "'SubDivision'";
            }
            else
            {
                CircleName = "'SubDivision'";
                strData.Append("[{}]");
            }
            Summary(ds, 1);
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
        return strExceptionArea = strData.ToString();
    }

    protected void ddlExceptionType_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (Convert.ToInt32(hdnCirclevalue.Value) != 0)
        {
            FillTotalNoOfSubdivisionDefaulterByCircleCode(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue), Convert.ToInt32(hdnCirclevalue.Value));
        }
        else
        {
            FillTotalNoOfExceptionArea(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue));
        }
    }

    protected void ddlCycle_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (Convert.ToInt32(hdnCirclevalue.Value) != 0)
        {
            FillTotalNoOfSubdivisionDefaulterByCircleCode(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue), Convert.ToInt32(hdnCirclevalue.Value));
        }
        else
        {
            FillTotalNoOfExceptionArea(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue));
        }
    }

    protected void Summary(DataSet ds, int firstTime)
    {
        StringBuilder PrintDiv = new StringBuilder();
        PrintDiv.Append("<div id='dvDefaulterDetail'>");
        PrintDiv.Append("<div>");
        PrintDiv.Append("<table width='100%' class='table table-bordered table-striped table-hover table-hover' >");
        PrintDiv.Append("<tr class='warning'>");
        PrintDiv.Append("<td><b>Exception Area</b></td>");

        PrintDiv.Append("<td><b>Total Exception" + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["TotalExpList"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td><b>No Of Consumer" + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["NoofCons"])) + ")" + "</b>" + "</td>"); //PrintDiv.Append("<td>" + "<b>" + "Total Connection" + "(Sum:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["ToatlCon"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("</tr>");
        if (ds.Tables[0].Rows.Count > 0)
        {
            for (int k = 0; k < ds.Tables[0].Rows.Count; k++)
            {

                if (firstTime == 0)
                {
                    PrintDiv.Append("<tr>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["fsCircleName"] + "</td>");
                    //PrintDiv.Append("<td>" + Math.Round( Convert.ToDecimal(ds.Tables[0].Rows[k]["AllPer"].ToString()),1,MidpointRounding.ToEven) + "</td>");
                    PrintDiv.Append("<td>" + Math.Round(Convert.ToDecimal(ds.Tables[0].Rows[k]["TotalExpList"].ToString()), 2, MidpointRounding.ToEven) + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["NoofCons"] + "</td>");
                    PrintDiv.Append("</tr>");
                }
                else
                {
                    PrintDiv.Append("<tr>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["fsSubDivName"] + "</td>");
                    //PrintDiv.Append("<td>" + Math.Round(Convert.ToDecimal(ds.Tables[0].Rows[k]["AllPer"].ToString()), 2, MidpointRounding.ToEven) + "</td>");
                    PrintDiv.Append("<td>" + Math.Round(Convert.ToDecimal(ds.Tables[0].Rows[k]["TotalExpList"].ToString()), 2, MidpointRounding.ToEven) + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["NoofCons"] + "</td>");
                    PrintDiv.Append("</tr>");
                }


            }

        }
        else
        {
            PrintDiv.Append("<tr>");
            PrintDiv.Append("<td colspan='3' style='padding: 5px; border: 1px solid #CCC;text-align:left;'>Record Not found</td>");
            PrintDiv.Append("</tr>");
        }
        PrintDiv.Append("</table>");
        PrintDiv.Append("</div>");
        PrintDiv.Append("</div>");
        ExceptionSummary = PrintDiv.ToString();
    }

    private void fillcategory()
    {
        try
        {
            if (con.State == ConnectionState.Closed)
                con.Open();

            SqlCommand cmd = new SqlCommand("[spfillcat]", con);
            cmd.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds1 = new DataSet();
            adp.Fill(ds1);
            if (ds1.Tables[0].Rows.Count > 0)
            {
                ddlCategory.DataSource = ds1;
                ddlCategory.DataTextField = "fsBCName";
                ddlCategory.DataValueField = "fanBCCode";
                ddlCategory.DataBind();
            }
            cmd.Dispose();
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

    protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (Convert.ToInt32(hdnCirclevalue.Value) != 0)
        {
            FillTotalNoOfSubdivisionDefaulterByCircleCode(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue), Convert.ToInt32(hdnCirclevalue.Value));
        }
        else
        {
            FillTotalNoOfExceptionArea(Convert.ToInt32(ddlExceptionType.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue));
        }
    }
   
}