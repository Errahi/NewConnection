using System;
using System.Data;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Security.Principal;
using System.Net;
using System.IO;
using DatabaseLayer.Conn;
using Microsoft.ApplicationBlocks.Data;
using System.Security.Authentication;
using System.Net.Security;
using System.Collections.Generic;
using System.Globalization;
using System.Drawing;

public partial class ATCLossReportBySubdivision : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    private decimal UR = (decimal)0.0;
    private decimal UB = (decimal)0.0;
    private decimal UL = (decimal)0.0;
    private decimal DistribuLose = (decimal)0.0;
    private decimal ASS = (decimal)0.0;
    private decimal RL = (decimal)0.0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["Circle"] != null && Request.QueryString["Subdivision"] != null)
            {
                int CircleCode = Convert.ToInt32(Request.QueryString["Circle"]);
                int SubDivisionCode = Convert.ToInt32(Request.QueryString["Subdivision"]);
                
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
                GetATCLossRepotList(CircleCode, SubDivisionCode);
            }
        }
    }

    protected void GetATCLossRepotList(int CircleCode, int subdivisionCode)
    {
        DataSet dsConnection = new DataSet();
        SqlCommand cmd = new SqlCommand("GetConnecitonStrinDetailDetail", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.CommandTimeout = Int32.MaxValue;
        cmd.Parameters.AddWithValue("@CircleID", CircleCode);
        cmd.Parameters.AddWithValue("@AreaType", 2);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        da.Fill(dsConnection);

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

        try
        {
            DateTime dt1 = DateTime.Now.AddMonths(-3);

            DataSet ds = new DataSet();
            SqlCommand cmdNew = new SqlCommand("rptATLossReportFeederWiseForReport", con);
            cmdNew.CommandType = CommandType.StoredProcedure;
            cmdNew.CommandTimeout = Int32.MaxValue;
            cmdNew.Parameters.AddWithValue("@FDate", FirstDayOfMonthFromDateTime(dt1));
            cmdNew.Parameters.AddWithValue("@TDate", LastDayOfMonthFromDateTime(dt1));
            cmdNew.Parameters.AddWithValue("@CircleCode", CircleCode);
            cmdNew.Parameters.AddWithValue("@DivCode", 0);
            cmdNew.Parameters.AddWithValue("@SubDiv", subdivisionCode);
            cmdNew.Parameters.AddWithValue("@catID", 0);
            SqlDataAdapter daa = new SqlDataAdapter(cmdNew);

            daa.Fill(ds);
            grdDefaulterListReport.DataSource = ds;
            grdDefaulterListReport.DataBind();

            if (ds.Tables[0].Rows.Count > 0)
            {
                exportToExcel(Session["DataBase"].ToString().Remove(0, 2));
            }
            //ExportToExcel(ds.Tables[0], "Sirsa");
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

    public DateTime FirstDayOfMonthFromDateTime(DateTime dateTime)
    {
        return new DateTime(dateTime.Year, dateTime.Month, 1);
    }

    public DateTime LastDayOfMonthFromDateTime(DateTime dateTime)
    {
        DateTime firstDayOfTheMonth = new DateTime(dateTime.Year, dateTime.Month, 1);
        DateTime ddend = firstDayOfTheMonth.AddMonths(1).AddDays(-1);

        return firstDayOfTheMonth.AddMonths(1).AddDays(-1);
    }

    public void ExportToExcel(DataTable dt, string FileName)
    {
        if (dt.Rows.Count > 0)
        {
            try
            {
                string filename = FileName + ".xls";
                System.IO.StringWriter tw = new System.IO.StringWriter();
                System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(tw);
                DataGrid dgGrid = new DataGrid();
                dgGrid.DataSource = dt;
                dgGrid.DataBind();
                dgGrid.RenderControl(hw);

                Response.ContentType = "application/vnd.ms-excel";
                Response.AppendHeader("Content-Disposition", "attachment; filename=" + filename + "");
                this.EnableViewState = false;
                Response.Write(tw.ToString());
                Response.End();

            }
            catch
            {
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), Guid.NewGuid().ToString(), "FailedLoader();", true);
            }

        }
        else
        {
            ScriptManager.RegisterStartupScript(Page, Page.GetType(), "No Data Found Message", "alert('No Record Found.');", true);
        }
    }

    public override void VerifyRenderingInServerForm(Control control)
    {
        /* Verifies that the control is rendered */
    }

    protected void exportToExcel(string FileName)
    {
        Response.ClearContent();
        Response.Buffer = true;
        Response.AddHeader("content-disposition", string.Format("attachment; filename={0}", FileName + "AtCLossessReport.xls"));
        Response.ContentType = "application/ms-excel";
        StringWriter sw = new StringWriter();
        HtmlTextWriter htw = new HtmlTextWriter(sw);
        grdDefaulterListReport.AllowPaging = false;
        // BindGridview();
        //Change the Header Row back to white color
        grdDefaulterListReport.HeaderRow.Style.Add("background-color", "#FFFFFF");
        grdDefaulterListReport.FooterRow.Style.Add("background-color", "#FFFFFF");

        //Applying stlye to gridview header cells
        for (int i = 0; i < grdDefaulterListReport.HeaderRow.Cells.Count; i++)
        {
            grdDefaulterListReport.HeaderRow.Cells[i].Style.Add("background-color", "#df5015");
        }
        for (int i = 0; i < grdDefaulterListReport.FooterRow.Cells.Count; i++)
        {
            grdDefaulterListReport.FooterRow.Cells[i].Style.Add("background-color", "#df5015");
        }
        grdDefaulterListReport.RenderControl(htw);
        Response.Write(sw.ToString());
        Response.End();
    }

    protected void grdDefaulterListReport_RowDataBound(object sender, GridViewRowEventArgs e)
    {


        // check row type
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            // if row type is DataRow, add ProductSales value to TotalSales
            UR += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "UR"));
            UB += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "UB"));
            UL += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "UL"));
            DistribuLose += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "DistribuLose"));
            ASS += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "ASS"));
            RL += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "RL"));
        }
        else if (e.Row.RowType == DataControlRowType.Footer)
        {
            // If row type is footer, show calculated total value
            // Since this example uses sales in dollars, I formatted output as currency
            e.Row.Cells[1].Text = UR.ToString();
            e.Row.Cells[2].Text = String.Format("{0:N}", UB);
            e.Row.Cells[3].Text = UL.ToString();
            e.Row.Cells[4].Text = DistribuLose.ToString();
            e.Row.Cells[5].Text = ASS.ToString();
            e.Row.Cells[6].Text = RL.ToString();
        }
    }





}