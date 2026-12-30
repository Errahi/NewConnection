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

public partial class ReportPending : System.Web.UI.Page
{
    static string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
    SqlConnection con = new SqlConnection(Databasename);
    string str1 = "";
    string str2 = "";
    string str3 = "";
    string str4 = "";
    string str5 = "";
    string str6 = "";
    string str7 = "";
    string str8 = "";
    string str9 = "";
    string str10 = "";
    string str11 = "";
    string lstpendingDate1 = "";
    string lstpendingDate2 = "";
    string lstpendingDate3 = "";
    string lstpendingDate4 = "";
    string lstpendingDate5 = "";
    string lstpendingDate6 = "";
    string lstpendingDate7 = "";
    string lstpendingDate8 = "";
    string lstpendingDate9 = "";
    string lstpendingDate10 = "";
    string lstpendingDate11 = "";
    protected void Page_Load(object sender, EventArgs e)
     {
        if (!IsPostBack)
        {
            //HtmlTableRow newRow = new HtmlTableRow();

            //// Create a new HtmlTableCell
            //HtmlTableCell newCell = new HtmlTableCell
            //{
            //    InnerText = "Cell content"
            //};

            //// Add the cell to the row
            //newRow.Cells.Add(newCell);

            //// Add the row to the table
            //tbl1.Rows.Add(newRow);
        }
    }







