using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using Microsoft.ApplicationBlocks.Data;
using System.Net;
using System.Security.Principal;
using Microsoft.Reporting.WebForms;
using DatabaseLayer.Conn;
using System.Text;

public partial class HTConnections : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection();
    public String strData = "";
    public String strDetail = "";

    // Paging
    public Int32 PageNum = 1;
    public Int32 PageSize = 10;
    public Int32 RecordCount = 0;
    public Decimal I = 0;
    public Int32 PageCount = 0;
    public Int32 RecordFrom = 1;
    public Int32 RecordTo = 0;
    Int32 status = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        con = dbConnection.GetConnection();
        if (Session["UserName"] != null)
        {

            if (Page.IsPostBack == false)
            {
                dvPaging.Visible = false;
                BindCircleSubDiv();
                if (ddDistrict.SelectedItem.Text == " ALL")
                {
                    Session["distOffice"] = ddDistrict.SelectedItem.Text;
                }
                else
                {
                    Session["distOffice"] = ddDistrict.SelectedValue;
                }

            }

        }
        else
        {
            Response.Redirect("Login.aspx", true);
        }
    }
    private void FillDistrict()
    {
        if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
        {
            con.Open();
        }
        SqlCommand cmd = new SqlCommand("spfillDistricts", con);
        try
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.ExecuteNonQuery();
            SqlDataAdapter adp = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            adp.Fill(ds);
            ddDistrict.DataSource = ds;
            if (ds.Tables[0].Rows.Count > 0)
            {
                ddDistrict.DataTextField = "fsDistrictName";
                ddDistrict.DataValueField = "fanserialcode";
                ddDistrict.DataBind();
                ddDistrict.Items.Insert(0, new ListItem("All", "0"));
            }
            else
            {

            }
        }
        catch (Exception ex)
        {
            throw new Exception(ex.ToString());
        }
        finally
        {
            cmd.Dispose();
            con.Close();
        }
    }
    protected void ddDistrict_SelectedIndexChanged(object sender, EventArgs e)
    {
        FillSubDivision();
    }
    public void BindCircleSubDiv()
    {
        try
        {
            SqlParameter[] SQLParams;
            if (Session["OfficeType"].ToString() == "2")
            {
                SqlParameter[] Params =  { 
				                            new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                            new SqlParameter("@UserCode",Session["SerialCode"].ToString())  
                                         };
                SQLParams = Params;
            }
            else
            {
                SqlParameter[] Params =   { 
				                            new SqlParameter("@Type",Session["OfficeType"].ToString()) ,
                                            new SqlParameter("@CircleCode",Session["CircleOffice"].ToString()),
                                            new SqlParameter("@DivCode",Session["DivisonOffice"].ToString()),
                                            new SqlParameter("@fanSubDivCode",Session["SubDivisionOffice"].ToString())
                                        };
                SQLParams = Params;
            }

            DataSet dsData = null;
            if (Session["OfficeType"].ToString() == "2")
            {
                dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetRoleDetailByUserID", SQLParams);
            }
            else
            {
                dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCircleAndDivisionNew", SQLParams);
            }

            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddDistrict.DataSource = dsData.Tables[0];
                if (Session["OfficeType"].ToString() == "2")
                {
                    ddDistrict.DataValueField = "CircleOffice";
                    ddDistrict.DataTextField = "fsCircleName";
                }
                else
                {
                    ddDistrict.DataValueField = "fanCircleCode";
                    ddDistrict.DataTextField = "fsCircleName";
                }
                ddDistrict.DataBind();

                if (Session["OfficeType"].ToString() == "2")
                {
                    ddDistrict.Enabled = true;
                    ddDistrict.Items.Insert(0, new ListItem("All", "0"));
                }
                else if (Session["OfficeType"].ToString() == "3")
                {
                    ddDistrict.Enabled = false;
                }
                else if (Session["OfficeType"].ToString() == "4")
                {
                    ddDistrict.Enabled = false;
                }
                else if (Session["OfficeType"].ToString() == "5")
                {
                    ddDistrict.Enabled = false;
                }

                if (Session["OfficeType"].ToString() != "2")
                {
                    if (dsData.Tables[1].Rows.Count > 0)
                    {
                        ddSubDivison.DataSource = dsData.Tables[1];
                        ddSubDivison.DataValueField = "fanSubDivCode";
                        ddSubDivison.DataTextField = "fsSubDivName";
                        ddSubDivison.DataBind();
                        //ddSubDivison.Enabled = false;

                        if (Session["OfficeType"].ToString() == "2")
                        {
                            ddSubDivison.Enabled = true;
                            ddSubDivison.Items.Insert(0, new ListItem("All", "0"));
                        }
                        else if (Session["OfficeType"].ToString() == "3")
                        {
                            ddSubDivison.Enabled = false;
                        }
                        else if (Session["OfficeType"].ToString() == "4")
                        {
                            ddSubDivison.Enabled = false;
                        }
                    }
                }
                else
                {
                    ddSubDivison.Items.Insert(0, new ListItem("All", "0"));
                    ddSubDivison.Enabled = true;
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
    private void FillSubDivision()
    {
        try
        {
            SqlParameter[] ParamsData = null;
            SqlParameter[] Params =   {
                                            new SqlParameter("@CircleCode",ddDistrict.SelectedValue)                                           
                                         };
            ParamsData = Params;
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCircleAndSubDivision", ParamsData);
            ddSubDivison.DataSource = dsData;
            ddSubDivison.DataValueField = "fanSubDivCode";
            ddSubDivison.DataTextField = "fsSubDivName";
            ddSubDivison.DataBind();
            ddSubDivison.Items.Insert(0, new ListItem("ALL", "0"));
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
    protected void btnShowReport_Click(object sender, EventArgs e)
    {
        dvPaging.Visible = false;
        ReportViewer1.Visible = true;
        string con;
        con = System.Configuration.ConfigurationSettings.AppSettings["reportsource"];
        ReportViewer1.ServerReport.ReportServerUrl = new Uri(con);
        ReportViewer1.ServerReport.ReportServerCredentials = new MyReportServerCredentials();
        ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Remote;

        if (txtStartDate.Text.Trim() == "" && txtEndDate.Text.Trim() == "")
        {
            lblmsg.Text = " No Data Available";
        }
        else
        {
            int status = Convert.ToInt32(ddlFilterBy.SelectedValue);
            ReportViewer1.ServerReport.ReportPath = "/UHVNL/ConsumerTracking";
            List<ReportParameter> parms = new List<ReportParameter>();
            parms.Add(new ReportParameter("FromDate", txtStartDate.Text.Trim()));
            parms.Add(new ReportParameter("ToDate", txtEndDate.Text.Trim()));
            parms.Add(new ReportParameter("Status", ddlFilterBy.SelectedValue));
            parms.Add(new ReportParameter("SubDivCode", ddSubDivison.SelectedValue));
            parms.Add(new ReportParameter("CircleCode", ddDistrict.SelectedValue));

            ReportViewer1.ServerReport.SetParameters(parms);
            ReportViewer1.ServerReport.Refresh();
        }

        // Response.Redirect("~/ConsumerTracking.aspx");

        //////SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
        //////try
        //////{
        //////    if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
        //////    {
        //////        con.Open();
        //////    }

        //////    SqlParameter[] Params = {   new SqlParameter("@CircCode", ddDistrict.SelectedValue),   // Circle Code
        //////                                 new SqlParameter("@SubDivCode", ddSubDivison.SelectedValue),// SubDivision Code
        //////                                 new SqlParameter("@FDate", txtStartDate.Text),
        //////                                 new SqlParameter("@TDate", txtEndDate.Text),
        //////                                  new SqlParameter("@Status", ddlFilterBy.SelectedValue)
        //////                          };

        //////    DataSet dsTracking = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "BindTracking", Params);
        //////    if (dsTracking.Tables.Count > 0)
        //////    {
        //////        if (dsTracking.Tables[0].Rows.Count > 0)
        //////        {
        //////            strData += "<h4 style='text-align: center;' class='smaller lighter green'><i class='icon-list alert-success'></i><span style='color: Green'>Connection Detail</span></h4>";
        //////            strData += "<table style='margin-top:10px;' class='table table-bordered table-striped' id='tblTrackingRecoed'><thead><th>Sr.No</th><th>Circle Name</th><th>Sub Division Name</th><th>Name</th><th>Address</th><th>Phone Number</th><th>Email</th><th>Date Apply</th><th>Days Pass</th><th>Days Left</th></thead><tbody>";

        //////            Int32 j = 1;
        //////            for (int i = 0; i < dsTracking.Tables[0].Rows.Count; i++)
        //////            {
        //////                strData += "<tr><td>" + j + "</td><td>" + dsTracking.Tables[0].Rows[i]["CircleName"] + "</td><td>" + dsTracking.Tables[0].Rows[i]["SubDivisionName"] + "</td><td>" + dsTracking.Tables[0].Rows[i]["Name"] + "</td><td>" + dsTracking.Tables[0].Rows[i]["PermanentAddress"] + "</td><td>" + dsTracking.Tables[0].Rows[i]["PhoneNumber"] + "</td><td>" + dsTracking.Tables[0].Rows[i]["EmailID"] + "</td><td>" + dsTracking.Tables[0].Rows[i]["Date"] + "</td><td>" + dsTracking.Tables[0].Rows[i]["DaysPass"] + "</td><td>" + dsTracking.Tables[0].Rows[i]["DaysLeft"] + "</td></tr>";
        //////                j++;
        //////            }

        //////            strData += "</tbody></table";

        //////        }
        //////        else
        //////        {
        //////            strData += "<h4 style='text-align: center;' class='smaller lighter green'><i class='icon-list alert-success'></i><span style='color: Green'>Connection Detail</span></h4><span><h4 style='margin-left:592px;margin-top:40px;'> No Record Found.</h4></span>";
        //////            //strData += "<div style='margin-top:220px;'> <h4><span style='margin-left:450px;'>No Record Found.</span><h4/></div>";
        //////        }
        //////        if (dsTracking.Tables[1].Rows.Count > 0)
        //////        {
        //////            strDetail += "<h4 style='text-align: center;' class='smaller lighter green'><i class='icon-list alert-success'></i><span style='color: Green'>Summarized Detail</span></h4>";

        //////            strDetail += "<table class='table table-bordered table-striped' id='tblTrackingDetail'><thead><th>Total New Connection</th><th>Total Load Applied</th><th>Approved Connection</th><th>Pending Connection</th></thead><tbody>";

        //////            for (int i = 0; i < dsTracking.Tables[1].Rows.Count; i++)
        //////            {
        //////                strDetail += "<tr><td>" + dsTracking.Tables[1].Rows[i]["NewConnection"] + "</td><td>" + dsTracking.Tables[1].Rows[i]["LoadApplied"] + "</td><td>" + dsTracking.Tables[1].Rows[i]["Approved"] + "</td><td>" + dsTracking.Tables[1].Rows[i]["Pending"] + "</td></tr>";
        //////            }
        //////            strDetail += "</tbody></table";
        //////        }
        //////        else
        //////        {
        //////            strDetail += "<h4 style='text-align: center;' class='smaller lighter green'><i class='icon-list alert-success'></i><span style='color: Green'>Summarized Detail</span></h4><span><h4 style='margin-left:590px;margin-top:55px;'> No Record Found.</h4></span>";
        //////            //strData += "<div style='margin-top:220px;'> <h4><span style='margin-left:450px;'>No Record Found.</span><h4/></div>";
        //////        }
        //////    }
        //////    else
        //////    {
        //////        strData = "<h4><span style='margin-left:590px;'>No Record Found.</span></h4>";
        //////    }
        //////}
        //////catch (Exception ex)
        //////{
        //////    throw new Exception(ex.ToString());
        //////}
        //////finally
        //////{
        //////    con.Close();
        //////}
    }
    protected void btnSearchSummary_Click(object sender, EventArgs e)
    {
        dvPaging.Style.Value = "display:block";
        SearchConnection();
        ReportViewer1.Visible = false;
    }

    public void SearchConnection()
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
        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            SqlParameter[] Params =   { 
				                            new SqlParameter("@FromDate",txtStartDate.Text) ,
                                            new SqlParameter("@ToDate",txtEndDate.Text),
                                            new SqlParameter("@Status",Convert.ToInt32(ddlFilterBy.SelectedValue)),
                                            new SqlParameter("@SubDivCode",ddSubDivison.SelectedValue),
                                            new SqlParameter("@CircleCode",ddDistrict.SelectedValue),
                                            new SqlParameter("@AreaType",Convert.ToInt32(Session["AreaType"].ToString())),
                                            new SqlParameter("@PageNum", PageNum),
                                            new SqlParameter("@PageSize", PageSize)
                                         };

            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "UHBVN_SearchConnectionTrackingNew", Params);

            String progressSatus = "InProcess";
            String style = "color:gray;";

            String Message = "Document approval pending.";
            String Docs = "<div class='mid-code'></div>";

            String FeeMessage = "Application fee approval pending.";
            String feedocs = "<div class='mid-code'></div>";
            String feeAccepted = "code";

            String applicationMessage = "";
            String applicationDocs = "";

            String LoadSanctionMessge = "Sanctioning of load is pending";
            String LoadSanctionDocs = "<div class='mid-code'></div>";
            String LoadSanctionAccepted = "code";

            // New Added
            String LoadSanctionSDOMessge = "Load sanctioning is pending";
            String LoadSanctionSDODocs = "<div class='mid-code'></div>";
            String LoadSanctionSDOAccepted = "code";

            String LoadSanctionDivisionMessge = "Load sanctioning is pending";
            String LoadSanctionDivisionDocs = "<div class='mid-code'></div>";
            String LoadSanctionDivisionAccepted = "code";

            //String LoadSanctionCircleMessge = "Load sanctioning is pending";
            //String LoadSanctionCircleDocs = "<div class='mid-code'></div>";
            //String LoadSanctionCircleAccepted = "code";
            // New Added End

            String loadApprovedMessage = "Load approved pending";
            String LoadApprovedDocs = "<div class='mid-code'></div>";
            String LoadApprovedAccepted = "code";

            String MeterInstallMessage = "Installation approval pending.";
            String MeterInstallDocs = "<div class='mid-code'></div>";
            String MeterInstallAccepted = "code";

            String FeasibilityClearanceMessage = "Connection feasible approval pending.";
            String FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            String FeasibilityClearanceAccepted = "code";

            String ConnectionApprovedMessage = "Connection approval pending.";
            String ConnectionApprovedDocs = "<div class='mid-code'></div>";
            String ConnectionApprovedAccepted = "code";

            String TestReportApprovedMessage = "Test report approval pending.";
            String TestReportApprovedDocs = "<div class='mid-code'></div>";
            String TestReportApprovedAccepted = "code";

            String SCOGenerateApprovedMessage = "SCO Generate approval pending.";
            String SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
            String SCOGenerateApprovedAccepted = "code";

            // New Added [06-12-2013]
            String FWDMPMessage = "Foward to M&P approval pending.";
            String FWDMPDocs = "<div class='mid-code'></div>";
            String FWDMPAccepted = "code";

            // New Added [21-02-2014]
            String FENigamApprovedMessage = "Field Execution By Nigam approval pending.";
            String FENigamApprovedDocs = "<div class='mid-code'></div>";
            String FENigamApprovedAccepted = "code";

            String documentAccepted = "code";
            String applicationAccepted = "code";
            String sectionBy = "SDO";
            String UserPic = "";

            String SanctionOfLoadBy = String.Empty;
            String FeasClearenceSectionby = String.Empty;

            if (ds.Tables.Count > 0)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    dvPaging.Visible = true;
                    RecordCount = Convert.ToInt32(ds.Tables[0].Rows[0]["RecordCount"]);
                    if (RecordCount <= 10)
                    {
                        btnNext.Enabled = false;
                        btnPrevious.Enabled = false;
                        btnNumbering.Enabled = false;
                    }
                    else
                    {
                        btnPrevious.Enabled = true;
                        btnNumbering.Enabled = true;
                        btnNext.Enabled = true;
                    }
                    if (PageNum == 1)
                    {
                        btnPrevious.Enabled = false;

                    }
                    btnPrevious.Visible = true;
                    if (PageNum > 0)
                    {
                        btnNumbering.Text = PageNum.ToString();
                        btnNumbering.Visible = true;
                    }
                    btnNext.Visible = true;

                    RecordTo = Convert.ToInt32(ds.Tables[0].Rows.Count);
                    if (status == 0)
                    {
                        PrevCount.Value = RecordTo.ToString();
                    }
                    else
                    {
                        if (RecordTo >= 10)
                        {
                            RecordFrom = RecordTo;
                        }
                        else
                        {
                            RecordFrom = 10;
                        }
                    }
                    if ((Convert.ToInt32(PrevCount.Value) + RecordTo) == RecordCount)
                    {
                        btnNext.Enabled = false;
                    }
                    var k = 1;
                    for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                    {
                        // Remarks
                        DataSet dsRemarks = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "sp_UHBVN_GetMessages", new SqlParameter("@ApplicationId", ds.Tables[0].Rows[i]["ID"]));
                        DataView Remarksview = new DataView(dsRemarks.Tables[0]);

                        DataTable DocMessage = dsRemarks.Tables[0];
                        DocMessage.DefaultView.RowFilter = "MessageId='1' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtDocMessageView = DocMessage.DefaultView;
                        dtDocMessageView.Sort = "ID DESC";
                        DocMessage = dtDocMessageView.ToTable();

                        DataTable dtAppStatus = dsRemarks.Tables[0];
                        dtAppStatus.DefaultView.RowFilter = "MessageId='2' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtAppStatusView = dtAppStatus.DefaultView;
                        dtAppStatusView.Sort = "ID DESC";
                        dtAppStatus = dtAppStatusView.ToTable();
                        //dtAppStatus = dtAppStatus.DefaultView.ToTable();

                        DataTable dtAppFee = dsRemarks.Tables[0];
                        dtAppFee.DefaultView.RowFilter = "MessageId='3' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtFeeMessageView = dtAppFee.DefaultView;
                        dtFeeMessageView.Sort = "ID DESC";
                        dtAppFee = dtFeeMessageView.ToTable();

                        DataTable dtSanctionLoad = dsRemarks.Tables[0];
                        dtSanctionLoad.DefaultView.RowFilter = "MessageId='4' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtSanLoadMessageView = dtSanctionLoad.DefaultView;
                        dtSanLoadMessageView.Sort = "ID DESC";
                        dtSanctionLoad = dtSanLoadMessageView.ToTable();

                        DataTable dtLoadApprove = dsRemarks.Tables[0];
                        dtLoadApprove.DefaultView.RowFilter = "MessageId='5' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtLoadApproveMessageView = dtLoadApprove.DefaultView;
                        dtLoadApproveMessageView.Sort = "ID DESC";
                        dtLoadApprove = dtLoadApproveMessageView.ToTable();

                        DataTable dtFeasClearance = dsRemarks.Tables[0];
                        dtFeasClearance.DefaultView.RowFilter = "MessageId='6' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtFeasClearMessageView = dtFeasClearance.DefaultView;
                        dtFeasClearMessageView.Sort = "ID DESC";
                        dtFeasClearance = dtFeasClearMessageView.ToTable();

                        DataTable dtConnFeas = dsRemarks.Tables[0];
                        dtConnFeas.DefaultView.RowFilter = "MessageId='7' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtConnFeasMessageView = dtConnFeas.DefaultView;
                        dtConnFeasMessageView.Sort = "ID DESC";
                        dtConnFeas = dtConnFeasMessageView.ToTable();

                        DataTable dtConnApprove = dsRemarks.Tables[0];
                        dtConnApprove.DefaultView.RowFilter = "MessageId='8' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtConnAppMessageView = dtConnApprove.DefaultView;
                        dtConnAppMessageView.Sort = "ID DESC";
                        dtConnApprove = dtConnAppMessageView.ToTable();

                        // LoadSanction (SDO)  [MessageId=9]
                        DataTable dtLSSDOMessage = dsRemarks.Tables[0];
                        dtLSSDOMessage.DefaultView.RowFilter = "MessageId='9' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtConnLSSDOAppMessageView = dtLSSDOMessage.DefaultView;
                        dtConnLSSDOAppMessageView.Sort = "ID DESC";
                        dtLSSDOMessage = dtConnLSSDOAppMessageView.ToTable();

                        // LoadSanction (XEN - Division)  [MessageId=10]
                        DataTable dtLSDivisionMessage = dsRemarks.Tables[0];
                        dtLSDivisionMessage.DefaultView.RowFilter = "MessageId='10' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtConnLSDivisionAppMessageView = dtLSDivisionMessage.DefaultView;
                        dtConnLSDivisionAppMessageView.Sort = "ID DESC";
                        dtLSDivisionMessage = dtConnLSDivisionAppMessageView.ToTable();

                        // LoadSanction (Circle)  [MessageId=11]
                        DataTable dtLSCircleMessage = dsRemarks.Tables[0];
                        dtLSCircleMessage.DefaultView.RowFilter = "MessageId='11' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtConnLSCircleMessageAppMessageView = dtLSCircleMessage.DefaultView;
                        dtConnLSCircleMessageAppMessageView.Sort = "ID DESC";
                        dtLSCircleMessage = dtConnLSCircleMessageAppMessageView.ToTable();

                        // TestReport  [MessageId=12]
                        DataTable dtTestReportMessage = dsRemarks.Tables[0];
                        dtTestReportMessage.DefaultView.RowFilter = "MessageId='12' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtConnTestReportMessageAppMessageView = dtTestReportMessage.DefaultView;
                        dtConnTestReportMessageAppMessageView.Sort = "ID DESC";
                        dtTestReportMessage = dtConnTestReportMessageAppMessageView.ToTable();

                        // SCO Generate  [MessageId=13]
                        DataTable dtsCOGenerateMessage = dsRemarks.Tables[0];
                        dtsCOGenerateMessage.DefaultView.RowFilter = "MessageId='13' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtConnSCOGenAppMessageView = dtsCOGenerateMessage.DefaultView;
                        dtConnSCOGenAppMessageView.Sort = "ID DESC";
                        dtsCOGenerateMessage = dtConnSCOGenAppMessageView.ToTable();

                        // FWD to M&P  [MessageId=14]
                        DataTable dtFWDMPMessage = dsRemarks.Tables[0];
                        dtFWDMPMessage.DefaultView.RowFilter = "MessageId='14' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtConnFWDMPMessageView = dtFWDMPMessage.DefaultView;
                        dtConnFWDMPMessageView.Sort = "ID DESC";
                        dtFWDMPMessage = dtConnFWDMPMessageView.ToTable();

                        // New Added Field Execution By Nigam  [MessageId=15]
                        DataTable dtFENigamMessage = dsRemarks.Tables[0];
                        dtFENigamMessage.DefaultView.RowFilter = "MessageId='15' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
                        DataView dtFENigamMessageMessageView = dtFENigamMessage.DefaultView;
                        dtFENigamMessageMessageView.Sort = "ID DESC";
                        dtFENigamMessage = dtFENigamMessageMessageView.ToTable();

                        if (ds.Tables[0].Rows[i]["UserPic"].ToString() == "")
                        {
                            UserPic = "Apply/User/UserImage.jpg";
                        }
                        else
                        {
                            UserPic = "Apply/User/" + ds.Tables[0].Rows[i]["ID"] + "/" + ds.Tables[0].Rows[i]["UserPic"].ToString();
                        }
                        strData += "<div class='new-conection'><div class='pull-left'><div style='height:145px;'><img width='90' height='100' src='" + UserPic + "' /></div><div><a href='PrintTrackingReport.aspx?RType=NewCon&&ID=" + ds.Tables[0].Rows[i]["ID"] + "' id='" + ds.Tables[0].Rows[i]["ID"] + "' style='text-decoration:none;width:100px;' class='btn btn-small btn-danger no-radius'>Print</a></div></div>";
                        strData += "<div class='pull-right'> <div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Applicant Name :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["Name"] + "</span></div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Father's  Name :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["FatherName"] + "</span></div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Email ID :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["EmailID"] + "</span></div>";
                        strData += "</div>";
                        strData += "<div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Phone Number :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["PhoneNumber"] + "</span></div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Connection Load :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["ConnectedLoad"] + " " + ds.Tables[0].Rows[i]["ConnectedLoadType"] + "</span></div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Voltage Required :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["VoltageRequired"] + " " + ds.Tables[0].Rows[i]["VoltageType"] + "</span></div>";
                        strData += "</div>";
                        strData += "<div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Applied Date :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["Date"] + "</span></div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Type Of Connection :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["TypeOfConnection"] + "</span></div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Circle :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["CircleName"] + "</span></div>";
                        strData += "</div>";
                        strData += "<div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>SubDivision :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["SubDivisionName"] + "</span></div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Type Of Industry A :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["IndustryType1"] + "</span></div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Type Of Industry B  :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["IndustryType2"] + "</span></div>";
                        strData += "</div>";

                        if (ds.Tables[0].Rows[i]["Active"].ToString() == "1")
                        {
                            progressSatus = "InProcess";
                        }
                        else if (ds.Tables[0].Rows[i]["Active"].ToString() == "2")
                        {
                            progressSatus = "Connection Approved";
                            style = "color:#FFB650;";
                        }
                        else if (ds.Tables[0].Rows[i]["Active"].ToString() == "2")
                        {
                            progressSatus = "Connection Rejected";
                            style = "color:#B74635;";
                        }

                        String DocRemarks = "No Remarks.", AppStatusRemarks = "No Remarks.", AppFeeRemarks = "No Remarks.", SanctionLoadRemarks = "No Remarks.",
                               LoadApproveRemarks = "No Remarks.", FeasClearanceRemarks = "No Remarks.", ConnFeasibiltyRemarks = "No Remarks.", ConnectionApproveRemarks = "No Remarks.";

                        String LSSDORemarks = "No Remarks.", LSDivisionRemarks = "No Remarks.", LSCircleRemarks = "No Remarks.", TestReportRemarks = "No Remarks.",
                               SCOGenerateRemarks = "No Remarks.", FWDMPGenerateRemarks = "No Remarks.", FENigamRemarks = "No Remarks.";


                        if (DocMessage.Rows.Count > 0)
                        {
                            DocRemarks = DocMessage.Rows[0]["Remarks"].ToString();
                        }
                        if (dtAppStatus.Rows.Count > 0)
                        {
                            AppStatusRemarks = dtAppStatus.Rows[0]["Remarks"].ToString();
                        }
                        if (dtAppFee.Rows.Count > 0)
                        {
                            AppFeeRemarks = dtAppFee.Rows[0]["Remarks"].ToString();
                        }
                        if (dtSanctionLoad.Rows.Count > 0)
                        {
                            SanctionLoadRemarks = dtSanctionLoad.Rows[0]["Remarks"].ToString();
                        }
                        if (dtLoadApprove.Rows.Count > 0)
                        {
                            LoadApproveRemarks = dtLoadApprove.Rows[0]["Remarks"].ToString();
                        }
                        if (dtFeasClearance.Rows.Count > 0)
                        {
                            FeasClearanceRemarks = dtFeasClearance.Rows[0]["Remarks"].ToString();
                        }
                        if (dtConnFeas.Rows.Count > 0)
                        {
                            ConnFeasibiltyRemarks = dtConnFeas.Rows[0]["Remarks"].ToString();
                        }
                        if (dtConnApprove.Rows.Count > 0)
                        {
                            ConnectionApproveRemarks = dtConnApprove.Rows[0]["Remarks"].ToString();
                        }
                        // New Added
                        if (dtLSSDOMessage.Rows.Count > 0)
                        {
                            LSSDORemarks = dtLSSDOMessage.Rows[0]["Remarks"].ToString();
                        }
                        if (dtLSDivisionMessage.Rows.Count > 0)
                        {
                            LSDivisionRemarks = dtLSDivisionMessage.Rows[0]["Remarks"].ToString();
                        }
                        if (dtLSCircleMessage.Rows.Count > 0)
                        {
                            LSCircleRemarks = dtLSCircleMessage.Rows[0]["Remarks"].ToString();
                        }
                        // New Added Test Report  Remarks
                        if (dtTestReportMessage.Rows.Count > 0)
                        {
                            TestReportRemarks = dtTestReportMessage.Rows[0]["Remarks"].ToString();
                        }
                        // SCO Generate Remarks
                        if (dtsCOGenerateMessage.Rows.Count > 0)
                        {
                            SCOGenerateRemarks = dtsCOGenerateMessage.Rows[0]["Remarks"].ToString();
                        }
                        // New Added Forward to M&P Remarks
                        if (dtFWDMPMessage.Rows.Count > 0)
                        {
                            FWDMPGenerateRemarks = dtFWDMPMessage.Rows[0]["Remarks"].ToString();
                        }
                        // New Added Field Execution By Nigam Remarks
                        if (dtFENigamMessage.Rows.Count > 0)
                        {
                            FENigamRemarks = dtFENigamMessage.Rows[0]["Remarks"].ToString();
                        }

                        strData += "<div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Category Of Connection :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["CategoryConnection"] + "</span></div>";
                        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Application Status :</strong></span>&nbsp;<span style=" + style + " class='textlabel'>" + progressSatus + "</span></div>";
                        strData += "</div>";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["Approved"]) != 2)
                        {
                            string caption = "Days Left";
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["DaysLeft"]) < 0)
                            {
                                caption = "OverDays";
                            }
                            strData += "<div>";
                            strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Days Pass :</strong></span>&nbsp;<span style='color:green;' class='textlabel'>" + ds.Tables[0].Rows[i]["DaysPass"] + "</span></div>";
                            strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>" + caption + " :</strong></span>&nbsp;<span style='color:red;' class='textlabel'>" + ds.Tables[0].Rows[i]["DaysLeft"] + "</span></div>";
                            strData += "<div class='pull-left detailarea'><span class='textlabel'><strong></strong></span>&nbsp;<span style='color:red;' class='textlabel'></span></div>";
                            strData += "</div>";
                        }
                        strData += "<div>";
                        // Application Fee Uploaded By User/Admin
                        if (ds.Tables[0].Rows[i]["UploadedFeeDate"] != DBNull.Value && Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == 1)
                        {
                            strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Application Detail :</strong></span>&nbsp;<span style='color:Green;' class='textlabel'>Application fee uploaded.</span></div>";
                        }
                        // Demand Notice Uploaded By User/Admin
                        if (ds.Tables[0].Rows[i]["DemandNoticeUploadedDate"] != DBNull.Value && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == 1)
                        {
                            strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Message :</strong></span>&nbsp;<span style='color:Green;' class='textlabel'>Demand notice uploaded.</span></div>";
                        }
                        // Test Report Uploaded By User/Admin
                        if (ds.Tables[0].Rows[i]["TestReportUploadedDate"] != DBNull.Value && Convert.ToInt32(ds.Tables[0].Rows[i]["TestReportStatus"]) == 1)
                        {
                            strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Message :</strong></span>&nbsp;<span style='color:Green;' class='textlabel'>Test report uploaded.</span></div>";
                        }
                        //// Chief Electrical Receipt By User/Admin
                        //if (ds.Tables[0].Rows[i]["CEReceiptUploadedDate"] != DBNull.Value && Convert.ToInt32(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == 1)
                        //{
                        //    strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Message :</strong></span>&nbsp;<span style='color:Green;' class='textlabel'>Chief electrical receipt uploaded.</span></div>";
                        //}
                        strData += "</div>";

                        strData += "</div>";
                        //strData += "<div class='pull-right' style='margin-top:50px;'> <input type='button' id='" + ds.Tables[0].Rows[i]["ID"] + "' class='btn btn-small btn-success no-radius' value='Payment Verfication'/></div>";          // Payment Verificaiton Button
                        strData += "<div class='clearfix'></div></div>";

                        // ******************************************** Document Approval *******************************************

                        if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "1")
                        {
                            Message = "Document Approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>. <br/><span>" + DocRemarks + "</span>";
                            Docs = "<div class='mid-code'></div>";
                            documentAccepted = "code";
                        }

                        else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2")
                        {
                            Message = "Document verified by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>. <br/><span>" + DocRemarks + "</span>";
                            Docs = "<div class='mid-green-code'></div>";
                            documentAccepted = "green-code";
                        }
                        else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "3")
                        {
                            Message = "Document rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>. <br/><span>" + DocRemarks + "</span>";
                            Docs = "<div class='mid-red-code'></div>";
                            documentAccepted = "red-code";
                        }
                        // ******************************************** Applicaiton Approval *******************************************
                        if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1")
                        {
                            // Application approval status pending by
                            applicationMessage = "Application approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + AppStatusRemarks + "</span>";
                            applicationDocs = "<div class='mid-code'></div>";
                            applicationAccepted = "code";
                        }
                        else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2")
                        {
                            applicationMessage = "Application accepted by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + AppStatusRemarks + "</span>";
                            applicationDocs = "<div class='mid-green-code'></div>";
                            applicationAccepted = "green-code";
                        }
                        else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3")
                        {
                            applicationMessage = "Application rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + AppStatusRemarks + "</span>";
                            applicationDocs = "<div class='mid-red-code'></div>";
                            applicationAccepted = "red-code";
                        }

                        // ******************************************** Applicaiton Fee Approval *******************************************
                        if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "1")
                        {
                            FeeMessage = "Application fee approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + AppFeeRemarks + "</span>";
                            feedocs = "<div class='mid-code'></div>";
                            feeAccepted = "code";
                        }
                        else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "2")
                        {
                            FeeMessage = "Application fee aecepted by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + AppFeeRemarks + "</span>";
                            feedocs = "<div class='mid-green-code'></div>";
                            feeAccepted = "green-code";
                        }
                        else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "3")
                        {
                            FeeMessage = "Application fee rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + AppFeeRemarks + "</span>";
                            feedocs = "<div class='mid-red-code'></div>";
                            feeAccepted = "red-code";
                        }

                        // LS (SDO) , LS (Division) , LS (Circle) , LS (Planning Division)  // Load >50 && <=500 || Load>500 [XEN/OP   AmbalaCantt] Changes to [>500 and <=2000]  || [Load >2000]

                        if ((Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 2000) || Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 2000)
                        {
                            // Load Sanction SDO   PopupStatus=5
                            if (ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "1")
                            {
                                LoadSanctionSDOMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + LSSDORemarks + "</span>";
                                LoadSanctionSDODocs = "<div class='mid-code'></div>";
                                LoadSanctionSDOAccepted = "code";
                            }
                            else if (ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2")
                            {
                                LoadSanctionSDOMessge = "Load sanction approved by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + LSSDORemarks + "</span>";
                                LoadSanctionSDODocs = "<div class='mid-green-code'></div>";
                                LoadSanctionSDOAccepted = "green-code";
                            }

                            // Load Sanction Division  PopupStatus=6
                            if (ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "1")
                            {
                                LoadSanctionDivisionMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span>" + LSDivisionRemarks + "</span>";
                                LoadSanctionDivisionDocs = "<div class='mid-code'></div>";
                                LoadSanctionDivisionAccepted = "code";
                            }
                            else if (ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2")
                            {
                                LoadSanctionDivisionMessge = "Load sanction approved by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span>" + LSDivisionRemarks + "</span>";
                                LoadSanctionDivisionDocs = "<div class='mid-green-code'></div>";
                                LoadSanctionDivisionAccepted = "green-code";
                            }

                            // Load Sanction Circle   PopupStatus=7
                            //if (ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "1")
                            //{
                            //    LoadSanctionCircleMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/><span>" + LSCircleRemarks + "</span>";
                            //    LoadSanctionCircleDocs = "<div class='mid-code'></div>";
                            //    LoadSanctionCircleAccepted = "code";
                            //}
                            //else if (ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2")
                            //{
                            //    LoadSanctionCircleMessge = "Load sanction approved by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/><span>" + LSCircleRemarks + "</span>";
                            //    LoadSanctionCircleDocs = "<div class='mid-green-code'></div>";
                            //    LoadSanctionCircleAccepted = "green-code";
                            //}
                        }

                        // Connection Load is < 50 then SDO [OfficeType=3] [SDO A11]  [<=50] changes [<500 SDO A11] Handle by SDO
                        if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                        {
                            if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "1")
                            {
                                LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + SanctionLoadRemarks + "</span>";
                                LoadSanctionDocs = "<div class='mid-code'></div>";
                                LoadSanctionAccepted = "code";
                            }
                            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "2")
                            {
                                LoadSanctionMessge = "Load sanction by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + SanctionLoadRemarks + "</span>";
                                LoadSanctionDocs = "<div class='mid-green-code'></div>";
                                LoadSanctionAccepted = "green-code";
                            }
                            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3")
                            {
                                LoadSanctionMessge = "Load rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + SanctionLoadRemarks + "</span>";
                                LoadSanctionDocs = "<div class='mid-red-code'></div>";
                                LoadSanctionAccepted = "red-code";
                            }
                        }
                        //if Connection Load  >50 and <=500 then Division [OfficeType=5] [XEN/OP   AmbalaCantt] Changes to [>500 and <=2000]
                        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 2000)
                        {
                            if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "1")
                            {
                                LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span>" + SanctionLoadRemarks + "</span>";
                                LoadSanctionDocs = "<div class='mid-code'></div>";
                                LoadSanctionAccepted = "code";
                            }
                            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "2")
                            {
                                LoadSanctionMessge = "Load sanction by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span>" + SanctionLoadRemarks + "</span>";
                                LoadSanctionDocs = "<div class='mid-green-code'></div>";
                                LoadSanctionAccepted = "green-code";
                            }
                            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3")
                            {
                                LoadSanctionMessge = "Load rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span>" + SanctionLoadRemarks + "</span>";
                                LoadSanctionDocs = "<div class='mid-red-code'></div>";
                                LoadSanctionAccepted = "red-code";
                            }
                        }
                        //if Connection Load  >500 then Circle  // Load >500 [SE/OP   SCAmbala] Changes to  [>2000 and <=5000]
                        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 2000)
                        {
                            if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1")
                            {
                                LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + " </span>.<br/><span>" + SanctionLoadRemarks + "</span>";
                                LoadSanctionDocs = "<div class='mid-code'></div>";
                                LoadSanctionAccepted = "code";
                            }
                            else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2")
                            {
                                LoadSanctionMessge = "Load sanction by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + " </span>.<br/><span>" + SanctionLoadRemarks + "</span>";
                                LoadSanctionDocs = "<div class='mid-green-code'></div>";
                                LoadSanctionAccepted = "green-code";
                            }
                            else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3")
                            {
                                LoadSanctionMessge = "Load rejected by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + " </span>.<br/><span>" + SanctionLoadRemarks + "</span>";
                                LoadSanctionDocs = "<div class='mid-red-code'></div>";
                                LoadSanctionAccepted = "red-code";
                            }
                        }
                        // ************************* Load Approval  // Change   Demand Notice ************************************ 
                        if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "1")
                        {
                            loadApprovedMessage = "Load approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + LoadApproveRemarks + "</span>";
                            LoadApprovedDocs = "<div class='mid-code'></div>";
                            LoadApprovedAccepted = "code";
                        }
                        else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "2")
                        {
                            loadApprovedMessage = "Load approved by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + LoadApproveRemarks + "</span>";
                            LoadApprovedDocs = "<div class='mid-green-code'></div>";
                            LoadApprovedAccepted = "green-code";
                        }
                        else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3")
                        {
                            loadApprovedMessage = "Load rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + LoadApproveRemarks + "</span>";
                            LoadApprovedDocs = "<div class='mid-red-code'></div>";
                            LoadApprovedAccepted = "red-code";
                        }

                        // ************************* Connection Feasibility Clearance // Change  Demand Notice Payment Verification *****************************************
                        if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
                        {
                            FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + FeasClearanceRemarks + "</span>";
                            FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                            FeasibilityClearanceAccepted = "code";
                        }
                        else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
                        {
                            FeasibilityClearanceMessage = "Connection feasibility clearance approved by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + FeasClearanceRemarks + "</span>";
                            FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
                            FeasibilityClearanceAccepted = "green-code";
                        }
                        else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
                        {
                            FeasibilityClearanceMessage = "Connection feasibility clearance rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + FeasClearanceRemarks + "</span>";
                            FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
                            FeasibilityClearanceAccepted = "red-code";
                        }

                        // ************************* New Added Test Report Verification ************************************

                        if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                        {
                            TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + TestReportRemarks + "</span>";
                            TestReportApprovedDocs = "<div class='mid-code'></div>";
                            TestReportApprovedAccepted = "code";
                        }
                        else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2")
                        {
                            TestReportApprovedMessage = "Test report approved by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + TestReportRemarks + "</span>";
                            TestReportApprovedDocs = "<div class='mid-green-code'></div>";
                            TestReportApprovedAccepted = "green-code";
                        }
                        else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
                        {
                            TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span>" + TestReportRemarks + "</span>";
                            TestReportApprovedDocs = "<div class='mid-red-code'></div>";
                            TestReportApprovedAccepted = "red-code";
                        }

                        // ************************* New Added SCO Generate  ************************************
                        if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                        {
                            SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + SCOGenerateRemarks + "</span>";
                            SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
                            SCOGenerateApprovedAccepted = "code";
                        }
                        else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
                        {
                            SCOGenerateApprovedMessage = "SCO generate approved by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + SCOGenerateRemarks + "</span>";
                            SCOGenerateApprovedDocs = "<div class='mid-green-code'></div>";
                            SCOGenerateApprovedAccepted = "green-code";
                        }
                        else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                        {
                            SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span>" + SCOGenerateRemarks + "</span>";
                            SCOGenerateApprovedDocs = "<div class='mid-red-code'></div>";
                            SCOGenerateApprovedAccepted = "red-code";
                        }

                        // ***************** NEW ADDED FIELD EXECUTION BY NIGAM OR CONSUMER SELF EXECUTION // Load Approve  load<=50  changes to [<=500 SDO A11] ***************
                        if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 1)
                        {
                            if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1")
                            {
                                FENigamApprovedMessage = "Field Execution By Nigam is pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FENigamRemarks + "</span>";
                                FENigamApprovedDocs = "<div class='mid-code'></div>";
                                FENigamApprovedAccepted = "code";
                            }
                            else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                            {
                                FENigamApprovedMessage = "Field Execution By Nigam approved by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FENigamRemarks + "</span>";
                                FENigamApprovedDocs = "<div class='mid-green-code'></div>";
                                FENigamApprovedAccepted = "green-code";
                            }
                            else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3")
                            {
                                FENigamApprovedMessage = "Field Execution By Nigam rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FENigamRemarks + "</span>";
                                FENigamApprovedDocs = "<div class='mid-red-code'></div>";
                                FENigamApprovedAccepted = "red-code";
                            }
                        }
                        // NEW ADDED CONSUMER SELF EXECUTION   ["FieldExecutionStatus"]=1, 2 (CONSUMER SELF EXECUTION)  // Load Approve  load<=50  changes to [<=500 SDO A11]
                        if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 2)
                        {
                            if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1")
                            {
                                FENigamApprovedMessage = "Consumer Self Execution is pending by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FENigamRemarks + "</span>";
                                FENigamApprovedDocs = "<div class='mid-code'></div>";
                                FENigamApprovedAccepted = "code";
                            }
                            else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                            {
                                FENigamApprovedMessage = "Consumer Self Execution is done by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FENigamRemarks + "</span>";
                                FENigamApprovedDocs = "<div class='mid-green-code'></div>";
                                FENigamApprovedAccepted = "green-code";
                            }
                        }
                        //FIELD EXECUTION BY NIGAM ["FieldExecutionStatus"]=1  // Load >50 Changes To Load>500
                        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 1)
                        {
                            if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1")
                            {
                                FENigamApprovedMessage = "Field Execution By Nigam is pending by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FENigamRemarks + "</span>";
                                FENigamApprovedDocs = "<div class='mid-code'></div>";
                                FENigamApprovedAccepted = "code";
                            }
                            else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                            {
                                FENigamApprovedMessage = "Field Execution By Nigam approved by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FENigamRemarks + "</span>";
                                FENigamApprovedDocs = "<div class='mid-green-code'></div>";
                                FENigamApprovedAccepted = "green-code";
                            }
                            else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3")
                            {
                                FENigamApprovedMessage = "Field Execution By Nigam rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FENigamRemarks + "</span>";
                                FENigamApprovedDocs = "<div class='mid-red-code'></div>";
                                FENigamApprovedAccepted = "red-code";
                            }
                        }
                        // NEW ADDED CONSUMER SELF EXECUTION ["FieldExecutionStatus"]=2 // Load >50 Changes To Load>500
                        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 2)
                        {
                            if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1")
                            {
                                FENigamApprovedMessage = "Consumer Self Execution is pending by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FENigamRemarks + "</span>";
                                FENigamApprovedDocs = "<div class='mid-code'></div>";
                                FENigamApprovedAccepted = "code";
                            }
                            else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                            {
                                FENigamApprovedMessage = "Consumer Self Execution is done by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FENigamRemarks + "</span>";
                                FENigamApprovedDocs = "<div class='mid-green-code'></div>";
                                FENigamApprovedAccepted = "green-code";
                            }
                        }

                        //// ************************* SDO Approve Meter Install [Installation & ChiefElectrical]  [Load <=50]  Changes to [Load <=500] ************************************
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500 && Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                        {
                            if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                            {
                                MeterInstallMessage = "Installation approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionByCEI"].ToString() + "</span>.<br/><span>" + ConnFeasibiltyRemarks + "</span>";
                                MeterInstallDocs = "<div class='mid-code'></div>";
                                MeterInstallAccepted = "code";
                            }
                            else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2")
                            {
                                MeterInstallMessage = "Installation approved by : <span> " + ds.Tables[0].Rows[i]["SectionByCEI"].ToString() + "</span>.<br/><span>" + ConnFeasibiltyRemarks + "</span>";
                                MeterInstallDocs = "<div class='mid-green-code'></div>";
                                MeterInstallAccepted = "green-code";
                            }
                            else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                            {
                                MeterInstallMessage = "Installation rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByCEI"].ToString() + "</span>.<br/><span>" + ConnFeasibiltyRemarks + "</span>";
                                MeterInstallDocs = "<div class='mid-red-code'></div>";
                                MeterInstallAccepted = "red-code";
                            }
                        }
                        // IF LOAD >50 AND CEI WORK COMPULSORY  Changes to  Load >500 [XEN/OP   AmbalaCantt] [>500]
                        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                        {
                            if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                            {
                                MeterInstallMessage = "Installation approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionByCEI"].ToString() + "</span>.<br/><span>" + ConnFeasibiltyRemarks + "</span>";
                                MeterInstallDocs = "<div class='mid-code'></div>";
                                MeterInstallAccepted = "code";
                            }
                            else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2")
                            {
                                MeterInstallMessage = "Installation approved by : <span> " + ds.Tables[0].Rows[i]["SectionByCEI"].ToString() + "</span>.<br/><span>" + ConnFeasibiltyRemarks + "</span>";
                                MeterInstallDocs = "<div class='mid-green-code'></div>";
                                MeterInstallAccepted = "green-code";
                            }
                            else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                            {
                                MeterInstallMessage = "Installation rejected by : <span> " + ds.Tables[0].Rows[i]["SectionByCEI"].ToString() + "</span>.<br/><span>" + ConnFeasibiltyRemarks + "</span>";
                                MeterInstallDocs = "<div class='mid-red-code'></div>";
                                MeterInstallAccepted = "red-code";
                            }
                        }

                        //// ************************* SDO FWD to M&P ************************************
                        if (ds.Tables[0].Rows[i]["FWDMPStatus"].ToString() == "1")
                        {
                            FWDMPMessage = "Foward to M&P approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span>" + FWDMPGenerateRemarks + "</span>";
                            FWDMPDocs = "<div class='mid-code'></div>";
                            FWDMPAccepted = "code";
                        }
                        else if (ds.Tables[0].Rows[i]["FWDMPStatus"].ToString() == "2")
                        {
                            FWDMPMessage = "Foward to M&P approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span>" + FWDMPGenerateRemarks + "</span>";
                            FWDMPDocs = "<div class='mid-green-code'></div>";
                            FWDMPAccepted = "green-code";
                        }
                        else if (ds.Tables[0].Rows[i]["FWDMPStatus"].ToString() == "3")
                        {
                            FWDMPMessage = "Foward to M&P rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span>" + FWDMPGenerateRemarks + "</span>";
                            FWDMPDocs = "<div class='mid-red-code'></div>";
                            FWDMPAccepted = "red-code";
                        }

                        // M&P for CT/PT
                        if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1")
                        {
                            ConnectionApprovedMessage = "Connection approval pending by : " + ds.Tables[0].Rows[i]["SectionByMPAdmin"].ToString() + " for CT/PT Testing and sealing of MeterUpdate. <br/><span>" + ConnectionApproveRemarks + "</span>";
                            ConnectionApprovedDocs = "<div class='mid-code'></div>";
                            ConnectionApprovedAccepted = "code";

                        }
                        else if (ds.Tables[0].Rows[i]["Approved"].ToString() == "2")
                        {
                            ConnectionApprovedMessage = "Connection approved by : " + ds.Tables[0].Rows[i]["SectionByMPAdmin"].ToString() + " for CT/PT Testing and sealing of MeterUpdate. <br/><span>" + ConnectionApproveRemarks + "</span>";
                            ConnectionApprovedDocs = "<div class='mid-green-code'></div>";
                            ConnectionApprovedAccepted = "green-code";
                        }
                        else if (ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                        {
                            ConnectionApprovedMessage = "Connection rejected by : " + ds.Tables[0].Rows[i]["SectionByMPAdmin"].ToString() + " for CT/PT Testing and sealing of MeterUpdate.<br/><span>" + ConnectionApproveRemarks + "</span>";
                            ConnectionApprovedDocs = "<div class='mid-red-code'></div>";
                            ConnectionApprovedAccepted = "red-code";
                        }

                        // ************************* Progress Bar ************************************
                        strData += "<table class='table table-bordered'>";
                        strData += "<thead><tr class='approval-area'>";

                        String officeType = "0";
                        if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)      //load<=50  changes to [<=500 SDO A11]
                        {
                            officeType = "3";
                        }
                        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 2000)    // Load >50 and <=500  [XEN/OP   AmbalaCantt] Changes to [>500 and <=2000]
                        {
                            officeType = "5";
                        }
                        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 2000)     // Load >500 Changes to  [>2000]
                        {
                            officeType = "4";
                        }

                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)    //load<=50  changes to [<=500 SDO A11]
                        {
                            SanctionOfLoadBy = "SDO";
                            FeasClearenceSectionby = "SDO";

                            // Document , Application Status , Application Fee Verification
                            if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 0)
                                {
                                    strData += "<th colspan='3'>SDO<br/>(" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Days)</th>";
                                }
                                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 1)
                                {
                                    strData += "<th colspan='3'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) + " Days Left)</th>";
                                }
                                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) < 0)
                                {
                                    strData += "<th colspan='3'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th colspan='3'>SDO</th>";
                            }

                            // Load Sanction
                            if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) > 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>SDO<br/>(" + ds.Tables[0].Rows[i]["SectLoadDays"] + "Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + "OverDays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th>SDO</th>";
                            }

                            // Demand Notice
                            if (ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) > 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>SDO<br/>(" + ds.Tables[0].Rows[i]["DemandNoticeDays"] + "Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) * (-1) + "OverDays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th>SDO</th>";
                            }
                            // Demand Notice Payment Verification , Test Report, SCO Generate
                            if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["LoadApproved"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th colspan='3'>" + FeasClearenceSectionby + "<br/>(" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th colspan='3'>" + FeasClearenceSectionby + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th colspan='3'>" + FeasClearenceSectionby + "</th>";
                            }
                            // Field Execution by Nigam [FieldExecutionStatus=1] or Consumer Self Execution [FieldExecutionStatus=2]
                            if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2")
                            {
                                // Consumer Self Execution
                                if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2") { FeasClearenceSectionby = "Consumer"; }

                                if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3")
                                {
                                    String str = "";
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) >= 0)
                                    {
                                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCOGenerateStatus"]) == 2)
                                        {
                                            str = "Left";
                                        }
                                        strData += "<th>" + FeasClearenceSectionby + "<br/>(" + ds.Tables[0].Rows[i]["FENigamDays"] + " Days" + str + ")</th>";
                                    }
                                    else
                                    {
                                        strData += "<th>" + FeasClearenceSectionby + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) * (-1) + " Overdays)</th>";
                                    }

                                }
                                else
                                {
                                    strData += "<th>" + FeasClearenceSectionby + "</th>";
                                }
                            }

                            // Installation Changed to Installation & Chief Electrical
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                            {
                                if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                                {
                                    String str = "";
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) >= 0)
                                    {
                                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["FEByNigamStatus"]) == 2)
                                        {
                                            str = "Left";
                                        }
                                        strData += "<th>CEI<br/>(" + ds.Tables[0].Rows[i]["InstallationDays"] + " Days" + str + ")</th>";
                                    }
                                    else
                                    {
                                        strData += "<th>CEI<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) * (-1) + " Overdays)</th>";
                                    }
                                }
                                else
                                {
                                    strData += "<th>CEI</th>";
                                }
                            }

                            // Foward to M&P
                            if (ds.Tables[0].Rows[i]["FWDMPStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FWDMPStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FowardToMPDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == 2)
                                    {
                                        str = "Left";
                                        strData += "<th>SDO<br/>(" + ds.Tables[0].Rows[i]["FowardToMPDays"] + " Days" + str + ")</th>";
                                    }
                                    else if (Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 1 && Convert.ToInt32(ds.Tables[0].Rows[i]["FEByNigamStatus"]) == 2)
                                    {
                                        str = "Left";
                                        strData += "<th>SDO<br/>(" + ds.Tables[0].Rows[i]["FowardToMPDays"] + " Days" + str + ")</th>";
                                    }
                                    // Both not included
                                    else if (Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 2 && Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) == 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["SCOGenerateStatus"]) == 2)
                                    {
                                        str = "Left";
                                        strData += "<th>SDO<br/>(" + ds.Tables[0].Rows[i]["FowardToMPDays"] + " Days" + str + ")</th>";
                                    }
                                    else
                                    {
                                        strData += "<th>SDO<br/>(" + ds.Tables[0].Rows[i]["FowardToMPDays"] + " Days" + str + ")</th>";
                                    }
                                }
                                else
                                {
                                    strData += "<th>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FowardToMPDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th>SDO</th>";
                            }
                            // M&P Admin
                            if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["FWDMPStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>M&P<br/>(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>M&P<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th>M&P</th>";
                            }

                            //strData += "<li title='M&P for CT/PT testing and sealing of meter.' style='width:131px;'></li>";
                            strData += "</tr></thead>";
                            strData += "<tbody><tr class='field-area'>";
                            // Document Verificaiton
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Docs Acceptance  </div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
                            strData += "</div></div></td>";
                            // Application Verification
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Issue Application Fee</div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + applicationAccepted + " app_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + applicationDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + applicationMessage + "</div>";
                            strData += "</div></div></td>";
                            // Application Fee Verification
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>App Fee Veri.</div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><b> </b><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
                            strData += "</div></div></td>";
                            k = k + 1;
                            // Load Sanction 
                            strData += "<td><div class='heading-txt'>Connection Feasibile/Load Approve</div>"; //Load Sanction(PD) changes   Sanctioning of Load  to [Load Approve]
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + LoadSanctionAccepted + " la_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionMessge + " </div>";
                            strData += "</div></div></td>";
                            // Demand Notice 
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Issue Demand Notice</div>"; //Load Approved  Changes [Demand Notice]
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + LoadApprovedAccepted + " dn_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + loadApprovedMessage + "</div>";
                            strData += "</div></div></td>";
                            // Demand Notice Payment Verification
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>DN Compliance Verification</div>"; //Feasibility Clearance
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FeasibilityClearanceAccepted + " dnv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FeasibilityClearanceDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + FeasibilityClearanceMessage + "</div>";
                            strData += "</div></div></td>";

                            // TestReport Added
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Test Rpt. Verf.</div>"; //TestReport Added
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + TestReportApprovedAccepted + " trv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + TestReportApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + TestReportApprovedMessage + "</div>";
                            strData += "</div></div></td>";

                            // SCO Generate  Added
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>SCO Generate</div>";//Connection Feasible
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + SCOGenerateApprovedAccepted + " sco_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + SCOGenerateApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + SCOGenerateApprovedMessage + "</div>";
                            strData += "</div></div></td>";

                            // Field Execution By Nigam  Added
                            String FEBy = "FE/Application For CEI";  //Field Exc By Nigam
                            if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2")
                            {
                                if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3"))
                                {
                                    FEBy = "Cons. Self Exec"; FENigamApprovedMessage = "Consumer Self Execution is pending by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>";
                                }
                                else if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                                {
                                    FEBy = "Cons. Self Exec"; FENigamApprovedMessage = "Consumer Self Execution is done by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>.<br/>Document uploaded by Consumer.";
                                }
                                k = k + 1;
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) == 0 && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1")
                                {
                                    FEBy = "Field Exc By Nigam";
                                }
                                strData += "<td><div class='heading-txt'>Field Exc By Nigam</div>";//Connection Feasible
                                strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FENigamApprovedAccepted + " fen_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FENigamApprovedDocs + "";
                                strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FENigamApprovedMessage + "</div>";
                                strData += "</div></div></td>";
                            }

                            // SDO Approve Mtr. Install [Installtion] [Installation & Chief Electrical]
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                            {
                                k = k + 1;
                                strData += "<td><div class='heading-txt'>Installation & Chief Electrical</div>";
                                strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " mtr_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
                                strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
                                strData += "</div></div></td>";
                            }

                            // SDO Foward to M&P
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>FWD to M&P</div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + FWDMPAccepted + " fwd_mp' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FWDMPDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FWDMPMessage + "</div>";
                            strData += "</div></div></td>";

                            // Connection Approved M&P
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Connection Release</div>";
                            strData += "<div class='status-bar'> <center> <div class='" + ConnectionApprovedAccepted + "' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + ConnectionApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + ConnectionApprovedMessage + "</div>";
                            strData += "</div></div></td>";

                            strData += " </tr></tbody></table><hr/>";
                        }
                        // ConnectedLoad > 50 and  ConnectedLoad <=500 [XEN/OP   AmbalaCantt] Changes to [>500 and <=2000]
                        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 2000)
                        {
                            SanctionOfLoadBy = "Division";
                            FeasClearenceSectionby = "SDO";

                            // Document , Application Status , Application Fee Verification
                            if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 0)
                                {
                                    strData += "<th colspan='3'>SDO<br/>(" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Days)</th>";
                                }
                                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 1)
                                {
                                    strData += "<th colspan='3'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) + " Days Left)</th>";
                                }
                                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) < 0)
                                {
                                    strData += "<th colspan='3'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th colspan='3'>SDO</th>";
                            }

                            // Load Sanction
                            if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th colspan='2'>" + SanctionOfLoadBy + "<br/>(" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th colspan='2'>" + SanctionOfLoadBy + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + "OverDays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th colspan='2'>" + SanctionOfLoadBy + "</th>";
                            }

                            // Demand Notice
                            if (ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>SDO<br/>(" + ds.Tables[0].Rows[i]["DemandNoticeDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) * (-1) + "OverDays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th>SDO</th>";
                            }
                            // Demand Notice Payment Verification , Test Report, SCO Generate 
                            if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["LoadApproved"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th colspan='3'>" + FeasClearenceSectionby + "<br/>(" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th colspan='3'>" + FeasClearenceSectionby + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th colspan='3'>" + FeasClearenceSectionby + "</th>";
                            }

                            // Field Execution by Nigam [FieldExecutionStatus=1] or Consumer Self Execution [FieldExecutionStatus=2]
                            if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3")
                            {
                                String str = "";
                                // Consumer Self Execution
                                if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2") { FeasClearenceSectionby = "Consumer"; }

                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCOGenerateStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>" + FeasClearenceSectionby + "<br/>(" + ds.Tables[0].Rows[i]["FENigamDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>" + FeasClearenceSectionby + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                // Consumer Self Execution
                                if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2") { FeasClearenceSectionby = "Consumer"; }

                                strData += "<th>" + FeasClearenceSectionby + "</th>";
                            }

                            // Installation Changed to Installation & Chief Electrical
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0 && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["FEByNigamStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>CEI<br/>(" + ds.Tables[0].Rows[i]["InstallationDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>CEI<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                                {
                                    strData += "<th>CEI</th>";
                                }
                            }

                            // Foward to M&P
                            if (ds.Tables[0].Rows[i]["FWDMPStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FWDMPStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FowardToMPDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>SDO<br/>(" + ds.Tables[0].Rows[i]["FowardToMPDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FowardToMPDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th>SDO</th>";
                            }

                            // M&P Admin
                            if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["FWDMPStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>M&P<br/>(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>M&P<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th>M&P</th>";
                            }
                            //strData += "<li title='M&P for CT/PT testing and sealing of meter.' style='width:131px;'></li>";
                            strData += "</tr></thead>";
                            strData += "<tbody><tr class='field-area'>";
                            // Document Verificaiton
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Docs Acceptance  </div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
                            strData += "</div></div></td>";
                            // Application Verification
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Issue Application Fee</div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + applicationAccepted + " app_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + applicationDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + applicationMessage + "</div>";
                            strData += "</div></div></td>";
                            // Application Fee Verification
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>App Fee Veri.</div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message : </b><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
                            strData += "</div></div></td>";
                            // New Added Load Sanction   SDO
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>FWD (SDO)</div>"; //Sanctioning of Load
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadSanctionSDOAccepted + " lssdo_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionSDODocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionSDOMessge + " </div>";
                            strData += "</div></div></td>";

                            //// Load Sanction  XEN [Division]
                            //k = k + 1;
                            //strData += "<li><div class='heading'>FWD (XEN)</div>"; //Sanctioning of Load
                            //strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='5' class='" + LoadSanctionDivisionAccepted + " lsxen_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDivisionDocs + "";
                            //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionDivisionMessge + " </div>";
                            //strData += "</div></div></li>";

                            // Load Sanction  Load Approve / Connection Feasibile [Load Approve]
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Connection Feasibile/Load Approve</div>"; //Load Sanction(PD) changes [Load Approve]  Sanctioning of Load
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' officeType='5' class='" + LoadSanctionAccepted + " lapd_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionMessge + " </div>";
                            strData += "</div></div></td>";
                            // Demand Notice [ OfficeType='5' ]
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Issue Demand Notice</div>"; //Load Approved
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + LoadApprovedAccepted + " dn_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + loadApprovedMessage + "</div>";
                            strData += "</div></div></td>";
                            // Demand Notice Payment Verification
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>DN Compliance Verification</div>"; //Feasibility Clearance
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FeasibilityClearanceAccepted + " dnv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FeasibilityClearanceDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + FeasibilityClearanceMessage + "</div>";
                            strData += "</div></div></td>";

                            // TestReport Added
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Test Rpt. Verf.</div>"; //Test Report
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + TestReportApprovedAccepted + " trv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + TestReportApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + TestReportApprovedMessage + "</div>";
                            strData += "</div></div></td>";

                            // SCO Generate  Added
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>SCO Generate</div>";//SCO Generate
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + SCOGenerateApprovedAccepted + " sco_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + SCOGenerateApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + SCOGenerateApprovedMessage + "</div>";
                            strData += "</div></div></td>";

                            // Field Execution By Nigam  Added
                            String FEBy = "FE/Application For CEI";  //Field Exc By Nigam
                            if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2")
                            {
                                if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3"))
                                {
                                    FEBy = "Cons. Self Exec"; FENigamApprovedMessage = "Consumer Self Execution is pending by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>";
                                }
                                else if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                                {
                                    FEBy = "Cons. Self Exec"; FENigamApprovedMessage = "Consumer Self Execution is done by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>.<br/>Document uploaded by Consumer.";
                                }
                                k = k + 1;
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) == 0 && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1")
                                {
                                    FEBy = "Field Exc By Nigam";
                                }
                                strData += "<td><div class='heading-txt'>Field Exc By Nigam</div>";//Connection Feasible
                                strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FENigamApprovedAccepted + " fen_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FENigamApprovedDocs + "";
                                strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FENigamApprovedMessage + "</div>";
                                strData += "</div></div></td>";
                            }

                            // SDO Approve Mtr. Install [Installtion]
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                            {
                                k = k + 1;
                                strData += "<td><div class='heading-txt'>Installation & Chief Electrical</div>";
                                strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " mtr_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
                                strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
                                strData += "</div></div></td>";
                            }

                            // SDO Foward to M&P
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>FWD to M&P</div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + FWDMPAccepted + " fwd_mp' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FWDMPDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FWDMPMessage + "</div>";
                            strData += "</div></div></td>";

                            // Connection Approved M&P
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Connection Release</div>";
                            strData += "<div class='status-bar'> <center> <div class='" + ConnectionApprovedAccepted + "' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + ConnectionApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + ConnectionApprovedMessage + "</div>";
                            strData += "</div></div></td>";

                            strData += " </tr></tbody></table><hr/>";
                        }
                        // ConnectedLoad > 500 Changes to  [>2000 and <=5000]  [in this >2000 no between conditions]
                        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 2000)
                        {
                            SanctionOfLoadBy = "Circle";
                            FeasClearenceSectionby = "SDO";

                            // Document , Application Status , Application Fee Verification
                            if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 0)
                                {
                                    strData += "<th colspan='3'>SDO<br/>(" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Days)</th>";
                                }
                                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 1)
                                {
                                    strData += "<th colspan='3'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) + " Days Left)</th>";
                                }
                                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) < 0)
                                {
                                    strData += "<th colspan='3'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th colspan='3'>SDO</th>";
                            }

                            // Load Sanction
                            if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th colspan='3'>" + SanctionOfLoadBy + "<br/>(" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th colspan='3'>" + SanctionOfLoadBy + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + "OverDays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th colspan='3'>" + SanctionOfLoadBy + "</th>";
                            }

                            // Demand Notice
                            if (ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>SDO<br/>(" + ds.Tables[0].Rows[i]["DemandNoticeDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) * (-1) + "OverDays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th>SDO</th>";
                            }
                            // Demand Notice Payment Verification , Test Report, SCO Generate
                            if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["LoadApproved"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th colspan='3'>" + FeasClearenceSectionby + "<br/>(" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th colspan='3'>" + FeasClearenceSectionby + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th colspan='3'>" + FeasClearenceSectionby + "</th>";
                            }

                            // Field Execution by Nigam [FieldExecutionStatus=1] or Consumer Self Execution [FieldExecutionStatus=2]
                            if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3")
                            {
                                String str = "";
                                // Consumer Self Execution
                                if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2") { FeasClearenceSectionby = "Consumer"; }
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCOGenerateStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>" + FeasClearenceSectionby + "<br/>(" + ds.Tables[0].Rows[i]["FENigamDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>" + FeasClearenceSectionby + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) * (-1) + " Overdays)</th>";
                                }

                            }
                            else
                            {
                                // Consumer Self Execution
                                if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2") { FeasClearenceSectionby = "Consumer"; }
                                strData += "<th>" + FeasClearenceSectionby + "</th>";
                            }

                            // Installation Changed to Installation & Chief Electrical
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0 && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["FEByNigamStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>CEI<br/>(" + ds.Tables[0].Rows[i]["InstallationDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>CEI<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                                {
                                    strData += "<th>CEI</th>";
                                }
                            }

                            // Foward to M&P
                            if (ds.Tables[0].Rows[i]["FWDMPStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FWDMPStatus"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FowardToMPDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>SDO<br/>(" + ds.Tables[0].Rows[i]["FowardToMPDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FowardToMPDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th>SDO</th>";
                            }

                            // M&P Admin
                            if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                            {
                                String str = "";
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) >= 0)
                                {
                                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["FWDMPStatus"]) == 2)
                                    {
                                        str = "Left";
                                    }
                                    strData += "<th>M&P<br/>(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Days" + str + ")</th>";
                                }
                                else
                                {
                                    strData += "<th>M&P<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Overdays)</th>";
                                }
                            }
                            else
                            {
                                strData += "<th>M&P</th>";
                            }
                            //strData += "<li title='M&P for CT/PT testing and sealing of meter.' style='width:131px;'></li>";
                            strData += "</tr></thead>";
                            strData += "<tbody><tr class='field-area'>";
                            // Document Verificaiton
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Docs Acceptance  </div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
                            strData += "</div></div></td>";
                            // Application Verification
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Issue Application Fee</div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + applicationAccepted + " app_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + applicationDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + applicationMessage + "</div>";
                            strData += "</div></div></td>";
                            // Application Fee Verification
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>App Fee Veri.</div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message : </b><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
                            strData += "</div></div></td>";
                            // New Added Load Sanction   SDO
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>FWD (SDO)</div>"; //Sanctioning of Load
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadSanctionSDOAccepted + " lssdo_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionSDODocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionSDOMessge + " </div>";
                            strData += "</div></div></td>";
                            // Load Sanction  XEN [Division]
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>FWD (XEN)</div>"; //Sanctioning of Load
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='5' class='" + LoadSanctionDivisionAccepted + " lsxen_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDivisionDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionDivisionMessge + " </div>";
                            strData += "</div></div></td>";
                            //// Load Sanction  SE [Circle]
                            //k = k + 1;
                            //strData += "<li><div class='heading'>LS (SE)</div>"; //Sanctioning of Load
                            //strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='4' class='" + LoadSanctionCircleAccepted + " lsse_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionCircleDocs + "";
                            //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionCircleMessge + " </div>";
                            //strData += "</div></div></li>";

                            // Load Sanction  Planning Division  Changes [Load Approve]
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Connection Feasibile/Load Approve</div>"; //Load Sanction(PD) changes [Load Approve]  Sanctioning of Load
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' officeType='9' class='" + LoadSanctionAccepted + " lapd_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionMessge + " </div>";
                            strData += "</div></div></td>";
                            // Demand Notice [ OfficeType='5' ]
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Issue Demand Notice</div>"; //Load Approved
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + LoadApprovedAccepted + " dn_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + loadApprovedMessage + "</div>";
                            strData += "</div></div></td>";
                            // Demand Notice Payment Verification
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>DN Compliance Verification</div>"; //Feasibility Clearance
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FeasibilityClearanceAccepted + " dnv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FeasibilityClearanceDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + FeasibilityClearanceMessage + "</div>";
                            strData += "</div></div></td>";

                            // TestReport Added
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Test Rpt. Verf.</div>"; //Test Report
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + TestReportApprovedAccepted + " trv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + TestReportApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + TestReportApprovedMessage + "</div>";
                            strData += "</div></div></td>";

                            // SCO Generate  Added
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>SCO Generate</div>";//SCO Generate
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + SCOGenerateApprovedAccepted + " sco_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + SCOGenerateApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + SCOGenerateApprovedMessage + "</div>";
                            strData += "</div></div></td>";

                            // Field Execution By Nigam  Added
                            String FEBy = "FE/Application For CEI";  //Field Exc By Nigam
                            if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2")
                            {
                                if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3"))
                                {
                                    FEBy = "Cons. Self Exec"; FENigamApprovedMessage = "Consumer Self Execution is pending by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>";
                                }
                                else if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                                {
                                    FEBy = "Cons. Self Exec"; FENigamApprovedMessage = "Consumer Self Execution is done by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>.<br/>Document uploaded by Consumer.";
                                }
                                k = k + 1;
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) == 0 && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1")
                                {
                                    FEBy = "Field Exc By Nigam";
                                }
                                strData += "<td><div class='heading-txt'>Field Exc By Nigam</div>";//Connection Feasible
                                strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FENigamApprovedAccepted + " fen_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FENigamApprovedDocs + "";
                                strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FENigamApprovedMessage + "</div>";
                                strData += "</div></div></td>";
                            }

                            // SDO Approve Mtr. Install [Installtion]
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                            {
                                k = k + 1;
                                strData += "<td><div class='heading-txt'>Installation & Chief Electrical</div>";
                                strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " mtr_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
                                strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
                                strData += "</div></div></td>";
                            }

                            // SDO Foward to M&P
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>FWD to M&P</div>";
                            strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + FWDMPAccepted + " fwd_mp' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FWDMPDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FWDMPMessage + "</div>";
                            strData += "</div></div></td>";

                            // Connection Approved M&P
                            k = k + 1;
                            strData += "<td><div class='heading-txt'>Connection Release</div>";
                            strData += "<div class='status-bar'> <center> <div class='" + ConnectionApprovedAccepted + "' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + ConnectionApprovedDocs + "";
                            strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + ConnectionApprovedMessage + "</div>";
                            strData += "</div></div></td>";

                            strData += " </tr></tbody></table><hr/>";
                        }

                        k++;
                    }
                    //if (RecordFrom == 1)
                    //{
                    //    spanRecordDetail.InnerText = "" + RecordFrom + "-" + RecordTo + " of " + RecordCount + "";
                    //    RecordFrom = RecordTo;
                    //}
                    //else
                    //{
                    //    Int32 CountPlus = (Convert.ToInt32(PrevCount.Value) + 1);
                    //    spanRecordDetail.InnerText = "" + CountPlus + "-" + RecordCount + " of " + RecordCount + "";
                    //}
                    //btnPrevious.Enabled = true;
                    //btnNumbering.Enabled = true;
                    //btnNext.Enabled = true;

                    if (RecordFrom == 1)
                    {
                        spanRecordDetail.InnerText = "" + RecordFrom + "-" + RecordTo + " of " + RecordCount + "";
                        RecordFrom = RecordTo;
                        // hdnvalue.Value = "2";
                    }
                    else
                    {
                        if (hdnNext.Value == "1")
                        {
                            int presentRecord = RecordFrom * Convert.ToInt32(hdnvalue.Value);

                            if (RecordCount > presentRecord)
                            {
                                if ((RecordCount - presentRecord) >= 10)
                                {
                                    Int32 CountPlus = (Convert.ToInt32(PrevCount.Value) + 1);
                                    //spanRecordDetail.InnerText = "" + CountPlus + "-" + RecordCount + " of " + RecordCount + "";
                                    spanRecordDetail.InnerText = "" + CountPlus + "-" + presentRecord + " of " + RecordCount + "";
                                    PrevCount.Value = presentRecord.ToString();
                                }
                                else
                                {
                                    Int32 CountPlus = (Convert.ToInt32(PrevCount.Value) + 1);
                                    spanRecordDetail.InnerText = "" + CountPlus + "-" + presentRecord + " of " + RecordCount + "";
                                    PrevCount.Value = presentRecord.ToString();
                                }
                            }
                            else
                            {
                                Int32 CountPlus = (Convert.ToInt32(PrevCount.Value) + 1);
                                spanRecordDetail.InnerText = "" + CountPlus + "-" + RecordCount + " of " + RecordCount + "";
                            }
                        }
                        else if (hdnPrev.Value == "1")
                        {
                            int presentRecord = RecordFrom * Convert.ToInt32(hdnvalue.Value);

                            if (RecordCount > presentRecord)
                            {
                                if ((RecordCount - presentRecord) >= 10)
                                {
                                    PrevCount.Value = (presentRecord - 10).ToString();
                                    Int32 CountPlus = (Convert.ToInt32(PrevCount.Value) + 1);
                                    spanRecordDetail.InnerText = "" + CountPlus + "-" + presentRecord + " of " + RecordCount + "";
                                    PrevCount.Value = presentRecord.ToString();
                                }
                                else
                                {
                                    PrevCount.Value = (presentRecord - 10).ToString();
                                    Int32 CountPlus = (Convert.ToInt32(PrevCount.Value) + 1);
                                    spanRecordDetail.InnerText = "" + CountPlus + "-" + presentRecord + " of " + RecordCount + "";
                                    PrevCount.Value = presentRecord.ToString();
                                }
                                btnSendPendingMail.Visible = true;
                            }

                        }
                    }
                }
                else
                {
                    strData += "<span><h4 style='margin-left:427px;margin-top:55px;'> No Record Found.</h4></span>";
                    RecordFrom = 0;
                    spanRecordDetail.InnerText = "" + RecordFrom + "-" + RecordTo + " of " + RecordCount + "";
                    btnPrevious.Enabled = false;
                    btnNumbering.Enabled = false;
                    btnNumbering.Text = "0";
                    btnNext.Enabled = false;
                    dvPaging.Visible = false;
                }

                if (ds.Tables[1].Rows.Count > 0)
                {
                    strDetail += "<h4 style='text-align: center;' class='smaller lighter green'><i class='icon-list alert-success'></i><span style='color: Green'>Summarized Detail</span></h4>";

                    strDetail += "<table class='table table-bordered table-striped' id='tblTrackingDetail'><thead><th>Total New Connection</th><th>Document Uploaded Connection</th><th>Total Load Applied KW</th><th>Total Load Applied KVA</th><th>Pending Connection</th></thead><tbody>";
                    strDetail += "<tr><td>" + ds.Tables[1].Rows[0]["NewConnection"] + "</td><td>" + ds.Tables[1].Rows[0]["DocumentUploadedConnection"] + "</td><td>" + ds.Tables[1].Rows[0]["LoadKW"] + "</td><td>" + ds.Tables[1].Rows[0]["LoadKVA"] + "</td><td>" + ds.Tables[1].Rows[0]["PendConnection"] + "</td></tr>";
                    strDetail += "</tbody></table";
                    //}
                }
                else
                {
                    strDetail += "<h4 style='text-align: center;' class='smaller lighter green'><i class='icon-list alert-success'></i><span style='color: Green'>Summarized Detail</span></h4><span><h4 style='margin-left:590px;margin-top:55px;'> No Record Found.</h4></span>";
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


    [Serializable]
    public sealed class MyReportServerCredentials : IReportServerCredentials
    {
        public WindowsIdentity ImpersonationUser
        {
            get
            {
                // Use the default Windows user.  Credentials will be
                // provided by the NetworkCredentials property.
                return null;
            }
        }

        public ICredentials NetworkCredentials
        {
            get
            {
                // Read the user information from the Web.config file.  
                // By reading the information on demand instead of 
                // storing it, the credentials will not be stored in 
                // session, reducing the vulnerable surface area to the
                // Web.config file, which can be secured with an ACL.

                // User name
                //string userName =
                //    ConfigurationManager.AppSettings
                //        ["MyReportViewerUser"];

                //string userName = System.Configuration.ConfigurationSettings.AppSettings["usrname"];
                string userName = ConfigurationManager.AppSettings["usrname"];
                if (string.IsNullOrEmpty(userName))
                    throw new Exception(
                        "Missing user name from web.config file");

                // Password
                //string password =
                //    ConfigurationManager.AppSettings
                //        ["MyReportViewerPassword"];

                string password = System.Configuration.ConfigurationSettings.AppSettings["password"];

                if (string.IsNullOrEmpty(password))
                    throw new Exception(
                        "Missing password from web.config file");

                // Domain

                //string domain =
                //    ConfigurationManager.AppSettings
                //        ["MyReportViewerDomain"];

                // string domain ="";

                //if (string.IsNullOrEmpty(domain))
                //    throw new Exception(
                //        "Missing domain from web.config file");

                return new NetworkCredential(userName, password, "");
            }
        }

        public bool GetFormsCredentials(out Cookie authCookie,
                    out string userName, out string password,
                    out string authority)
        {
            authCookie = null;
            userName = null;
            password = null;
            authority = null;

            // Not using form credentials
            return false;
        }
    }
    protected void btnSendPendingMail_Click(object sender, EventArgs e)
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

        try
        {
            if (con.State == ConnectionState.Closed || con.State == ConnectionState.Broken)
            {
                con.Open();
            }

            SqlParameter[] Params =   { 
                                            new SqlParameter("@SubdivID",Session["SubDivisionOffice"].ToString()),
                                            new SqlParameter("@CircleCode",Session["CircleOffice"].ToString())
                                         };

            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "SendEmailOverDate", Params);


            DataTable dtSE = ds.Tables[0];
            dtSE.DefaultView.RowFilter = "ConnectedLoad<=500";  // Load Approve  load<=50  changes to [<=500 SDO A11]
            DataView dtAppStatusView = dtSE.DefaultView;
            dtAppStatusView.Sort = "Date DESC";
            dtSE = dtAppStatusView.ToTable();

            DataTable dtMD = ds.Tables[0];
            dtMD.DefaultView.RowFilter = "ConnectedLoad>500";  // IF CONNECTED LOAD IS GREATER THEN 50     Load >50 && <=500 [XEN/OP   AmbalaCantt] Changes to [>500]
            DataView dtAppStatusViewMD = dtMD.DefaultView;
            dtAppStatusViewMD.Sort = "Date DESC";
            dtMD = dtAppStatusViewMD.ToTable();

            // IF CONNECTED LOAD IS <=50 
            if (ds.Tables.Count > 0 && ds != null)
            {
                // Load Approve  load<=50  changes to [<=500 SDO A11]
                if (dtSE.Rows.Count > 0 && Convert.ToInt64(dtSE.Rows[0]["ConnectedLoad"]) <= 500)
                {
                    String strDataEmail = "<table width='100%' border='1px' bordercolor='#000'><thead><th>Name</th><th>Address</th><th>Phone Number</th><th>Email Id</th><th>Applied Date</th></thead><tbody>";
                    String EmailID = String.Empty;
                    if (dtSE.Rows[0]["DivisionEmailID"].ToString() != "NA")
                    {
                        if (Session["OfficeType"].ToString() == "3")        // Circle
                        {
                            EmailID = dtSE.Rows[0]["DivisionEmailID"].ToString();
                        }
                        else if (Session["OfficeType"].ToString() == "5")       // Division 
                        {
                            EmailID = dtSE.Rows[0]["MDEmailID"].ToString();
                        }
                    }
                    else
                    {
                        EmailID = ConfigurationManager.AppSettings["AdminEmailID"].ToString();
                    }
                    for (int i = 0; i < dtSE.Rows.Count; i++)
                    {
                        strDataEmail += "<tr><td>" + dtSE.Rows[i]["Name"] + "</td><td>" + dtSE.Rows[i]["FullAddress"] + "</td><td>" + dtSE.Rows[i]["PhoneNumber"] + "</td><td>" + dtSE.Rows[i]["EmailID"] + "</td><td>" + dtSE.Rows[i]["Date"] + "</td></tr>";
                    }

                    strDataEmail += "</tbody><table>";

                    SendEmail(EmailID, "HT Connection Approval Pending. Connected Load <=500", strDataEmail);
                }
                // IF CONNECTED LOAD IS GREATER THEN 50     Load >50 && <=500 [XEN/OP   AmbalaCantt] Changes to [>500]
                if (dtMD.Rows.Count > 0 && Convert.ToInt64(dtMD.Rows[0]["ConnectedLoad"]) > 500)
                {
                    String strDataEmail = "<table width='100%' border='1px' bordercolor='#000'><thead><th>Name</th><th>Address</th><th>Phone Number</th><th>Email Id</th><th>Applied Date</th></thead><tbody>";
                    String EmailID = String.Empty;
                    if (dtMD.Rows[0]["DivisionEmailID"].ToString() != "NA")
                    {
                        if (Session["OfficeType"].ToString() == "3")        // Circle
                        {
                            EmailID = dtMD.Rows[0]["DivisionEmailID"].ToString();
                        }
                        else if (Session["OfficeType"].ToString() == "5")       // Division 
                        {
                            EmailID = dtMD.Rows[0]["MDEmailID"].ToString();
                        }
                    }
                    else
                    {
                        EmailID = ConfigurationManager.AppSettings["AdminEmailID"].ToString();
                    }
                    for (int i = 0; i < dtMD.Rows.Count; i++)
                    {
                        strDataEmail += "<tr><td>" + dtMD.Rows[i]["Name"] + "</td><td>" + dtMD.Rows[i]["FullAddress"] + "</td><td>" + dtMD.Rows[i]["PhoneNumber"] + "</td><td>" + dtMD.Rows[i]["EmailID"] + "</td><td>" + dtMD.Rows[i]["Date"] + "</td></tr>";
                    }

                    strDataEmail += "</tbody><table>";
                    SendEmail(EmailID, "HT Connection Approval Pending. Connected Load >500", strDataEmail);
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

    public String SendEmail(String EmailId, String Subject, String Description)
    {
        String result = "";
        try
        {
            if (EmailId != "")
            {

                StringBuilder mailBody = new StringBuilder();
                mailBody.Append("<table width='100%' border='1px' bordercolor='#000'>");
                mailBody.Append("<tr>");
                mailBody.Append("<th><h1>Uttar Haryana Bijli Vitran Nigam</h1></th>");
                mailBody.Append("</tr>");
                mailBody.Append("<tr>");
                mailBody.Append("<td>Dear Sir, <br /><p>Connection status approval is pending for the following users and approval days for connection had exceding the limit.</td>");
                mailBody.Append("</tr>");
                mailBody.Append("<tr>");
                mailBody.Append("<td>" + Description + "</td>");
                mailBody.Append("</tr>");
                mailBody.Append("<tr>");
                mailBody.Append("<td>Thanks & Regards</td>");
                mailBody.Append("</tr>");
                mailBody.Append("<tr>");
                mailBody.Append("<td>Uttar Haryana Bijli Vitran Nigam</td>");
                mailBody.Append("</tr>");
                mailBody.Append("</table>");

                String from = "", pwd = "";
                from = ConfigurationManager.AppSettings["AdminEmailID"].ToString();
                pwd = ConfigurationManager.AppSettings["AdminEmailPwd"].ToString();
                System.Net.Mail.MailMessage Mail = new System.Net.Mail.MailMessage(from, EmailId);
                Mail.Sender = new System.Net.Mail.MailAddress(from);
                Mail.From = new System.Net.Mail.MailAddress(from);
                Mail.Subject = Subject;
                System.Net.Mail.SmtpClient client = new System.Net.Mail.SmtpClient("smtp.googlemail.com", 587);
                client.UseDefaultCredentials = false;
                client.Credentials = new System.Net.NetworkCredential(from, pwd);
                Mail.IsBodyHtml = true;
                Mail.Priority = System.Net.Mail.MailPriority.High;
                client.EnableSsl = true;
                Mail.Body = mailBody.ToString();
                client.Send(Mail);
                Mail.Dispose();
                result = "SUCCESS";
                String st = "<script language='javascript' type=text/javascript>alert('Email send successfully to the user.')</script>";
                ClientScript.RegisterStartupScript(GetType(), "popup", "" + st + "");
            }
        }
        catch (Exception ex)
        {
            result = "FAIL";

            throw new Exception(ex.ToString());
        }

        return result;
    }
    protected void btnPrevious_Click(object sender, EventArgs e)
    {
        hdnNext.Value = "0";
        hdnPrev.Value = "1";
        hdnvalue.Value = (Convert.ToInt32(hdnvalue.Value) - 1).ToString();
        RecordFrom = 10;
        PageNum = Convert.ToInt32(btnNumbering.Text);

        if (PageNum > 1)
        {
            PageNum = Convert.ToInt32(hdnvalue.Value);
            btnNumbering.Text = PageNum.ToString();
            //PageNum = PageNum - 1;
            //btnNumbering.Text = PageNum.ToString();
            SearchConnection();
        }
        else
        {

            btnPrevious.Enabled = false;
            SearchConnection();
        }
    }

    protected void btnNext_Click(object sender, EventArgs e)
    {
        hdnNext.Value = "1";
        hdnPrev.Value = "0";
        if (PageNum > 0)
        {
            status = 1;
            PageNum = Convert.ToInt32(hdnvalue.Value) + 1;
            btnNumbering.Text = PageNum.ToString();
            hdnvalue.Value = (Convert.ToInt32(hdnvalue.Value) + 1).ToString();
            SearchConnection();
            if (btnNumbering.Text == "0")
            {
                btnPrevious.Enabled = false;
            }
            else
            {
                btnPrevious.Enabled = true;
            }
        }
    }
}