using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using Microsoft.ApplicationBlocks.Data;


public partial class UpdateExistingConnection : System.Web.UI.Page
{
    public String strData = string.Empty;
    public string UserName = string.Empty;
    public String ApplicationName = String.Empty;
    public String Logo = String.Empty;
    SqlConnection con = new SqlConnection();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            hdnType.Value = Session["OfficeType"].ToString();
            hdnSDOID.Value = Session["SerialCode"].ToString();
            UserName = Session["UserName"].ToString();
            ApplicationName = Session["Name"].ToString();
            if (ApplicationName == "DAKSHIN")
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/dhbvn_small.png'>";
            }
            else
            {
                Logo = "<img alt='' style='height: 26px; width: 26px; margin-right: 5px;' src='bootstrap/img/uhbvn_small.png'>";
            }
            GetLastLogin();
            if (!IsPostBack)
            {
                hdnOfficeType.Value = Session["OfficeType"].ToString();
                //Session["EFormNumber"] = txtEFormNo.Text;

            }
            else
            {
                hdnOfficeType.Value = Session["OfficeType"].ToString();
                if (hdnEFormNumber.Value != null && hdnEFormNumber.Value != "")
                {
                    SearchConnection();
                    //txtEFormNo.Text = hdnEFormNumber.Value;
                    //Session["EFormNumber"] = "";
                    hdnEFormNumber.Value = string.Empty;
                }
            }
        }
        else
        {
            Response.Redirect("Login.aspx");

        }
    }
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        hdnEFormNumber.Value = txtEFormNo.Text;
        SearchConnection();
        // Set E-Form Number
        //Session["EFormNumber"] = txtEFormNo.Text;
    }

    private void SearchConnection()
    {
        try
        {
            strData = String.Empty;
           // con = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);        // UHDemo database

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


            if (con.State == ConnectionState.Broken || con.State == ConnectionState.Closed)
                con.Open();

            SqlParameter[] Params = 
             {
                 new SqlParameter("@SubdivID", Session["SubDivisionOffice"].ToString()), 
                 new SqlParameter("@DivCode", Session["DivisonOffice"].ToString()),
                 new SqlParameter("@CircleCOde", Session["CircleOffice"].ToString()),
                 new SqlParameter("@EFormNumber",txtEFormNo.Text==""?Session["EFormNumber"].ToString():txtEFormNo.Text)
            };
            DataSet dtHTConnDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetConnectionsByID", Params);

            GetConnectionDetail(dtHTConnDetail, con);

            NewConnection.Visible = true;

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

    private void GetConnectionDetail(DataSet ds, SqlConnection con)
    {
        String progressSatus = "InProcess";
        String style = "color:gray;";

        String Message = "Document approval pending.";
        String Docs = "<div class='mid-code'></div>";

        String FeeMessage = "Application fee approval pending.";
        String feedocs = "<div class='mid-code'></div>";
        String feeAccepted = "code";

        String applicationMessage = "";
        String applicationDocs = "";

        String LoadSanctionMessge = "Load sanctioning is pending";
        String LoadSanctionDocs = "<div class='mid-code'></div>";
        String LoadSanctionAccepted = "code";
        // New Added
        String LoadSanctionSDOMessge = "Load sanctioning is pending";
        String LoadSanctionSDODocs = "<div class='mid-code'></div>";
        String LoadSanctionSDOAccepted = "code";

        String LoadSanctionDivisionMessge = "Load sanctioning is pending";
        String LoadSanctionDivisionDocs = "<div class='mid-code'></div>";
        String LoadSanctionDivisionAccepted = "code";

        // New Added End
        String loadApprovedMessage = "Issue demand notice approval pending";    // Demand Notice         // Load approval
        String LoadApprovedDocs = "<div class='mid-code'></div>";
        String LoadApprovedAccepted = "code";

        String MeterInstallMessage = "installation pending.";
        String MeterInstallDocs = "<div class='mid-code'></div>";
        String MeterInstallAccepted = "code";

        String FeasibilityClearanceMessage = "Demand notice payment approval pending.";       // Demand Notice Payment Verification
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

        // New Added [21-02-2014]
        String FENigamApprovedMessage = "Field Execution By Nigam approval pending.";
        String FENigamApprovedDocs = "<div class='mid-code'></div>";
        String FENigamApprovedAccepted = "code";

        // New Added [05-12-2013]
        String FWDMPMessage = "Foward to M&P approval pending.";
        String FWDMPDocs = "<div class='mid-code'></div>";
        String FWDMPAccepted = "code";

        String documentAccepted = "code";
        String applicationAccepted = "code";
        String sectionBy = "SDO";
        String UserPic = "";

        String SanctionOfLoadBy = "";
        String FeasClearenceSectionby = "";

        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            int intApplicationId = Convert.ToInt32(ds.Tables[0].Rows[0]["ID"].ToString());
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

                //Connection Feasible Changes  Meter Install (SDO)  [MessageId=7]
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

                strData += "<div class='new-conection'>";

                strData += "<div class='pull-right'> <div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>E-Form No. :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["ApplicationNumber"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Applicant Name :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["Name"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Email ID :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["EmailID"] + "</span></div>";
                strData += "</div>";

                strData += "<div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Phone Number :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["PhoneNumberPermanent"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Connection Load :</strong></span>&nbsp;<span class='textlabel ApploadValue'>" + ds.Tables[0].Rows[i]["ConnectedLoad"] + " " + ds.Tables[0].Rows[i]["ConnectedLoadType"] + "</span></div>"; //" " + ds.Tables[0].Rows[i]["ConnectedLoadType"] +
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Contract Demand  :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVA"] + " " + ds.Tables[0].Rows[i]["ConnectedLoadKWKVAType"] + "</span></div>"; //Voltage Required  [VoltageType]
                strData += "</div>";

                strData += "<div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Applied Date :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["Date"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>A&A Form Date :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["ApplicationApprovedDate"] + "</span></div>";
                //strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Voltage Required :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["VoltageRequired"] + " " + ds.Tables[0].Rows[i]["VoltageType"] + "</span></div>";

                strData += "</div>";

                // Value set in Hidden Field
                AppliedDate.Value = ds.Tables[0].Rows[i]["Date"].ToString();
                string caption = "Days Left";
                Int64 Overdyas = 0;
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["Approved"]) != 2)
                {
                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["DaysLeft"]) < 0)
                    {
                        caption = "OverDays";
                        Overdyas = (-1) * Convert.ToInt64(ds.Tables[0].Rows[i]["DaysLeft"]);
                    }
                    else
                    {
                        Overdyas = Convert.ToInt64(ds.Tables[0].Rows[i]["DaysLeft"]);
                    }
                }

                strData += "<div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong></strong></span>&nbsp;<span class='textlabel'></span></div>";
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["Approved"]) != 2)
                {
                    strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Days Pass :</strong></span>&nbsp;<span style='color:green;' class='textlabel'>" + ds.Tables[0].Rows[i]["DaysPass"] + "</span></div>";
                    strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>" + caption + " :</strong></span>&nbsp;<span style='color:red;' class='textlabel'>" + Overdyas + "</span></div>";
                }
                strData += "</div>";

                strData += "<div class='clearfix'></div>";
                // ********************************************  Button Details *****************************************
                Int32 UnreadMessages = 0;
                String spanUnreadMessages = "<span style='color:green;'> ( 0 ) </span>";
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["UnReadMessages"]) != 0)
                {
                    UnreadMessages = Convert.ToInt32(ds.Tables[0].Rows[i]["UnReadMessages"]);
                    spanUnreadMessages = "<span style='color:red;'> ( " + UnreadMessages + " )</span>";
                }

                // strData += "<div style='margin-left:600px;margin-top:-14px;' class='pull-left'><a href='PrintConnectionReport.aspx?RType=NewCon&&ID=" + ds.Tables[0].Rows[i]["ID"] + "' id='" + ds.Tables[0].Rows[i]["ID"] + "' style='text-decoration:none;width:100px;margin-right:4px;' class='btn btn-mini btn-danger no-radius'>Print</a><a id='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0);' onclick='return HistoryDetail(this);' style='text-decoration:none;width:40px;' class='btn btn-mini btn-danger no-radius'>History</a> <a class='btn btn-mini btn-danger no-radius' style='text-decoration:none;margin:top:5px;' onclick='return GetLatestMessages(this);' href='javascript:void(0);' id='" + ds.Tables[0].Rows[i]["ID"] + "' Count='" + UnreadMessages + "'> Unread Messages " + spanUnreadMessages + "</a></div><div></div>";
                strData += "<div style='margin-left:1000px;margin-top:3px;' class='pull-left'><a target='_New' href='PrintConnectionReport.aspx?RType=NewCon&&ID=" + ds.Tables[0].Rows[i]["ID"] + "' id='" + ds.Tables[0].Rows[i]["ID"] + "' style='text-decoration:none;width:100px;margin-right:4px;' class='btn btn-mini btn-danger no-radius'>Print</a><a id='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0);' onclick='return HistoryDetail(this);' style='text-decoration:none;width:40px;margin-right:5px;' class='btn btn-mini btn-danger no-radius'>Detail</a></div><div></div>";//<a class='btn btn-mini btn-danger no-radius' style='text-decoration:none;margin:top:5px;' onclick='return GetLatestMessages(this);' href='javascript:void(0);' id='" + ds.Tables[0].Rows[i]["ID"] + "' Count='" + UnreadMessages + "'> Unread Messages " + spanUnreadMessages + "</a>
                strData += "</div>";
                strData += "<div class='clearfix'></div></div>";

                String DocRemarks = "No Remarks.", AppStatusRemarks = "No Remarks.", AppFeeRemarks = "No Remarks.", SanctionLoadRemarks = "No Remarks.", LoadApproveRemarks = "No Remarks.",
                                    FeasClearanceRemarks = "No Remarks.", MeterInstallRemarks = "No Remarks.", ConnectionApproveRemarks = "No Remarks.";
                // New Added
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
                    MeterInstallRemarks = dtConnFeas.Rows[0]["Remarks"].ToString();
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

                // ******************************************** Document Approval *******************************************

                //if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationStatus"]) == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //{
                //    Message = "Document Approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
                //    Docs = "<a class='lnkDocsVerify' onclick='return lnkDocsVerify(this);' dir='" + ds.Tables[0].Rows[i]["ID"] + "' reg='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='0' uname='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                //    documentAccepted = "code";
                //}
                //else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationStatus"]) == "1")
                //{
                //    Message = "Document Approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
                //    Docs = "<div class='mid-code'></div>";
                //    documentAccepted = "code";
                //}

                //else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationStatus"]) == "2")
                //{
                //    Message = "Document verified by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
                //    Docs = "<div class='mid-green-code'></div>";
                //    documentAccepted = "green-code";
                //}
                //else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationStatus"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //{
                //    Message = "Document rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
                //    Docs = "<a class='lnkDocsVerify' onclick='return lnkDocsVerify(this);' dir='" + ds.Tables[0].Rows[i]["ID"] + "' reg='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='0' uname='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0);'><div class='mid-red-code'></div></a>";
                //    documentAccepted = "red-code";
                //}
                //else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationStatus"]) == "3")
                //{
                //    Message = "Document rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
                //    Docs = "<div class='mid-red-code'></div>";
                //    documentAccepted = "red-code";
                //}

                // ******************************************** Applicaiton Approval Changes To Issue Application Fee *******************************************
                //if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)

                if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                {
                    applicationMessage = "<a  href='javascript:void(0);' id='lnkApplicationVerify' class='updateStatus center' onclick='return UpdateIssueAppFeeStatus(this);' officetype='3' Voltage='" + ds.Tables[0].Rows[i]["VoltageID"].ToString() + "' ApplicationFee='" + ds.Tables[0].Rows[i]["ApplicationFee"].ToString() + "' OfficeName='" + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' loadType='" + ds.Tables[0].Rows[i]["ConnectedLoadType"] + "' loadKVA='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVA"] + "' loadKVAType='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVAType"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' status='0' dir='" + ds.Tables[0].Rows[i]["ID"] + "' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "'><div class='status-bar app_area pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                }
                else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1")
                {
                    applicationMessage = "<div class='center app_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                }
                else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2")
                {

                    //Updated by Hardeepinder singh Dhindsa
                    applicationMessage = "<a  href='javascript:void(0);' id='lnkApplicationVerify' class='updateStatus center' SiteVisitDate='" + ds.Tables[0].Rows[i]["SiteVisitDate"] + "'  ApplicationFee='" + ds.Tables[0].Rows[i]["ApplicationFee"].ToString() + "' onclick='return ShowIssueApplicationStatus(this);'" + "' AppId='" + intApplicationId + "'><div class='center app_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["ApplicationApprovedDate"] + ")</label></div></div></a>";                   
                    // applicationMessage = "<div class='center app_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";

                }
                else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                {
                    applicationMessage = "<a  href='javascript:void(0);' id='lnkApplicationVerify' class='updateStatus center' onclick='return UpdateIssueAppFeeStatus(this);' Voltage='" + ds.Tables[0].Rows[i]["VoltageID"].ToString() + "' ApplicationFee='" + ds.Tables[0].Rows[i]["ApplicationFee"].ToString() + "' officetype='3' OfficeName='" + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' loadType='" + ds.Tables[0].Rows[i]["ConnectedLoadType"] + "' loadKVA='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVA"] + "' loadKVAType='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVAType"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' status='0' dir='" + ds.Tables[0].Rows[i]["ID"] + "' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "'><div class='status-bar app_area pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";

                }
                else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3")
                {
                    applicationMessage = "<div class='center app_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";

                }

                // Connection Load is < 50 then SDO Sanction of Load  [Load Approve] [OfficeType=3] [SDO A11]  [<=50] changes [<500 SDO A11] Handle by SDO
                //if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                //{
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString().ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        LoadSanctionMessge = "<a id='lnkSanctionLoad'  href='javascript:void(0)' onclick='return UpdateStatus(this);' class='center updateStatus' OfficeType='3' OfficeName='" + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "' Voltage='" + ds.Tables[0].Rows[i]["VoltageID"].ToString() + "'  status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' loadType='" + ds.Tables[0].Rows[i]["ConnectedLoadType"] + "' loadKVA='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVA"] + "' loadKVAType='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVAType"] + "'><div class='status-bar la_area pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1")
                    {
                        LoadSanctionMessge = "<div class='center la_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "1")
                    {
                        LoadSanctionMessge = "<div class='center la_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "2")
                    {
                        //Updated by hardeepinder Singh 
                        LoadSanctionMessge = "<a  href='javascript:void(0);' id='lnkSanctionLoad' class='updateStatus center' onclick='return ShowLoadSanctionDetails(this);'" + "' AppId='" + intApplicationId + "'><div class='center la_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["SanctionLoadApprovedDate"] + ")</label></div></div></a>";
                        //LoadSanctionMessge = "<a id='lnkSanctionLoad'  href='javascript:void(0)' onclick='return ShowLoadSanctionDetails(this);' class='center updateStatus' AppId='" + intApplicationId + "><div class='center status-bar progress-status'><div >Approved</div></div></a>";
                        //LoadSanctionMessge = "<a id='lnkSanctionLoad'  href='javascript:void(0)' onclick='return ShowLoadSanctionDetails(this);' class='center updateStatus' ModifyLoadApproved='" + dsAppDocs.Tables[3].Rows[0]["ModifyLoadApproved"].ToString() + "' ConnectedLoadKWKVA='" + dsAppDocs.Tables[3].Rows[0]["ConnectedLoadKWKVA"] + "' DateOfLoadSanctioned='" + dsAppDocs.Tables[3].Rows[0]["DateOfLoadSanctioned"] + "' LoadSanctionedBy='" + dsAppDocs.Tables[3].Rows[0]["LoadSanctionedBy"] + "' NameOfSubStation='" + dsAppDocs.Tables[3].Rows[0]["NameOfSubStation"].ToString() + "' NameOfFeeder='" + dsAppDocs.Tables[3].Rows[0]["NameOfFeeder"].ToString() + "' TypeOfFeeder='" + dsAppDocs.Tables[3].Rows[0]["TypeOfFeeder"] + "' NameOfTransformer='" + dsAppDocs.Tables[3].Rows[0]["NameOfTransformer"] + "' Remarks='" + dsAppDocs.Tables[5].Rows[0]["Remarks"] + "'><div class='center status-bar progress-status'><div >Approved</div></div></a>";
                        //end
                        // LoadSanctionMessge = "<div class='center status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='app_area'>Approved</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        LoadSanctionMessge = "<a id='lnkSanctionLoad'  href='javascript:void(0)' onclick='return UpdateStatus(this);' class='center updateStatus' OfficeType='3' OfficeName='" + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' loadType='" + ds.Tables[0].Rows[i]["ConnectedLoadType"] + "' loadKVA='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVA"] + "' loadKVAType='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVAType"] + "'><div class='status-bar la_area pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3")
                    {
                        LoadSanctionMessge = "<div class='center la_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
               // }
                //if Connection Load  >50 and <=500 then Division [OfficeType=5] [XEN/OP   AmbalaCantt] Changes to [>500 and <=2000]
                //else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 2000)
                //{
                //    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString().ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //    {
                //        LoadSanctionMessge = "<a id='lnkSanctionLoad' href='javascript:void(0)' onclick='return UpdateStatus(this);' class='center updateStatus' OfficeType='3' OfficeName='" + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' loadType='" + ds.Tables[0].Rows[i]["ConnectedLoadType"] + "' loadKVA='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVA"] + "' loadKVAType='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVAType"] + "'><div class='status-bar la_area pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                //    }
                //    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1")
                //    {
                //        LoadSanctionMessge = "<div class='center la_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "1")
                //    {
                //        LoadSanctionMessge = "<div class='center la_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "2")
                //    {
                //        //Updated by hardeepinder Singh 
                //        LoadSanctionMessge = "<a  href='javascript:void(0);' id='lnkSanctionLoad' class='updateStatus center' onclick='return ShowLoadSanctionDetails(this);' AppId='" + intApplicationId + "'><div class='center la_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["SanctionLoadApprovedDate"] + ")</label></div></div></a>";
                //        //LoadSanctionMessge = "<a id='lnkSanctionLoad'  href='javascript:void(0)' onclick='return ShowLoadSanctionDetails(this);' class='center updateStatus' AppId='" + intApplicationId + "><div class='center status-bar progress-status'><div >Approved</div></div></a>";
                //        //LoadSanctionMessge = "<a id='lnkSanctionLoad'  href='javascript:void(0)' onclick='return ShowLoadSanctionDetails(this);' class='center updateStatus' ModifyLoadApproved='" + dsAppDocs.Tables[3].Rows[0]["ModifyLoadApproved"].ToString() + "' ConnectedLoadKWKVA='" + dsAppDocs.Tables[3].Rows[0]["ConnectedLoadKWKVA"] + "' DateOfLoadSanctioned='" + dsAppDocs.Tables[3].Rows[0]["DateOfLoadSanctioned"] + "' LoadSanctionedBy='" + dsAppDocs.Tables[3].Rows[0]["LoadSanctionedBy"] + "' NameOfSubStation='" + dsAppDocs.Tables[3].Rows[0]["NameOfSubStation"].ToString() + "' NameOfFeeder='" + dsAppDocs.Tables[3].Rows[0]["NameOfFeeder"].ToString() + "' TypeOfFeeder='" + dsAppDocs.Tables[3].Rows[0]["TypeOfFeeder"] + "' NameOfTransformer='" + dsAppDocs.Tables[3].Rows[0]["NameOfTransformer"] + "' Remarks='" + dsAppDocs.Tables[5].Rows[0]["Remarks"] + "'><div class='center status-bar progress-status'><div >Approved</div></div></a>";
                //        //end
                //        // LoadSanctionMessge = "<div class='center app_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString().ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //    {
                //        LoadSanctionMessge = "<a id='lnkSanctionLoad' href='javascript:void(0)' onclick='return UpdateStatus(this);' class='center updateStatus'  OfficeType='3' OfficeName='" + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' loadType='" + ds.Tables[0].Rows[i]["ConnectedLoadType"] + "' loadKVA='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVA"] + "' loadKVAType='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVAType"] + "'><div class='status-bar la_area pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3")
                //    {
                //        LoadSanctionMessge = "<div class='center la_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                //    }
                //}
                //if Connection Load  >500 then Circle  [SE/OP  SCAmbala]  Changes to  [>2000]
                //else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 2000)
                //{
                //    //if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" && Session["CircleOffice"].ToString() == ds.Tables[0].Rows[i]["CircleCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 4)
                //    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString().ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //    {
                //        LoadSanctionMessge = "<a id='lnkSanctionLoad'  href='javascript:void(0)' onclick='return UpdateStatus(this);' class='center updateStatus' OfficeType='3' OfficeName='" + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' loadType='" + ds.Tables[0].Rows[i]["ConnectedLoadType"] + "' loadKVA='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVA"] + "' loadKVAType='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVAType"] + "'><div class='status-bar la_area pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                //    }
                //    else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1")
                //    {
                //        LoadSanctionMessge = "<div class='center la_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                //    }
                //    else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2")
                //    {
                //        //Updated by hardeepinder Singh 
                //        LoadSanctionMessge = "<a  href='javascript:void(0);' id='lnkSanctionLoad' class='updateStatus center' onclick='return ShowLoadSanctionDetails(this);'" + "' AppId='" + intApplicationId + "'><div class='center la_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["SanctionLoadApprovedDate"] + ")</label></div></div></a>";
                //        //LoadSanctionMessge = "<a id='lnkSanctionLoad'  href='javascript:void(0)' onclick='return ShowLoadSanctionDetails(this);' class='center updateStatus' AppId='" + intApplicationId + "><div class='center status-bar progress-status'><div >Approved</div></div></a>";
                //        //LoadSanctionMessge = "<a id='lnkSanctionLoad'  href='javascript:void(0)' onclick='return ShowLoadSanctionDetails(this);' class='center updateStatus' ModifyLoadApproved='" + dsAppDocs.Tables[3].Rows[0]["ModifyLoadApproved"].ToString() + "' ConnectedLoadKWKVA='" + dsAppDocs.Tables[3].Rows[0]["ConnectedLoadKWKVA"] + "' DateOfLoadSanctioned='" + dsAppDocs.Tables[3].Rows[0]["DateOfLoadSanctioned"] + "' LoadSanctionedBy='" + dsAppDocs.Tables[3].Rows[0]["LoadSanctionedBy"] + "' NameOfSubStation='" + dsAppDocs.Tables[3].Rows[0]["NameOfSubStation"].ToString() + "' NameOfFeeder='" + dsAppDocs.Tables[3].Rows[0]["NameOfFeeder"].ToString() + "' TypeOfFeeder='" + dsAppDocs.Tables[3].Rows[0]["TypeOfFeeder"] + "' NameOfTransformer='" + dsAppDocs.Tables[3].Rows[0]["NameOfTransformer"] + "' Remarks='" + dsAppDocs.Tables[5].Rows[0]["Remarks"] + "'><div class='center status-bar progress-status'><div >Approved</div></div></a>";
                //        //end
                //        // LoadSanctionMessge = "<div class='status-bar la_area progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                //    }
                //    else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString().ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //    {
                //        LoadSanctionMessge = "<a id='lnkSanctionLoad' href='javascript:void(0)'  onclick='return UpdateStatus(this);' class='center updateStatus' OfficeType='3' OfficeName='" + ds.Tables[0].Rows[i]["SectionByUser"].ToString() + "' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' loadType='" + ds.Tables[0].Rows[i]["ConnectedLoadType"] + "' loadKVA='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVA"] + "' loadKVAType='" + ds.Tables[0].Rows[i]["ConnectedLoadKWKVAType"] + "><div class='status-bar la_area pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                //    }
                //    else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3")
                //    {
                //        LoadSanctionMessge = "<div class='center la_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                //    }
                //}


                // ************************* Load Approval  // Change   Issue Demand Notice   [OfficeType=3]  [<=50] changes [<500 SDO A11] ************************************ 
                //if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                //{
                    // && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2"
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return updateStatusDN(this);' OfficeType='3' class='center updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'><div class='status-bar dn_area pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1")
                    {
                        loadApprovedMessage = "<div class='center dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "1")
                    {
                        loadApprovedMessage = "<div class='center dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "2")
                    {
                        //Updated By Hardeepinder Singh
                        loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return DemandNoticeDetails(this);' OfficeType='3' class='center updateStatusDN' AppId='" + intApplicationId + "'><div class='center dn_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["LoadApprovedDate"] + ")</label></div></div></a>";
                        // loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return DemandNoticeDetails(this);' OfficeType='3' class='center updateStatusDN' status='2''" + "' ServiceConnectionChargesDN='" + dsAppDocs.Tables[3].Rows[0]["ServiceConnectionChargesDN"].ToString() + "' MeterSecurityDN='" + dsAppDocs.Tables[3].Rows[0]["MeterSecurityDN"] + "' MeterTestingChargesDN='" + dsAppDocs.Tables[3].Rows[0]["MeterTestingChargesDN"] + "' ACDChargesDN='" + dsAppDocs.Tables[3].Rows[0]["ACDChargesDN"] + "' SupervisionChargesDN='" + dsAppDocs.Tables[3].Rows[0]["SupervisionChargesDN"] + "' OtherChargesDN='" + dsAppDocs.Tables[3].Rows[0]["OtherChargesDN"] + "' CreationOfNewSubstationDN='" + dsAppDocs.Tables[3].Rows[0]["CreationOfNewSubstationDN"] + "' ErectionOfNewPowerDN='" + dsAppDocs.Tables[3].Rows[0]["ErectionOfNewPowerDN"] + "' CreationOfNewHTLineDN='" + dsAppDocs.Tables[3].Rows[0]["CreationOfNewHTLineDN"] + "' CreationOfNewLTLineDN='" + dsAppDocs.Tables[3].Rows[0]["CreationOfNewLTLineDN"] + "' AugmentationOfSubstationDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfSubstationDN"] + "' AugmentationOfHTLineDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfHTLineDN"] + "' AugmentationOfLTLineDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfLTLineDN"].ToString() + "' AugmentationOfTransformerDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfTransformerDN"].ToString() + "' DemandNoticeAmount='" + dsAppDocs.Tables[3].Rows[0]["DemandNoticeAmount"].ToString() + "' DemandNoticeNumber='" + dsAppDocs.Tables[3].Rows[0]["DemandNoticeNumber"].ToString() + "' DemandNoticeIssueDate='" + dsAppDocs.Tables[3].Rows[0]["DemandNoticeIssueDate"].ToString() + "' Remarks='" + dsAppDocs.Tables[6].Rows[0]["Remarks"].ToString() + "' FieldExecutionStatus='" + dsAppDocs.Tables[3].Rows[0]["FieldExecutionStatus"].ToString() + "' CERequestStatus='" + dsAppDocs.Tables[3].Rows[0]["CERequestStatus"].ToString() + "'><div class='center app_area status-bar progress-status'><div id='" + dsAppDocs.Tables[0].Rows[0]["ApplicationFormID"] + "'>Approved</div></div></a>";
                        //ENd
                        //loadApprovedMessage = "<div class='center status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='app_area'>Approved</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return updateStatusDN(this);' OfficeType='3' class='center updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'><div class='status-bar dn_area pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3")
                    {
                        loadApprovedMessage = "<div class='center dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                //}
                ////if Connection Load  >50 and <=500 then Division [OfficeType=5] [XEN/OP   AmbalaCantt] Changes to [>500 and <=2000]
                //else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 2000)
                //{
                //    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //    {
                //        loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return updateStatusDN(this);' OfficeType='3' class='center updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'><div class='dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                //    }
                //    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1")
                //    {
                //        loadApprovedMessage = "<div class='center dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "1")
                //    {
                //        loadApprovedMessage = "<div class='center dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "2")
                //    {

                //        //Updated By Hardeepinder Singh
                //        loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return DemandNoticeDetails(this);' OfficeType='3' class='center updateStatusDN' AppId='" + intApplicationId + "'><div class='center dn_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["LoadApprovedDate"] + ")</label></div></div></a>";
                //        // loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return DemandNoticeDetails(this);' OfficeType='3' class='center updateStatusDN' status='2''" + "' ServiceConnectionChargesDN='" + dsAppDocs.Tables[3].Rows[0]["ServiceConnectionChargesDN"].ToString() + "' MeterSecurityDN='" + dsAppDocs.Tables[3].Rows[0]["MeterSecurityDN"] + "' MeterTestingChargesDN='" + dsAppDocs.Tables[3].Rows[0]["MeterTestingChargesDN"] + "' ACDChargesDN='" + dsAppDocs.Tables[3].Rows[0]["ACDChargesDN"] + "' SupervisionChargesDN='" + dsAppDocs.Tables[3].Rows[0]["SupervisionChargesDN"] + "' OtherChargesDN='" + dsAppDocs.Tables[3].Rows[0]["OtherChargesDN"] + "' CreationOfNewSubstationDN='" + dsAppDocs.Tables[3].Rows[0]["CreationOfNewSubstationDN"] + "' ErectionOfNewPowerDN='" + dsAppDocs.Tables[3].Rows[0]["ErectionOfNewPowerDN"] + "' CreationOfNewHTLineDN='" + dsAppDocs.Tables[3].Rows[0]["CreationOfNewHTLineDN"] + "' CreationOfNewLTLineDN='" + dsAppDocs.Tables[3].Rows[0]["CreationOfNewLTLineDN"] + "' AugmentationOfSubstationDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfSubstationDN"] + "' AugmentationOfHTLineDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfHTLineDN"] + "' AugmentationOfLTLineDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfLTLineDN"].ToString() + "' AugmentationOfTransformerDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfTransformerDN"].ToString() + "' DemandNoticeAmount='" + dsAppDocs.Tables[3].Rows[0]["DemandNoticeAmount"].ToString() + "' DemandNoticeNumber='" + dsAppDocs.Tables[3].Rows[0]["DemandNoticeNumber"].ToString() + "' DemandNoticeIssueDate='" + dsAppDocs.Tables[3].Rows[0]["DemandNoticeIssueDate"].ToString() + "' Remarks='" + dsAppDocs.Tables[6].Rows[0]["Remarks"].ToString() + "' FieldExecutionStatus='" + dsAppDocs.Tables[3].Rows[0]["FieldExecutionStatus"].ToString() + "' CERequestStatus='" + dsAppDocs.Tables[3].Rows[0]["CERequestStatus"].ToString() + "'><div class='center app_area status-bar progress-status'><div id='" + dsAppDocs.Tables[0].Rows[0]["ApplicationFormID"] + "'>Approved</div></div></a>";
                //        //ENd
                //        // loadApprovedMessage = "<div class='center dn_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='app_area'>Approved</div></div>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //    {
                //        loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return updateStatusDN(this);' OfficeType='3' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'><div class='dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3")
                //    {
                //        loadApprovedMessage = "<div class='center dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                //    }
                //}
                ////if Connection Load  >500 then Circle  [SE/OP  SCAmbala]  Changes to  [>2000]
                //else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 2000)
                //{
                //    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //    {
                //        loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return updateStatusDN(this);' OfficeType='3' class='center updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'><div class='dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                //    }
                //    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1")
                //    {
                //        loadApprovedMessage = "<div class='center dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "1")
                //    {
                //        loadApprovedMessage = "<div class='center dn_area status-bar pending-status'><div class='app_area' id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "2")
                //    {
                //        //Updated By Hardeepinder Singh
                //        loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return DemandNoticeDetails(this);' OfficeType='3' class='center updateStatusDN' AppId='" + intApplicationId + "'><div class='center dn_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["LoadApprovedDate"] + ")</label></div></div></a>";
                //        // loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return DemandNoticeDetails(this);' OfficeType='3' class='center updateStatusDN' status='2''" + "' ServiceConnectionChargesDN='" + dsAppDocs.Tables[3].Rows[0]["ServiceConnectionChargesDN"].ToString() + "' MeterSecurityDN='" + dsAppDocs.Tables[3].Rows[0]["MeterSecurityDN"] + "' MeterTestingChargesDN='" + dsAppDocs.Tables[3].Rows[0]["MeterTestingChargesDN"] + "' ACDChargesDN='" + dsAppDocs.Tables[3].Rows[0]["ACDChargesDN"] + "' SupervisionChargesDN='" + dsAppDocs.Tables[3].Rows[0]["SupervisionChargesDN"] + "' OtherChargesDN='" + dsAppDocs.Tables[3].Rows[0]["OtherChargesDN"] + "' CreationOfNewSubstationDN='" + dsAppDocs.Tables[3].Rows[0]["CreationOfNewSubstationDN"] + "' ErectionOfNewPowerDN='" + dsAppDocs.Tables[3].Rows[0]["ErectionOfNewPowerDN"] + "' CreationOfNewHTLineDN='" + dsAppDocs.Tables[3].Rows[0]["CreationOfNewHTLineDN"] + "' CreationOfNewLTLineDN='" + dsAppDocs.Tables[3].Rows[0]["CreationOfNewLTLineDN"] + "' AugmentationOfSubstationDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfSubstationDN"] + "' AugmentationOfHTLineDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfHTLineDN"] + "' AugmentationOfLTLineDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfLTLineDN"].ToString() + "' AugmentationOfTransformerDN='" + dsAppDocs.Tables[3].Rows[0]["AugmentationOfTransformerDN"].ToString() + "' DemandNoticeAmount='" + dsAppDocs.Tables[3].Rows[0]["DemandNoticeAmount"].ToString() + "' DemandNoticeNumber='" + dsAppDocs.Tables[3].Rows[0]["DemandNoticeNumber"].ToString() + "' DemandNoticeIssueDate='" + dsAppDocs.Tables[3].Rows[0]["DemandNoticeIssueDate"].ToString() + "' Remarks='" + dsAppDocs.Tables[6].Rows[0]["Remarks"].ToString() + "' FieldExecutionStatus='" + dsAppDocs.Tables[3].Rows[0]["FieldExecutionStatus"].ToString() + "' CERequestStatus='" + dsAppDocs.Tables[3].Rows[0]["CERequestStatus"].ToString() + "'><div class='center app_area status-bar progress-status'><div id='" + dsAppDocs.Tables[0].Rows[0]["ApplicationFormID"] + "'>Approved</div></div></a>";
                //        //ENd
                //        // loadApprovedMessage = "<div class='center dn_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //    {
                //        loadApprovedMessage = "<a id='lnkLoadApprove' href='javascript:void(0)' onclick='return updateStatusDN(this);' OfficeType='3' class='center updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'><div class='dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3")
                //    {
                //        loadApprovedMessage = "<div class='center dn_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                //    }
                //}

                // ************************* Connection Feasibility Clearance   // Change  Demand Notice Payment Verification  [OfficeType=3]  [<=50] changes [<500 SDO A11] ************************************
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)'  class='center updateStatusDNPV' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>"; // onclick='return updateStatusDNPV(this);'
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
                    {
                        FeasibilityClearanceMessage = "<div class='center dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
                    {
                        FeasibilityClearanceMessage = "<div class='center dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
                    {

                        //Updated By Hardeepinder Singh AppId='" + intApplicationId +
                        FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)' class='center updateStatusDNPV'  AppId='" + intApplicationId + "'><div class='center dnv_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["ConnFeasibilityApprovedDate"] + ")</label></div></div></a>";// onclick='return ComplianceOfDN(this);'
                        // FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)' onclick='return ComplianceOfDN(this);' class='center updateStatusDNPV' '" + "' Amount1='" + dsAppDocs.Tables[13].Rows[0]["Amount"].ToString() + "' ReceiptNo1='" + dsAppDocs.Tables[13].Rows[0]["ReceiptNumber"] + "' ReceiptDate1='" + dsAppDocs.Tables[13].Rows[0]["ReceiptDate"] + "' Amount2='" + dsAppDocs.Tables[14].Rows[0]["Amount"].ToString() + "' ReceiptNo2='" + dsAppDocs.Tables[14].Rows[0]["ReceiptNumber"] + "' ReceiptDate2='" + dsAppDocs.Tables[14].Rows[0]["ReceiptDate"] + "' Amount3='" + dsAppDocs.Tables[15].Rows[0]["Amount"].ToString() + "' ReceiptNo3='" + dsAppDocs.Tables[15].Rows[0]["ReceiptNumber"] + "' ReceiptDate3='" + dsAppDocs.Tables[15].Rows[0]["ReceiptDate"] + "' Amount4='" + dsAppDocs.Tables[16].Rows[0]["Amount"].ToString() + "' ReceiptNo4='" + dsAppDocs.Tables[16].Rows[0]["ReceiptNumber"] + "' ReceiptDate4='" + dsAppDocs.Tables[16].Rows[0]["ReceiptDate"] + "' Amount5='" + dsAppDocs.Tables[17].Rows[0]["Amount"].ToString() + "' ReceiptNo5='" + dsAppDocs.Tables[17].Rows[0]["ReceiptNumber"] + "' ReceiptDate5='" + dsAppDocs.Tables[17].Rows[0]["ReceiptDate"] + "' NameOfLicenseContractor='" + dsAppDocs.Tables[3].Rows[0]["NameOfLicenseContractor"] + "' DateOfTestReport='" + dsAppDocs.Tables[3].Rows[0]["DateOfTestReport"] + "' DateOfComplianceDN='" + dsAppDocs.Tables[3].Rows[0]["DateOfComplianceDN"] + "' Remarks='" + dsAppDocs.Tables[7].Rows[0]["Remarks"] + "' ConsumerSelfExecution='" + dsAppDocs.Tables[3].Rows[0]["ConsumerSelfExecution"] + "' SupplyOfMeterEquipment='" + dsAppDocs.Tables[3].Rows[0]["SupplyOfMeterEquipment"] + "' TestReportSubmitted='" + dsAppDocs.Tables[3].Rows[0]["TestReportSubmitted"] + "' ConnectionFeasibilityClearance='" + dsAppDocs.Tables[3].Rows[0]["ConnectionFeasibilityClearance"] + "'><div class='center dnv_area status-bar progress-status'><div>Approved</div></div></a>";
                        //ENd
                        //FeasibilityClearanceMessage = "<div class='center dnv_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)'  class='dnv_area center updateStatusDNPV' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>"; // onclick='return updateStatusDNPV(this);'
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
                    {
                        FeasibilityClearanceMessage = "<div class='center dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'></div>Rejected</div>";
                    }

                }
                //if Connection Load  >50 and <=500 then Division [OfficeType=5] [XEN/OP   AmbalaCantt] Changes to [>500 and <=2000]
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 2000)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)'  class='center updateStatusDNPV'  regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>"; // onclick='return updateStatusDNPV(this);'
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
                    {
                        FeasibilityClearanceMessage = "<div class='center dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
                    {
                        FeasibilityClearanceMessage = "<div class='center dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
                    {
                        //Updated By Hardeepinder Singh AppId='" + intApplicationId +
                        FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)' onclick='return ComplianceOfDN(this);' class='center updateStatusDNPV'  AppId='" + intApplicationId + "'><div class='center dnv_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["ConnFeasibilityApprovedDate"] + ")</label></div></div></a>";
                        // FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)' onclick='return ComplianceOfDN(this);' class='center updateStatusDNPV' '" + "' Amount1='" + dsAppDocs.Tables[13].Rows[0]["Amount"].ToString() + "' ReceiptNo1='" + dsAppDocs.Tables[13].Rows[0]["ReceiptNumber"] + "' ReceiptDate1='" + dsAppDocs.Tables[13].Rows[0]["ReceiptDate"] + "' Amount2='" + dsAppDocs.Tables[14].Rows[0]["Amount"].ToString() + "' ReceiptNo2='" + dsAppDocs.Tables[14].Rows[0]["ReceiptNumber"] + "' ReceiptDate2='" + dsAppDocs.Tables[14].Rows[0]["ReceiptDate"] + "' Amount3='" + dsAppDocs.Tables[15].Rows[0]["Amount"].ToString() + "' ReceiptNo3='" + dsAppDocs.Tables[15].Rows[0]["ReceiptNumber"] + "' ReceiptDate3='" + dsAppDocs.Tables[15].Rows[0]["ReceiptDate"] + "' Amount4='" + dsAppDocs.Tables[16].Rows[0]["Amount"].ToString() + "' ReceiptNo4='" + dsAppDocs.Tables[16].Rows[0]["ReceiptNumber"] + "' ReceiptDate4='" + dsAppDocs.Tables[16].Rows[0]["ReceiptDate"] + "' Amount5='" + dsAppDocs.Tables[17].Rows[0]["Amount"].ToString() + "' ReceiptNo5='" + dsAppDocs.Tables[17].Rows[0]["ReceiptNumber"] + "' ReceiptDate5='" + dsAppDocs.Tables[17].Rows[0]["ReceiptDate"] + "' NameOfLicenseContractor='" + dsAppDocs.Tables[3].Rows[0]["NameOfLicenseContractor"] + "' DateOfTestReport='" + dsAppDocs.Tables[3].Rows[0]["DateOfTestReport"] + "' DateOfComplianceDN='" + dsAppDocs.Tables[3].Rows[0]["DateOfComplianceDN"] + "' Remarks='" + dsAppDocs.Tables[7].Rows[0]["Remarks"] + "' ConsumerSelfExecution='" + dsAppDocs.Tables[3].Rows[0]["ConsumerSelfExecution"] + "' SupplyOfMeterEquipment='" + dsAppDocs.Tables[3].Rows[0]["SupplyOfMeterEquipment"] + "' TestReportSubmitted='" + dsAppDocs.Tables[3].Rows[0]["TestReportSubmitted"] + "' ConnectionFeasibilityClearance='" + dsAppDocs.Tables[3].Rows[0]["ConnectionFeasibilityClearance"] + "'><div class='center dnv_area status-bar progress-status'><div>Approved</div></div></a>";
                        //ENd
                        // FeasibilityClearanceMessage = "<div class='center dnv_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)'  class='center updateStatusDNPV'  regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>"; //onclick='return updateStatusDNPV(this);'
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
                    {
                        FeasibilityClearanceMessage = "<div class='center dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }

                }
                //if Connection Load  >500 then Circle  [SE/OP  SCAmbala]  Changes to  [>2000]
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 2000)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)'  class='center dnv_area updateStatusDNPV' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>"; // onclick='return updateStatusDNPV(this);'
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
                    {
                        FeasibilityClearanceMessage = "<div class='center dnv_area status-bar pending-status'><div class='app_area' id='" + ds.Tables[0].Rows[i]["ID"] + "'></div>Pending</div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
                    {
                        FeasibilityClearanceMessage = "<div class='center dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
                    {
                        //Updated By Hardeepinder Singh AppId='" + intApplicationId +
                        FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)'  class='center updateStatusDNPV'  AppId='" + intApplicationId + "'><div class='center dnv_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["ConnFeasibilityApprovedDate"] + ")</label></div></div></a>"; // onclick='return ComplianceOfDN(this);'
                        // FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)' onclick='return ComplianceOfDN(this);' class='center updateStatusDNPV' '" + "' Amount1='" + dsAppDocs.Tables[13].Rows[0]["Amount"].ToString() + "' ReceiptNo1='" + dsAppDocs.Tables[13].Rows[0]["ReceiptNumber"] + "' ReceiptDate1='" + dsAppDocs.Tables[13].Rows[0]["ReceiptDate"] + "' Amount2='" + dsAppDocs.Tables[14].Rows[0]["Amount"].ToString() + "' ReceiptNo2='" + dsAppDocs.Tables[14].Rows[0]["ReceiptNumber"] + "' ReceiptDate2='" + dsAppDocs.Tables[14].Rows[0]["ReceiptDate"] + "' Amount3='" + dsAppDocs.Tables[15].Rows[0]["Amount"].ToString() + "' ReceiptNo3='" + dsAppDocs.Tables[15].Rows[0]["ReceiptNumber"] + "' ReceiptDate3='" + dsAppDocs.Tables[15].Rows[0]["ReceiptDate"] + "' Amount4='" + dsAppDocs.Tables[16].Rows[0]["Amount"].ToString() + "' ReceiptNo4='" + dsAppDocs.Tables[16].Rows[0]["ReceiptNumber"] + "' ReceiptDate4='" + dsAppDocs.Tables[16].Rows[0]["ReceiptDate"] + "' Amount5='" + dsAppDocs.Tables[17].Rows[0]["Amount"].ToString() + "' ReceiptNo5='" + dsAppDocs.Tables[17].Rows[0]["ReceiptNumber"] + "' ReceiptDate5='" + dsAppDocs.Tables[17].Rows[0]["ReceiptDate"] + "' NameOfLicenseContractor='" + dsAppDocs.Tables[3].Rows[0]["NameOfLicenseContractor"] + "' DateOfTestReport='" + dsAppDocs.Tables[3].Rows[0]["DateOfTestReport"] + "' DateOfComplianceDN='" + dsAppDocs.Tables[3].Rows[0]["DateOfComplianceDN"] + "' Remarks='" + dsAppDocs.Tables[7].Rows[0]["Remarks"] + "' ConsumerSelfExecution='" + dsAppDocs.Tables[3].Rows[0]["ConsumerSelfExecution"] + "' SupplyOfMeterEquipment='" + dsAppDocs.Tables[3].Rows[0]["SupplyOfMeterEquipment"] + "' TestReportSubmitted='" + dsAppDocs.Tables[3].Rows[0]["TestReportSubmitted"] + "' ConnectionFeasibilityClearance='" + dsAppDocs.Tables[3].Rows[0]["ConnectionFeasibilityClearance"] + "'><div class='center dnv_area status-bar progress-status'><div>Approved</div></div></a>";
                        //ENd
                        // FeasibilityClearanceMessage = "<div class='center dnv_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "<a id='lnkConnFeasibleApprove' href='javascript:void(0)'  class='center dnv_area updateStatusDNPV' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>"; //onclick='return updateStatusDNPV(this);'
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
                    {
                        FeasibilityClearanceMessage = "<div class='center dnv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }

                }

                // ************************* New Added Test Report Verification [OfficeType=3] [<=50] changes [<500 SDO A11] ************************************
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)' onclick='return updateStatusTestRpt(this);' class='center trv_area updateStatusTestRpt' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "<div class='center trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "<div class='center trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2")
                    {
                        //Updated By Hardeepinder SIngh AppId='" + intApplicationId +
                        TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)'  onclick='return VerificationOfTestReport(this);' AppId='" + intApplicationId + "'><div class='center trv_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["TestReportApprovedDate"] + ")</label></div></div></a>";
                        // TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)'  onclick='return VerificationOfTestReport(this);'  '" + "' TestReportStatus='" + dsAppDocs.Tables[3].Rows[0]["TestReportStatus"].ToString() + "' DateOfTestReportVerification='" + dsAppDocs.Tables[3].Rows[0]["DateOfTestReportVerification"] + "' Remarks='" + dsAppDocs.Tables[8].Rows[0]["Remarks"] + "'><div class='center app_area status-bar progress-status'><div id='" + dsAppDocs.Tables[0].Rows[0]["ApplicationFormID"] + "'>Approved</div></div></a>";
                        //End
                        //TestReportApprovedMessage = "<div class='center trv_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)' onclick='return updateStatusTestRpt(this);' class='center trv_area updateStatusTestRpt' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'></div>Rejected</div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
                    {
                        TestReportApprovedMessage = "<div class='center trv_area status-bar pending-status'><div class='app_area' id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }
                //if Connection Load  >50 and <=500 then Division [OfficeType=5] [XEN/OP   AmbalaCantt] Changes to [>500 and <=2000]
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 2000)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)' onclick='return updateStatusTestRpt(this);' class='center trv_area updateStatusTestRpt' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='trv_area status-bar pending-status'><div class='app_area' id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "<div class='center trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "<div class='center trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2")
                    {
                        //Updated By Hardeepinder SIngh AppId='" + intApplicationId +
                        TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)'  onclick='return VerificationOfTestReport(this);' AppId='" + intApplicationId + "'><div class='center trv_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["TestReportApprovedDate"] + ")</label></div></div></a>";
                        // TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)'  onclick='return VerificationOfTestReport(this);'  '" + "' TestReportStatus='" + dsAppDocs.Tables[3].Rows[0]["TestReportStatus"].ToString() + "' DateOfTestReportVerification='" + dsAppDocs.Tables[3].Rows[0]["DateOfTestReportVerification"] + "' Remarks='" + dsAppDocs.Tables[8].Rows[0]["Remarks"] + "'><div class='center app_area status-bar progress-status'><div id='" + dsAppDocs.Tables[0].Rows[0]["ApplicationFormID"] + "'>Approved</div></div></a>";
                        //End
                        //TestReportApprovedMessage = "<div class='center trv_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)' onclick='return updateStatusTestRpt(this);' class='center trv_area updateStatusTestRpt' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='trv_area status-bar pending-status'><div class='app_area' id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
                    {
                        TestReportApprovedMessage = "<div class='center trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }
                //if Connection Load  >500 then Circle  [SE/OP  SCAmbala]  Changes to  [>2000]
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 2000)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)' onclick='return updateStatusTestRpt(this);' class='center trv_area updateStatusTestRpt' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "<div class='center trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "<div class='center trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2")
                    {
                        //Updated By Hardeepinder SIngh AppId='" + intApplicationId +
                        TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)'  onclick='return VerificationOfTestReport(this);' AppId='" + intApplicationId + "'><div class='center trv_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["TestReportApprovedDate"] + ")</label></div></div></a>";
                        // TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)'  onclick='return VerificationOfTestReport(this);'  '" + "' TestReportStatus='" + dsAppDocs.Tables[3].Rows[0]["TestReportStatus"].ToString() + "' DateOfTestReportVerification='" + dsAppDocs.Tables[3].Rows[0]["DateOfTestReportVerification"] + "' Remarks='" + dsAppDocs.Tables[8].Rows[0]["Remarks"] + "'><div class='center app_area status-bar progress-status'><div id='" + dsAppDocs.Tables[0].Rows[0]["ApplicationFormID"] + "'>Approved</div></div></a>";
                        //End
                        //TestReportApprovedMessage = "<div class='center trv_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "<a id='lnkTestReportApprove' href='javascript:void(0)' onclick='return updateStatusTestRpt(this);' class='center trv_area updateStatusTestRpt' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
                    {
                        TestReportApprovedMessage = "<div class='center trv_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }

                // NEW ADDED FIELD EXECUTION BY NIGAM OR CONSUMER SELF EXECUTION   ["FieldExecutionStatus"]=1 , ["FieldExecutionStatus"]=2 Not Required
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 5000 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 1)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FENigamApprovedMessage = "<a id='lnkFENigamApprove' href='javascript:void(0)' onclick='return updateStatusFENigamExecution(this);' class='center fen_area updateStatusFENigam' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='fen_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1")
                    {
                        FENigamApprovedMessage = "<div class='center fen_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1")
                    {
                        FENigamApprovedMessage = "<div class='center fen_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                    {
                        //Updated By Hardeepinder Singh AppId='" + intApplicationId +
                        FENigamApprovedMessage = "<a id='lnkFENigamApprove' href='javascript:void(0)' onclick='return CompletionOfFieldWork(this);' class='center fen_area updateStatusFENigam' AppId='" + intApplicationId + "'><div class='center fen_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["FEByNigamApprovedDate"] + ")</label></div></div></a>";
                        //FENigamApprovedMessage = "<a id='lnkFENigamApprove' href='javascript:void(0)' onclick='return CompletionOfFieldWork(this);' class='center fen_area updateStatusFENigam' FEByNigamStatus='" + dsAppDocs.Tables[3].Rows[0]["FEByNigamStatus"] + "' DateOfCompletionFieldWork='" + dsAppDocs.Tables[3].Rows[0]["DateOfCompletionFieldWork"] + "' DateOfIntimationCEI='" + dsAppDocs.Tables[3].Rows[0]["DateOfIntimationCEI"] + "' Remarks='" + dsAppDocs.Tables[9].Rows[0]["Remarks"].ToString() + "'><div class='center fen_area status-bar progress-status'><div>Approved</div></div></a>";
                        //End
                        //FENigamApprovedMessage = "<div class='center fen_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='app_area'>Approved</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FENigamApprovedMessage = "<a id='lnkFENigamApprove' href='javascript:void(0)' onclick='return updateStatusFENigamExecution(this);' class='center fen_area updateStatusFENigam' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='fen_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3")
                    {
                        FENigamApprovedMessage = "<div class='center fen_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }
                //FIELD EXECUTION BY NIGAM ["FieldExecutionStatus"]=1 [Load >50] Changes to [Load >500] ["FieldExecutionStatus"]=2 Not Required
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 5000 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 1)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FENigamApprovedMessage = "<a id='lnkFENigamApprove' href='javascript:void(0)' onclick='return updateStatusFENigamExecution(this);' class='center fen_area updateStatusFENigam' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='fen_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1")
                    {
                        FENigamApprovedMessage = "<div class='center fen_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1")
                    {
                        FENigamApprovedMessage = "<div class='center fen_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                    {
                        //Updated By Hardeepinder Singh AppId='" + intApplicationId +
                        FENigamApprovedMessage = "<a id='lnkFENigamApprove' href='javascript:void(0)' onclick='return CompletionOfFieldWork(this);' class='center fen_area updateStatusFENigam' AppId='" + intApplicationId + "'><div class='center fen_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["FEByNigamApprovedDate"] + ")</label></div></div></a>";
                        //FENigamApprovedMessage = "<a id='lnkFENigamApprove' href='javascript:void(0)' onclick='return CompletionOfFieldWork(this);' class='center fen_area updateStatusFENigam' FEByNigamStatus='" + dsAppDocs.Tables[3].Rows[0]["FEByNigamStatus"] + "' DateOfCompletionFieldWork='" + dsAppDocs.Tables[3].Rows[0]["DateOfCompletionFieldWork"] + "' DateOfIntimationCEI='" + dsAppDocs.Tables[3].Rows[0]["DateOfIntimationCEI"] + "' Remarks='" + dsAppDocs.Tables[9].Rows[0]["Remarks"].ToString() + "'><div class='center fen_area status-bar progress-status'><div>Approved</div></div></a>";
                        //End
                        // FENigamApprovedMessage = "<div class='center status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FENigamApprovedMessage = "<a id='lnkFENigamApprove' href='javascript:void(0)' onclick='return updateStatusFENigamExecution(this);' class='center fen_area updateStatusFENigam' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='fen_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3")
                    {
                        FENigamApprovedMessage = "<div class='center fen_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }

                //// ************************* SDO Approve Meter Install  [Installation & ChiefElectrical] [Load <=50]  Changes to [Load <=5000] ************************************
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 5000 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 1 && Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return lnkCEIPopupDetail(this);' class='center mtr_area' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "'><div class='mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                    {
                        MeterInstallMessage = "<div class='center mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2")
                    {
                        //Updated By Hardeepinder Singh AppId='" + intApplicationId +
                        MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return DetialOfNocFromCEI(this);' class='center mtr_area' status='7' OfficeType='3'AppId='" + intApplicationId + "'><div class='center mtr_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["FinalApprovalDate"] + ")</label></div></div></a>";
                        //MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return DetialOfNocFromCEI(this);' class='center mtr_area' status='7' OfficeType='3' FinalApprovalStatus='" + dsAppDocs.Tables[3].Rows[0]["FinalApprovalStatus"] + "' DateOfNOCFromCEI='" + dsAppDocs.Tables[3].Rows[0]["DateOfNOCFromCEI"] + "' Remarks='" + dsAppDocs.Tables[10].Rows[0]["Remarks"] + "'><div class='center mtr_area status-bar progress-status'><div>Approved</div></div></a>";
                        //End
                        //MeterInstallMessage = "<div class='center mtr_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return lnkCEIPopupDetail(this);' class='center mtr_area' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "'><div class='mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                    {
                        MeterInstallMessage = "<div class='center mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }
                //FIELD EXECUTION BY NIGAM ["FieldExecutionStatus"]=2 Not Required and CEI Requied
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 5000 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 2 && Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return lnkCEIPopupDetail(this);' class='center mtr_area' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "'><div class='mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                    {
                        MeterInstallMessage = "<div class='center mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2")
                    {
                        //Updated By Hardeepinder Singh AppId='" + intApplicationId +
                        MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return DetialOfNocFromCEI(this);' class='center mtr_area' status='7' OfficeType='3'AppId='" + intApplicationId + "'><div class='center mtr_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["FinalApprovalDate"] + ")</label></div></div></a>";
                        //MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return DetialOfNocFromCEI(this);' class='center mtr_area' status='7' OfficeType='3' FinalApprovalStatus='" + dsAppDocs.Tables[3].Rows[0]["FinalApprovalStatus"] + "' DateOfNOCFromCEI='" + dsAppDocs.Tables[3].Rows[0]["DateOfNOCFromCEI"] + "' Remarks='" + dsAppDocs.Tables[10].Rows[0]["Remarks"] + "'><div class='center mtr_area status-bar progress-status'><div>Approved</div></div></a>";
                        //End
                        //MeterInstallMessage = "<div class='center mtr_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return lnkCEIPopupDetail(this);' class='center mtr_area' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "'><div class='mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                    {
                        MeterInstallMessage = "<div class='center mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }
                // Compulsory for load > 50  [&& Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0] [Load >50]  Changes to Compulsory for [Load >5000]
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 5000)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return lnkCEIPopupDetail(this);' class='center mtr_area' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "'><div class='mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                    {
                        MeterInstallMessage = "<div class='center mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2")
                    {
                        //Updated By Hardeepinder Singh AppId='" + intApplicationId +
                        MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return DetialOfNocFromCEI(this);' class='center mtr_area' status='7' OfficeType='3'AppId='" + intApplicationId + "'><div class='center mtr_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["FinalApprovalDate"] + ")</label></div></div></a>";
                        //MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return DetialOfNocFromCEI(this);' class='center mtr_area' status='7' OfficeType='3' FinalApprovalStatus='" + dsAppDocs.Tables[3].Rows[0]["FinalApprovalStatus"] + "' DateOfNOCFromCEI='" + dsAppDocs.Tables[3].Rows[0]["DateOfNOCFromCEI"] + "' Remarks='" + dsAppDocs.Tables[10].Rows[0]["Remarks"] + "'><div class='center mtr_area status-bar progress-status'><div>Approved</div></div></a>";
                        //End
                        //MeterInstallMessage = "<div class='center mtr_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "<a  href='javascript:void(0)' id='lnkCEIApproval' onclick='return lnkCEIPopupDetail(this);' class='center mtr_area' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "'><div class='mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                    {
                        MeterInstallMessage = "<div class='center mtr_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>"; ;
                    }
                }

                // ************************* New Added SCO Generate  [<=5000] Nigam AND CEI not required  ************************************
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 5000 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 2 && Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) == 0)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
                    {                     
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return IssueServiceConnectionOrder(this);' class='center sco_area updateStatusSCOGen' AppId='" + intApplicationId + "'><div class='center sco_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["SCOGenerateApprovedDate"] + ")</label></div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }
                // SCO Genrate Nigam Reqired And CEI not required
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 5000 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 1 && Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) == 0)
                {
                    int HTvalue = 4;
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2"  && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1") // ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2" &&
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
                    {                        
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return IssueServiceConnectionOrder(this);' class='center sco_area updateStatusSCOGen' AppId='" + intApplicationId + "'><div class='center sco_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["SCOGenerateApprovedDate"] + ")</label></div></div></a>";                        
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }
                // SCO Genrate CEI required and Nigam not Reqired  
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 5000 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 2 && Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
                    {
                        //Updated By hardeepinder singh AppId='" + intApplicationId +
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return IssueServiceConnectionOrder(this);' class='center sco_area updateStatusSCOGen' AppId='" + intApplicationId + "'><div class='center sco_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["SCOGenerateApprovedDate"] + ")</label></div></div></a>";
                        //SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return IssueServiceConnectionOrder(this);' class='center sco_area updateStatusSCOGen' Remarks='" + dsAppDocs.Tables[11].Rows[0]["Remarks"] + "' SCONumber='" + dsAppDocs.Tables[3].Rows[0]["SCONumber"] + "' SCOIssueDate='" + dsAppDocs.Tables[3].Rows[0]["SCOIssueDate"] + "' SCOGenerateStatus='" + dsAppDocs.Tables[3].Rows[0]["SCOGenerateStatus"] + "'><div class='center sco_area status-bar progress-status'><div>Approved</div></div></a>";
                        //
                        //SCOGenerateApprovedMessage = "<div class='center sco_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='app_area'>Approved</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }
                // SCO Genrate CEI required and Nigam not Reqired  
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 5000 && Convert.ToInt32(ds.Tables[0].Rows[i]["FieldExecutionStatus"]) == 1 && Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
                    {                        
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return IssueServiceConnectionOrder(this);' class='center sco_area updateStatusSCOGen' AppId='" + intApplicationId + "'><div class='center sco_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["SCOGenerateApprovedDate"] + ")</label></div></div></a>";                        
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }
                //if Connection Load  >500 then Circle  [SE/OP  SCAmbala]  Changes to  [>2000] Both CEI and Nigam Required
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 5000)
                {
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        //SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
                    {
                        //Updated By hardeepinder singh AppId='" + intApplicationId +
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return IssueServiceConnectionOrder(this);' class='center sco_area updateStatusSCOGen' AppId='" + intApplicationId + "'><div class='center sco_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["SCOGenerateApprovedDate"] + ")</label></div></div></a>";
                        //SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return IssueServiceConnectionOrder(this);' class='center sco_area updateStatusSCOGen' Remarks='" + dsAppDocs.Tables[11].Rows[0]["Remarks"] + "' SCONumber='" + dsAppDocs.Tables[3].Rows[0]["SCONumber"] + "' SCOIssueDate='" + dsAppDocs.Tables[3].Rows[0]["SCOIssueDate"] + "' SCOGenerateStatus='" + dsAppDocs.Tables[3].Rows[0]["SCOGenerateStatus"] + "'><div class='center sco_area status-bar progress-status'><div>Approved</div></div></a>";
                        //     
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "<a id='lnkSCOGenerateApprove' href='javascript:void(0)' onclick='return updateStatusSCOGen(this);' class='center sco_area updateStatusSCOGen' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' uname='" + ds.Tables[0].Rows[i]["Name"] + "' fenStatus='" + ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() + "' ceiStatus='" + ds.Tables[0].Rows[i]["CERequestStatus"].ToString() + "' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"].ToString() + "'><div class='sco_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        SCOGenerateApprovedMessage = "<div class='center sco_area status-bar pending-status'><div class='app_area' id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                    }
                }

                // M&P for CT/PT
                if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["Approved"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                {
                    ConnectionApprovedMessage = "<a id='lnkMPApproved'  href='javascript:void(0)' class='center lnkConnApprove' onclick='return lnkConnApprove(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "'><div class='rel_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div></a>";
                }
                else if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1")
                {
                    ConnectionApprovedMessage = "<div class='center rel_area status-bar pending-status'><div class='app_area' id='" + ds.Tables[0].Rows[i]["ID"] + "'>Pending</div></div>";
                }
                else if (ds.Tables[0].Rows[i]["Approved"].ToString() == "2")
                {
                    //Updated By Hardeepinder SIngh
                    ConnectionApprovedMessage = "<a id='lnkMPApproved'  href='javascript:void(0)' class='center lnkConnApprove' onclick='return ReleaseConnection(this);' AppId='" + intApplicationId + "'><div class='center rel_area status-bar progress-status'><div>Approved <label style='padding-top:12px;color:black'>(" + ds.Tables[0].Rows[i]["FApprovedDate"] + ")</label></div></div></a>";
                    //ConnectionApprovedMessage = "<a id='lnkMPApproved'  href='javascript:void(0)' class='center lnkConnApprove' onclick='return ReleaseConnection(this);' Remarks='" + dsAppDocs.Tables[12].Rows[i]["Remarks"] + "' Active='" + dsAppDocs.Tables[3].Rows[0]["Active"] + "' DateOfConnectionRelease='" + dsAppDocs.Tables[3].Rows[0]["DateOfConnectionRelease"] + "'><div class='center rel_area status-bar progress-status'><div>Approved</div></div></a>";
                    //End
                    //ConnectionApprovedMessage = "<div class='center rel_area status-bar progress-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Approved</div></div>";
                }
                else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                {
                    ConnectionApprovedMessage = "<a  id='lnkMPApproved' href='javascript:void(0)' class='center lnkConnApprove' onclick='return lnkConnApprove(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "'><div class='rel_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div></a>";
                }
                else if (ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                {
                    ConnectionApprovedMessage = "<div class='center rel_area status-bar pending-status'><div id='" + ds.Tables[0].Rows[i]["ID"] + "'>Rejected</div></div>";
                }

                string DocFeeDays = "";
                string SectLoadDays = "";
                string DemandNoticeDays = ""; // Issue DN
                string FeasabilityDays = ""; // Verification DN
                string TestReportDays = ""; // Verfication of Test Report
                string FENigamDays = "";    // Field Execution Work Days
                string CEIDays = "";        // CEI Days
                string SCODays = "";        // Issue of Service Connection Order Days
                string ApproveDays = "";    // Connection Release Days

                // ************************* Progress Bar ************************************
                strData += "<table class='table table-bordered table-condensed'>";
                strData += "<tbody><tr class='field-area'>";
                strData += "<td><div class='heading-txt'>Activity Detail</div><div class='conndays-txt btn-info'>Time Line</div><div class='status-bar center btn-info'>Status</div></td>";

                String officeType = "0";
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)      //load<=50  changes to [<=500 SDO A11]
                {
                    officeType = "3";
                }
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 2000)  // Load >50 and <=500  [XEN/OP   AmbalaCantt] Changes to [>500 and <=2000]
                {
                    officeType = "5";
                }
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 2000) // Load >500 Changes to  [>2000 and <=5000]
                {
                    officeType = "4";
                }

                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)  //load<=50  changes to [<=500 SDO A11]
                {
                    FeasClearenceSectionby = "SDO";

                    // Document , Application Status , Application Fee Verification
                    //if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3")
                    {
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 0)
                        {
                            DocFeeDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Days)</div>"; //colspan='3'
                        }
                        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 1)
                        {
                            DocFeeDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) + " Days Left)</div>";//colspan='3'
                        }
                        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) < 0)
                        {
                            DocFeeDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Overdays)</div>";//colspan='3'
                        }
                    }
                    else
                    {
                        DocFeeDays = "<div class='conndays-txt'></div>"; //colspan='3'
                    }

                    // Load Sanction
                    if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationStatus"]) == 2)//ApplicationFeeStatus
                            {
                                str = "Left";
                            }
                            SectLoadDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            SectLoadDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + " OverDays)</div>";
                        }
                    }
                    else
                    {
                        SectLoadDays = "<div class='conndays-txt'></div>";
                    }

                    // Issue Demand Notice
                    if (ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            DemandNoticeDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["DemandNoticeDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            DemandNoticeDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) * (-1) + " OverDays)</div>";
                        }
                    }
                    else
                    {
                        DemandNoticeDays = "<div class='conndays-txt'></div>";
                    }

                    // Compliance of DN Days
                    if (ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" || ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["LoadApproved"]) == 2)
                            {
                                str = "Left";
                            }
                            FeasabilityDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            FeasabilityDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " OverDays)</div>";
                        }
                    }
                    else
                    {
                        FeasabilityDays = "<div class='conndays-txt'></div>";
                    }

                    // Verification of Test Report
                    if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["TestRptDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == 2)
                            {
                                str = "Left";
                            }
                            TestReportDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["TestRptDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            TestReportDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["TestRptDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        TestReportDays = "<div class='conndays-txt'></div>";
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
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["TestReportStatus"]) == 2)
                                {
                                    str = "Left";
                                }
                                FENigamDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["FENigamDays"] + " Days" + str + ")</div>";
                            }
                            else
                            {
                                FENigamDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) * (-1) + " Overdays)</div>";
                            }
                        }
                        else
                        {
                            // Consumer Self Execution
                            if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2") { FeasClearenceSectionby = "Consumer"; }
                            FENigamDays = "<div class='conndays-txt'></div>";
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
                                CEIDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["InstallationDays"] + " Days" + str + ")</div>";
                            }
                            else
                            {
                                CEIDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) * (-1) + " Overdays)</div>";
                            }
                        }
                        else
                        {
                            CEIDays = "<div class='conndays-txt'></div>";
                        }
                    }

                    // Verification of SCO Generate
                    if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCODays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == 2)
                                {
                                    str = "Left";
                                }
                                SCODays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["SCODays"] + " Days" + str + ")</div>";
                            }
                            else
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FEByNigamStatus"]) == 2)
                                {
                                    str = "Left";
                                }
                                SCODays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["SCODays"] + " Days" + str + ")</div>";
                            }
                        }
                        else
                        {
                            SCODays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SCODays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        SCODays = "<div class='conndays-txt'></div>";
                    }


                    //M&P Admin
                    if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCOGenerateStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            ApproveDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            ApproveDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        ApproveDays = "<div class='conndays-txt'></div>";
                    }

                    // Document Verificaiton
                    //k = k + 1;
                    //strData += "<td><div class='heading-txt'>Docs Acceptance / Issue Fee / Fee Verification.</div>";//Docs Verification
                    //strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
                    //strData += "</div></div></td>";
                    // Application Verification
                    k = k + 1;
                    //strData += "<td><div class='heading-txt'>Issue Application Fee</div>";
                    strData += "<td><div class='heading-txt'>Accept & Reject Details</div>";
                    strData += "<div class='conndays-txt'></div>";//" + DocFeeDays + "
                    strData += "" + applicationMessage + "";
                    strData += "</td>";
                    // Application Fee Verification
                    //k = k + 1;
                    //strData += "<td><div class='heading-txt'>App Fee Veri.</div>";
                    //strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
                    //strData += "</div></div></td>";
                    k = k + 1;
                    // Load Sanction 
                    // strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + LoadSanctionAccepted + " la_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";
                    
                    strData += "<td><div class='heading-txt'>Fill Load Sanction Details</div>";
                    strData += "<div class='conndays-txt'></div>";// "" + SectLoadDays + "";
                    strData += "" + LoadSanctionMessge + "";
                    strData += "</td>";
                    // Issue Demand Notice 
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Fill Demand Notice Details</div>";
                    strData += "" + DemandNoticeDays + "";
                    strData += "" + loadApprovedMessage + "";
                    strData += "</td>";
                    // Demand Notice Payment Verification
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Compliance of D.N </div>";
                    strData += "<div class='conndays-txt'></div>";//"" + FeasabilityDays + "";
                    strData += "" + FeasibilityClearanceMessage + "";
                    strData += "</td>";

                    // TestReport Added
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Verification of Test Report</div>";
                    strData += "" + TestReportDays + "";
                    strData += "" + TestReportApprovedMessage + "";
                    strData += "</td>";

                    // Field Execution By Nigam  ["FieldExecutionStatus"] == 1 Requierd , ["FieldExecutionStatus"]=2 Not Required
                    String FEBy = "Status For Field Exc. By Nigam"; //String FEBy = "FE/Application For CEI"; //Field Exc By Nigam
                    if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1")
                    {
                        if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3"))
                        {
                            FEBy = "Status For Consumer Self Exec."; FENigamApprovedMessage = "Consumer Self Execution is pending by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>";
                        }
                        else if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                        {
                            FEBy = "Status For Consumer Self Exec"; FENigamApprovedMessage = "Consumer Self Execution is done by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>";
                        }
                        k = k + 1;
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) == 0 && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1")
                        {
                            FEBy = "Status For Field Exc. By Nigam";
                        }
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                        {
                            strData += "<td><div class='heading-txt'>Completion of Field Work</div>";
                            strData += "" + FENigamDays + "";
                            strData += "" + FENigamApprovedMessage + "";
                            strData += "</td>";
                        }
                    }

                    // SDO Approve Mtr. Install [Installtion] [Installation & Chief Electrical]
                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                    {
                        k = k + 1;
                        strData += "<td><div class='heading-txt'>Detail of NOC from CEI</div>";
                        strData += "<div class='conndays-txt'></div>";//"" + CEIDays + "";
                        strData += "" + MeterInstallMessage + "";
                        strData += "</td>";
                    }

                    // SCO Generate  Added
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Issue Service Connection Order</div>";
                    strData += "" + SCODays + "";
                    strData += "" + SCOGenerateApprovedMessage + "";
                    strData += "</td>";

                    // Connection Approved M&P
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Release Connection</div>";
                    strData += "" + ApproveDays + "";
                    strData += "" + ConnectionApprovedMessage + "";
                    strData += "</td>";

                    strData += " </tr></tbody></table><hr/>";
                }
                // ConnectedLoad > 50 and  ConnectedLoad <=500   [XEN/OP   AmbalaCantt] Changes to [>500 and <=2000]
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 2000)
                {
                    SanctionOfLoadBy = "Division";
                    FeasClearenceSectionby = "SDO";

                    // Document , Application Status , Application Fee Verification

                    //if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3")
                    {
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 0)
                        {
                            DocFeeDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Days)</div>"; //colspan='3'
                        }
                        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 1)
                        {
                            DocFeeDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) + " Days Left)</div>";
                        }
                        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) < 0)
                        {
                            DocFeeDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        DocFeeDays = "<div class='conndays-txt'></div>";
                    }

                    // Load Sanction
                    if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationStatus"]) == 2)//ApplicationFeeStatus
                            {
                                str = "Left";
                            }
                            SectLoadDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            SectLoadDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + " OverDays)</div>";// colspan='2'
                        }
                    }
                    else
                    {
                        SectLoadDays = "<div class='conndays-txt'></div>";// colspan='2'
                    }

                    // Issue Demand Notice
                    if (ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            DemandNoticeDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["DemandNoticeDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            DemandNoticeDays += "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) * (-1) + " OverDays)</div>";
                        }
                    }
                    else
                    {
                        DemandNoticeDays += "<div class='conndays-txt'></div>";
                    }

                    // Compliance of DN Days
                    if (ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" || ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["LoadApproved"]) == 2)
                            {
                                str = "Left";
                            }
                            FeasabilityDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            FeasabilityDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " OverDays)</div>";
                        }
                    }
                    else
                    {
                        FeasabilityDays = "<div class='conndays-txt'></div>";
                    }

                    // Verification of Test Report
                    if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["TestRptDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == 2)
                            {
                                str = "Left";
                            }
                            TestReportDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["TestRptDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            TestReportDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["TestRptDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        TestReportDays = "<div class='conndays-txt'></div>";
                    }

                    // Field Execution by Nigam [FieldExecutionStatus=1] or Consumer Self Execution [FieldExecutionStatus=2]
                    if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3")
                    {
                        String str = "";
                        // Consumer Self Execution
                        if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2") { FeasClearenceSectionby = "Consumer"; }

                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["TestReportStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            FENigamDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["FENigamDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            FENigamDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        // Consumer Self Execution
                        if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2") { FeasClearenceSectionby = "Consumer"; }
                        FENigamDays = "<div class='conndays-txt'></div>";
                    }

                    // Installation Changed to Installation & Chief Electrical  CEI
                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0 && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["FEByNigamStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            CEIDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["InstallationDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            CEIDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                        {
                            CEIDays = "<div class='conndays-txt'></div>";
                        }
                    }

                    // SCO Generate 
                    if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == 2)
                                {
                                    str = "Left";
                                }
                                SCODays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["SCODays"] + " Days" + str + ")</div>";
                            }
                            else
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FEByNigamStatus"]) == 2)
                                {
                                    str = "Left";
                                }
                                SCODays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["SCODays"] + " Days" + str + ")</div>";
                            }
                        }
                        else
                        {
                            SCODays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        SCODays = "<div class='conndays-txt'></div>";
                    }

                    // M&P Admin
                    if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCOGenerateStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            ApproveDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            ApproveDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        ApproveDays = "<div class='conndays-txt'></div>";
                    }

                    // Document Verificaiton
                    //k = k + 1;
                    //strData += "<td><div class='heading-txt'>Docs Acceptance / Issue Fee / Fee Verification.</div>";//Verification
                    //strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
                    //strData += "</div></div></td>";
                    // Application Verification
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Submission of A&A Form Details</div>";
                    strData += "<div class='conndays-txt'></div>";//" + DocFeeDays + "
                    strData += "" + applicationMessage + "";
                    strData += "</td>";
                    // Application Fee Verification
                    //k = k + 1;
                    //strData += "<td><div class='heading-txt'>App Fee Veri.</div>";
                    //strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
                    //strData += "</div></div></td>";
                    // New Added Load Sanction   SDO
                    //k = k + 1;
                    //strData += "<td><div class='heading-txt'>FWD (SDO)</div>"; //Sanctioning of Load
                    //strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadSanctionSDOAccepted + " lssdo_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionSDODocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionSDOMessge + " </div>";
                    //strData += "</div></div></td>";

                    // Load Sanction  Load Approve / Connection Feasibile [Load Approve]
                    k = k + 1;
                    
                    strData += "<td><div class='heading-txt'>Fill Load Sanction Details</div>";
                    strData += "<div class='conndays-txt'></div>";// "" + SectLoadDays + "";
                    strData += "" + LoadSanctionMessge + "";
                    strData += "</td>";
                    // Demand Notice [ OfficeType='3' ]
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Fill Demand Notice Details</div>";
                    strData += "" + DemandNoticeDays + "";
                    strData += "" + loadApprovedMessage + "";
                    strData += "</td>";
                    // Demand Notice Payment Verification
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Compliance of D.N </div>";
                    strData += "<div class='conndays-txt'></div>";//"" + FeasabilityDays + "";
                    strData += "" + FeasibilityClearanceMessage + "";
                    strData += "</td>";

                    // TestReport Added
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Verification of Test Report</div>";
                    strData += "" + TestReportDays + "";
                    strData += "" + TestReportApprovedMessage + "";
                    strData += "</td>";

                    // Field Execution By Nigam  Added
                    String FEBy = "Status For Field Exc. By Nigam";  //String FEBy = "FE/Application For CEI";//Field Exc By Nigam
                    if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1")
                    {
                        if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3"))
                        {
                            FEBy = "Status For Consumer Self Exec."; FENigamApprovedMessage = "Consumer Self Execution is pending by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>";
                        }
                        else if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                        {
                            FEBy = "Status For Consumer Self Exec."; FENigamApprovedMessage = "Consumer Self Execution is done by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>";
                        }
                        k = k + 1;
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) == 0 && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1")
                        {
                            FEBy = "Status For Field Exc. By Nigam";
                        }
                        strData += "<td><div class='heading-txt'>Completion of Field Work</div>";
                        strData += "" + FENigamDays + "";
                        strData += "" + FENigamApprovedMessage + "";
                        strData += "</td>";
                    }

                    // SDO Approve Mtr. Install [Installtion]
                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                    {
                        k = k + 1;
                        strData += "<td><div class='heading-txt'>Detail of NOC from CEI</div>";
                        strData += "<div class='conndays-txt'></div>";//"" + CEIDays + "";
                        strData += "" + MeterInstallMessage + "";
                        strData += "</td>";
                    }

                    // SCO Generate  Added
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Issue Service Connection Order</div>";
                    strData += "" + SCODays + "";
                    strData += "" + SCOGenerateApprovedMessage + "";
                    strData += "</td>";

                    // Connection Approved M&P
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Release Connection</div>";
                    strData += "" + ApproveDays + "";
                    strData += "" + ConnectionApprovedMessage + "";
                    strData += "</td>";

                    strData += " </tr></tbody></table><hr/>";
                }
                // ConnectedLoad > 500 Changes to  [>2000 and <=5000]  [in this >2000 no between conditions]
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 2000)
                {
                    FeasClearenceSectionby = "SDO";
                    SanctionOfLoadBy = "Circle";

                    // Document , Application Status , Application Fee Verification
                    //if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
                    if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3")
                    {
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 0)
                        {
                            DocFeeDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Days)</div>"; //colspan='3'
                        }
                        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) >= 0 && Convert.ToInt32(ds.Tables[0].Rows[i]["DocumentUploadedStatus"]) == 1)
                        {
                            DocFeeDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) + " Days Left)</div>";//colspan='3'
                        }
                        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) < 0)
                        {
                            DocFeeDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Overdays)</div>"; //colspan='3'
                        }
                    }
                    else
                    {
                        DocFeeDays = "<div class='conndays-txt'></div>"; //colspan='3'
                    }

                    // Load Sanction
                    if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationStatus"]) == 2)//ApplicationFeeStatus
                            {
                                str = "Left";
                            }
                            SectLoadDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            //strData += "<th>" + SanctionOfLoadBy + "(SE)<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + " OverDays)</th>";// colspan='3'
                            SectLoadDays = "<div class='conndays-txt'>" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + " OverDays)</div>";// colspan='3'
                        }
                    }
                    else
                    {
                        // strData += "<th>" + SanctionOfLoadBy + "(SE)</th>";// colspan='3'
                        SectLoadDays = "<div class='conndays-txt'></div>";// colspan='3'
                    }

                    // Issue Demand Notice
                    if (ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            DemandNoticeDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["DemandNoticeDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            DemandNoticeDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) * (-1) + " OverDays)</div>";
                        }
                    }
                    else
                    {
                        DemandNoticeDays = "<div class='conndays-txt'></div>";
                    }

                    // Compliance of DN Days
                    if (ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" || ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["LoadApproved"]) == 2)
                            {
                                str = "Left";
                            }
                            FeasabilityDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            FeasabilityDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " OverDays)</div>";
                        }
                    }
                    else
                    {
                        FeasabilityDays = "<div class='conndays-txt'></div>";
                    }

                    // Verification of Test Report
                    if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["TestRptDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == 2)
                            {
                                str = "Left";
                            }
                            TestReportDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["TestRptDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            TestReportDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["TestRptDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        TestReportDays = "<div class='conndays-txt'></div>";
                    }

                    // Field Execution by Nigam [FieldExecutionStatus=1] or Consumer Self Execution [FieldExecutionStatus=2]
                    if (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3")
                    {
                        String str = "";
                        // Consumer Self Execution
                        if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2") { FeasClearenceSectionby = "Consumer"; }

                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["TestReportStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            FENigamDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["FENigamDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            FENigamDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FENigamDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        // Consumer Self Execution
                        if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2") { FeasClearenceSectionby = "Consumer"; }
                        FENigamDays = "<div class='conndays-txt'></div>";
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
                            CEIDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["InstallationDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            CEIDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                        {
                            CEIDays = "<div class='conndays-txt'></div>";
                        }
                    }

                    // Verification of SCO Generate
                    if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCODays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == 2)
                                {
                                    str = "Left";
                                }
                                SCODays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["SCODays"] + " Days" + str + ")</div>";
                            }
                            else
                            {
                                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FEByNigamStatus"]) == 2)
                                {
                                    str = "Left";
                                }
                                SCODays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["SCODays"] + " Days" + str + ")</div>";
                            }
                        }
                        else
                        {
                            SCODays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SCODays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        SCODays = "<div class='conndays-txt'></div>";
                    }

                    // M&P Admin
                    if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCOGenerateStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            ApproveDays = "<div class='conndays-txt'>(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Days" + str + ")</div>";
                        }
                        else
                        {
                            ApproveDays = "<div class='conndays-txt'>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Overdays)</div>";
                        }
                    }
                    else
                    {
                        ApproveDays = "<div class='conndays-txt'></div>";
                    }

                    // Document Verificaiton
                    //k = k + 1;
                    //strData += "<td><div class='heading-txt'>Docs Acceptance / Issue Fee / Fee Verification.</div>";
                    //strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
                    //strData += "</div></div></td>";
                    // Application Verification
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Accept & Reject Details</div>";
                    strData += "<div class='conndays-txt'></div>";//" + DocFeeDays + "
                    strData += "" + applicationMessage + "";
                    strData += "</td>";
                    // Application Fee Verification
                    //k = k + 1;
                    //strData += "<td><div class='heading-txt'>App Fee Veri.</div>";
                    //strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
                    //strData += "</div></div></td>";
                    // New Added Load Sanction   SDO
                    //k = k + 1;
                    //strData += "<td><div class='heading-txt'>FWD (SDO)</div>"; //Sanctioning of Load
                    //strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadSanctionSDOAccepted + " lssdo_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionSDODocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionSDOMessge + " </div>";
                    //strData += "</div></div></td>";
                    // Load Sanction  XEN [Division]
                    //k = k + 1;
                    //strData += "<td><div class='heading-txt'>FWD (XEN)</div>"; //Sanctioning of Load
                    //strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='5' class='" + LoadSanctionDivisionAccepted + " lsxen_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDivisionDocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionDivisionMessge + " </div>";
                    //strData += "</div></div></td>";
                    //// Load Sanction  SE [Circle]
                    //k = k + 1;
                    //strData += "<li><div class='heading'>FWD (SE)</div>"; //Sanctioning of Load
                    //strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='4' class='" + LoadSanctionCircleAccepted + " lsse_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionCircleDocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionCircleMessge + " </div>";
                    //strData += "</div></div></li>";

                    // Load Sanction Changes SE [Connection Feasibile/Load Approve] Planning Division  Changes [Load Approve] 
                    //strData += "<div class='status-bar'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='9' class='" + LoadSanctionAccepted + " la_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";

                    k = k + 1;
                   
                    strData += "<td><div class='heading-txt'>Fill Load Sanction Details</div>";
                    strData += "<div class='conndays-txt'></div>";// "" + SectLoadDays + "";
                    strData += "" + LoadSanctionMessge + "";
                    strData += "</td>";
                    // Issue Demand Notice [ OfficeType='3' ]
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Fill Demand Notice Details</div>";
                    strData += "" + DemandNoticeDays + "";
                    strData += "" + loadApprovedMessage + "";
                    strData += "</td>";
                    // Demand Notice Payment Verification
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Compliance of D.N </div>";
                    strData += "<div class='conndays-txt'></div>";//"" + FeasabilityDays + "";
                    strData += "" + FeasibilityClearanceMessage + "";
                    strData += "</td>";

                    // TestReport Added
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Verification of Test Report</div>";
                    strData += "" + TestReportDays + "";
                    strData += "" + TestReportApprovedMessage + "";
                    strData += "</td>";

                    // Field Execution By Nigam  Added
                    String FEBy = "Status For Field Exc. By Nigam";  //String FEBy = "FE/Application For CEI";//Field Exc By Nigam
                    if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1")
                    {
                        if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && (ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "3"))
                        {
                            FEBy = "Status For Consumer Self Exec."; FENigamApprovedMessage = "Consumer Self Execution is pending by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>";
                        }
                        else if (ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FEByNigamStatus"].ToString() == "2")
                        {
                            FEBy = "Status For Consumer Self Exec."; FENigamApprovedMessage = "Consumer Self Execution is done by : <span> " + ds.Tables[0].Rows[i]["Name"].ToString() + "</span>";
                        }
                        k = k + 1;
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) == 0 && ds.Tables[0].Rows[i]["FieldExecutionStatus"].ToString() == "1")
                        {
                            FEBy = "Status For Field Exc. By Nigam";
                        }

                        strData += "<td><div class='heading-txt'>Completion of Field Work</div>";
                        strData += "" + FENigamDays + "";
                        strData += "" + FENigamApprovedMessage + "";
                        strData += "</td>";
                    }

                    // SDO Approve Mtr. Install [Installtion]
                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["CERequestStatus"]) != 0)
                    {
                        k = k + 1;
                        strData += "<td><div class='heading-txt'>Detail of NOC from CEI</div>";
                        strData += "<div class='conndays-txt'></div>";//"" + CEIDays + "";
                        strData += "" + MeterInstallMessage + "";
                        strData += "</td>";
                    }

                    // SCO Generate  Added
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Issue Service Connection Order</div>";
                    strData += "" + SCODays + "";
                    strData += "" + SCOGenerateApprovedMessage + "";
                    strData += "</td>";

                    // Connection Approved M&P
                    k = k + 1;
                    strData += "<td><div class='heading-txt'>Release Connection</div>";
                    strData += "" + ApproveDays + "";
                    strData += "" + ConnectionApprovedMessage + "";
                    strData += "</td>";

                    strData += " </tr></tbody></table><hr/>";
                }

                k++;
            }
        }
        else
        {
            strData += "<center><span><h4> No Record Found.</h4></span></center>";
        }
    }

    public void GetLastLogin()
    {
        spnLastLogin.InnerText = Session["LastLoginTime"] == null ? DateTime.Now.ToString() : Session["LastLoginTime"].ToString();
    }
}