    public DataTable BindData()
    {
        DataTable dt = new DataTable();
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;
           
            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
           

            SqlCommand cmd = new SqlCommand("RptPHEDPendingAbstract", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@ReportType", 1);
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();

            
            
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {


                DateTime datefrom = fromDate.AddDays(-1);


                pendinfromdate.Text = datefrom.ToString("dd-MM-yyyy");
                lblAppFromDate1.Text = txtFromDate.Text;
                lblAppToDate2.Text = txtToDate.Text;
                lblFromDate.Text = txtFromDate.Text;
                lblToDate.Text = txtToDate.Text;
                lblApprelFromDate1.Text = datefrom.ToString("dd-MM-yyyy");
                lblApprelToDate1.Text = txtToDate.Text;

               

                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    int PendingWith30days = Convert.ToInt32(dt.Rows[i]["PendingWithin30Days"].ToString());
                    int PendingOutside30days = Convert.ToInt32(dt.Rows[i]["PendingOutside30Days"].ToString());
                    int totalPending = PendingWith30days + PendingOutside30days;
                    str1 = dt.Rows[i]["PendingAsOnFirstDateOfFromDate"].ToString();
                    str2 = dt.Rows[i]["TotalApplicationsReceivedAfterFirstDateOfFromDate"].ToString();
                    str3 = dt.Rows[i]["TotalPending"].ToString();
                    str4 = dt.Rows[i]["totalReleasedAfterDate"].ToString();
                    str5 = dt.Rows[i]["PendingWithin30Days"].ToString();
                    str6 = dt.Rows[i]["PendingOutside30Days"].ToString();
                    str7 = totalPending.ToString();
                    str8 = dt.Rows[i]["PendingConnectionInitialPayment"].ToString();
                    str9 = dt.Rows[i]["discard"].ToString();
                    str10 = dt.Rows[i]["RejectedConnectionDuetoNonPayment"].ToString();
                    str11 = dt.Rows[i]["RejectedConnectionWithOtherReason"].ToString();


                    //Total for PendingAsOnFirstDateOfFromDate
                    if (lstpendingDate1 == "")
                    {
                        lstpendingDate1 = str1.ToString();
                    }
                    else
                    {
                        lstpendingDate1 = lstpendingDate1 + "," + str1.ToString();
                    }

                    // Total for TotalApplicationsReceivedAfterFirstDateOfFromDate

                    if (lstpendingDate2 == "")
                    {
                        lstpendingDate2 = str2.ToString();
                    }
                    else
                    {
                        lstpendingDate2 = lstpendingDate2 + "," + str2.ToString();
                    }
                    // Total for Total Reecived Applications
                    if (lstpendingDate3 == "")
                    {
                        lstpendingDate3 = str3.ToString();
                    }
                    else
                    {
                        lstpendingDate3 = lstpendingDate3 + "," + str3.ToString();
                    }
                    // Total for totalReleasedAfterDate
                    if (lstpendingDate4 == "")
                    {
                        lstpendingDate4 = str4.ToString();
                    }
                    else
                    {
                        lstpendingDate4 = lstpendingDate4 + "," + str4.ToString();
                    }

                    // Total for PendingWithin30Days
                    if (lstpendingDate5 == "")
                    {
                        lstpendingDate5 = str5.ToString();
                    }
                    else
                    {
                        lstpendingDate5 = lstpendingDate5 + "," + str5.ToString();
                    }
                    // Total for PendingOutside30Days
                    if (lstpendingDate6 == "")
                    {
                        lstpendingDate6 = str6.ToString();
                    }
                    else
                    {
                        lstpendingDate6 = lstpendingDate6 + "," + str6.ToString();
                    }

                    // Total for totalPending

                    if (lstpendingDate7 == "")
                    {
                        lstpendingDate7 = str7.ToString();
                    }
                    else
                    {
                        lstpendingDate7 = lstpendingDate7 + "," + str7.ToString();
                    }

                    // Total for PendingConnectionInitialPayment
                    if (lstpendingDate8 == "")
                    {
                        lstpendingDate8 = str8.ToString();
                    }
                    else
                    {
                        lstpendingDate8 = lstpendingDate8 + "," + str8.ToString();
                    }

                    // Total for discard
                    if (lstpendingDate9 == "")
                    {
                        lstpendingDate9 = str9.ToString();
                    }
                    else
                    {
                        lstpendingDate9 = lstpendingDate9 + "," + str9.ToString();
                    }
                    //Total for RejectedConnectionDuetoNonPayment
                    if (lstpendingDate10 == "")
                    {
                        lstpendingDate10 = str10.ToString();
                    }
                    else
                    {
                        lstpendingDate10 = lstpendingDate10 + "," + str10.ToString();
                    }
                    // Total for RejectedConnectionWithOtherReason
                    if (lstpendingDate11 == "")
                    {
                        lstpendingDate11 = str11.ToString();
                    }
                    else
                    {
                        lstpendingDate11 = lstpendingDate11 + "," + str11.ToString();
                    }

                    
                    ltrrptPending.Text += "<tr>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["PendingAsOnFirstDateOfFromDate"].ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["TotalApplicationsReceivedAfterFirstDateOfFromDate"].ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["TotalPending"].ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["totalReleasedAfterDate"].ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["PendingWithin30Days"].ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["PendingOutside30Days"].ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + totalPending.ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["PendingConnectionInitialPayment"].ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["discard"].ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["RejectedConnectionDuetoNonPayment"].ToString() + "</td>";
                    ltrrptPending.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["RejectedConnectionWithOtherReason"].ToString() + "</td>";
                    ltrrptPending.Text += "</tr>";


                }



                string columnContent1 = lstpendingDate1;
                string columnContent2 = lstpendingDate2;
                string columnContent3 = lstpendingDate3;
                string columnContent4 = lstpendingDate4;
                string columnContent5 = lstpendingDate5;
                string columnContent6 = lstpendingDate6;
                string columnContent7 = lstpendingDate7;
                string columnContent8 = lstpendingDate8;
                string columnContent9 = lstpendingDate9;
                string columnContent10 = lstpendingDate10;
                string columnContent11 = lstpendingDate11;
                // Calculate the sum of values in the column
                int sum1 = CalculateColumnSum(columnContent1);
                int sum2 = CalculateColumnSum(columnContent2);
                int sum3 = CalculateColumnSum(columnContent3);
                int sum4 = CalculateColumnSum(columnContent4);
                int sum5 = CalculateColumnSum(columnContent5);
                int sum6 = CalculateColumnSum(columnContent6);
                int sum7 = CalculateColumnSum(columnContent7);
                int sum8 = CalculateColumnSum(columnContent8);
                int sum9 = CalculateColumnSum(columnContent9);
                int sum10 = CalculateColumnSum(columnContent10);
                int sum11 = CalculateColumnSum(columnContent11);

                lnkButton1.Text += sum1;
                lnkButton2.Text += sum2;
                lnkButton3.Text += sum3;
                lnkButton4.Text += sum4;
                lnkButton5.Text += sum5;
                lnkButton6.Text += sum6;
                lnkButton7.Text += sum7;
                lnkButton8.Text += sum8;
                lnkButton9.Text += sum9;
                lnkButton10.Text += sum10;
                lnkButton11.Text += sum11;
            

            }
            
            //txtFromDate.Text = "";
            //txtToDate.Text = "";
            con.Close();
            
        }


