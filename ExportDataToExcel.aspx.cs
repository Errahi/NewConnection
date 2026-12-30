using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Reflection;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using System.Drawing;

public partial class ExportDataToExcel : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {

        if (Request.QueryString["SubDivision"] != null || Request.QueryString["MeterStatus"] != null || Request.QueryString["AreaType"] != null || Request.QueryString["Tariff"] != null || Request.QueryString["MeterPhase"] != null)
        {
            GetDetail(Convert.ToInt32(Request.QueryString["SubDivision"]), Request.QueryString["MeterStatus"], Request.QueryString["AreaType"], Convert.ToInt32(Request.QueryString["Tariff"]), Convert.ToInt32(Request.QueryString["MeterPhase"]));
        }

    }


    protected void GetDetail(Int32 Subdiv, String MeterStatus, String AreaType, Int32 TariffCode, Int32 MeterPhase)
    {
        SqlConnection con = new SqlConnection();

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


        DataSet dsData = new DataSet();

        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
                con.Open();

            SqlCommand cmd = new SqlCommand("GetMeterWiseDetail", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandTimeout = Int32.MaxValue;
            cmd.Parameters.AddWithValue("@Circle", 0);
            cmd.Parameters.AddWithValue("@SubDiv", Subdiv);
            cmd.Parameters.AddWithValue("@AreaType", AreaType);
            cmd.Parameters.AddWithValue("@MeterStatus", MeterStatus);
            cmd.Parameters.AddWithValue("@Tariff", TariffCode);
            cmd.Parameters.AddWithValue("@UserType", Convert.ToInt32(HttpContext.Current.Session["Areatype"].ToString()));
            cmd.Parameters.AddWithValue("@MeterPhase", MeterPhase);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dat = new DataTable();
            da.Fill(dsData);


            List<MeterStatusDetail> _mtr = new List<MeterStatusDetail>();
            MeterStatusDetail _mtrdetail = new MeterStatusDetail();

            for (int i = 0; i < dsData.Tables[0].Rows.Count; i++)
            {
                _mtrdetail.fanTarDesc = dsData.Tables[0].Rows[i]["tariff"].ToString();
                _mtrdetail.fdDateOfDEFECT = dsData.Tables[0].Rows[i]["fdDateOfDEFECT"].ToString();
                _mtrdetail.fnConnLoad = dsData.Tables[0].Rows[i]["fnConnLoad"].ToString();
                _mtrdetail.fsAddress = dsData.Tables[0].Rows[i]["fsAddress"].ToString();
                _mtrdetail.fsAreaType = dsData.Tables[0].Rows[i]["fsAreaType"].ToString();
                _mtrdetail.fsCurrMtrStatus = dsData.Tables[0].Rows[i]["MeterStatus"].ToString();
                _mtrdetail.fsName = dsData.Tables[0].Rows[i]["fsName"].ToString();
                _mtrdetail.fsRecKey = dsData.Tables[0].Rows[i]["fsRecKey"].ToString();
                _mtrdetail.fsSubDivName = dsData.Tables[0].Rows[i]["SubdivName"].ToString();
                _mtrdetail.Month = dsData.Tables[0].Rows[i]["MonthOfDefect"].ToString();
                _mtr.Add(_mtrdetail);
            }
            ListtoDataTableConverter converter = new ListtoDataTableConverter();
            dt = converter.ToDataTable(_mtr);
            GridView_Result.DataSource = _mtr;
            GridView_Result.DataBind();
            exportToExcel();
            //ExporttoExcel(dt);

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

    private void ExporttoExcel(DataTable table)
    {

        HttpContext.Current.Response.Clear();
        HttpContext.Current.Response.ClearContent();
        HttpContext.Current.Response.ClearHeaders();
        HttpContext.Current.Response.Buffer = true;
        HttpContext.Current.Response.ContentType = "application/ms-excel";
        //HttpContext.Current.Response.ContentType = "application/ms-word";
        HttpContext.Current.Response.Write(@"<!DOCTYPE HTML PUBLIC ""-//W3C//DTD HTML 4.0 Transitional//EN"">");
        HttpContext.Current.Response.AddHeader("Content-Disposition", "attachment;filename=Reports.xls");
        // HttpContext.Current.Response.AddHeader("Content-Disposition", "attachment;filename=Reports.doc");
        HttpContext.Current.Response.Charset = "utf-8";
        HttpContext.Current.Response.ContentEncoding = System.Text.Encoding.GetEncoding("windows-1250");
        HttpContext.Current.Response.Write("<font style='font-size:10.0pt; font-family:Calibri;'>");
        HttpContext.Current.Response.Write("<BR><BR><BR>");

        HttpContext.Current.Response.Write("<Table border='1' bgColor='#ffffff' borderColor='#000000' cellSpacing='0' cellPadding='0' style='font-size:10.0pt; font-family:Calibri; background:white;'> <TR>");
        int columnscount = GridView_Result.Columns.Count;

        for (int j = 0; j < columnscount; j++)
        {
            HttpContext.Current.Response.Write("<Td>");
            HttpContext.Current.Response.Write("<B>");
            HttpContext.Current.Response.Write(GridView_Result.Columns[j].HeaderText.ToString());
            HttpContext.Current.Response.Write("</B>");
            HttpContext.Current.Response.Write("</Td>");
        }
        HttpContext.Current.Response.Write("</TR>");
        foreach (DataRow row in table.Rows)
        {
            HttpContext.Current.Response.Write("<TR>");
            for (int i = 0; i < table.Columns.Count; i++)
            {
                HttpContext.Current.Response.Write("<Td>");
                HttpContext.Current.Response.Write(row[i].ToString());
                HttpContext.Current.Response.Write("</Td>");
            }

            HttpContext.Current.Response.Write("</TR>");
        }
        HttpContext.Current.Response.Write("</Table>");
        HttpContext.Current.Response.Write("</font>");
        HttpContext.Current.Response.Flush();
        //HttpContext.Current.Response.End();
        HttpContext.Current.ApplicationInstance.CompleteRequest();
    }

    public class ListtoDataTableConverter
    {
        public DataTable ToDataTable<T>(List<T> items)
        {
            DataTable dataTable = new DataTable(typeof(T).Name);
            PropertyInfo[] Props = typeof(T).GetProperties(BindingFlags.Public | BindingFlags.Instance);
            foreach (PropertyInfo prop in Props)
            {
                dataTable.Columns.Add(prop.Name, prop.PropertyType);
            }

            foreach (T item in items)
            {
                var values = new object[Props.Length];
                for (int i = 0; i < Props.Length; i++)
                {
                    values[i] = Props[i].GetValue(item, null);
                }
                dataTable.Rows.Add(values);
            }

            //put a breakpoint here and check datatable
            return dataTable;
        }
    }

    private DataTable _dt;

    public DataTable dt
    {
        get
        {
            return _dt;
        }
        set
        {
            _dt = value;
        }
    }

    public class MeterStatusDetail
    {
        public string fsSubDivName { get; set; }
        public string fsRecKey { get; set; }
        public string fsName { get; set; }
        public string fsAddress { get; set; }
        public string fnConnLoad { get; set; }
        public string fsAreaType { get; set; }
        public string fsCurrMtrStatus { get; set; }
        public string fanTarDesc { get; set; }
        public string Month { get; set; }
        public string fdDateOfDEFECT { get; set; }


    }




    protected void exportToExcel()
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
            GridView_Result.AllowPaging = false;


            GridView_Result.HeaderRow.BackColor = Color.White;
            foreach (TableCell cell in GridView_Result.HeaderRow.Cells)
            {
                cell.BackColor = GridView_Result.HeaderStyle.BackColor;
            }
            foreach (GridViewRow row in GridView_Result.Rows)
            {
                row.BackColor = Color.White;
                foreach (TableCell cell in row.Cells)
                {
                    if (row.RowIndex % 2 == 0)
                    {
                        cell.BackColor = GridView_Result.AlternatingRowStyle.BackColor;
                    }
                    else
                    {
                        cell.BackColor = GridView_Result.RowStyle.BackColor;
                    }
                    cell.CssClass = "textmode";
                }
            }

            GridView_Result.RenderControl(hw);

            //style to format numbers to string
            string style = @"<style> .textmode { mso-number-format:\@; } </style>";
            Response.Write(style);
            Response.Output.Write(sw.ToString());
            Response.Flush();
            Response.End();
        }
    }

    public override void VerifyRenderingInServerForm(Control control)
    {
        /* Verifies that the control is rendered */
    }


}