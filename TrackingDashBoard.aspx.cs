using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using DatabaseLayer.Conn;
using System.Data;
using System.Text;

public partial class TrackingDashBoard : System.Web.UI.Page
{
    public String HtConnection = string.Empty;
    public String CircleName = string.Empty;
    public string ConsumptionDefaulterSummary = string.Empty;
    public Int32 MaximumConnection = 0;
    StringBuilder strData = new StringBuilder();

    SqlConnection con = null;//new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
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


            hdnCircleCode.Value = Session["CircleOffice"].ToString();
            hdnDivisionCode.Value = Session["DivisonOffice"].ToString();
            hdnSubDivisionCode.Value = Session["SubDivisionOffice"].ToString();
            hdnCompCode.Value = Session["CmpCode"].ToString();
            if (!IsPostBack)
            {
                hdnType.Value = Session["OfficeTypeCode"].ToString();
                FillHtConnection();
            }
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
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
               // SqlCommand cmd = new SqlCommand("TrackingDashBoardHTConnGraphChart", con);

                SqlCommand cmd = new SqlCommand("BindHTConnGraphChart", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandTimeout = int.MaxValue;
                cmd.Parameters.AddWithValue("@CircleType", Session["AreaType"]);
                //cmd.Parameters.AddWithValue("@CircleType", Session["AreaType"]);
                SqlDataAdapter adp = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                adp.Fill(ds);

                MaximumConnection = Convert.ToInt32(ds.Tables[0].Compute("MAX(ToatlCon)", string.Empty));       // Set Graph Vertical Axis Max Value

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
                //lnkHome.Visible = false;
                //hdnSubdivision.Value = "0";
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

    protected void Summary(DataSet ds, int firstTime)
    {

        StringBuilder PrintDiv = new StringBuilder();
        PrintDiv.Append("<div id='dvDefaulterDetail'>");
        PrintDiv.Append("<div >");
        PrintDiv.Append("<table width='50%' class='table table-bordered table-condensed table-hover table-design' >");
        PrintDiv.Append("<tr class='warning'>");
        PrintDiv.Append("<td><b>Circle</b></td>");
        //PrintDiv.Append("<td><b>Total Connection</b></td>");
        PrintDiv.Append("<td>" + "<b>" + "Total Connection" + "(Sum:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["ToatlCon"])) + ")" + "</b>" + "</td>");
        //PrintDiv.Append("<td>" + "<b>" + "Processing Connection" + "(Sum:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["NewConnection"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td>" + "<b>" + "Approved Connection" + "(Sum:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["ApproveCon"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td>" + "<b>" + "Rejected Connection" + "(Sum:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["RejectCon"])) + ")" + "</b>" + "</td>");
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
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["NewConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["ApproveCon"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["RejectCon"] + "</td>");
                    PrintDiv.Append("</tr>");
                }
                else
                {
                    PrintDiv.Append("<tr>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["SubDiv"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["ToatlCon"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["NewConnection"] + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["ApproveCon"] + "</td>");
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
        PrintDiv.Append("</div>");
        PrintDiv.Append("</div>");
        ConsumptionDefaulterSummary = PrintDiv.ToString();
    }
}