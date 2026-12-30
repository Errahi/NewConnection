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

public partial class HTConnectionGraph : System.Web.UI.Page
{
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    public String HtConnection = string.Empty;
    public String CircleName = string.Empty;
    StringBuilder strData = new StringBuilder();
    public string ConsumptionDefaulterSummary = string.Empty;
    public int MaxValue = 0;
    public Int32 MaximumConnection = 0;
    public int unitinterval = 1;
    SqlConnection con = null;
    SqlCommand cmd;
    protected void Page_Load(object sender, EventArgs e)
    {
        //string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
        //con = new SqlConnection(Databasename);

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

        if (!IsPostBack)
        {
            if (Session["AreaType"] != null)
            {
                hdnType.Value = Session["OfficeType"].ToString();
                UserName = Session["UserName"].ToString();
                ApplicationName = Session["Name"].ToString();
                if (ApplicationName == "DAKSHIN")
                {
                    Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
                }
                else
                {
                    Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
                }
                if (Convert.ToInt16(Session["OfficeType"]) == 2 || Convert.ToInt16(Session["OfficeType"]) == 15)
                {
                    FillHtConnection();
                }
                else if (Convert.ToInt16(Session["OfficeType"]) == 4 || Convert.ToInt16(Session["OfficeType"]) == 5)
                {
                    FillHTConnectionForSubDivision(Convert.ToInt32(Session["CircleOffice"].ToString()));
                }
                else if (Convert.ToInt16(Session["OfficeType"]) == 3)
                {
                    FillHTConnectionForCategory(Convert.ToInt32(Session["SubDivisionOffice"].ToString()));
                }
                
            }
            else
            {
                Response.Redirect("Login.aspx");
            }
        }
        else
        {
            string passedArgument = Request.Params.Get("__EVENTARGUMENT");
            if (!string.IsNullOrEmpty(passedArgument) && Convert.ToInt32(hdnSubdivision.Value) == 0)
            {

                ddlCircle.SelectedIndex = Convert.ToInt32(passedArgument);
                hdnSubdivision.Value = ddlCircle.SelectedValue;
                FillHTConnectionForSubDivision(Convert.ToInt32(hdnSubdivision.Value));
                lnkHome.Visible = true;
                lnkHome.Text = ddlCircle.SelectedItem.Text;
            }
            else
            {
                if (!string.IsNullOrEmpty(passedArgument))
                {
                    FillHTConnectionForSubDivision(Convert.ToInt32(hdnSubdivision.Value));
                    ScriptManager.RegisterStartupScript(Page, Page.GetType(), Guid.NewGuid().ToString(), "HideLoader();", true);
                }
            }
        }
    }

    protected void lnkHome_Click(object sender, EventArgs e)
    {
        FillHtConnection();
    }

