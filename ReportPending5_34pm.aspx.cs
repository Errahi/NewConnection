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

public partial class ReportPending : System.Web.UI.Page
{
    static string Databasename = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
    SqlConnection con = new SqlConnection(Databasename);
    string str = "";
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
    string lstpendingDate = "";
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
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

        }
    }
    public void BindData()
    {
        try
        {


            con.Open();
            string fromdate1 = txtFromDate.Text;
            string todate1 = txtToDate.Text;

            DateTime fromDate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            DateTime ToDate = DateTime.ParseExact(todate1, "dd-MM-yyyy", CultureInfo.InvariantCulture);
            //DateTime fromdate = DateTime.ParseExact(fromdate1, "dd-MM-yyyy", null).ToString("MM-dd-yyyy");
            // DateTime fromDate = DateTime.ParseExact(fromdate1, "dd/MM/yyyy", System.Globalization.CultureInfo.InvariantCulture);
            // string todate1 = txtToDate.Text;
            //// string TOdate1 = DateTime.ParseExact(txtToDate.Text, "dd-MM-yyyy", null).ToString("MM-dd-yyyy");
            //DateTime ToDate = DateTime.ParseExact(todate1, "dd/MM/yyyy", CultureInfo.InvariantCulture);

            SqlCommand cmd = new SqlCommand("RptPHEDPendingAbstract", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@ReportType", 1);
            cmd.Parameters.AddWithValue("@fromDate", fromDate);
            cmd.Parameters.AddWithValue("@toDate", ToDate);
            cmd.CommandTimeout = 180;
            cmd.ExecuteNonQuery();
            SqlDataReader reader = cmd.ExecuteReader();

            
            DataTable dt = new DataTable();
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
                    str = dt.Rows[i]["PendingAsOnFirstDateOfFromDate"].ToString();
                    str1 = dt.Rows[i]["TotalApplicationsReceivedAfterFirstDateOfFromDate"].ToString();
                    str2 = dt.Rows[i]["TotalPending"].ToString();
                    str3 = dt.Rows[i]["totalReleasedAfterDate"].ToString();
                    str4 = dt.Rows[i]["PendingWithin30Days"].ToString();
                    str5 = dt.Rows[i]["PendingOutside30Days"].ToString();
                    str6 = totalPending.ToString();
                    str7 = dt.Rows[i]["PendingConnectionInitialPayment"].ToString();
                    str8 = dt.Rows[i]["discard"].ToString();
                    str9 = dt.Rows[i]["RejectedConnectionDuetoNonPayment"].ToString();
                    str10 = dt.Rows[i]["RejectedConnectionWithOtherReason"].ToString();
                    
                    

                    if (lstpendingDate == "")
                    {
                        lstpendingDate = str.ToString();
                    }
                    else
                    {
                        lstpendingDate = lstpendingDate + "," + str.ToString();
                    }

                    if (lstpendingDate1 == "")
                    {
                        lstpendingDate1 = str1.ToString();
                    }
                    else
                    {
                        lstpendingDate1 = lstpendingDate1 + "," + str1.ToString();
                    }
                    if (lstpendingDate2 == "")
                    {
                        lstpendingDate2 = str2.ToString();
                    }
                    else
                    {
                        lstpendingDate2 = lstpendingDate2 + "," + str2.ToString();
                    }
                    if (lstpendingDate3 == "")
                    {
                        lstpendingDate3 = str3.ToString();
                    }
                    else
                    {
                        lstpendingDate3 = lstpendingDate3 + "," + str3.ToString();
                    } 
                    if (lstpendingDate4 == "")
                    {
                        lstpendingDate4 = str4.ToString();
                    }
                    else
                    {
                        lstpendingDate4 = lstpendingDate4 + "," + str4.ToString();
                    }
                    if (lstpendingDate5 == "")
                    {
                        lstpendingDate5 = str5.ToString();
                    }
                    else
                    {
                        lstpendingDate5 = lstpendingDate5 + "," + str5.ToString();
                    }
                    if (lstpendingDate6 == "")
                    {
                        lstpendingDate6 = str6.ToString();
                    }
                    else
                    {
                        lstpendingDate6 = lstpendingDate6 + "," + str6.ToString();
                    }
                    if (lstpendingDate7 == "")
                    {
                        lstpendingDate7 = str7.ToString();
                    }
                    else
                    {
                        lstpendingDate7 = lstpendingDate7 + "," + str7.ToString();
                    }
                    if (lstpendingDate8 == "")
                    {
                        lstpendingDate8 = str8.ToString();
                    }
                    else
                    {
                        lstpendingDate8 = lstpendingDate8 + "," + str8.ToString();
                    }
                    if (lstpendingDate9 == "")
                    {
                        lstpendingDate9 = str9.ToString();
                    }
                    else
                    {
                        lstpendingDate9 = lstpendingDate9 + "," + str9.ToString();
                    } 
                    if (lstpendingDate10 == "")
                    {
                        lstpendingDate10 = str9.ToString();
                    }
                    else
                    {
                        lstpendingDate10 = lstpendingDate9 + "," + str10.ToString();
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



                string columnContent = lstpendingDate;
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
                // Calculate the sum of values in the column
                int sum = CalculateColumnSum(columnContent);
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

                lnkpending1.Text += sum;
                lnkButton2.Text += sum1;
                lnkButton3.Text += sum2;
                lnkButton4.Text += sum3;
                lnkButton5.Text += sum4;
                lnkButton6.Text += sum5;
                lnkButton7.Text += sum6;
                lnkButton8.Text += sum7;
                lnkButton9.Text += sum8;
                lnkButton10.Text += sum9;
                lnkButton11.Text += sum10;
            

            }
            con.Close();
        }


        catch (Exception ex)
        {

        }
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {

        BindData();

    }


    protected void btnexportexcel_Click(object sender, EventArgs e)
    {
        //ExportDataTableToExcel();
        if (ltrrptPending.Visible)
        {
            Response.AddHeader("content-disposition", "attachment; filename=ReportPendingDetails.xls");
            Response.ContentType = "application/excel";
            StringWriter sWriter = new StringWriter();
            HtmlTextWriter hTextWriter = new HtmlTextWriter(sWriter);
            ltrrptPending.RenderControl(hTextWriter);
            Response.Write(sWriter.ToString());
            Response.End();
        }
        else
        {
            Response.Write("<Script>alert('First data should be displayed.')</script>");
        }
    }
    public override void VerifyRenderingInServerForm(Control control)
    {
    }

    //public void TotalValues()
    //{
    //    grdSubScriberLedger.FooterStyle.BackColor = System.Drawing.Color.White;
    //    grdSubScriberLedger.FooterRow.ForeColor = System.Drawing.Color.FromArgb(51, 0, 153);
    //    grdSubScriberLedger.FooterRow.Cells[0].Text = "Total";
    //    grdSubScriberLedger.FooterRow.Cells[0].Font.Bold = true;
    //    grdSubScriberLedger.FooterRow.Cells[3].Font.Bold = true;
    //    grdSubScriberLedger.FooterRow.Cells[4].Font.Bold = true;
    //    grdSubScriberLedger.FooterRow.Cells[5].Font.Bold = true;
    //    grdSubScriberLedger.FooterRow.Cells[6].Font.Bold = true;
    //    grdSubScriberLedger.FooterRow.Cells[7].Font.Bold = true;
    //    grdSubScriberLedger.FooterRow.Cells[8].Font.Bold = true;
    //    grdSubScriberLedger.FooterRow.Cells[9].Font.Bold = true;
    //    for (int a = 0; a <= grdSubScriberLedger.Rows.Count - 1; a++)
    //    {

    //        var valueContribution = grdSubScriberLedger.Rows[a].Cells[3].Text.ToString();
    //        var valueAdvances = grdSubScriberLedger.Rows[a].Cells[4].Text.ToString();
    //        var valueArrears = grdSubScriberLedger.Rows[a].Cells[5].Text.ToString();
    //        var valueWithdrawal = grdSubScriberLedger.Rows[a].Cells[6].Text.ToString();
    //        var valueAdvancedWithdrawal = grdSubScriberLedger.Rows[a].Cells[7].Text.ToString();
    //        var valueClosingBal = grdSubScriberLedger.Rows[a].Cells[8].Text.ToString();
    //        var valueInterestBal = grdSubScriberLedger.Rows[a].Cells[9].Text.ToString();
    //        //For Contribution
    //        if (valueContribution != DBNull.Value.ToString())
    //        {
    //            TotalContribution += Convert.ToDecimal(valueContribution);
    //        }
    //        //for Withdrawal
    //        if (valueWithdrawal != DBNull.Value.ToString())
    //        {
    //            TotalWithdrawal += Convert.ToDecimal(valueWithdrawal);
    //        }
    //        //for AdvancedWithdrawal
    //        if (valueAdvancedWithdrawal != DBNull.Value.ToString())
    //        {
    //            TotalAdvanceWithdrawal += Convert.ToDecimal(valueAdvancedWithdrawal);
    //        }
    //        //for Advances
    //        if (valueAdvances != DBNull.Value.ToString())
    //        {
    //            TotalAdvances += Convert.ToDecimal(valueAdvances);
    //        }
    //        //for Arrears
    //        if (valueArrears != DBNull.Value.ToString())
    //        {
    //            TotalArrears += Convert.ToDecimal(valueArrears);
    //        }
    //        //for closingBalance
    //        if (valueClosingBal != DBNull.Value.ToString())
    //        {
    //            TotalClosingBal += Convert.ToDecimal(valueClosingBal);
    //        }

    //        //for Interest
    //        if (valueInterestBal != DBNull.Value.ToString())
    //        {
    //            TotalInterestBal += Convert.ToDecimal(valueInterestBal);
    //        }

    //    }
    //    //TotalClosingBal = (valueContribution + TotalArrears  valueAdvances) - valueAdvancedWithdrawal


    //    if (TotalContribution == 0)
    //    {

    //    }
    //    if (TotalWithdrawal == 0)
    //    {

    //    }
    //    if (TotalAdvanceWithdrawal == 0)
    //    {

    //    }
    //    if (TotalAdvances == 0)
    //    {

    //    }
    //    if (TotalArrears == 0)
    //    {

    //    }
    //    if (TotalInterestBal == 0)
    //    {

    //    }
    //    if (TotalClosingBal == 0)
    //    {

    //    }
    //    grdSubScriberLedger.FooterRow.Cells[3].Text = TotalContribution.ToString();
    //    grdSubScriberLedger.FooterRow.Cells[4].Text = TotalAdvances.ToString();
    //    grdSubScriberLedger.FooterRow.Cells[5].Text = TotalArrears.ToString();
    //    grdSubScriberLedger.FooterRow.Cells[6].Text = TotalWithdrawal.ToString();
    //    grdSubScriberLedger.FooterRow.Cells[7].Text = TotalAdvanceWithdrawal.ToString();
    //    grdSubScriberLedger.FooterRow.Cells[8].Text = TotalClosingBal.ToString();
    //    grdSubScriberLedger.FooterRow.Cells[9].Text = TotalInterestBal.ToString();
    //}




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
}