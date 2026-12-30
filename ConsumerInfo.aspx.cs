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

public partial class ShowReport : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    ListItem li = new ListItem();
    protected void Page_Load(object sender, EventArgs e)
    {
        li.Value = "0";
        li.Text = "ALL";

        if (Session["ConnectionString"] != null)
        {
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
                              



                else
                {
                    con = dbConnection.GetConnection();
                    ddDistrict.Enabled = false;
                }
            }
            else
            {
                con = dbConnection.GetConnection();
            }
            if (!IsPostBack)
            {

                if (Session["AreaType"].ToString() == "1")
                {
                    string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                    con = new SqlConnection(Databasename);
                    BindCircle();
                }
                else if (Session["AreaType"].ToString() == "2")
                {
                    string Databasename = ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                    con = new SqlConnection(Databasename);
                    BindCircle();
                }

                                    
                else
                {
                    BindCircleSubDiv();
                }
                // BindCircleSubDiv();
                BindSubDiv();
                fillcategory();
                fillTariff();
            }
        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }

    public void BindSubDiv()
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);

        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();

        try
        {
            //DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivNew", new SqlParameter("@CircleCode", ddlCircle.SelectedValue), new SqlParameter("@CmpCode", Session["CmpCode"]));
            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetSubDivNew", new SqlParameter("@CircleCode", ddDistrict.SelectedValue), new SqlParameter("@CmpCode", Session["CmpCode"]), new SqlParameter("@DivCode", Session["DivisonOffice"]), new SqlParameter("@SubDivCode", Session["SubDivisionOffice"]));
            if (ds.Tables.Count > 0)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    ddSubDivison.Items.Clear();
                    ddSubDivison.DataSource = ds.Tables[0];
                    ddSubDivison.DataTextField = "fsSubDivName";
                    ddSubDivison.DataValueField = "fanSubDivCode";
                    ddSubDivison.DataBind();
                    if (Session["OfficeTypeCode"].ToString().Equals("3"))
                    {
                        ddSubDivison.Enabled = false;
                    }
                    else
                    {
                        ddSubDivison.Items.Insert(0, li);
                        ddSubDivison.SelectedIndex = 0;
                    }


                }
                else
                {
                    ddSubDivison.Items.Insert(0, li);
                }
            }
        }
        catch
        {

        }
        finally
        {
            con.Close();
        }
    }

    private void fillcategory()
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlCommand cmd = new SqlCommand("[spfillcat]", con);
            cmd.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds1 = new DataSet();
            adp.Fill(ds1);

            if (ds1.Tables[0].Rows.Count > 0)
            {
                ddlcategory.DataSource = ds1;
                ddlcategory.DataTextField = "fsBCName";
                ddlcategory.DataValueField = "fanBCCode";
                ddlcategory.DataBind();
                ddlcategory.Items.Insert(0, li);
            }
            else
            {
                ddlcategory.Items.Clear();
                ddlcategory.Items.Insert(0, li);
            }
            cmd.Dispose();
        }
        catch (Exception ex)
        {

        }
        finally
        {
            con.Close();
        }
    }


    private void fillTariff()
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlCommand cmd = new SqlCommand("GetTariffDetail", con);
            cmd.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds1 = new DataSet();
            adp.Fill(ds1);

            if (ds1.Tables[0].Rows.Count > 0)
            {
                ddlTariff.DataSource = ds1;
                ddlTariff.DataTextField = "fanTarDesc";
                ddlTariff.DataValueField = "fsnSerialCode";
                ddlTariff.DataBind();
                ddlTariff.Items.Insert(0, li);
            }
            else
            {
                ddlTariff.Items.Clear();
                ddlTariff.Items.Insert(0, li);
            }
            cmd.Dispose();
        }
        catch (Exception ex)
        {

        }
        finally
        {
            con.Close();
        }
    }

    protected void ddDistrict_SelectedIndexChanged(object sender, EventArgs e)
    {

        DataSet dsConnection = new DataSet();
        SqlCommand cmd = new SqlCommand("GetConnecitonStrinDetailDetail", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.CommandTimeout = Int32.MaxValue;
        cmd.Parameters.AddWithValue("@CircleID", Convert.ToInt32(ddDistrict.SelectedValue));
        cmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(Session["Areatype"].ToString()));
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        da.Fill(dsConnection);

        // BindSubDiv();       
        // DataSet dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName FROM UHDemo..TblDBConnection WHERE DataBaseID=" + ddlCircle.SelectedValue + "");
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
        BindSubDiv();
    }

    public void BindCircleSubDiv()
    {
        try
        {

            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
                                            new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                            new SqlParameter("@CircleCode",Session["CircleOffice"].ToString()),
                                            new SqlParameter("@DivCode",Session["DivisonOffice"].ToString()),
                                            new SqlParameter("@fanSubDivCode",Session["SubDivisionOffice"].ToString())
                                         };

            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCircleAndDivision", Params);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddDistrict.DataSource = dsData.Tables[0];
                ddDistrict.DataValueField = "fanCircleCode";
                ddDistrict.DataTextField = "fsCircleName";
                ddDistrict.DataBind();
                if (Session["OfficeTypeCode"].ToString().Equals("2"))
                {
                    ddSubDivison.Items.Insert(0, new ListItem("ALL", "0"));
                    ddSubDivison.SelectedItem.Value = "0";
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

    public void BindCircle()
    {
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlParameter[] Params =  { 
				                            new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                             new SqlParameter("@CircleType",Session["DataBaseID"].ToString()) ,
                                            new SqlParameter("@UserCode",Session["SerialCode"].ToString())  
                                         };
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserIDNew", Params);
            if (dsData.Tables.Count > 0)
            {
                if (dsData.Tables[0].Rows.Count > 0)
                {
                    ddDistrict.DataSource = dsData.Tables[0];
                    ddDistrict.DataValueField = "CircleOffice";
                    ddDistrict.DataTextField = "fsCircleName";
                    ddDistrict.DataBind();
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

    //public void bindGrid(int currentPage)
    //{


    //    int pageSize = 10;
    //    int _TotalRowCount = 0;

    //    if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
    //        con.Open();

    //    SqlCommand cmd = new SqlCommand("Consumerinfo", con);
    //    cmd.CommandType = CommandType.StoredProcedure;
    //    cmd.CommandTimeout = Int32.MaxValue;
    //    cmd.Parameters.AddWithValue("@Circle", Convert.ToInt32(ddDistrict.SelectedValue));
    //    cmd.Parameters.AddWithValue("@SubDiv", Convert.ToInt32(ddSubDivison.SelectedValue));
    //    cmd.Parameters.AddWithValue("@Month", Convert.ToInt32(hdnMonth.Value));
    //    cmd.Parameters.AddWithValue("@Year", Convert.ToInt32(hdnYear.Value));
    //    cmd.Parameters.AddWithValue("@Category", Convert.ToInt32(ddlcategory.SelectedValue));
    //    cmd.Parameters.AddWithValue("@Tariff", Convert.ToInt32(ddlTariff.SelectedValue));
    //    cmd.Parameters.AddWithValue("@UserAreaType", ddlAreaType.SelectedValue);
    //    cmd.Parameters.AddWithValue("@StartIndex", currentPage);
    //    cmd.Parameters.AddWithValue("@PageSize", pageSize);


    //    SqlParameter parTotalCount = new SqlParameter("@TotalCount", SqlDbType.Int);
    //    parTotalCount.Direction = ParameterDirection.Output;
    //    cmd.Parameters.Add(parTotalCount);

    //    SqlDataAdapter da = new SqlDataAdapter(cmd);
    //    DataSet ds = new DataSet();
    //    da.Fill(ds);
    //    _TotalRowCount = Convert.ToInt32(parTotalCount.Value);
    //    grdConsumerDetail.DataSource = ds;
    //    grdConsumerDetail.DataBind();
    //    generatePager(_TotalRowCount, pageSize, currentPage);


    //    //if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
    //    //    con.Open();


    //    // int startRowNumber = ((currentPage - 1) * pageSize) + 1;
    //    // DataSet ds = new DataSet();
    //    // SqlCommand cmd = new SqlCommand("Consumerinfo",con);
    //    // cmd.CommandTimeout = int.MaxValue;            
    //    // cmd.CommandType = CommandType.StoredProcedure;
    //    // cmd.Parameters.AddWithValue("@Circle", Convert.ToInt32(ddDistrict.SelectedValue));
    //    // cmd.Parameters.AddWithValue("@SubDiv", Convert.ToInt32(ddSubDivison.SelectedValue));
    //    // cmd.Parameters.AddWithValue("@Month", Convert.ToInt32(hdnMonth.Value));
    //    // cmd.Parameters.AddWithValue("@Year", Convert.ToInt32(hdnYear.Value));
    //    // cmd.Parameters.AddWithValue("@Category", Convert.ToInt32(ddlcategory.SelectedValue));
    //    // cmd.Parameters.AddWithValue("@Tariff", Convert.ToInt32(ddlTariff.SelectedValue));
    //    // cmd.Parameters.AddWithValue("@UserAreaType", ddlAreaType.SelectedValue);
    //    // cmd.Parameters.AddWithValue("@StartIndex", startRowNumber);
    //    // cmd.Parameters.AddWithValue("@PageSize", pageSize);

    //    // SqlParameter parTotalCount = new SqlParameter("@TotalCount", SqlDbType.Int);
    //    // parTotalCount.Direction = ParameterDirection.Output;
    //    // cmd.Parameters.Add(parTotalCount);
    //    // SqlDataAdapter da = new SqlDataAdapter();
    //    // da.Fill(ds);

    //    // _TotalRowCount = Convert.ToInt32(parTotalCount.Value);
    //    // if (ds.Tables[0].Rows.Count > 0)
    //    // {
    //    //     grdConsumerDetail.DataSource = ds;
    //    //     grdConsumerDetail.DataBind();
    //    // }
    //    //// grdConsumerDetail.DataSource = ds;
    //    // //grdConsumerDetail.DataBind();

    //    // generatePager(_TotalRowCount, pageSize, currentPage);


    //}

    //public void generatePager(int totalRowCount, int pageSize, int currentPage)
    //{
    //    int totalLinkInPage = 5;
    //    int totalPageCount = (int)Math.Ceiling((decimal)totalRowCount / pageSize);

    //    int startPageLink = Math.Max(currentPage - (int)Math.Floor((decimal)totalLinkInPage / 2), 1);
    //    int lastPageLink = Math.Min(startPageLink + totalLinkInPage - 1, totalPageCount);

    //    if ((startPageLink + totalLinkInPage - 1) > totalPageCount)
    //    {
    //        lastPageLink = Math.Min(currentPage + (int)Math.Floor((decimal)totalLinkInPage / 2), totalPageCount);
    //        startPageLink = Math.Max(lastPageLink - totalLinkInPage + 1, 1);
    //    }

    //    List<ListItem> pageLinkContainer = new List<ListItem>();

    //    if (startPageLink != 1)
    //        pageLinkContainer.Add(new ListItem("First", "1", currentPage != 1));
    //    for (int i = startPageLink; i <= lastPageLink; i++)
    //    {
    //        pageLinkContainer.Add(new ListItem(i.ToString(), i.ToString(), currentPage != i));
    //    }
    //    if (lastPageLink != totalPageCount)
    //        pageLinkContainer.Add(new ListItem("Last", totalPageCount.ToString(), currentPage != totalPageCount));

    //    dlPager.DataSource = pageLinkContainer;
    //    dlPager.DataBind();
    //}

    //protected void dlPager_ItemCommand(object source, DataListCommandEventArgs e)
    //{
    //    if (e.CommandName == "PageNo")
    //    {
    //        bindGrid(Convert.ToInt32(e.CommandArgument));
    //    }
    //}


    protected void btnShowReport_Click(object sender, EventArgs e)
    {
        ExprotDataToExcel();
    }

    private void ExprotDataToExcel()
    {

        DataSet dsConnection = new DataSet();
        SqlCommand cmd = new SqlCommand("GetConnecitonStrinDetailDetail", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.CommandTimeout = Int32.MaxValue;
        cmd.Parameters.AddWithValue("@CircleID", Convert.ToInt32(ddDistrict.SelectedValue));
        cmd.Parameters.AddWithValue("@AreaType", Convert.ToInt32(Session["Areatype"].ToString()));
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        da.Fill(dsConnection);

        // BindSubDiv();       
        // DataSet dsConnection = SqlHelper.ExecuteDataset(con, CommandType.Text, "SELECT ConectionString,DataBaseName,ServerName FROM UHDemo..TblDBConnection WHERE DataBaseID=" + ddlCircle.SelectedValue + "");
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


        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            con.Open();

        try
        {
            DataSet ds = new DataSet();
            SqlCommand cmdNew = new SqlCommand("ConsumerinfoNew", con);
            cmdNew.CommandType = CommandType.StoredProcedure;
            cmdNew.CommandTimeout = Int32.MaxValue;
            cmdNew.Parameters.AddWithValue("@Circle", Convert.ToInt32(ddDistrict.SelectedValue));
            cmdNew.Parameters.AddWithValue("@SubDiv", Convert.ToInt32(ddSubDivison.SelectedValue));
            cmdNew.Parameters.AddWithValue("@Month", Convert.ToInt32(hdnMonth.Value));
            cmdNew.Parameters.AddWithValue("@Year", Convert.ToInt32(hdnYear.Value));
            cmdNew.Parameters.AddWithValue("@Category", Convert.ToInt32(ddlcategory.SelectedValue));
            cmdNew.Parameters.AddWithValue("@Tariff", Convert.ToInt32(ddlTariff.SelectedValue));
            cmdNew.Parameters.AddWithValue("@UserAreaType", ddlAreaType.SelectedValue);
            cmdNew.Parameters.AddWithValue("@Benift", Convert.ToInt32(ddlBenift.SelectedValue));
            cmdNew.Parameters.AddWithValue("@FromLoad", txtfromLoad.Text == "" ? "0" : txtfromLoad.Text);
            cmdNew.Parameters.AddWithValue("@ToLoad", txtToLoad.Text == "" ? "100000000000" : txtToLoad.Text);
            SqlDataAdapter daa = new SqlDataAdapter(cmdNew);

            daa.Fill(ds);
            //grdConsumerDetail.DataSource = ds;
            //grdConsumerDetail.DataBind();
            ExportToExcel(ds.Tables[0], "Consumer_Detail");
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
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), Guid.NewGuid().ToString(), "HideLoader();", true);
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
    public void GenerateExcelFile(GridView GridView1)
    {
        Response.Clear();
        Response.Buffer = true;
        Response.AddHeader("content-disposition", "attachment;filename=GridViewExport.xls");
        Response.Charset = "";
        Response.ContentType = "application/vnd.ms-excel";
        using (StringWriter sw = new StringWriter())
        {
            HtmlTextWriter hw = new HtmlTextWriter(sw);

            //To Export all pages
            GridView1.AllowPaging = false;


            // GridView1.HeaderRow.BackColor = Color.White;
            foreach (TableCell cell in GridView1.HeaderRow.Cells)
            {
                cell.BackColor = GridView1.HeaderStyle.BackColor;
            }
            foreach (GridViewRow row in GridView1.Rows)
            {
                row.BackColor = Color.White;
                foreach (TableCell cell in row.Cells)
                {
                    if (row.RowIndex % 2 == 0)
                    {
                        cell.BackColor = GridView1.AlternatingRowStyle.BackColor;
                    }
                    else
                    {
                        cell.BackColor = GridView1.RowStyle.BackColor;
                    }
                    cell.CssClass = "textmode";
                }
            }

            //GridView1.RenderControl(hw);

            //style to format numbers to string
            string style = @"<style> .textmode { } </style>";
            Response.Write(style);
            Response.Output.Write(sw.ToString());
            Response.Flush();
            Response.End();
        }
    }

}