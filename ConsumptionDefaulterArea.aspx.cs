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

public partial class ConsumptionDefaulterArea : System.Web.UI.Page
{
    public String strDefaulter = string.Empty;
    StringBuilder strData = new StringBuilder();
    public String CounsumptionAreaWithCategory = string.Empty;
    public String BillUnit = string.Empty;    
    public String CircleName = string.Empty;
    public string ConsumptionDefaulterSummary = string.Empty;
    public int MaxValue = 0;
    public int MinMumValue = 0;
    
    public int unitinterval = 1;
    SqlConnection con = null;
    SqlCommand cmd;
    protected void Page_Load(object sender, EventArgs e)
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


        if (!IsPostBack)
        {
            
            fillcategory();
            FillTotalNoOfDefaulterByCircle(Convert.ToInt32(ddlCategory.SelectedValue));
            
        }
        else
        {
            string passedArgument = Request.Params.Get("__EVENTARGUMENT");
            if (!string.IsNullOrEmpty(passedArgument) && hdnCirclevalue.Value == "0")
            {
                ddlCircle.SelectedIndex = Convert.ToInt32(passedArgument);          
                hdnCirclevalue.Value = ddlCircle.SelectedValue;
                FillTotalNoOfSubdivisionDefaulterByCircleCode(Convert.ToInt32(ddlCircle.SelectedValue), Convert.ToInt32(ddlCategory.SelectedValue));
                lnkHome.Visible = true;
                lnkHome.Text = "Home";
            }
            else
            {
                if (!string.IsNullOrEmpty(passedArgument))
                {
                    FillTotalNoOfSubdivisionDefaulterByCircleCode(Convert.ToInt32(hdnCirclevalue.Value), Convert.ToInt32(ddlCategory.SelectedValue));
                    ScriptManager.RegisterStartupScript(Page, Page.GetType(), Guid.NewGuid().ToString(), "HideLoader();", true);
                }
            }
        }
    }
    protected void lnkHome_Click(object sender, EventArgs e)
    {
        FillTotalNoOfDefaulterByCircle(Convert.ToInt32(ddlCategory.SelectedValue));
    }
    protected void lnkCircle_Click(object sender, EventArgs e)
    {
        FillTotalNoOfSubdivisionDefaulterByCircleCode(Convert.ToInt32(hdnCirclevalue.Value), Convert.ToInt32(ddlCategory.SelectedValue));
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

    public String FillTotalNoOfDefaulterByCircle(int category)
    {
        try
        {
            if (con != null)
            {
                if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                    con.Open();
                
                SqlCommand cmd = new SqlCommand("GetConsumptionAreaForMD", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandTimeout = int.MaxValue;
                cmd.Parameters.Add("@AreaType", SqlDbType.Int).Value = Session["AreaType"]; // Pass this parameter in sp
                cmd.Parameters.Add("@category", SqlDbType.Int).Value = category;
                                
                SqlDataAdapter adp = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                adp.Fill(ds);
                CounsumptionAreaWithCategory = "'Consumption Area" + "(" + ddlCategory.SelectedItem.Text + ")'";
                if (ds.Tables[0].Rows.Count > 0)
                {
                    strData.Append("[");
                    MaxValue = Convert.ToInt32(ds.Tables[0].AsEnumerable().Max(row => row["BillUnit"]));

                    string createUnitInterval = string.Empty;
                    BillUnit = "Bill Unit";
                   if (MaxValue > 1000 && MaxValue < 10000)
                    {
                        createUnitInterval = "2000";

                    }
                    else if (MaxValue > 10000 && MaxValue < 100000)
                    {
                        createUnitInterval = "5000";
                        BillUnit = "'Bill Unit in Thousands'";

                    }
                   else if (MaxValue > 100000)
                   {
                       createUnitInterval = "1000";
                       MaxValue = Convert.ToInt32(MaxValue / 100000);
                       BillUnit = "'Bill Unit in Lakhs'";
                   }

                    //else if (MaxValue > 100000 && MaxValue < 1000000)
                    //{

                    //    createUnitInterval = "20000";
                    //    MaxValue = Convert.ToInt32(MaxValue / 1000) + Convert.ToInt32(createUnitInterval);
                    //    BillUnit = "'Bill Unit in Lakh'";

                    //}
                    //else if (MaxValue > 1000000)
                    //{
                    //    createUnitInterval = "20000";
                    //    MaxValue = Convert.ToInt32(MaxValue / 10000) + Convert.ToInt32(createUnitInterval);
                    //    BillUnit = "'Bill Unit in Lakh'";

                    //}

                    unitinterval = Convert.ToInt32(createUnitInterval);
                    for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                    {
                        string netamount = string.Empty;
                        if (Convert.ToDecimal(ds.Tables[0].Rows[i]["BillUnit"].ToString()) > 100000)
                        {
                            decimal dc = Convert.ToDecimal(ds.Tables[0].Rows[i]["BillUnit"].ToString()) / 100000;
                            netamount = Math.Round(dc, 2) + " Lakhs";
                        }
                        else
                        {
                            netamount = ds.Tables[0].Rows[i]["BillUnit"].ToString();

                        }
                        strData.Append("{");
                        strData.Append("\"City\":\"" + ds.Tables[0].Rows[i]["fsCircleName"] + " (" + "C:" + ds.Tables[0].Rows[i]["TotalCOnsumer"] + " )" + "\",");//
                        strData.Append("\"Percenty\":\"" + ds.Tables[0].Rows[i]["Percenty"] + "\",");
                        strData.Append("\"BillUnit\":\"" + netamount + "\"");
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
                lnkHome.Visible = false; ;
                hdnCirclevalue.Value = "0";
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
        return strDefaulter = strData.ToString();
    }

    public String FillTotalNoOfSubdivisionDefaulterByCircleCode(int CircleCode, int category)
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
         
            //SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);
            SqlCommand cmd = new SqlCommand("GetConsumptionAreaForMDByCircleCode", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add("@CircleCode", SqlDbType.Int).Value = CircleCode;
            cmd.Parameters.Add("@category", SqlDbType.Int).Value = category;
            cmd.CommandTimeout = int.MaxValue;         
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            adp.Fill(ds);
            CounsumptionAreaWithCategory = "'Consumption Area" + "(" + ddlCategory.SelectedItem.Text + ")'";
            if (ds.Tables.Count > 0)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    strData.Append("[");

                    MaxValue = Convert.ToInt32(ds.Tables[0].AsEnumerable().Max(row => row["BillUnit"]));
                    string createUnitInterval = string.Empty;
                    BillUnit = "Bill Unit";
                    if (MaxValue < 100)
                    {
                        createUnitInterval = "10";
                    }
                    else if (MaxValue > 100 && MaxValue < 1000)
                    {
                        createUnitInterval = "100";

                    }
                    else if (MaxValue > 1000 && MaxValue < 10000)
                    {
                        createUnitInterval = "2000";

                    }
                    else if (MaxValue > 10000 && MaxValue < 100000)
                    {
                        createUnitInterval = "5000";
                        BillUnit = "'Bill Unit in Thousands'";

                    }                    
                    else if (MaxValue > 100000)
                    {
                        MaxValue = Convert.ToInt32(MaxValue / 100000);
                        createUnitInterval = (MaxValue / 10).ToString();
                        MaxValue = MaxValue + 100;
                        if (Convert.ToInt32(createUnitInterval) < 50)
                        {
                            createUnitInterval = "50";
                        }
                        else if (Convert.ToInt32(createUnitInterval) > 50 && Convert.ToInt32(createUnitInterval) <= 100)
                        {
                            createUnitInterval = "100";
                        }
                        else if (Convert.ToInt32(createUnitInterval) > 100 && Convert.ToInt32(createUnitInterval) <= 1000)
                        {
                            createUnitInterval = "1000";
                        }
                        else if (Convert.ToInt32(createUnitInterval) > 1000 && Convert.ToInt32(createUnitInterval) <= 100000)
                        {
                            createUnitInterval = "1500";
                        }

                       // createUnitInterval = "20000";
                       // MaxValue = Convert.ToInt32(MaxValue / 10000) + Convert.ToInt32(createUnitInterval);
                        BillUnit = "'Bill Unit in Lakh'";

                    }

                    unitinterval = Convert.ToInt32(createUnitInterval);

                    for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                    {
                        string netamount = string.Empty;
                        if (Convert.ToDecimal(ds.Tables[0].Rows[i]["BillUnit"].ToString()) > 100000)
                        {
                            decimal dc = Convert.ToDecimal(ds.Tables[0].Rows[i]["BillUnit"].ToString()) / 100000;
                            netamount = Math.Round(dc, 2) + " Lakhs";
                        }
                        else
                        {
                            decimal dc = Convert.ToDecimal(ds.Tables[0].Rows[i]["BillUnit"].ToString()) / 100000;
                            netamount = Math.Round(dc, 2) + " Lakhs";
                            //netamount = ds.Tables[0].Rows[i]["BillUnit"].ToString()/100000;

                        }
                        strData.Append("{");
                        strData.Append("\"City\":\"" + ds.Tables[0].Rows[i]["fsSubDivName"] + " (" + "C:" + ds.Tables[0].Rows[i]["TotalCOnsumer"] + " )" + "\",");//
                        strData.Append("\"Percenty\":\"" + ds.Tables[0].Rows[i]["Percenty"] + "\",");
                        strData.Append("\"BillUnit\":\"" + netamount + "\"");
                        strData.Append("},");
                    }

                    strData.Remove(strData.Length - 1, 1);
                    strData.Append("]");
                    CircleName = "'SubDivision'";

                    ddlSubdivision.DataSource = ds;
                    ddlSubdivision.DataTextField = "fsSubDivName";
                    ddlSubdivision.DataValueField = "fanSubDivCode";
                    ddlSubdivision.DataBind();

                    Summary(ds, 1);
                }
                else
                {
                    CircleName = "'SubDivision'";
                    strData.Append("[{}]");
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
        return strDefaulter = strData.ToString();
    }

    protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (Convert.ToInt32(hdnCirclevalue.Value) != 0)
        {
            FillTotalNoOfSubdivisionDefaulterByCircleCode(Convert.ToInt32(hdnCirclevalue.Value), Convert.ToInt32(ddlCategory.SelectedValue));
        }
        else
        {
            FillTotalNoOfDefaulterByCircle(Convert.ToInt32(ddlCategory.SelectedValue));
        }
    }

    protected void Summary(DataSet ds, int firstTime)
    {
        StringBuilder PrintDiv = new StringBuilder();
        String _amountInLakhs = string.Empty;
        if (ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["BillUnit"])) > 100000)
        {
            _amountInLakhs = Math.Round(ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["BillUnit"])) / 100000, 2) + "Lakh";
        }
        else
        {
            //_amountInLakhs = Math.Round(ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["BillUnit"])), 2).ToString();
            _amountInLakhs = Math.Round(ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["BillUnit"])) / 100000, 2) + "Lakh";
        }
        PrintDiv.Append("<div id='dvDefaulterDetail'>");
        PrintDiv.Append("<div >");
        PrintDiv.Append("<table width='100%' class='table table-bordered table-striped table-hover table-hover' >");
        PrintDiv.Append("<tr class='warning'>");
        PrintDiv.Append("<td><b>Consumption Area</b></td>");
        //PrintDiv.Append("<td><b>Percentage(%)</b></td>");
        PrintDiv.Append("<td><b>Bill Unit" + "(Total:" + _amountInLakhs + ")" + "</b>" + "</td>");
        PrintDiv.Append("<td><b>Consumer" + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["TotalCOnsumer"])) + ")" + "</b>" + "</td>");
        PrintDiv.Append("</tr>");
        if (ds.Tables[0].Rows.Count > 0)
        {
            for (int k = 0; k < ds.Tables[0].Rows.Count; k++)
            {
                string netamount = string.Empty;
                if (Convert.ToDecimal(ds.Tables[0].Rows[k]["BillUnit"].ToString()) > 100000)
                {
                    decimal dc = Convert.ToDecimal(ds.Tables[0].Rows[k]["BillUnit"].ToString()) / 100000;
                    netamount = Math.Round(dc, 2) + " Lakhs";
                }
                else
                {
                    decimal dc = Convert.ToDecimal(ds.Tables[0].Rows[k]["BillUnit"].ToString()) / 100000;
                    netamount = Math.Round(dc, 2) + " Lakhs";
                }
                if (firstTime == 0)
                {
                    PrintDiv.Append("<tr>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["fsCircleName"] + "</td>");
                    //PrintDiv.Append("<td>" + Math.Round( Convert.ToDecimal(ds.Tables[0].Rows[k]["Percenty"].ToString()),1,MidpointRounding.ToEven) + "</td>");
                    PrintDiv.Append("<td>" + netamount + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["TotalCOnsumer"] + "</td>");
                    PrintDiv.Append("</tr>");
                    //" + "(Total:" + ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["NoOfCons"])) + ")" + "</b>" + "</td>");
                }
                else
                {
                    PrintDiv.Append("<tr>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["fsSubDivName"] + "</td>");
                    //PrintDiv.Append("<td>" + Math.Round(Convert.ToDecimal(ds.Tables[0].Rows[k]["Percenty"]), 1, MidpointRounding.ToEven) + "</td>");
                    PrintDiv.Append("<td>" + netamount + "</td>");
                    PrintDiv.Append("<td>" + ds.Tables[0].Rows[k]["TotalCOnsumer"] + "</td>");
                    PrintDiv.Append("</tr>");
                }


            }

        }
        else
        {
            PrintDiv.Append("<tr>");
            PrintDiv.Append("<td colspan='3'><b><span style='margin-left:500px;'>No Record found.</span></b></td>");
            PrintDiv.Append("</tr>");
        }
        PrintDiv.Append("</table>");
        PrintDiv.Append("</div>");
        PrintDiv.Append("</div>");
        ConsumptionDefaulterSummary = PrintDiv.ToString();
    }
}