    public String FillHtConnection()
    {
        try
        {
            if (con != null)
            {
                if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                {
                    con.Open();
                }
                //SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);
                SqlCommand cmd = new SqlCommand("BindHTConnGraphChart", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandTimeout = int.MaxValue;
                cmd.Parameters.AddWithValue("@CircleType", Convert.ToInt32(Session["AreaType"].ToString()));
                cmd.Parameters.AddWithValue("@Type", Convert.ToInt32(Session["OfficeType"]));
                SqlDataAdapter adp = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                adp.Fill(ds);

                MaximumConnection = Convert.ToInt32(ds.Tables[0].Compute("MAX(ToatlCon)", string.Empty));

                Dictionary<string, string> _li = new Dictionary<string, string>();
                if (ds.Tables[0].Rows.Count > 0)
                {
                    strData.Append("[");
                    for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                    {
                        strData.Append("{");
                        strData.Append("\"City\":\"" + ds.Tables[0].Rows[i]["fsCircleName"] + "\",");
                        strData.Append("\"RejectCon\":\"" + ds.Tables[0].Rows[i]["RejectCon"] + "\",");
                        strData.Append("\"ApproveCon\":\"" + ds.Tables[0].Rows[i]["ApproveCon"] + "\",");
                        //strData.Append("\"NewConnection\":\"" + ds.Tables[0].Rows[i]["NewConnection"] + "\",");
                        strData.Append("\"ToatlCon\":\"" + ds.Tables[0].Rows[i]["ToatlCon"] + "\"");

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
                    // strData += "['N/A', 0,0,0]";
                }
                ddlCircle.DataSource = ds;
                ddlCircle.DataTextField = "fsCircleName";
                ddlCircle.DataValueField = "fanCircleCode";
                ddlCircle.DataBind();
                lnkHome.Visible = false;
                hdnSubdivision.Value = "0";
                Summary(ds, 0);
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
        return HtConnection = strData.ToString();
    }

    public String FillHTConnectionForSubDivision(int CircleCode)
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            SqlCommand cmd = new SqlCommand("BindHTConnGraphChartSubDivWise", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add("@Circle", SqlDbType.Int).Value = CircleCode;
            cmd.CommandTimeout = int.MaxValue;
            cmd.ExecuteNonQuery();
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            adp.Fill(ds);

            MaximumConnection = MaximumConnection = Convert.ToInt32(ds.Tables[0].Compute("MAX(ToatlCon)", string.Empty))+10;//Convert.ToInt32(ds.Tables[0].Compute("MAX(ToatlCon)", string.Empty));       // Set Graph Vertical Axis Max Value (For Then Time Being)

            Dictionary<string, string> _li = new Dictionary<string, string>();
            if (ds.Tables[0].Rows.Count > 0)
            {
                strData.Append("[");
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    strData.Append("{");
                    strData.Append("\"City\":\"" + ds.Tables[0].Rows[i]["SubDiv"] + "\",");
                    strData.Append("\"RejectCon\":\"" + ds.Tables[0].Rows[i]["RejectCon"] + "\",");
                    strData.Append("\"ApproveCon\":\"" + ds.Tables[0].Rows[i]["ApproveCon"] + "\",");
                    //strData.Append("\"NewConnection\":\"" + ds.Tables[0].Rows[i]["NewConnection"] + "\",");
                    strData.Append("\"ToatlCon\":\"" + ds.Tables[0].Rows[i]["ToatlCon"] + "\"");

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
        return HtConnection = strData.ToString();
    }

    public String FillHTConnectionForCategory(int Subdivision)
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            SqlCommand cmd = new SqlCommand("BindHTConnGraphChartCategoryWise", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add("@Subdiv", SqlDbType.Int).Value = Subdivision;
            cmd.CommandTimeout = int.MaxValue;
            cmd.ExecuteNonQuery();
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            adp.Fill(ds);

            MaximumConnection = MaximumConnection = Convert.ToInt32(ds.Tables[0].Compute("MAX(ToatlCon)", string.Empty)) + 10;//Convert.ToInt32(ds.Tables[0].Compute("MAX(ToatlCon)", string.Empty));       // Set Graph Vertical Axis Max Value (For Then Time Being)

            Dictionary<string, string> _li = new Dictionary<string, string>();
            if (ds.Tables[0].Rows.Count > 0)
            {
                strData.Append("[");
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    strData.Append("{");
                    strData.Append("\"City\":\"" + ds.Tables[0].Rows[i]["CategoryConnection"] + "\",");
                    strData.Append("\"RejectCon\":\"" + ds.Tables[0].Rows[i]["RejectCon"] + "\",");
                    strData.Append("\"ApproveCon\":\"" + ds.Tables[0].Rows[i]["ApproveCon"] + "\",");                    
                    strData.Append("\"ToatlCon\":\"" + ds.Tables[0].Rows[i]["ToatlCon"] + "\"");
                    strData.Append("},");
                }
                strData.Remove(strData.Length - 1, 1);
                strData.Append("]");
                CircleName = "'Category'";
            }
            else
            {
                CircleName = "'Category'";
                strData.Append("[{}]");
            }
          //  Summary(ds, 1);
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            con.Close();
        }
        return HtConnection = strData.ToString();
    }


    protected void Summary(DataSet ds, int firstTime)
    {

        StringBuilder PrintDiv = new StringBuilder();
        PrintDiv.Append("<div id='dvDefaulterDetail' style='float:left; width:49%'>");
        //PrintDiv.Append("<div >");
        PrintDiv.Append("<table width='100%' class='table table-bordered table-striped table-hover table-hover' >");
        PrintDiv.Append("<tr><td colspan='6'><span style='margin-left:250px; font-weight:bold; font-size:17px'>New Connection</span></td></tr>");
        PrintDiv.Append("<tr class='warning'>");
        PrintDiv.Append("<td style='width:30px;'><b>Circle</b></td>");
        //PrintDiv.Append("<td><b>Total Connection</b></td>");
        PrintDiv.Append("<td style='width:30px;'>" + "<b>" + "Total Connection   " + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["ToatlCon"])) + ")" + "</b>" + "</td>");
        // PrintDiv.Append("<td>" + "<b>" + "Processing Connection" + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["NewConnection"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td style='width:30px;'>" + "<b>" + "Release  " + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["ApproveCon"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td style='width:30px;'>" + "<b>" + "Approved  " + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["Approved"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td style='width:30px;'>" + "<b>" + "Demand Notice Issue  " + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["DemandNoticeIssue"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td style='width:30px;'>" + "<b>" + "Rejected  " + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["RejectCon"])) + ")" + "</b>" + "</td>");
        //PrintDiv.Append("<td><b>New Connection</b></td>");
        //PrintDiv.Append("<td><b>Approved Connection</b></td>");
        //PrintDiv.Append("<td><b>Rejected Connection</b></td>");
        PrintDiv.Append("</tr>");

        if (ds.Tables[0].Rows.Count > 0)
        {
            for (int k = 0; k < ds.Tables[0].Rows.Count; k++)
            {

                if (firstTime == 0)
                {
                    PrintDiv.Append("<tr>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["fsCircleName"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["ToatlCon"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["ApproveCon"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["Approved"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["DemandNoticeIssue"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["RejectCon"] + "</td>");
                    PrintDiv.Append("</tr>");
                }
                else
                {
                    PrintDiv.Append("<tr>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["SubDiv"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["ToatlCon"] + "</td>");
                    //PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["NewConnection"] + "</td>");//strData.Append("\"NewConnection\":\"" + ds.Tables[0].Rows[i]["NewConnection"] + "\",");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["ApproveCon"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["Approved"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["DemandNoticeIssue"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["RejectCon"] + "</td>");
                    PrintDiv.Append("</tr>");
                }
            }
        }
        else
        {
            PrintDiv.Append("<tr>");
            PrintDiv.Append("<td colspan='4'><b><span style='margin-left:500px;'>No Record found.</span></b></td>");
            PrintDiv.Append("</tr>");
        }


        PrintDiv.Append("</table>");
        //PrintDiv.Append("</div>");
        PrintDiv.Append("</div>");


        //PrintDiv.Append("<div style='text-align: center; padding-left: 14px; margin: 20px 20px 10px;' class='alert-block alert-Msg><span id='lblTile1'>New Connection Area By Application Type</span></div>");
        PrintDiv.Append("<div id='dvDefaulterDetail1' style='float:right; width:49%'>");
        //PrintDiv.Append("<div >");
        PrintDiv.Append("<table width='100%' class='table table-bordered table-striped table-hover table-hover' >");
        PrintDiv.Append("<tr><td colspan='6'><span style='margin-left:210px; font-weight:bold; font-size:17px'>New Connection Category Wise</span></td></tr>");
        PrintDiv.Append("<tr class='warning'>");
        PrintDiv.Append("<td style='width:30px;'><b>CategoryType</b></td>");
        //PrintDiv.Append("<td><b>Total Connection</b></td>");
        PrintDiv.Append("<td style='width:30px;'>" + "<b>" + "Total Connection   " + "(Total:" + ds.Tables[1].AsEnumerable().Sum(row => Convert.ToDecimal(row["ToatlConByCategoryConnection"])) + ")" + "</b>" + "</td>");
        // PrintDiv.Append("<td>" + "<b>" + "Processing Connection" + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["NewConnection"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td style='width:30px;'>" + "<b>" + "Release  " + "(Total:" + ds.Tables[1].AsEnumerable().Sum(row => Convert.ToDecimal(row["ApproveConByCategoryConnection"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td style='width:30px;'>" + "<b>" + "Approved  " + "(Total:" + ds.Tables[1].AsEnumerable().Sum(row => Convert.ToDecimal(row["ApprovedByCategoryConnection"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td style='width:30px;'>" + "<b>" + "Demand Notice Issue  " + "(Total:" + ds.Tables[1].AsEnumerable().Sum(row => Convert.ToDecimal(row["DemandNoticeIssueByCategoryConnection"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td style='width:30px;'>" + "<b>" + "Rejected  " + "(Total:" + ds.Tables[1].AsEnumerable().Sum(row => Convert.ToDecimal(row["RejectConByCategoryConnection"])) + ")" + "</b>" + "</td>");
        //PrintDiv.Append("<td><b>New Connection</b></td>");
        //PrintDiv.Append("<td><b>Approved Connection</b></td>");
        //PrintDiv.Append("<td><b>Rejected Connection</b></td>");
        PrintDiv.Append("</tr>");

        if (ds.Tables[1].Rows.Count > 0)
        {
            for (int k = 0; k < ds.Tables[1].Rows.Count; k++)
            {

                if (firstTime == 0)
                {
                    PrintDiv.Append("<tr>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["NewConnReConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["ToatlConByCategoryConnection"] + "</td>");
                    //PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["NewConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["ApproveConByCategoryConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["ApprovedByCategoryConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["DemandNoticeIssueByCategoryConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["RejectConByCategoryConnection"] + "</td>");
                    PrintDiv.Append("</tr>");
                }
                else
                {
                    PrintDiv.Append("<tr>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["NewConnReConnection"] + "</td>");
                    //PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["SubDiv"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["ToatlConByCategoryConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["ApproveConByCategoryConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["ApprovedByCategoryConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["DemandNoticeIssueByCategoryConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[1].Rows[k]["RejectConByCategoryConnection"] + "</td>");
                    PrintDiv.Append("</tr>");
                }
            }
        }
        else
        {
            PrintDiv.Append("<tr>");
            PrintDiv.Append("<td colspan='4'><b><span style='margin-left:500px;'>No Record found.</span></b></td>");
            PrintDiv.Append("</tr>");
        }


        PrintDiv.Append("</table>");
        //PrintDiv.Append("</div>");
        PrintDiv.Append("</div>");
        ConsumptionDefaulterSummary = PrintDiv.ToString();
    }
}