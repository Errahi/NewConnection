using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using ClosedXML;
using ClosedXML.Excel;
using System.IO;
using System.Globalization;
using System.Web.UI.HtmlControls;
using System.Text;
using ClosedXML.Excel;

public partial class GETVDSData : System.Web.UI.Page
{
    static string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
    SqlConnection con = new SqlConnection(Databasename);
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    string str1 = "";
    string str2 = "";
    string str3 = "";
    string str4 = "";

    string lstVDS1 = "";
    string lstVDS2 = "";
    string lstVDS3 = "";
    string lstVDS4 = "";
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        ltrrptVDS.Text = "";
		lblNoofAP.Text = "";
		lblTotalextentedload.Text = "";
		lblTotalextentedloadInKW.Text = "";
		lblAmountdeposited.Text="";
        BindData();
    }

    

    public void BindData()
    {
        DataTable dt = new DataTable();
        try
        {
            con.Open();
            lblVDSFromDate.Text = "01-07-2024";
            lblFromDate.Text = "01-07-2024";
            string todate1 = txtToDate.Text;
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            lblToDate.Text = txtToDate.Text;
            lblVDSToDate.Text = txtToDate.Text;
            SqlCommand cmd = new SqlCommand("GETVDS", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@fromDate", lblVDSFromDate.Text);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    str1 = dt.Rows[i]["APPcount"].ToString();
                    str2 = dt.Rows[i]["ExtendedloadBHP"].ToString();
                    str3 = dt.Rows[i]["ExtendedloadKW"].ToString();
                    str4 = dt.Rows[i]["TotalAmount"].ToString();
                    // APPcount Total
                    if (lstVDS1 == "")
                    {
                        lstVDS1 = str1.ToString();
                    }
                    else
                    {
                        lstVDS1 = lstVDS1 + "," + str1.ToString();
                    }

                    // Total for ExtendedloadBHP

                    if (lstVDS2 == "")
                    {
                        lstVDS2 = str2.ToString();
                    }
                    else
                    {
                        lstVDS2 = lstVDS2 + "," + str2.ToString();
                    }
                    // Total for ExtendedloadKW
                    if (lstVDS3 == "")
                    {
                        lstVDS3 = str3.ToString();
                    }
                    else
                    {
                        lstVDS3 = lstVDS3 + "," + str3.ToString();
                    }
                    // Total for TotalAmount
                    if (lstVDS4 == "")
                    {
                        lstVDS4 = str4.ToString();
                    }
                    else
                    {
                        lstVDS4 = lstVDS4 + "," + str4.ToString();
                    }

                    
                    ltrrptVDS.Text += "<tr>";
                    ltrrptVDS.Text += "<td style='border:1px solid; text-align:center'>" + (i + 1) + "</td>";
                    ltrrptVDS.Text += "<td style='border:1px solid;text-align:center'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrrptVDS.Text += "<td style='border:1px solid;text-align:center'>" + dt.Rows[i]["APPcount"].ToString() + "</td>";
                    ltrrptVDS.Text += "<td style='border:1px solid;text-align:center'>" + dt.Rows[i]["ExtendedloadBHP"].ToString() + "</td>";
                    ltrrptVDS.Text += "<td style='border:1px solid;text-align:center'>" + dt.Rows[i]["ExtendedloadKW"].ToString() + "</td>";
                    ltrrptVDS.Text += "<td style='border:1px solid;text-align:center'>" + dt.Rows[i]["TotalAmount"].ToString() + "</td>";
                     ltrrptVDS.Text += "</tr>";
                }
                string columnContent1 = lstVDS1;
                    string columnContent2 = lstVDS2;
                    string columnContent3 = lstVDS3;
                    string columnContent4 = lstVDS4;


                    // Calculate the sum of values in the column
                    decimal sum1 = CalculateColumnSum(columnContent1);
                    decimal sum2 = CalculateColumnSum(columnContent2);
                    decimal sum3 = CalculateColumnSum(columnContent3);
                    decimal sum4 = CalculateColumnSum(columnContent4);
                    //To Print the sum to different labels
                    lblNoofAP.Text += sum1;
                    lblTotalextentedload.Text += sum2;
                    lblTotalextentedloadInKW.Text += sum3;
                    lblAmountdeposited.Text += sum4;

               
            }
        }
        catch (Exception ex)
        {

        }
    }

    private decimal CalculateColumnSum(string columnContent)
    {
        // Split the content of the Literal control by "," to get individual values
        string[] values = columnContent.Split(new string[] { "," }, StringSplitOptions.RemoveEmptyEntries);

        // Initialize sum
        decimal sum = 0;

        // Iterate through the values and sum them up
        foreach (string value in values)
        {
            // Parse each value to a decimal and add it to the sum
            decimal decimalValue;
            if (decimal.TryParse(value, out decimalValue))
            {
                sum += decimalValue;
            }
            else
            {
                // Handle cases where parsing fails (optional)
                // You can log an error, skip the value, or handle it in another appropriate way
                // Example: Console.WriteLine($"Failed to parse value: {value}");
            }
        }

        return sum;
    }

    //private int CalculateColumnSum(string columnContent)
    //{
    //    // Split the content of the Literal control by "<br/>" tags to get individual values
    //    string[] values = columnContent.Split(new string[] { "," }, StringSplitOptions.RemoveEmptyEntries);

    //    // Initialize sum
    //    int sum = 0;

    //    // Iterate through the values and sum them up
    //    foreach (string value in values)
    //    {
    //        // Parse each value to an integer and add it to the sum
    //        int intValue;
    //        if (int.TryParse(value, out intValue))
    //        {
    //            sum += intValue;
    //        }
    //    }

    //    return sum;
    //}
    protected void btnExport_Click(object sender, EventArgs e)
    {

        if (tbl1.Visible)
        {
            ExportToExcel(tbl1, "ReportVDSData.xls");
        }
        



    }

    private void ExportToExcel(Control tableControl, string fileName)
    {

        Response.Clear();
        Response.ContentType = "application/vnd.ms-excel";
        Response.AddHeader("Content-Disposition", "attachment; filename=" + fileName);
        Response.ContentEncoding = System.Text.Encoding.Unicode;
        Response.BinaryWrite(System.Text.Encoding.Unicode.GetPreamble());

        using (StringWriter sw = new StringWriter())
        {
            using (HtmlTextWriter hw = new HtmlTextWriter(sw))
            {
                // Ensure that the control is rendered inside the page lifecycle
                Page.Server.Execute(new Page(), hw, false); // This line ensures that the control is rendered properly
                tableControl.RenderControl(hw);
                Response.Write(sw.ToString());
            }
        }
        Response.Flush(); // Flush the response buffer
        Response.End();   // End the response

        
    }

    public override void VerifyRenderingInServerForm(Control control)
    {
    }
}