        catch (Exception ex)
        {

        }
        return dt;
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        ltrrptPending.Text = "";
        lnkButton1.Text="";
        lnkButton2.Text ="";
        lnkButton3.Text ="";
        lnkButton4.Text ="";
        lnkButton5.Text ="";
        lnkButton6.Text ="";
        lnkButton7.Text ="";
        lnkButton8.Text ="";
        lnkButton9.Text ="";
        lnkButton10.Text="";
        lnkButton11.Text="";
        BindData();

    }

   

    protected void btnexportexcel_Click(object sender, EventArgs e)
    {
       
        Response.ContentType = "application/x-msexcel";
        Response.AddHeader("Content-Disposition", "attachment; filename=ReportPendingDetails.xls");
        Response.ContentEncoding = Encoding.UTF8;
        StringWriter tw = new StringWriter();
        HtmlTextWriter hw = new HtmlTextWriter(tw);
        tbl1.RenderControl(hw);
        Response.Write(tw.ToString());
        Response.End();

         


        
    }
    public override void VerifyRenderingInServerForm(Control control)
    {
    }

    




    private int CalculateColumnSum(string columnContent)
    {
        // Split the content of the Literal control by "<br/>" tags to get individual values
        string[] values = columnContent.Split(new string[] { "," }, StringSplitOptions.RemoveEmptyEntries);

        // Initialize sum
        int sum = 0;

        // Iterate through the values and sum them up
        foreach (string value in values)
        {
            // Parse each value to an integer and add it to the sum
            int intValue;
            if (int.TryParse(value, out intValue))
            {
                sum += intValue;
            }
        }

        return sum;
    }


    

    protected void lnkpending1_Click(object sender, EventArgs e)
    {
        try
        {

        }
        catch (Exception ex)
        {

        }
    }

   
    //protected void Clear_Click(object sender, EventArgs e)
    //{
    //    Response.Redirect("ReportPending.aspx");
    //}
protected void lnkButton1_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "A");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }




    protected void lnkButton2_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "B");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void lnkButton3_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "C");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void lnkButton4_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "D");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void lnkButton5_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "E");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void lnkButton6_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "F");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void lnkButton7_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "G");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void lnkButton8_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "H");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void lnkButton9_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "I");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void lnkButton10_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "J");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void lnkButton11_Click(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        tbl2.Visible = true;
        tbl1.Visible = false;
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);


            SqlCommand cmd = new SqlCommand("RptDetailPendingApplications", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@SpType", "K");
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();
            dt.Load(reader);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltrDetailReport.Text += "<tr>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + (i + 1) + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid; text-align:left;'>" + dt.Rows[i]["fsCircleName"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["SubDivision_Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["ApplicationNumber"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["HEPC_CAFPin"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Name"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Address"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["MoblieNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Aadhar_Card_No"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_From"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Load_To"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["BHP"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Category"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Existing_AccountNo"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Applicatioin_Type"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["Type_Of_Connection"].ToString() + "</td>";
                    ltrDetailReport.Text += "<td style='border:1px solid;'>" + dt.Rows[i]["LocationType"].ToString() + "</td>";

                    ltrDetailReport.Text += "</tr>";
                }


            }
        }
        catch (Exception ex)
        {

        }
    }
   
}