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

public partial class DashBoard : System.Web.UI.Page
{
    public String strData = string.Empty;
    public string ConsumptionDetailGraph = string.Empty;
    SqlConnection con = null;//new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            con = dbConnection.GetConnection();
            if (Request.QueryString.Keys.Count > 0)
            {
                Session["CircleIDTEmp"] = Request.QueryString["CircleId"];
                DataSet dsConnection = new DataSet();
                SqlCommand cmd = new SqlCommand("GetConnecitonStrinDetailDetail", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandTimeout = Int32.MaxValue;
                cmd.Parameters.AddWithValue("@CircleID", Convert.ToInt32(Request.QueryString["CircleId"].ToString()));
                cmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(HttpContext.Current.Session["Areatype"].ToString()));
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dsConnection);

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
                hdnType.Value = Session["OfficeType"].ToString();
                hdnUserCode.Value = Session["SerialCode"].ToString();
                BindCircleSubDiv();
                fillcategory();
                BindGroup();
                FillDashBoardGrahData(Convert.ToInt32(ddlCircle.SelectedValue), Convert.ToInt32(ddlDivision.SelectedValue), Convert.ToInt32(ddlSubDivision.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue));
                ConsumptionDetail(Convert.ToInt32(ddlCircle.SelectedValue), Convert.ToInt32(ddlDivision.SelectedValue), Convert.ToInt32(ddlSubDivision.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlGroupMain.SelectedValue), Convert.ToInt32(ddlCategoryMain.SelectedValue));
            }
            else
            {
                hdnType.Value = Session["OfficeType"].ToString();
                hdnUserCode.Value = Session["SerialCode"].ToString();
                //BindCircleSubDiv();
                //BindGroup();
                //FillDashBoardGrahData(Convert.ToInt32(ddlCircle.SelectedValue), Convert.ToInt32(ddlDivision.SelectedValue), Convert.ToInt32(ddlSubDivision.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue));
                //ConsumptionDetail(Convert.ToInt32(ddlCircle.SelectedValue), Convert.ToInt32(ddlDivision.SelectedValue), Convert.ToInt32(ddlSubDivision.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlGroupMain.SelectedValue), Convert.ToInt32(ddlCategoryMain.SelectedValue));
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
                        ddlDivision.Enabled = false;
                    }
                    if (dsData.Tables[2].Rows.Count > 0)
                    {
                        ddlSubDivision.DataSource = dsData.Tables[2];
                        ddlSubDivision.DataValueField = "fanSubDivCode";
                        ddlSubDivision.DataTextField = "fsSubDivName";
                        ddlSubDivision.DataBind();
                        ddlSubDivision.SelectedIndex = 0;
                        ddlSubDivision.Enabled = false;
                    }

                    if (Request.QueryString["DistId"] != null)
                    {
                        ddlSubDivision.SelectedValue = Request.QueryString["DistId"].ToString();
                    }
                    else
                    {
                        if (ddlSubDivision.Items.Count > 0)
                        {
                            ddlSubDivision.SelectedValue = Session["SubDivisionOffice"].ToString();
                        }
                        else
                        {
                            ddlSubDivision.Items.Insert(0, new ListItem("-", "0"));
                            ddlSubDivision.SelectedItem.Value = "0";
                        }
                    }
                    FillMeterCircle(dsData);    // BindCircle for Popup Meter Wise Status Report
                }
                else
                {
                    if (Request.QueryString["DistId"] != null)
                    {
                        ddlCircle.Items.Insert(0, new ListItem("ALL", "0"));
                        ddlCircle.SelectedItem.Value = "0";

                        ddlDivision.Items.Insert(0, new ListItem("ALL", "0"));
                        ddlDivision.SelectedItem.Value = "0";

                        ddlSubDivision.Items.Insert(0, new ListItem("ALL", "0"));
                        ddlSubDivision.SelectedItem.Value = "0";
                    }
                    else
                    {
                        ddlSubDivision.SelectedValue = Session["SubDivisionOffice"].ToString() == "" ? "0" : Session["SubDivisionOffice"].ToString();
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
    // Cycle Wise Defaulter Comparision [Bar Graph]
    public String FillDashBoardGrahData(int CircleId, int DivisionId, int SubDivisionId, int Cycle)
    {
        try
        {
            DataSet ds = new DataSet();
            if (hdnSearchType.Value.Contains("1") && !string.IsNullOrEmpty(hdnStartDate.Value) && !string.IsNullOrEmpty(hdnLastdate.Value))
            {
                SqlParameter[] Params =  { 			
                                        new SqlParameter("@CircleCode",CircleId),
                                        new SqlParameter("@DivCode",DivisionId),
                                        new SqlParameter("@SubDiv",SubDivisionId),
                                        new SqlParameter("@FromDate",DateTime.ParseExact(hdnStartDate.Value, "dd/MM/yyyy", CultureInfo.InvariantCulture).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture)),
                                        new SqlParameter("@ToDate",DateTime.ParseExact(hdnLastdate.Value, "dd/MM/yyyy", CultureInfo.InvariantCulture).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture)),
                                        new SqlParameter("@GroupCode",ddlGroupMain.SelectedValue)
                                         // new SqlParameter("@CycleCode",ddlCategoryMain.SelectedValue)
			};
                ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetMainGraphDasboardDateWise", Params);
            }
            else
            {
                SqlParameter[] Params =  { 			
                                        new SqlParameter("@CircleCode",CircleId),
                                        new SqlParameter("@DivCode",DivisionId),
                                        new SqlParameter("@SubDiv",SubDivisionId),
                                        new SqlParameter("@CycleCode",Cycle),
                                        new SqlParameter("@GroupCode",ddlGroupMain.SelectedValue)
                                         // new SqlParameter("@CycleCode",ddlCategoryMain.SelectedValue)
			};
                ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetMainGraphDasboard", Params);
            }
            if (ds.Tables[0].Rows.Count > 0)
            {
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    strData += "['" + ds.Tables[0].Rows[i]["fsBCName"] + "', " + ds.Tables[0].Rows[i]["LastNoofDefaulter"] + "," + ds.Tables[0].Rows[i]["CurrentNoofDefaulter"] + "],";
                }

                strData = strData.TrimEnd(',');
            }
            else
            {
                strData += "['No Data', 0,0]";

            }

            return strData;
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
    // Meter Wise Detail  [Pie Chart]
    public void ConsumptionDetail(int CircleId, int DivisionId, int SubDivisionId, int Cycle, int GroupCode, int Category)
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            DataSet ds = new DataSet();
            if (hdnSearchType.Value.Contains("1") && !string.IsNullOrEmpty(hdnStartDate.Value) && !string.IsNullOrEmpty(hdnLastdate.Value))
            {
                SqlParameter[] Params = 
			                            { 			
                                            new SqlParameter("@SubDiv",SubDivisionId),
                                            new SqlParameter("@CircleCode",CircleId),
                                            new SqlParameter("@DivCode",DivisionId),
                                            new SqlParameter("@FromDate",DateTime.ParseExact(hdnStartDate.Value, "dd/MM/yyyy", CultureInfo.InvariantCulture).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture)),
                                            new SqlParameter("@ToDate",DateTime.ParseExact(hdnLastdate.Value, "dd/MM/yyyy", CultureInfo.InvariantCulture).ToString("dd/MM/yyyy", CultureInfo.InvariantCulture)),
                                            new SqlParameter("@GroupCode",GroupCode),
                                            new SqlParameter("@Cat",Category)
			};
                ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetConsumptionGraphDashboardNewDateWise", Params);
            }
            else
            {
                SqlParameter[] Params = 
			                            { 			
                                            new SqlParameter("@SubDiv",SubDivisionId),
                                            new SqlParameter("@CircleCode",CircleId),
                                            new SqlParameter("@DivCode",DivisionId),
                                            new SqlParameter("@CycleCode",Cycle),
                                            new SqlParameter("@GroupCode",GroupCode),
                                            new SqlParameter("@Cat",Category)
			                            };
                ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetConsumptionGraphDashboardNew", Params);
            }

            DataTable dt = ds.Tables[0];
            if (ds.Tables[0].Rows.Count > 0)
            {
                if ((ds.Tables[0].Rows[0][1].ToString() != "" || ds.Tables[0].Rows[0][1].ToString() != "0") && (ds.Tables[0].Rows[0][3].ToString() != "" || ds.Tables[0].Rows[0][3].ToString() != "0") && (ds.Tables[0].Rows[0][5].ToString() != "" || ds.Tables[0].Rows[0][5].ToString() != "0") && (ds.Tables[0].Rows[0][7].ToString() != "" || ds.Tables[0].Rows[0][7].ToString() != "0"))
                {
                    for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                    {

                        decimal DM = Convert.ToDecimal(ds.Tables[0].Rows[0][1].ToString() == "" ? 0 : ds.Tables[0].Rows[0][1]);
                        decimal MB = Convert.ToDecimal(ds.Tables[0].Rows[0][3].ToString() == "" ? 0 : ds.Tables[0].Rows[0][3]);
                        decimal GB = Convert.ToDecimal(ds.Tables[0].Rows[0][5].ToString() == "" ? 0 : ds.Tables[0].Rows[0][5]);
                        decimal PL = Convert.ToDecimal(ds.Tables[0].Rows[0][7].ToString() == "" ? 0 : ds.Tables[0].Rows[0][7]);
                        decimal OK = Convert.ToDecimal(ds.Tables[0].Rows[0][9].ToString() == "" ? "0" : ds.Tables[0].Rows[0][9].ToString());
                        decimal SM = Convert.ToDecimal(ds.Tables[0].Rows[0][11].ToString() == "" ? "0" : ds.Tables[0].Rows[0][11].ToString());
                        decimal TM = Convert.ToDecimal(ds.Tables[0].Rows[0][13].ToString() == "" ? "0" : ds.Tables[0].Rows[0][13].ToString());
                        decimal MM = Convert.ToDecimal(ds.Tables[0].Rows[0][15].ToString() == "" ? "0" : ds.Tables[0].Rows[0][15].ToString());
                        decimal LP = Convert.ToDecimal(ds.Tables[0].Rows[0][21].ToString() == "" ? "0" : ds.Tables[0].Rows[0][21].ToString());
                        decimal I = Convert.ToDecimal(ds.Tables[0].Rows[0][24].ToString() == "" ? "0.000" : ds.Tables[0].Rows[0][24].ToString());
                        decimal R = Convert.ToDecimal(ds.Tables[0].Rows[0][26].ToString() == "" ? "0.000" : ds.Tables[0].Rows[0][26].ToString());
                        decimal C = Convert.ToDecimal(ds.Tables[0].Rows[0][28].ToString() == "" ? "0.000" : ds.Tables[0].Rows[0][28].ToString());
                        lblNoOfConsumer.InnerText = " (Tot Con:" + ds.Tables[0].Rows[0][22].ToString() + ", Ok Meter:" + ds.Tables[0].Rows[0][8] + "--" + Math.Round(OK, 2) + "% )";
                        if (DM == 0 && MB == 0 && GB == 0 && PL == 0)
                        {
                            ConsumptionDetailGraph += "['No Data',0.1],['No Data',0.1],['No Data',0.1],['No Data',0.1]";
                        }
                        else
                        {
                            //ConsumptionDetailGraph += "['Defect Meter(" + Math.Round(DM, 2) + "%)'," + ds.Tables[0].Rows[0][0] + "],['Meter Burnt(" + Math.Round(MB, 2) + "%)'," + ds.Tables[0].Rows[0][2] + "],['Glass Broken(" + Math.Round(GB, 2) + "%)'," + ds.Tables[0].Rows[0][4] + "],['Premissed Lock(" + Math.Round(PL, 2) + "%)'," + ds.Tables[0].Rows[0][6] + "],['S(" + Math.Round(SM, 2) + "%)'," + ds.Tables[0].Rows[0][10] + "],['T(" + Math.Round(TM, 2) + "%)'," + ds.Tables[0].Rows[0][12] + "],['M(" + Math.Round(MM, 2) + "%)'," + ds.Tables[0].Rows[0][14] + "],";
                            ConsumptionDetailGraph += "['Defect Meter(" + Math.Round(DM, 2) + "%)'," + ds.Tables[0].Rows[0][0] + "],['Meter Burnt(" + Math.Round(MB, 2) + "%)'," + ds.Tables[0].Rows[0][2] + "],['Glass Broken(" + Math.Round(GB, 2) + "%)'," + ds.Tables[0].Rows[0][4] + "],['Locked(" + Math.Round(PL, 2) + "%)'," + ds.Tables[0].Rows[0][6] + "],['Not In Site(" + Math.Round(SM, 2) + "%)'," + ds.Tables[0].Rows[0][10] + "],['T & M(" + Math.Round(TM, 2) + "%)'," + ds.Tables[0].Rows[0][12] + "],['No Reading(" + Math.Round(LP, 2) + "%)'," + ds.Tables[0].Rows[0][20] + "],['I-Code(" + Math.Round(I, 2) + "%)'," + ds.Tables[0].Rows[0][23] + "],['R-Code(" + Math.Round(R, 2) + "%)'," + ds.Tables[0].Rows[0][25] + "],['C-Code(" + Math.Round(C, 2) + "%)'," + ds.Tables[0].Rows[0][27] + "],['Other(" + Math.Round(MM, 2) + "%)'," + ds.Tables[0].Rows[0][14] + "],";
                        }
                        //ConsumptionDetailGraph += "['Defect Meter(" + Math.Round(DM, 2) + "%)'," + ds.Tables[0].Rows[0][0] + "],['Meter Burnt(" + Math.Round(MB, 2) + "%)'," + ds.Tables[0].Rows[0][2] + "],['Glass Broken(" + Math.Round(GB, 2) + "%)'," + ds.Tables[0].Rows[0][4] + "],['Premissed Lock(" + Math.Round(PL, 2) + "%)'," + ds.Tables[0].Rows[0][6] + "],";
                    }
                    ConsumptionDetailGraph = ConsumptionDetailGraph.TrimEnd(',');
                }
                else
                {
                    ConsumptionDetailGraph += "['No Data',0.1],['No Data',0.1],['No Data',0.1],['No Data',0.1]";
                    //ConsumptionDetailGraph += "['Defect Meter',0],['Meter Burnt',0],['Glass Broken',0],['Premissed Lock',0]";
                }

            }
            else
            {
                ConsumptionDetailGraph += "['No Data',0.1],['No Data',0.1],['No Data',0.1],['No Data',0.1]";
                //ConsumptionDetailGraph += "['Defect Meter',0],['Meter Burnt',0],['Glass Broken',0],['Premissed Lock',0]";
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
        string hdnvalue = hdnSearchType.Value;
        FillDashBoardGrahData(Convert.ToInt32(ddlCircle.SelectedValue), Convert.ToInt32(ddlDivision.SelectedValue), Convert.ToInt32(ddlSubDivision.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue));// Cycle Wise Defaulter Comparision [Bar Graph]
        ConsumptionDetail(Convert.ToInt32(ddlCircle.SelectedValue), Convert.ToInt32(ddlDivision.SelectedValue), Convert.ToInt32(ddlSubDivision.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlGroupMain.SelectedValue), Convert.ToInt32(ddlCategoryMain.SelectedValue));// Meter Wise Detail  [Pie Chart]
    }
    protected void ddlCategoryMain_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlCategoryMain.SelectedValue == "0")
        {
            ddlGroupMain.Items.Clear();
            ddlGroupMain.Items.Insert(0, new ListItem("ALL", "0"));
            ddlGroupMain.SelectedValue = "0";
            ddlGroupMain.DataBind();
        }
        else
        {
            BindGroup();
        }
        FillDashBoardGrahData(Convert.ToInt32(ddlCircle.SelectedValue), Convert.ToInt32(ddlDivision.SelectedValue), Convert.ToInt32(ddlSubDivision.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue));// Cycle Wise Defaulter Comparision [Bar Graph]
        ConsumptionDetail(Convert.ToInt32(ddlCircle.SelectedValue), Convert.ToInt32(ddlDivision.SelectedValue), Convert.ToInt32(ddlSubDivision.SelectedValue), Convert.ToInt32(ddlCycle.SelectedValue), Convert.ToInt32(ddlGroupMain.SelectedValue), Convert.ToInt32(ddlCategoryMain.SelectedValue));// Meter Wise Detail  [Pie Chart]
    }
    /// <summary>
    /// Bind Group
    /// </summary>
    public void BindGroup()
    {
        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
        {
            con.Open();
        }
        DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT GroupID,GroupName from tblLedgerGroup WHERE SubDivCode=" + ddlSubDivision.SelectedValue + " AND CatID=" + ddlCategoryMain.SelectedValue + " ORDER BY SubDivCode,CatID ");
        if (dsData.Tables.Count != 0)
        {
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlGroupMain.Items.Clear();
                ddlGroupMain.DataSource = dsData.Tables[0];
                ddlGroupMain.DataValueField = "GroupID";
                ddlGroupMain.DataTextField = "GroupName";

                ddlGroupMain.DataBind();

                ddlGroupMain.Items.Insert(0, new ListItem("ALL", "0"));
                ddlGroupMain.SelectedValue = "0";

            }
            else
            {
                ddlGroupMain.Items.Clear();
                ddlGroupMain.Items.Insert(0, new ListItem("ALL", "0"));
                ddlGroupMain.SelectedValue = "0";
                ddlGroupMain.DataBind();
            }
        }
    }

    private void fillcategory()
    {
        try
        {
            if (con.State == ConnectionState.Closed)
                con.Open();

            SqlCommand cmd = new SqlCommand("BindExportDataCategory", con);// SqlCommand cmd = new SqlCommand("[spfillcat]", con);
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.ExecuteNonQuery();
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds1 = new DataSet();
            adp.Fill(ds1);
            if (ds1.Tables[0].Rows.Count > 0)
            {
                ddlCategoryMain.DataSource = ds1;
                ddlCategoryMain.DataTextField = "fsBCName";
                ddlCategoryMain.DataValueField = "fanBCCode";
                ddlCategoryMain.DataBind();

                ListItem li = new ListItem();
                li.Text = "ALL";
                li.Value = "0";
                ddlCategoryMain.Items.Insert(0, li);
                ddlCategoryMain.SelectedIndex = 0;


                ddlCategoryForMeter.DataSource = ds1;
                ddlCategoryForMeter.DataTextField = "fsBCName";
                ddlCategoryForMeter.DataValueField = "fanBCCode";
                ddlCategoryForMeter.DataBind();

               
                ddlCategoryForMeter.Items.Insert(0, li);
                ddlCategoryForMeter.SelectedIndex = 0;
            }
            cmd.Dispose();
            BindGroup();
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

    protected void FillMeterCircle(DataSet ds)
    {
        //This code bind meter status drop down Start
        ddlMeterCircle.DataSource = ds.Tables[0];
        ddlMeterCircle.DataValueField = "fanCircleCode";
        ddlMeterCircle.DataTextField = "fsCircleName";
        ddlMeterCircle.DataBind();
        ddlMeterCircle.Enabled = false;
        //This code bind meter status drop down End

        //This code bind meter status SubDivision drop down Start 
        ddlMeterSubDivision.DataSource = ds.Tables[2];
        ddlMeterSubDivision.DataValueField = "fanSubDivCode";
        ddlMeterSubDivision.DataTextField = "fsSubDivName";
        ddlMeterSubDivision.DataBind();
        ddlMeterSubDivision.SelectedIndex = 0;
        ddlMeterSubDivision.Enabled = false;
        //This code bind meter status SubDivision drop down End


        //This code bind Defaulter List status drop down Start
        ddldefautlerListCircle.DataSource = ds.Tables[0];
        ddldefautlerListCircle.DataValueField = "fanCircleCode";
        ddldefautlerListCircle.DataTextField = "fsCircleName";
        ddldefautlerListCircle.DataBind();
        ddldefautlerListCircle.Enabled = false;

        //This code bind Month Defaulter List status drop down Start
        ddlMonthWisedefautlerListCircle.DataSource = ds.Tables[0];
        ddlMonthWisedefautlerListCircle.DataValueField = "fanCircleCode";
        ddlMonthWisedefautlerListCircle.DataTextField = "fsCircleName";
        ddlMonthWisedefautlerListCircle.DataBind();
        ddlMonthWisedefautlerListCircle.Enabled = false;

        //This code bind Defaulter List status SubDivision drop down Start ddlMonthWiseDefaulterListSubDiv
        ddlDefaulterListSubDiv.DataSource = ds.Tables[2];
        ddlDefaulterListSubDiv.DataValueField = "fanSubDivCode";
        ddlDefaulterListSubDiv.DataTextField = "fsSubDivName";
        ddlDefaulterListSubDiv.DataBind();
        ddlDefaulterListSubDiv.SelectedIndex = 0;
        ddlDefaulterListSubDiv.Enabled = false;

        //This code bind Month Wise Defaulter List status SubDivision drop down Start 
        ddlMonthWiseDefaulterListSubDiv.DataSource = ds.Tables[2];
        ddlMonthWiseDefaulterListSubDiv.DataValueField = "fanSubDivCode";
        ddlMonthWiseDefaulterListSubDiv.DataTextField = "fsSubDivName";
        ddlMonthWiseDefaulterListSubDiv.DataBind();
        ddlMonthWiseDefaulterListSubDiv.SelectedIndex = 0;
        ddlMonthWiseDefaulterListSubDiv.Enabled = false;

        //This code bind Month Defaulter List status drop down Start
        ddlCircleMeter.DataSource = ds.Tables[0];
        ddlCircleMeter.DataValueField = "fanCircleCode";
        ddlCircleMeter.DataTextField = "fsCircleName";
        ddlCircleMeter.DataBind();
        ddlCircleMeter.Enabled = false;


        //This code bind Month Wise Defaulter List status SubDivision drop down Start 
        ddlSubdivisionMeter.DataSource = ds.Tables[2];
        ddlSubdivisionMeter.DataValueField = "fanSubDivCode";
        ddlSubdivisionMeter.DataTextField = "fsSubDivName";
        ddlSubdivisionMeter.DataBind();
        ddlSubdivisionMeter.SelectedIndex = 0;
        ddlSubdivisionMeter.Enabled = false;
    }
}