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

public partial class HTDashBoard : System.Web.UI.Page
{
    public String strData = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["OfficeType"] != null || Session["SerialCode"] != null)
        {
            hdnSDOID.Value = Session["SerialCode"].ToString();
            if (!IsPostBack)
            {
                hdnOfficeType.Value = Session["OfficeType"].ToString();
                GetNewConnection();
                // MD
                if (Session["OfficeType"].ToString() == "2")
                {
                    FillCircle();
                    FillSubDivision();
                    lblCircle.Visible = true;
                    lblSubDivision.Visible = true;
                    ddlCircleOffice.Visible = true;
                    ddlSubDivisionOffice.Visible = true;
                }
            }
            else
            {
                hdnOfficeType.Value = Session["OfficeType"].ToString();
                // // To Bind Cycle Wise Defaulter Comparision Data on View btn Click
                string passedArgument = Request.Params.Get("__EVENTARGUMENT");

                if (passedArgument.Split('_')[0] == "ViewConnectionDetail")
                {
                    GetConnectionDetailByType(Convert.ToInt32(passedArgument.Split('_')[1]));
                }
            }
        }
    }

    // Bind Circle
    public void FillCircle()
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
            ddlCircleOffice.DataSource = ds;
            if (ds.Tables[0].Rows.Count > 0)
            {
                ddlCircleOffice.DataTextField = "fsDistrictName";
                ddlCircleOffice.DataValueField = "fanserialcode";
                ddlCircleOffice.DataBind();
                ddlCircleOffice.Items.Insert(0, new ListItem("All", "0"));
            }
            else
            {
                ddlCircleOffice.Items.Insert(0, new ListItem("All", "0"));
                ddlCircleOffice.DataBind();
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
    // Bind SubDivision
    public void FillSubDivision()
    {
        ddlSubDivisionOffice.Items.Clear();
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

            SqlParameter[] ParamsData = null;
            SqlParameter[] Params =   {
                                            new SqlParameter("@CircleCode",ddlCircleOffice.SelectedValue)                                           
                                         };
            ParamsData = Params;
            DataSet dsData = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetCircleAndSubDivision", ParamsData);
            if (dsData.Tables[0].Rows.Count > 0)
            {
                ddlSubDivisionOffice.DataSource = dsData;
                ddlSubDivisionOffice.DataValueField = "fanSubDivCode";
                ddlSubDivisionOffice.DataTextField = "fsSubDivName";
                ddlSubDivisionOffice.DataBind();
                ddlSubDivisionOffice.Items.Insert(0, new ListItem("All", "0"));
            }
            else
            {
                ddlSubDivisionOffice.Items.Insert(0, new ListItem("All", "0"));
                ddlSubDivisionOffice.DataBind();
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

    public void GetNewConnection()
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

            //Int32 AppId = Convert.ToInt32(SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "sp_UHBVN_GetApplicaitonIdBySubDivCodeAndCircle", new SqlParameter("@SubdivID", Session["SubDivisionOffice"].ToString()), new SqlParameter("@CircleCode", Session["CircleOffice"].ToString())));

            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "sp_UHBVN_GetNewConnections", new SqlParameter("@SubdivID", Session["SubDivisionOffice"].ToString()), new SqlParameter("@CircleCOde", Session["CircleOffice"].ToString()));
            GetConnectionDetail(ds, con);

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

    public void GetConnectionDetailByType(Int32 Type)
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

            DataSet ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GetHTConnectionDescriptionByCircleDivisionCode", new SqlParameter("@Type", Type), new SqlParameter("@SubdivID", Session["SubDivisionOffice"].ToString()), new SqlParameter("@CircleCOde", Session["CircleOffice"].ToString()));
            GetConnectionDetail(ds, con);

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

        //String LoadSanctionCircleMessge = "Load sanctioning is pending";
        //String LoadSanctionCircleDocs = "<div class='mid-code'></div>";
        //String LoadSanctionCircleAccepted = "code";

        //String LoadSanctionPDMessge = "Load sanctioning is pending";
        //String LoadSanctionPDDocs = "<div class='mid-code'></div>";
        //String LoadSanctionPDAccepted = "code";
        // New Added End
        String loadApprovedMessage = "Issue demand notice approval pending";    // Demand Notice         // Load approval
        String LoadApprovedDocs = "<div class='mid-code'></div>";
        String LoadApprovedAccepted = "code";

        String MeterInstallMessage = "Meter installation pending.";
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

        String documentAccepted = "code";
        String applicationAccepted = "code";
        String sectionBy = "SDO";
        String UserPic = "";

        String SanctionOfLoadBy = "";
        String FeasClearenceSectionby = "";

        if (ds.Tables[0].Rows.Count > 0)
        {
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

                if (ds.Tables[0].Rows[i]["UserPic"].ToString() == "")
                {
                    UserPic = "Apply/User/UserImage.jpg";
                }
                else
                {
                    UserPic = "Apply/User/" + ds.Tables[0].Rows[i]["ID"] + "/" + ds.Tables[0].Rows[i]["UserPic"].ToString();
                }


                strData += "<div class='new-conection'><div class='pull-left'><div style='height:145px;'><img width='90' height='100' src='" + UserPic + "' /></div><div><a href='PrintConnectionReport.aspx?RType=NewCon&&ID=" + ds.Tables[0].Rows[i]["ID"] + "' id='" + ds.Tables[0].Rows[i]["ID"] + "' style='text-decoration:none;width:100px;' class='btn btn-small btn-danger no-radius'>Print</a></div></div>";
                strData += "<div class='pull-right'> <div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Application No :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["ApplicationNumber"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span id='AppUserName' class='textlabel'><strong>Applicant Name :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["Name"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Father's  Name :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["FatherName"] + "</span></div>";
                strData += "</div>";
                strData += "<div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Email ID :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["EmailID"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Phone Number :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["PhoneNumber"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Connection Load :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "</span></div>"; //" " + ds.Tables[0].Rows[i]["ConnectedLoadType"] +
                strData += "</div>";
                strData += "<div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Voltage Required :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["VoltageRequired"] + " KV</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Applied Date :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["Date"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Type Of Connection :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["TypeOfConnection"] + "</span></div>";
                strData += "</div>";
                strData += "<div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Circle :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["CircleName"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>SubDivision :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["SubDivisionName"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Type Of Industry A :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["IndustryType1"] + "</span></div>";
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

                var DocRemarks = "No Remarks.";
                var AppStatusRemarks = "No Remarks.";
                var AppFeeRemarks = "No Remarks.";
                var SanctionLoadRemarks = "No Remarks.";
                var LoadApproveRemarks = "No Remarks.";
                var FeasClearanceRemarks = "No Remarks.";
                var MeterInstallRemarks = "No Remarks.";
                var ConnectionApproveRemarks = "No Remarks.";

                // New Added
                var LSSDORemarks = "No Remarks.";
                var LSDivisionRemarks = "No Remarks.";
                var LSCircleRemarks = "No Remarks.";

                // New Added
                var TestReportRemarks = "No Remarks.";
                var SCOGenerateRemarks = "No Remarks.";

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

                // New Added
                if (dtTestReportMessage.Rows.Count > 0)
                {
                    TestReportRemarks = dtTestReportMessage.Rows[0]["Remarks"].ToString();
                }
                if (dtsCOGenerateMessage.Rows.Count > 0)
                {
                    SCOGenerateRemarks = dtsCOGenerateMessage.Rows[0]["Remarks"].ToString();
                }
                strData += "<div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Type Of Industry B  :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["IndustryType2"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Category Of Connection :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["CategoryConnection"] + "</span></div>";

                strData += "</div>";

                strData += "<div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Application Status :</strong></span>&nbsp;<span style=" + style + " class='textlabel'>" + progressSatus + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Days Pass :</strong></span>&nbsp;<span style='color:green;' class='textlabel'>" + ds.Tables[0].Rows[i]["DaysPass"] + "</span></div>";
                strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Days Left :</strong></span>&nbsp;<span style='color:red;' class='textlabel'>" + ds.Tables[0].Rows[i]["DaysLeft"] + "</span></div>";

                

                strData += "</div>";

                strData += "</div>";

                strData += "<div class='clearfix'></div></div>";

                // ******************************************** Document Approval *******************************************

                if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                {
                    Message = "Document Approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
                    Docs = "<a class='lnkDocsVerify' onclick='return lnkDocsVerify(this);' dir='" + ds.Tables[0].Rows[i]["ID"] + "' reg='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                    documentAccepted = "code";
                }
                else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "1")
                {
                    Message = "Document Approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
                    Docs = "<div class='mid-code'></div>";
                    documentAccepted = "code";
                }

                else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2")
                {
                    Message = "Document verified by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
                    Docs = "<div class='mid-green-code'></div>";
                    documentAccepted = "green-code";
                }
                else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                {
                    Message = "Document rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
                    Docs = "<a class='lnkDocsVerify' onclick='return lnkDocsVerify(this);' dir='" + ds.Tables[0].Rows[i]["ID"] + "' reg='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0);'><div class='mid-red-code'></div></a>";
                    documentAccepted = "red-code";
                }
                else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "3")
                {
                    Message = "Document rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
                    Docs = "<div class='mid-red-code'></div>";
                    documentAccepted = "red-code";
                }
                // ******************************************** Applicaiton Approval Changes To Issue Application Fee *******************************************
                if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                {
                    applicationMessage = "Application approval status pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
                    applicationDocs = "<a id='lnkApplicationVerify' onclick='return UpdateIssueAppFeeStatus(this);' OfficeType='3' class='updateStatus' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' status='0' dir='" + ds.Tables[0].Rows[i]["ID"] + "' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0);'><div class='mid-code'></div></a>";
                    applicationAccepted = "code";
                }
                else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1")
                {
                    applicationMessage = "Application approval status pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
                    applicationDocs = "<div class='mid-code'></div>";
                    applicationAccepted = "code";
                }
                else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1")
                {
                    applicationMessage = "Application approval status pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
                    applicationDocs = "<div class='mid-code'></div>";
                    applicationAccepted = "code";
                }
                else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2")
                {
                    applicationMessage = "Application accepted by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
                    applicationDocs = "<div class='mid-green-code'></div>";
                    applicationAccepted = "green-code";
                }
                else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                {
                    applicationMessage = "Application rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
                    applicationDocs = "<a id='lnkApplicationVerify' onclick='return UpdateIssueAppFeeStatus(this);' OfficeType='3' class='updateStatus' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' status='0' dir='" + ds.Tables[0].Rows[i]["ID"] + "' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                    applicationAccepted = "red-code";
                }
                else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3")
                {
                    applicationMessage = "Application rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
                    applicationDocs = "<div class='mid-red-code'></div>";
                    applicationAccepted = "red-code";
                }

                // ******************************************** Applicaiton Fee Approval *******************************************
                if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                {
                    FeeMessage = "Application fee approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
                    feedocs = "<a class='lnkApplicationFee' onclick='return lnkApplicationFee(this);' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                    feeAccepted = "code";
                }
                else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1")
                {
                    FeeMessage = "Application fee approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
                    feedocs = "<div class='mid-code'></div>";
                    feeAccepted = "code";
                }
                else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "1")
                {
                    FeeMessage = "Application fee approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
                    feedocs = "<div class='mid-code'></div>";
                    feeAccepted = "code";
                }
                else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "2")
                {
                    FeeMessage = "Application fee aecepted by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
                    feedocs = "<div class='mid-green-code'></div>";
                    feeAccepted = "green-code";
                }
                else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                {
                    FeeMessage = "Application fee rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
                    feedocs = "<a class='lnkApplicationFee' onclick='return lnkApplicationFee(this);' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                    feeAccepted = "red-code";
                }
                else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "3")
                {
                    FeeMessage = "Application fee rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
                    feedocs = "<div class='mid-red-code'></div>";
                    feeAccepted = "red-code";
                }

                // LS (SDO) , LS (Division) , LS (Circle) 

                if ((Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500) || Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                {
                    // Load Sanction SDO   PopupStatus=5  [OfficeType='3']
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        LoadSanctionSDOMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSSDORemarks + "</span>";
                        LoadSanctionSDODocs = "<a id='lnkLSSDOApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusLS(this);' class='updateStatusLS' status='5' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        LoadSanctionSDOAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "1")
                    {
                        LoadSanctionSDOMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSSDORemarks + "</span>";
                        LoadSanctionSDODocs = "<div class='mid-code'></div>";
                        LoadSanctionSDOAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2")
                    {
                        LoadSanctionSDOMessge = "Load sanction approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSSDORemarks + "</span>";
                        LoadSanctionSDODocs = "<div class='mid-green-code'></div>";
                        LoadSanctionSDOAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        LoadSanctionSDOMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSSDORemarks + "</span>";
                        LoadSanctionSDODocs = "<a id='lnkLSSDOApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusLS(this);' class='updateStatusLS' status='5' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        LoadSanctionSDOAccepted = "mdi-red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "3")
                    {
                        LoadSanctionSDOMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSSDORemarks + "</span>";
                        LoadSanctionSDODocs = "<div class='mid-red-code'></div>";
                        LoadSanctionSDOAccepted = "mid-red-code";
                    }

                    // Load Sanction Division  PopupStatus=6  [OfficeType='5']
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "1" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
                    {
                        LoadSanctionDivisionMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSDivisionRemarks + "</span>";
                        LoadSanctionDivisionDocs = "<a id='lnkLSDivisionApprove' OfficeType='5' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusLS(this);' class='updateStatusLS' status='6' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        LoadSanctionDivisionAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "1")
                    {
                        LoadSanctionDivisionMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSDivisionRemarks + "</span>";
                        LoadSanctionDivisionDocs = "<div class='mid-code'></div>";
                        LoadSanctionDivisionAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2")
                    {
                        LoadSanctionDivisionMessge = "Load sanction approved by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSDivisionRemarks + "</span>";
                        LoadSanctionDivisionDocs = "<div class='mid-green-code'></div>";
                        LoadSanctionDivisionAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "3" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
                    {
                        LoadSanctionDivisionMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSDivisionRemarks + "</span>";
                        LoadSanctionDivisionDocs = "<a id='lnkLSDivisionApprove' OfficeType='5' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusLS(this);' class='updateStatusLS' status='6' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        LoadSanctionDivisionAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "3")
                    {
                        LoadSanctionDivisionMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSDivisionRemarks + "</span>";
                        LoadSanctionDivisionDocs = "<div class='mid-red-code'></div>";
                        LoadSanctionDivisionAccepted = "mid-red-code";
                    }

                    //// Load Sanction Circle   PopupStatus=7   [OfficeType='4']
                    //if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "1" && Session["CircleOffice"].ToString() == ds.Tables[0].Rows[i]["CircleCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 4)
                    //{
                    //    LoadSanctionCircleMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSCircleRemarks + "</span>";
                    //    LoadSanctionCircleDocs = "<a id='lnkLSCircleApprove' OfficeType='4' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusLS(this);' class='updateStatusLS' status='7' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                    //    LoadSanctionCircleAccepted = "code";
                    //}
                    //else if (ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "1")
                    //{
                    //    LoadSanctionCircleMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSCircleRemarks + "</span>";
                    //    LoadSanctionCircleDocs = "<div class='mid-code'></div>";
                    //    LoadSanctionCircleAccepted = "code";
                    //}
                    //else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2")
                    //{
                    //    LoadSanctionCircleMessge = "Load sanction approved by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSCircleRemarks + "</span>";
                    //    LoadSanctionCircleDocs = "<div class='mid-green-code'></div>";
                    //    LoadSanctionCircleAccepted = "green-code";
                    //}

                    //// Load Sanction Planning Division
                    //if (ds.Tables[0].Rows[i]["LSPDStatus"].ToString() == "1")
                    //{
                    //    LoadSanctionPDMessge = "Load sanction approval pending by : <span> Planning Division</span>.<br/><span>" + LoadApproveRemarks + "</span>";
                    //    LoadSanctionPDDocs = "<div class='mid-code'></div>";
                    //    LoadSanctionPDAccepted = "code";
                    //}
                    //else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSPDStatus"].ToString() == "2")
                    //{
                    //    LoadSanctionPDMessge = "Load sanction approved by : <span> Planning Division </span>.<br/>Remarks :<span>" + LoadApproveRemarks + "</span>";
                    //    LoadSanctionPDDocs = "<div class='mid-green-code'></div>";
                    //    LoadSanctionPDAccepted = "green-code";
                    //}
                }


                // Connection Load is < 50 then SDO Sanction of Load  [Load Approve] [OfficeType=3]
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString().ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<a id='lnkSanctionLoad' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return UpdateStatus(this);' class='updateStatus' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        LoadSanctionAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1")
                    {
                        LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-code'></div>";
                        LoadSanctionAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "1")
                    {
                        LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-code'></div>";
                        LoadSanctionAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "2")
                    {
                        LoadSanctionMessge = "Sanctioning of load approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-green-code'></div>";
                        LoadSanctionAccepted = "green-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        LoadSanctionMessge = "Sanctioning of load rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<a id='lnkSanctionLoad' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return UpdateStatus(this);' class='updateStatus' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        LoadSanctionAccepted = "red-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3")
                    {
                        LoadSanctionMessge = "Sanctioning of load rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-red-code'></div>";
                        LoadSanctionAccepted = "red-code";
                    }
                }
                //if Connection Load  >50 and <=500 then Division [OfficeType=5]
                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
                    {
                        LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<a id='lnkSanctionLoad' OfficeType='5' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'  onclick='return UpdateStatus(this);' class='updateStatus' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        LoadSanctionAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1")
                    {
                        LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-code'></div>";
                        LoadSanctionAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "1")
                    {
                        LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-code'></div>";
                        LoadSanctionAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "2")
                    {
                        LoadSanctionMessge = "Sanctioning of load approved by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-green-code'></div>";
                        LoadSanctionAccepted = "green-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
                    {
                        LoadSanctionMessge = "Sanctioning of load rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<a id='lnkSanctionLoad' OfficeType='5' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'  onclick='return UpdateStatus(this);' class='updateStatus' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        LoadSanctionAccepted = "red-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3")
                    {
                        LoadSanctionMessge = "Sanctioning of load rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-red-code'></div>";
                        LoadSanctionAccepted = "red-code";
                    }
                }
                ////if Connection Load  >500 then Circle
                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" && Session["CircleOffice"].ToString() == ds.Tables[0].Rows[i]["CircleCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 4)
                    {
                        LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + " </span>.<br/>Remarks :<span>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<a id='lnkSanctionLoad' OfficeType='4' class='updateStatus' onclick='return UpdateStatus(this);' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        LoadSanctionAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1")
                    {
                        LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + " </span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-code'></div>";
                        LoadSanctionAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2")
                    {

                        LoadSanctionMessge = "Load sanction by : <span>" + ds.Tables[0].Rows[i]["CircleName"].ToString() + " </span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-green-code'></div>";
                        LoadSanctionAccepted = "green-code";

                    }

                    else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3" && Session["CircleOffice"].ToString() == ds.Tables[0].Rows[i]["CircleCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 4)
                    {
                        LoadSanctionMessge = "Load rejected by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<a id='lnkSanctionLoad' OfficeType='4' class='updateStatus' onclick='return UpdateStatus(this);' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        LoadSanctionAccepted = "red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3")
                    {
                        LoadSanctionMessge = "Load rejected by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
                        LoadSanctionDocs = "<div class='mid-red-code'></div>";
                        LoadSanctionAccepted = "red-code";
                    }
                }
                // ************************* Load Approval  // Change   Demand Notice ************************************ 
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        loadApprovedMessage = "Issue demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        LoadApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1")
                    {
                        loadApprovedMessage = "Issue demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-code'></div>";
                        LoadApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "1")
                    {
                        loadApprovedMessage = "Issue demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-code'></div>";
                        LoadApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "2")
                    {
                        loadApprovedMessage = "Issue demand notice approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-green-code'></div>";
                        LoadApprovedAccepted = "green-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        loadApprovedMessage = "Issue demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        LoadApprovedAccepted = "red-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3")
                    {
                        loadApprovedMessage = "Issue demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-red-code'></div>";
                        LoadApprovedAccepted = "red-code";
                    }
                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        loadApprovedMessage = "Issue demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        LoadApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1")
                    {
                        loadApprovedMessage = "Issue demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-code'></div>";
                        LoadApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "1")
                    {
                        loadApprovedMessage = "Issue demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-code'></div>";
                        LoadApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "2")
                    {
                        loadApprovedMessage = "Issue demand notice approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-green-code'></div>";
                        LoadApprovedAccepted = "green-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        loadApprovedMessage = "Issue demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        LoadApprovedAccepted = "red-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3")
                    {
                        loadApprovedMessage = "Issue demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-red-code'></div>";
                        LoadApprovedAccepted = "red-code";
                    }
                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        loadApprovedMessage = "Issue demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        LoadApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1")
                    {
                        loadApprovedMessage = "Issue demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-code'></div>";
                        LoadApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "1")
                    {
                        loadApprovedMessage = "Issue demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-code'></div>";
                        LoadApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "2")
                    {
                        loadApprovedMessage = "Issue demand notice approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-green-code'></div>";
                        LoadApprovedAccepted = "green-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        loadApprovedMessage = "Issue demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        LoadApprovedAccepted = "red-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3")
                    {
                        loadApprovedMessage = "Issue demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span>" + LoadApproveRemarks + "</span>";
                        LoadApprovedDocs = "<div class='mid-red-code'></div>";
                        LoadApprovedAccepted = "red-code";
                    }
                }


                // ************************* Connection Feasibility Clearance   // Change  Demand Notice Payment Verification ************************************
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        FeasibilityClearanceAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                        FeasibilityClearanceAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                        FeasibilityClearanceAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
                        FeasibilityClearanceAccepted = "green-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        FeasibilityClearanceAccepted = "red-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
                        FeasibilityClearanceAccepted = "red-code";
                    }

                }
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        FeasibilityClearanceAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                        FeasibilityClearanceAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                        FeasibilityClearanceAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
                        FeasibilityClearanceAccepted = "green-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        FeasibilityClearanceAccepted = "red-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
                        FeasibilityClearanceAccepted = "red-code";
                    }

                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        FeasibilityClearanceAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                        FeasibilityClearanceAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                        FeasibilityClearanceAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
                        FeasibilityClearanceAccepted = "green-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        FeasibilityClearanceAccepted = "red-code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
                    {
                        FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
                        FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
                        FeasibilityClearanceAccepted = "red-code";
                    }

                }

                //if Connection Load >500 then Action (Division)
                //if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                //{
                //    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatus' status='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                //        FeasibilityClearanceAccepted = "code";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                //        FeasibilityClearanceAccepted = "code";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                //        FeasibilityClearanceAccepted = "code";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance approved by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
                //        FeasibilityClearanceAccepted = "green-code";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatus' status='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                //        FeasibilityClearanceAccepted = "red-code";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
                //        FeasibilityClearanceAccepted = "red-code";
                //    }
                //}
                //else  // SDO
                //{
                //    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatus' status='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                //        FeasibilityClearanceAccepted = "code";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                //        FeasibilityClearanceAccepted = "code";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
                //        FeasibilityClearanceAccepted = "code";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
                //        FeasibilityClearanceAccepted = "green-code";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatus' status='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                //        FeasibilityClearanceAccepted = "red-code";
                //    }
                //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
                //    {
                //        FeasibilityClearanceMessage = "Connection feasibility clearance rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
                //        FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
                //        FeasibilityClearanceAccepted = "red-code";
                //    }
                //}

                // ************************* New Added Test Report Verification ************************************
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        TestReportApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-code'></div>";
                        TestReportApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-code'></div>";
                        TestReportApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2")
                    {
                        TestReportApprovedMessage = "Test report approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-green-code'></div>";
                        TestReportApprovedAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        TestReportApprovedAccepted = "red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
                    {
                        TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-red-code'></div>";
                        TestReportApprovedAccepted = "red-code";
                    }
                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        TestReportApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-code'></div>";
                        TestReportApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-code'></div>";
                        TestReportApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2")
                    {
                        TestReportApprovedMessage = "Test report approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-green-code'></div>";
                        TestReportApprovedAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        TestReportApprovedAccepted = "red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
                    {
                        TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-red-code'></div>";
                        TestReportApprovedAccepted = "red-code";
                    }
                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        TestReportApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-code'></div>";
                        TestReportApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
                    {
                        TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-code'></div>";
                        TestReportApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2")
                    {
                        TestReportApprovedMessage = "Test report approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-green-code'></div>";
                        TestReportApprovedAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        TestReportApprovedAccepted = "red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
                    {
                        TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
                        TestReportApprovedDocs = "<div class='mid-red-code'></div>";
                        TestReportApprovedAccepted = "red-code";
                    }
                }


                //// ************************* Connection Feasible ************************************
                //if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //{
                //    MeterInstallMessage = "Connection feasible approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
                //    MeterInstallDocs = "<a id='lnkConnFeasible' class='updateStatus' status='4' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                //    MeterInstallAccepted = "code";
                //}
                //else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "1")
                //{
                //    MeterInstallMessage = "Connection feasible approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
                //    MeterInstallDocs = "<div class='mid-code'></div>";
                //    MeterInstallAccepted = "code";
                //}
                //else if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "1")
                //{
                //    MeterInstallMessage = "Connection feasible approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
                //    MeterInstallDocs = "<div class='mid-code'></div>";
                //    MeterInstallAccepted = "code";
                //}
                //else if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "2")
                //{
                //    MeterInstallMessage = "Connection feasibile and approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
                //    MeterInstallDocs = "<div class='mid-green-code'></div>";
                //    MeterInstallAccepted = "green-code";
                //}
                //else if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                //{
                //    MeterInstallMessage = "Connection feasibile rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "/<span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
                //    MeterInstallDocs = "<a id='lnkConnFeasible' class='updateStatus' status='4' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                //    MeterInstallAccepted = "red-code";
                //}
                //else if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "3")
                //{
                //    MeterInstallMessage = "Connection feasibile rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
                //    MeterInstallDocs = "<div class='mid-red-code'></div>";
                //    MeterInstallAccepted = "red-code";
                //}

                // ************************* New Added SCO Generate  ************************************
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        SCOGenerateApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
                        SCOGenerateApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
                        SCOGenerateApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
                    {
                        SCOGenerateApprovedMessage = "SCO generate approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-green-code'></div>";
                        SCOGenerateApprovedAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "/<span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        SCOGenerateApprovedAccepted = "red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-red-code'></div>";
                        SCOGenerateApprovedAccepted = "red-code";
                    }
                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        SCOGenerateApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
                        SCOGenerateApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
                        SCOGenerateApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
                    {
                        SCOGenerateApprovedMessage = "SCO generate approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-green-code'></div>";
                        SCOGenerateApprovedAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "/<span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        SCOGenerateApprovedAccepted = "red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-red-code'></div>";
                        SCOGenerateApprovedAccepted = "red-code";
                    }
                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        SCOGenerateApprovedAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
                        SCOGenerateApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
                    {
                        SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
                        SCOGenerateApprovedAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
                    {
                        SCOGenerateApprovedMessage = "SCO generate approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-green-code'></div>";
                        SCOGenerateApprovedAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "/<span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        SCOGenerateApprovedAccepted = "red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
                        SCOGenerateApprovedDocs = "<div class='mid-red-code'></div>";
                        SCOGenerateApprovedAccepted = "red-code";
                    }
                }

                //// ************************* SDO Approve Meter Install ************************************
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "Meter install approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<a id='" + ds.Tables[0].Rows[i]["ID"] + "' onclick='return lnkInstallMeter(this);' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        MeterInstallAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                    {
                        MeterInstallMessage = "Meter install approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-code'></div>";
                        MeterInstallAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                    {
                        MeterInstallMessage = "Meter install approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-code'></div>";
                        MeterInstallAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2")
                    {
                        MeterInstallMessage = "Meter install and approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-green-code'></div>";
                        MeterInstallAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "Meter install rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "/<span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<a id='" + ds.Tables[0].Rows[i]["ID"] + "' onclick='return lnkInstallMeter(this);' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        MeterInstallAccepted = "red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                    {
                        MeterInstallMessage = "Meter install rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-red-code'></div>";
                        MeterInstallAccepted = "red-code";
                    }
                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "Meter install approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<a id='" + ds.Tables[0].Rows[i]["ID"] + "' onclick='return lnkInstallMeter(this);' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        MeterInstallAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                    {
                        MeterInstallMessage = "Meter install approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-code'></div>";
                        MeterInstallAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                    {
                        MeterInstallMessage = "Meter install approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-code'></div>";
                        MeterInstallAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2")
                    {
                        MeterInstallMessage = "Meter install and approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-green-code'></div>";
                        MeterInstallAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "Meter install rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "/<span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<a id='" + ds.Tables[0].Rows[i]["ID"] + "' onclick='return lnkInstallMeter(this);' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        MeterInstallAccepted = "red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                    {
                        MeterInstallMessage = "Meter install rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-red-code'></div>";
                        MeterInstallAccepted = "red-code";
                    }
                }
                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                {
                    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "Meter install approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<a id='" + ds.Tables[0].Rows[i]["ID"] + "' onclick='return lnkInstallMeter(this);' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
                        MeterInstallAccepted = "code";
                    }
                    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                    {
                        MeterInstallMessage = "Meter install approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-code'></div>";
                        MeterInstallAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1")
                    {
                        MeterInstallMessage = "Meter install approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-code'></div>";
                        MeterInstallAccepted = "code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "2")
                    {
                        MeterInstallMessage = "Meter install and approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-green-code'></div>";
                        MeterInstallAccepted = "green-code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
                    {
                        MeterInstallMessage = "Meter install rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<a id='" + ds.Tables[0].Rows[i]["ID"] + "' onclick='return lnkInstallMeter(this);' status='7' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' UName='" + ds.Tables[0].Rows[i]["Name"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
                        MeterInstallAccepted = "red-code";
                    }
                    else if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                    {
                        MeterInstallMessage = "Meter install rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + MeterInstallRemarks + "</span>";
                        MeterInstallDocs = "<div class='mid-red-code'></div>";
                        MeterInstallAccepted = "red-code";
                    }
                }

                // M&P for CT/PT
                if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1")
                {
                    ConnectionApprovedMessage = "Connection approval pending by : M&P for CT/PT Testing and sealing of MeterUpdate. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + ConnectionApproveRemarks + "</span>";
                    ConnectionApprovedDocs = "<div class='mid-code'></div>";
                    ConnectionApprovedAccepted = "code";

                }
                else if (ds.Tables[0].Rows[i]["Approved"].ToString() == "2")
                {
                    ConnectionApprovedMessage = "Connection approved by : M&P for CT/PT Testing and sealing of MeterUpdate. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + ConnectionApproveRemarks + "</span>";
                    ConnectionApprovedDocs = "<div class='mid-green-code'></div>";
                    ConnectionApprovedAccepted = "green-code";
                }
                else if (ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                {
                    ConnectionApprovedMessage = "Connection rejected by : M&P for CT/PT Testing and sealing of MeterUpdate.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + ConnectionApproveRemarks + "</span>";
                    ConnectionApprovedDocs = "<div class='mid-red-code'></div>";
                    ConnectionApprovedAccepted = "red-code";
                }

                // ************************* Progress Bar ************************************
                strData += "<div style='margin-top5px; width:1125px;' class='progress-bar'>";
                strData += "<ul class='group-bar'>";
                String officeType = "0";
                if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
                {
                    officeType = "3";
                }
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                {
                    officeType = "5";
                }
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                {
                    officeType = "4";
                }

                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
                {
                    if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
                    {
                        SanctionOfLoadBy = "SDO";
                    }
                    //else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                    //{
                    //    SanctionOfLoadBy = "Division";
                    //}

                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
                    {
                        FeasClearenceSectionby = "SDO";
                    }
                    //else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                    //{
                    //    FeasClearenceSectionby = "Division";
                    //}

                    // Document , Application Status , Application Fee Verification
                    if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
                    {
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) > 0)
                        {
                            strData += "<li style='width:295px;'>SDO<br/>(" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Overdays)</li>";
                        }
                        else
                        {
                            strData += "<li style='width:295px;'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Days Left)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:295px;'>SDO</li>";
                    }

                    // Load Sanction
                    if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:204px;'>" + SanctionOfLoadBy + "<br/>(" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:204px;'>" + SanctionOfLoadBy + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + "OverDays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:204px;'>" + SanctionOfLoadBy + "</li>";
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
                            strData += "<li style='width:115px;'>SDO<br/>(" + ds.Tables[0].Rows[i]["DemandNoticeDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:115px;'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) * (-1) + "OverDays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:115px;'>SDO</li>";
                    }

                    // Demand Notice Payment Verification , Test Report
                    if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["LoadApproved"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:322px;'>" + FeasClearenceSectionby + "<br/>(" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:322px;'>" + FeasClearenceSectionby + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " Overdays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:322px;'>" + FeasClearenceSectionby + "</li>";
                    }


                    // Installation 
                    if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCOGenerateStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:66px;'>SDO<br/>(" + ds.Tables[0].Rows[i]["InstallationDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:66px;'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) * (-1) + " Overdays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:66px;'>SDO</li>";
                    }


                    // M&P Admin
                    if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:111px;'>M&P<br/>(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:111px;'>M&P<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Overdays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:111px;'>M&P</li>";
                    }

                    //strData += "<li title='M&P for CT/PT testing and sealing of meter.' style='width:131px;'></li>";
                    strData += "</ul>";
                    strData += "<ul>";
                    // Document Verificaiton
                    k = k + 1;
                    strData += "<li><div class='heading'>Docs Acceptance  </div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
                    strData += "</div></div></li>";
                    // Application Verification
                    k = k + 1;
                    strData += "<li><div class='heading'>Issue Application Fee</div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + applicationAccepted + " app_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + applicationDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + applicationMessage + "</div>";
                    strData += "</div></div></li>";
                    // Application Fee Verification
                    k = k + 1;
                    strData += "<li><div class='heading'>App Fee Veri.</div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
                    strData += "</div></div></li>";
                    k = k + 1;
                    // Load Sanction 
                    strData += "<li><div class='heading'>Connection Feasibile / Load Approve</div>"; //Load Sanction(PD) changes   Sanctioning of Load  to [Load Approve]
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + LoadSanctionAccepted + " la_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionMessge + " </div>";
                    strData += "</div></div></li>";
                    // Demand Notice 
                    k = k + 1;
                    strData += "<li><div class='heading'>Issue Demand Notice</div>"; //Load Approved  Changes [Demand Notice]
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadApprovedAccepted + " dn_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + loadApprovedMessage + "</div>";
                    strData += "</div></div></li>";
                    // Demand Notice Payment Verification
                    k = k + 1;
                    strData += "<li><div class='heading'>DN Compliance Verification</div>"; //Feasibility Clearance
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FeasibilityClearanceAccepted + " dnv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FeasibilityClearanceDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FeasibilityClearanceMessage + "</div>";
                    strData += "</div></div></li>";

                    // TestReport Added
                    k = k + 1;
                    strData += "<li><div class='heading'>Test Rpt. Verf.</div>"; //TestReport Added
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + TestReportApprovedAccepted + " trv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + TestReportApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + TestReportApprovedMessage + "</div>";
                    strData += "</div></div></li>";
                    // Connection Feasible
                    //k = k + 1;
                    //strData += "<li><div class='heading'>Connection Feasible</div>";
                    //strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " cf_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
                    //strData += "</div></div></li>";

                    // SCO Generate  Added
                    k = k + 1;
                    strData += "<li><div class='heading'>SCO Generate</div>";//Connection Feasible
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + SCOGenerateApprovedAccepted + " sco_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + SCOGenerateApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + SCOGenerateApprovedMessage + "</div>";
                    strData += "</div></div></li>";


                    // SDO Approve Mtr. Install
                    k = k + 1;
                    strData += "<li><div class='heading'>Installation</div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " mtr_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
                    strData += "</div></div></li>";

                    // Connection Approved M&P
                    k = k + 1;
                    strData += "<li><div class='heading'>Connection Release</div>";
                    strData += "<div class='bar_area-last'> <center> <div class='" + ConnectionApprovedAccepted + "' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + ConnectionApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + ConnectionApprovedMessage + "</div>";
                    strData += "</div></div></li>";

                    strData += " </ul></div><hr/>";
                }
                // ConnectedLoad > 50 and  ConnectedLoad <=500
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                {

                    if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                    {
                        SanctionOfLoadBy = "Division";
                    }

                    if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
                    {
                        FeasClearenceSectionby = "SDO";
                    }

                    // Document , Application Status , Application Fee Verification
                    if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
                    {
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) > 0)
                        {
                            strData += "<li style='width:280px;'>SDO<br/>(" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Overdays)</li>";
                        }
                        else
                        {
                            strData += "<li style='width:280px;'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Days Left)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:280px;'>SDO</li>";
                    }

                    // Load Sanction
                    if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:253px;'>" + SanctionOfLoadBy + "<br/>(" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:253px;'>" + SanctionOfLoadBy + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + "OverDays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:253px;'>" + SanctionOfLoadBy + "</li>";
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
                            strData += "<li style='width:106px;'>SDO<br/>(" + ds.Tables[0].Rows[i]["DemandNoticeDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:106px;'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) * (-1) + "OverDays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:106px;'>SDO</li>";
                    }

                    // Demand Notice Payment Verification , Test Report
                    if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["LoadApproved"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:302px;'>" + FeasClearenceSectionby + "<br/>(" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:302px;'>" + FeasClearenceSectionby + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " Overdays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:302px;'>" + FeasClearenceSectionby + "</li>";
                    }
                    // Installation 
                    if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCOGenerateStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:67px;'>SDO<br/>(" + ds.Tables[0].Rows[i]["InstallationDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:67px;'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) * (-1) + " Overdays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:67px;'>SDO</li>";
                    }
                    // M&P Admin
                    if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:105px;'>M&P<br/>(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:105px;'>M&P<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Overdays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:105px;'>M&P</li>";
                    }
                    //strData += "<li title='M&P for CT/PT testing and sealing of meter.' style='width:131px;'></li>";
                    strData += "</ul>";
                    strData += "<ul>";
                    // Document Verificaiton
                    k = k + 1;
                    strData += "<li><div class='heading'>Docs Acceptance  </div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
                    strData += "</div></div></li>";
                    // Application Verification
                    k = k + 1;
                    strData += "<li><div class='heading'>Issue Application Fee</div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + applicationAccepted + " app_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + applicationDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + applicationMessage + "</div>";
                    strData += "</div></div></li>";
                    // Application Fee Verification
                    k = k + 1;
                    strData += "<li><div class='heading'>App Fee Veri.</div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
                    strData += "</div></div></li>";
                    // New Added Load Sanction   SDO
                    k = k + 1;
                    strData += "<li><div class='heading'>FWD (SDO)</div>"; //Sanctioning of Load
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadSanctionSDOAccepted + " lssdo_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionSDODocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionSDOMessge + " </div>";
                    strData += "</div></div></li>";

                    // Load Sanction  Load Approve / Connection Feasibile [Load Approve]
                    k = k + 1;
                    strData += "<li><div class='heading'>Connection Feasibile / Load Approve</div>"; //Load Sanction(PD) changes [Load Approve]  Sanctioning of Load
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' officeType='5' class='" + LoadSanctionAccepted + " la_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionMessge + " </div>";
                    strData += "</div></div></li>";
                    // Demand Notice [ OfficeType='3' ]
                    k = k + 1;
                    strData += "<li><div class='heading'>Issue Demand Notice</div>"; //Load Approved
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadApprovedAccepted + " dn_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + loadApprovedMessage + "</div>";
                    strData += "</div></div></li>";
                    // Demand Notice Payment Verification
                    k = k + 1;
                    strData += "<li><div class='heading'>DN Compliance Verification</div>"; //Feasibility Clearance
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FeasibilityClearanceAccepted + " dnv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FeasibilityClearanceDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FeasibilityClearanceMessage + "</div>";
                    strData += "</div></div></li>";

                    // TestReport Added
                    k = k + 1;
                    strData += "<li><div class='heading'>Test Rpt. Verf.</div>"; //Test Report
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + TestReportApprovedAccepted + " trv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + TestReportApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + TestReportApprovedMessage + "</div>";
                    strData += "</div></div></li>";
                    // Connection Feasible
                    //k = k + 1;
                    //strData += "<li><div class='heading'>Connection Feasible</div>";
                    //strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " cf_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
                    //strData += "</div></div></li>";

                    // SCO Generate  Added
                    k = k + 1;
                    strData += "<li><div class='heading'>SCO Generate</div>";//SCO Generate
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + SCOGenerateApprovedAccepted + " sco_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + SCOGenerateApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + SCOGenerateApprovedMessage + "</div>";
                    strData += "</div></div></li>";

                    // SDO Approve Mtr. Install
                    k = k + 1;
                    strData += "<li><div class='heading'>Installation</div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " mtr_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
                    strData += "</div></div></li>";

                    // Connection Approved M&P
                    k = k + 1;
                    strData += "<li><div class='heading'>Connection Release</div>";
                    strData += "<div class='bar_area-last'> <center> <div class='" + ConnectionApprovedAccepted + "' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + ConnectionApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + ConnectionApprovedMessage + "</div>";
                    strData += "</div></div></li>";

                    strData += " </ul></div><hr/>";
                }
                // ConnectedLoad > 500 
                else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                {
                    if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                    {
                        SanctionOfLoadBy = "Circle";
                    }

                    if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
                    {
                        FeasClearenceSectionby = "SDO";
                    }

                    // Document , Application Status , Application Fee Verification
                    if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
                    {
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) > 0)
                        {
                            strData += "<li style='width:266px;'>SDO<br/>(" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Overdays)</li>";
                        }
                        else
                        {
                            strData += "<li style='width:266px;'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Days Left)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:266px;'>SDO</li>";
                    }

                    // Load Sanction
                    if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:298px;'>" + SanctionOfLoadBy + "<br/>(" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:298px;'>" + SanctionOfLoadBy + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + "OverDays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:298px;'>" + SanctionOfLoadBy + "</li>";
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
                            strData += "<li style='width:99px;'>SDO<br/>(" + ds.Tables[0].Rows[i]["DemandNoticeDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:99px;'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DemandNoticeDays"]) * (-1) + "OverDays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:99px;'>SDO</li>";
                    }
                    // Demand Notice Payment Verification , Test Report
                    if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["LoadApproved"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:283px;'>" + FeasClearenceSectionby + "<br/>(" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:283px;'>" + FeasClearenceSectionby + "<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " Overdays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:283px;'>" + FeasClearenceSectionby + "</li>";
                    }


                    // Installation 
                    if (ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["FinalApprovalStatus"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["SCOGenerateStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:66px;'>SDO<br/>(" + ds.Tables[0].Rows[i]["InstallationDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:66px;'>SDO<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["InstallationDays"]) * (-1) + " Overdays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:66px;'>SDO</li>";
                    }

                    // M&P Admin
                    if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
                    {
                        String str = "";
                        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) >= 0)
                        {
                            if (Convert.ToInt32(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == 2)
                            {
                                str = "Left";
                            }
                            strData += "<li style='width:101px;'>M&P<br/>(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Days " + str + ")</li>";
                        }
                        else
                        {
                            strData += "<li style='width:101px;'>M&P<br/>(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Overdays)</li>";
                        }
                    }
                    else
                    {
                        strData += "<li style='width:101px;'>M&P</li>";
                    }
                    //strData += "<li title='M&P for CT/PT testing and sealing of meter.' style='width:131px;'></li>";
                    strData += "</ul>";
                    strData += "<ul>";
                    // Document Verificaiton
                    k = k + 1;
                    strData += "<li><div class='heading'>Docs Acceptance  </div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
                    strData += "</div></div></li>";
                    // Application Verification
                    k = k + 1;
                    strData += "<li><div class='heading'>Issue Application Fee</div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + applicationAccepted + " app_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + applicationDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + applicationMessage + "</div>";
                    strData += "</div></div></li>";
                    // Application Fee Verification
                    k = k + 1;
                    strData += "<li><div class='heading'>App Fee Veri.</div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
                    strData += "</div></div></li>";
                    // New Added Load Sanction   SDO
                    k = k + 1;
                    strData += "<li><div class='heading'>FWD (SDO)</div>"; //Sanctioning of Load
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadSanctionSDOAccepted + " lssdo_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionSDODocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionSDOMessge + " </div>";
                    strData += "</div></div></li>";
                    // Load Sanction  XEN [Division]
                    k = k + 1;
                    strData += "<li><div class='heading'>FWD (XEN)</div>"; //Sanctioning of Load
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='5' class='" + LoadSanctionDivisionAccepted + " lsxen_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDivisionDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionDivisionMessge + " </div>";
                    strData += "</div></div></li>";
                    //// Load Sanction  SE [Circle]
                    //k = k + 1;
                    //strData += "<li><div class='heading'>FWD (SE)</div>"; //Sanctioning of Load
                    //strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='4' class='" + LoadSanctionCircleAccepted + " lsse_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionCircleDocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionCircleMessge + " </div>";
                    //strData += "</div></div></li>";

                    // Load Sanction Changes SE [Connection Feasibile/Load Approve] Planning Division  Changes [Load Approve] 
                    k = k + 1;
                    strData += "<li><div class='heading'>Connection Feasibile / Load Approve</div>"; //Load Sanction(PD) changes [Load Approve]  Sanctioning of Load
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='9' class='" + LoadSanctionAccepted + " la_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + LoadSanctionMessge + " </div>";
                    strData += "</div></div></li>";
                    // Demand Notice [ OfficeType='3' ]
                    k = k + 1;
                    strData += "<li><div class='heading'>Issue Demand Notice</div>"; //Load Approved
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadApprovedAccepted + " dn_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + loadApprovedMessage + "</div>";
                    strData += "</div></div></li>";
                    // Demand Notice Payment Verification
                    k = k + 1;
                    strData += "<li><div class='heading'>DN Compliance Verification</div>"; //Feasibility Clearance
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FeasibilityClearanceAccepted + " dnv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FeasibilityClearanceDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + FeasibilityClearanceMessage + "</div>";
                    strData += "</div></div></li>";

                    // TestReport Added
                    k = k + 1;
                    strData += "<li><div class='heading'>Test Rpt. Verf.</div>"; //Test Report
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + TestReportApprovedAccepted + " trv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + TestReportApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + TestReportApprovedMessage + "</div>";
                    strData += "</div></div></li>";
                    // Connection Feasible
                    //k = k + 1;
                    //strData += "<li><div class='heading'>Connection Feasible</div>";
                    //strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " cf_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
                    //strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
                    //strData += "</div></div></li>";

                    // SCO Generate  Added
                    k = k + 1;
                    strData += "<li><div class='heading'>SCO Generate</div>";//SCO Generate
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + SCOGenerateApprovedAccepted + " sco_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + SCOGenerateApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + SCOGenerateApprovedMessage + "</div>";
                    strData += "</div></div></li>";

                    // SDO Approve Mtr. Install
                    k = k + 1;
                    strData += "<li><div class='heading'>Installation</div>";
                    strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " mtr_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
                    strData += "</div></div></li>";

                    // Connection Approved M&P
                    k = k + 1;
                    strData += "<li><div class='heading'>Connection Release</div>";
                    strData += "<div class='bar_area-last'> <center> <div class='" + ConnectionApprovedAccepted + "' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + ConnectionApprovedDocs + "";
                    strData += "</div> </center><div style='display:none' id='t" + k + "'><div style='padding-left:10; padding-right:5'>" + ConnectionApprovedMessage + "</div>";
                    strData += "</div></div></li>";

                    strData += " </ul></div><hr/>";
                }

                k++;
            }
        }
        else
        {
            strData += "<span><h4 style='margin-left:450px;margin-top:200px;'> No Record Found.</h4></span>";
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        SearchConnection();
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

            DataSet ds;
            if (Session["OfficeType"].ToString() == "2")
            {
                SqlParameter[] Params =   { 
				                            new SqlParameter("@FromDate",txtFromDate.Text) ,
                                            new SqlParameter("@ToDate",txtToDate.Text),
                                            //new SqlParameter("@Status",Convert.ToInt32(ddlStatus.SelectedValue)),
                                            new SqlParameter("@Status",Convert.ToInt32(ddlFilterBy.SelectedValue)),
                                            new SqlParameter("@SubDivCode",ddlSubDivisionOffice.SelectedValue),
                                            new SqlParameter("@CircleCode",ddlCircleOffice.SelectedValue)
                                         };

                ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "sp_UHBVN_SearchConnection", Params);

            }
            else
            {

                SqlParameter[] Params =   { 
				                            new SqlParameter("@FromDate",txtFromDate.Text) ,
                                            new SqlParameter("@ToDate",txtToDate.Text),
                                            //new SqlParameter("@Status",Convert.ToInt32(ddlStatus.SelectedValue)),
                                            new SqlParameter("@Status",Convert.ToInt32(ddlFilterBy.SelectedValue)),
                                            new SqlParameter("@SubDivCode",Session["SubDivisionOffice"].ToString()),
                                            new SqlParameter("@CircleCode",Session["CircleOffice"].ToString())
                                         };

                ds = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "sp_UHBVN_SearchConnection", Params);
            }


            GetConnectionDetail(ds, con);

            //String progressSatus = "InProcess";
            //String style = "color:gray;";

            //String Message = "Document approval pending.";
            //String Docs = "<div class='mid-code'></div>";

            //String FeeMessage = "Application fee approval pending.";
            //String feedocs = "<div class='mid-code'></div>";
            //String feeAccepted = "code";

            //String applicationMessage = "";
            //String applicationDocs = "";

            //String LoadSanctionMessge = "Load sanctioning is pending";
            //String LoadSanctionDocs = "<div class='mid-code'></div>";
            //String LoadSanctionAccepted = "code";
            //// New Added
            //String LoadSanctionSDOMessge = "Load sanctioning is pending";
            //String LoadSanctionSDODocs = "<div class='mid-code'></div>";
            //String LoadSanctionSDOAccepted = "code";

            //String LoadSanctionDivisionMessge = "Load sanctioning is pending";
            //String LoadSanctionDivisionDocs = "<div class='mid-code'></div>";
            //String LoadSanctionDivisionAccepted = "code";

            //String LoadSanctionCircleMessge = "Load sanctioning is pending";
            //String LoadSanctionCircleDocs = "<div class='mid-code'></div>";
            //String LoadSanctionCircleAccepted = "code";

            ////String LoadSanctionPDMessge = "Load sanctioning is pending";
            ////String LoadSanctionPDDocs = "<div class='mid-code'></div>";
            ////String LoadSanctionPDAccepted = "code";
            //// New Added End
            //String loadApprovedMessage = "Demand notice approval pending";    // Demand Notice         // Load approval
            //String LoadApprovedDocs = "<div class='mid-code'></div>";
            //String LoadApprovedAccepted = "code";

            //String MeterInstallMessage = "Connection feasible approval pending.";
            //String MeterInstallDocs = "<div class='mid-code'></div>";
            //String MeterInstallAccepted = "code";

            //String FeasibilityClearanceMessage = "Demand notice payment approval pending.";       // Demand Notice Payment Verification
            //String FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //String FeasibilityClearanceAccepted = "code";

            //String ConnectionApprovedMessage = "Connection approval pending.";
            //String ConnectionApprovedDocs = "<div class='mid-code'></div>";
            //String ConnectionApprovedAccepted = "code";

            //String TestReportApprovedMessage = "Test report approval pending.";
            //String TestReportApprovedDocs = "<div class='mid-code'></div>";
            //String TestReportApprovedAccepted = "code";

            //String SCOGenerateApprovedMessage = "SCO Generate approval pending.";
            //String SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
            //String SCOGenerateApprovedAccepted = "code";

            //String documentAccepted = "code";
            //String applicationAccepted = "code";
            //String sectionBy = "SDO";
            //String UserPic = "";

            //String SanctionOfLoadBy = String.Empty;
            //String FeasClearenceSectionby = String.Empty;

            //if (ds.Tables[0].Rows.Count > 0)
            //{
            //    var k = 1;
            //    for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            //    {
            //        // Remarks
            //        DataSet dsRemarks = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "sp_UHBVN_GetMessages", new SqlParameter("@ApplicationId", ds.Tables[0].Rows[i]["ID"]));
            //        DataView Remarksview = new DataView(dsRemarks.Tables[0]);

            //        DataTable DocMessage = dsRemarks.Tables[0];
            //        DocMessage.DefaultView.RowFilter = "MessageId='1' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtDocMessageView = DocMessage.DefaultView;
            //        dtDocMessageView.Sort = "ID DESC";
            //        DocMessage = dtDocMessageView.ToTable();

            //        DataTable dtAppStatus = dsRemarks.Tables[0];
            //        dtAppStatus.DefaultView.RowFilter = "MessageId='2' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtAppStatusView = dtAppStatus.DefaultView;
            //        dtAppStatusView.Sort = "ID DESC";
            //        dtAppStatus = dtAppStatusView.ToTable();
            //        //dtAppStatus = dtAppStatus.DefaultView.ToTable();

            //        DataTable dtAppFee = dsRemarks.Tables[0];
            //        dtAppFee.DefaultView.RowFilter = "MessageId='3' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtFeeMessageView = dtAppFee.DefaultView;
            //        dtFeeMessageView.Sort = "ID DESC";
            //        dtAppFee = dtFeeMessageView.ToTable();

            //        DataTable dtSanctionLoad = dsRemarks.Tables[0];
            //        dtSanctionLoad.DefaultView.RowFilter = "MessageId='4' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtSanLoadMessageView = dtSanctionLoad.DefaultView;
            //        dtSanLoadMessageView.Sort = "ID DESC";
            //        dtSanctionLoad = dtSanLoadMessageView.ToTable();

            //        DataTable dtLoadApprove = dsRemarks.Tables[0];
            //        dtLoadApprove.DefaultView.RowFilter = "MessageId='5' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtLoadApproveMessageView = dtLoadApprove.DefaultView;
            //        dtLoadApproveMessageView.Sort = "ID DESC";
            //        dtLoadApprove = dtLoadApproveMessageView.ToTable();

            //        DataTable dtFeasClearance = dsRemarks.Tables[0];
            //        dtFeasClearance.DefaultView.RowFilter = "MessageId='6' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtFeasClearMessageView = dtFeasClearance.DefaultView;
            //        dtFeasClearMessageView.Sort = "ID DESC";
            //        dtFeasClearance = dtFeasClearMessageView.ToTable();

            //        DataTable dtConnFeas = dsRemarks.Tables[0];
            //        dtConnFeas.DefaultView.RowFilter = "MessageId='7' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtConnFeasMessageView = dtConnFeas.DefaultView;
            //        dtConnFeasMessageView.Sort = "ID DESC";
            //        dtConnFeas = dtConnFeasMessageView.ToTable();

            //        DataTable dtConnApprove = dsRemarks.Tables[0];
            //        dtConnApprove.DefaultView.RowFilter = "MessageId='8' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtConnAppMessageView = dtConnApprove.DefaultView;
            //        dtConnAppMessageView.Sort = "ID DESC";
            //        dtConnApprove = dtConnAppMessageView.ToTable();

            //        // LoadSanction (SDO)  [MessageId=9]
            //        DataTable dtLSSDOMessage = dsRemarks.Tables[0];
            //        dtLSSDOMessage.DefaultView.RowFilter = "MessageId='9' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtConnLSSDOAppMessageView = dtLSSDOMessage.DefaultView;
            //        dtConnLSSDOAppMessageView.Sort = "ID DESC";
            //        dtLSSDOMessage = dtConnLSSDOAppMessageView.ToTable();

            //        // LoadSanction (XEN - Division)  [MessageId=10]
            //        DataTable dtLSDivisionMessage = dsRemarks.Tables[0];
            //        dtLSDivisionMessage.DefaultView.RowFilter = "MessageId='10' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtConnLSDivisionAppMessageView = dtLSDivisionMessage.DefaultView;
            //        dtConnLSDivisionAppMessageView.Sort = "ID DESC";
            //        dtLSDivisionMessage = dtConnLSDivisionAppMessageView.ToTable();

            //        // LoadSanction (Circle)  [MessageId=11]
            //        DataTable dtLSCircleMessage = dsRemarks.Tables[0];
            //        dtLSCircleMessage.DefaultView.RowFilter = "MessageId='11' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtConnLSCircleMessageAppMessageView = dtLSCircleMessage.DefaultView;
            //        dtConnLSCircleMessageAppMessageView.Sort = "ID DESC";
            //        dtLSCircleMessage = dtConnLSCircleMessageAppMessageView.ToTable();

            //        // TestReport  [MessageId=12]
            //        DataTable dtTestReportMessage = dsRemarks.Tables[0];
            //        dtTestReportMessage.DefaultView.RowFilter = "MessageId='12' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtConnTestReportMessageAppMessageView = dtTestReportMessage.DefaultView;
            //        dtConnTestReportMessageAppMessageView.Sort = "ID DESC";
            //        dtTestReportMessage = dtConnTestReportMessageAppMessageView.ToTable();

            //        // SCO Generate  [MessageId=13]
            //        DataTable dtsCOGenerateMessage = dsRemarks.Tables[0];
            //        dtsCOGenerateMessage.DefaultView.RowFilter = "MessageId='13' AND ApplicationFormId =" + ds.Tables[0].Rows[i]["ID"] + "";
            //        DataView dtConnSCOGenAppMessageView = dtsCOGenerateMessage.DefaultView;
            //        dtConnSCOGenAppMessageView.Sort = "ID DESC";
            //        dtsCOGenerateMessage = dtConnSCOGenAppMessageView.ToTable();

            //        if (ds.Tables[0].Rows[i]["UserPic"].ToString() == "")
            //        {
            //            UserPic = "Apply/User/UserImage.jpg";
            //        }
            //        else
            //        {
            //            UserPic = "Apply/User/" + ds.Tables[0].Rows[i]["ID"] + "/" + ds.Tables[0].Rows[i]["UserPic"].ToString();
            //        }


            //        strData += "<div class='new-conection'><div class='pull-left'><div style='height:145px;'><img width='90' height='100' src='" + UserPic + "' /></div><div><a href='PrintConnectionReport.aspx?RType=NewCon&&ID=" + ds.Tables[0].Rows[i]["ID"] + "' id='" + ds.Tables[0].Rows[i]["ID"] + "' style='text-decoration:none;width:100px;' class='btn btn-small btn-danger no-radius'>Print</a></div></div>";
            //        strData += "<div class='pull-right'> <div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Application No :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["ApplicationNumber"] + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Applicant Name :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["Name"] + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Father's  Name :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["FatherName"] + "</span></div>";
            //        strData += "</div>";
            //        strData += "<div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Email ID :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["EmailID"] + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Phone Number :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["PhoneNumber"] + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Connection Load :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "</span></div>";
            //        strData += "</div>";
            //        strData += "<div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Voltage Required :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["VoltageRequired"] + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Applied Date :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["Date"] + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Type Of Connection :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["TypeOfConnection"] + "</span></div>";
            //        strData += "</div>";
            //        strData += "<div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Circle :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["CircleName"] + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>SubDivision :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["SubDivisionName"] + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Type Of Industry A :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["IndustryType1"] + "</span></div>";
            //        strData += "</div>";


            //        if (ds.Tables[0].Rows[i]["Active"].ToString() == "0" || ds.Tables[0].Rows[i]["Active"].ToString() == "0")
            //        {
            //            progressSatus = "InProcess";
            //        }
            //        else if (ds.Tables[0].Rows[i]["Active"].ToString() == "2")
            //        {
            //            progressSatus = "Approved";
            //            style = "color:#FFB650;";
            //        }

            //        var DocRemarks = "No Remarks.";
            //        var AppStatusRemarks = "No Remarks.";
            //        var AppFeeRemarks = "No Remarks.";
            //        var SanctionLoadRemarks = "No Remarks.";
            //        var LoadApproveRemarks = "No Remarks.";
            //        var FeasClearanceRemarks = "No Remarks.";
            //        var MeterInstallRemarks = "No Remarks.";
            //        var ConnectionApproveRemarks = "No Remarks.";

            //        // New Added
            //        var LSSDORemarks = "No Remarks.";
            //        var LSDivisionRemarks = "No Remarks.";
            //        var LSCircleRemarks = "No Remarks.";

            //        // New Added
            //        var TestReportRemarks = "No Remarks.";
            //        var SCOGenerateRemarks = "No Remarks.";

            //        if (DocMessage.Rows.Count > 0)
            //        {
            //            DocRemarks = DocMessage.Rows[0]["Remarks"].ToString();
            //        }
            //        if (dtAppStatus.Rows.Count > 0)
            //        {
            //            AppStatusRemarks = dtAppStatus.Rows[0]["Remarks"].ToString();
            //        }
            //        if (dtAppFee.Rows.Count > 0)
            //        {
            //            AppFeeRemarks = dtAppFee.Rows[0]["Remarks"].ToString();
            //        }
            //        if (dtSanctionLoad.Rows.Count > 0)
            //        {
            //            SanctionLoadRemarks = dtSanctionLoad.Rows[0]["Remarks"].ToString();
            //        }
            //        if (dtLoadApprove.Rows.Count > 0)
            //        {
            //            LoadApproveRemarks = dtLoadApprove.Rows[0]["Remarks"].ToString();
            //        }
            //        if (dtFeasClearance.Rows.Count > 0)
            //        {
            //            FeasClearanceRemarks = dtFeasClearance.Rows[0]["Remarks"].ToString();
            //        }
            //        if (dtConnFeas.Rows.Count > 0)
            //        {
            //            MeterInstallRemarks = dtConnFeas.Rows[0]["Remarks"].ToString();
            //        }
            //        if (dtConnApprove.Rows.Count > 0)
            //        {
            //            ConnectionApproveRemarks = dtConnApprove.Rows[0]["Remarks"].ToString();
            //        }

            //        // New Added
            //        if (dtLSSDOMessage.Rows.Count > 0)
            //        {
            //            LSSDORemarks = dtLSSDOMessage.Rows[0]["Remarks"].ToString();
            //        }
            //        if (dtLSDivisionMessage.Rows.Count > 0)
            //        {
            //            LSDivisionRemarks = dtLSDivisionMessage.Rows[0]["Remarks"].ToString();
            //        }
            //        if (dtLSCircleMessage.Rows.Count > 0)
            //        {
            //            LSCircleRemarks = dtLSCircleMessage.Rows[0]["Remarks"].ToString();
            //        }

            //        // New Added
            //        if (dtTestReportMessage.Rows.Count > 0)
            //        {
            //            TestReportRemarks = dtTestReportMessage.Rows[0]["Remarks"].ToString();
            //        }
            //        if (dtsCOGenerateMessage.Rows.Count > 0)
            //        {
            //            SCOGenerateRemarks = dtsCOGenerateMessage.Rows[0]["Remarks"].ToString();
            //        }
            //        strData += "<div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Type Of Industry B  :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["IndustryType2"] + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Category Of Connection :</strong></span>&nbsp;<span class='textlabel'>" + ds.Tables[0].Rows[i]["CategoryConnection"] + "</span></div>";

            //        strData += "</div>";

            //        strData += "<div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Application Status :</strong></span>&nbsp;<span style=" + style + " class='textlabel'>" + progressSatus + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Days Pass :</strong></span>&nbsp;<span style='color:green;' class='textlabel'>" + ds.Tables[0].Rows[i]["DaysPass"] + "</span></div>";
            //        strData += "<div class='pull-left detailarea'><span class='textlabel'><strong>Days Left :</strong></span>&nbsp;<span style='color:red;' class='textlabel'>" + ds.Tables[0].Rows[i]["DaysLeft"] + "</span></div>";
            //        strData += "</div>";

            //        strData += "</div>";
            //        if (Session["OfficeType"].ToString() != "2")
            //        {
            //            // Final Approval
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["Approved"]) == "2" && Convert.ToString(ds.Tables[0].Rows[i]["FinalApprovalStatus"]) == "0" && Convert.ToString(ds.Tables[0].Rows[i]["Active"]) == "0")
            //            {
            //                strData += "<div style='margin-top:20px; float:right;'><a id='" + ds.Tables[0].Rows[i]["ID"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' style='text-decoration:none;width:100px;' class='btn btn-small btn-info no-radius lnkInstallMeter'>Meter Installed</a></div>";
            //                //strData += "<div class='new-conection'><div class='pull-left'><div style='height:145px;'><img width='90' height='100' src='" + UserPic + "' /></div><div><a href='PrintConnectionReport.aspx?RType=NewCon&&ID=" + ds.Tables[0].Rows[i]["ID"] + "' id='" + ds.Tables[0].Rows[i]["ID"] + "' style='text-decoration:none;width:100px;' class='btn btn-small btn-danger no-radius'>Print</a></div></div>";
            //            }
            //        }
            //        //strData += "<div class='pull-right' style='margin-top:50px;'> <input type='button' id='" + ds.Tables[0].Rows[i]["ID"] + "' class='btn btn-small btn-success no-radius' value='Payment Verfication'/></div>";          // Payment Verificaiton Button
            //        strData += "<div class='clearfix'></div></div>";

            //        // ******************************************** Document Approval *******************************************

            //        if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //        {
            //            Message = "Document Approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
            //            Docs = "<a class='lnkDocsVerify' dir='" + ds.Tables[0].Rows[i]["ID"] + "' reg='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //            documentAccepted = "code";
            //        }
            //        else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "1")
            //        {
            //            Message = "Document Approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
            //            Docs = "<div class='mid-code'></div>";
            //            documentAccepted = "code";
            //        }

            //        else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2")
            //        {
            //            Message = "Document verified by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
            //            Docs = "<div class='mid-green-code'></div>";
            //            documentAccepted = "green-code";
            //        }
            //        else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //        {
            //            Message = "Document rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
            //            Docs = "<a class='lnkDocsVerify' dir='" + ds.Tables[0].Rows[i]["ID"] + "' reg='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' href='javascript:void(0);'><div class='mid-red-code'></div></a>";
            //            documentAccepted = "red-code";
            //        }
            //        else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "3")
            //        {
            //            Message = "Document rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>. <br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + DocRemarks + "</span>";
            //            Docs = "<div class='mid-red-code'></div>";
            //            documentAccepted = "red-code";
            //        }
            //        // ******************************************** Applicaiton Approval *******************************************
            //        if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //        {
            //            applicationMessage = "Application approval status pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>. <br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
            //            applicationDocs = "<a id='lnkApplicationVerify' onclick='return UpdateStatus(this);' OfficeType='3' class='updateStatus' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' status='0' dir='" + ds.Tables[0].Rows[i]["ID"] + "' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' href='javascript:void(0);'><div class='mid-code'></div></a>";
            //            applicationAccepted = "code";
            //        }
            //        else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1")
            //        {
            //            applicationMessage = "Application approval status pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
            //            applicationDocs = "<div class='mid-code'></div>";
            //            applicationAccepted = "code";
            //        }
            //        else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1")
            //        {
            //            applicationMessage = "Application approval status pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
            //            applicationDocs = "<div class='mid-code'></div>";
            //            applicationAccepted = "code";
            //        }
            //        else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2")
            //        {
            //            applicationMessage = "Application accepted by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
            //            applicationDocs = "<div class='mid-green-code'></div>";
            //            applicationAccepted = "green-code";
            //        }
            //        else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //        {
            //            applicationMessage = "Application rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
            //            applicationDocs = "<a id='lnkApplicationVerify' onclick='return UpdateStatus(this);' OfficeType='3' class='updateStatus' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' status='0' dir='" + ds.Tables[0].Rows[i]["ID"] + "' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //            applicationAccepted = "red-code";
            //        }
            //        else if (ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3")
            //        {
            //            applicationMessage = "Application rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "<span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppStatusRemarks + "</span>";
            //            applicationDocs = "<div class='mid-red-code'></div>";
            //            applicationAccepted = "red-code";
            //        }

            //        // ******************************************** Applicaiton Fee Approval *******************************************
            //        if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //        {
            //            FeeMessage = "Application fee approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
            //            feedocs = "<a class='lnkApplicationFee' onclick='return lnkApplicationFee(this);' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //            feeAccepted = "code";
            //        }
            //        else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1")
            //        {
            //            FeeMessage = "Application fee approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
            //            feedocs = "<div class='mid-code'></div>";
            //            feeAccepted = "code";
            //        }
            //        else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "1")
            //        {
            //            FeeMessage = "Application fee approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
            //            feedocs = "<div class='mid-code'></div>";
            //            feeAccepted = "code";
            //        }
            //        else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "2")
            //        {
            //            FeeMessage = "Application fee aecepted by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
            //            feedocs = "<div class='mid-green-code'></div>";
            //            feeAccepted = "green-code";
            //        }
            //        else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //        {
            //            FeeMessage = "Application fee rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
            //            feedocs = "<a class='lnkApplicationFee' onclick='return lnkApplicationFee(this);' OfficeType='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //            feeAccepted = "red-code";
            //        }
            //        else if (Convert.ToString(ds.Tables[0].Rows[i]["ApplicationFeeStatus"]) == "3")
            //        {
            //            FeeMessage = "Application fee rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + AppFeeRemarks + "</span>";
            //            feedocs = "<div class='mid-red-code'></div>";
            //            feeAccepted = "red-code";
            //        }

            //        // LS (SDO) , LS (Division) , LS (Circle) , LS (Planning Division)

            //        if ((Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500) || Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //        {
            //            // Load Sanction SDO   PopupStatus=5  [OfficeType='3']
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                LoadSanctionSDOMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSSDORemarks + "</span>";
            //                LoadSanctionSDODocs = "<a id='lnkLSSDOApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusLS(this);' class='updateStatusLS' status='5' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                LoadSanctionSDOAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "1")
            //            {
            //                LoadSanctionSDOMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSSDORemarks + "</span>";
            //                LoadSanctionSDODocs = "<div class='mid-code'></div>";
            //                LoadSanctionSDOAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2")
            //            {
            //                LoadSanctionSDOMessge = "Load sanction approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSSDORemarks + "</span>";
            //                LoadSanctionSDODocs = "<div class='mid-green-code'></div>";
            //                LoadSanctionSDOAccepted = "green-code";
            //            }

            //            // Load Sanction Division  PopupStatus=6  [OfficeType='5']
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "1" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
            //            {
            //                LoadSanctionDivisionMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSDivisionRemarks + "</span>";
            //                LoadSanctionDivisionDocs = "<a id='lnkLSDivisionApprove' OfficeType='5' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusLS(this);' class='updateStatusLS' status='6' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                LoadSanctionDivisionAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "1")
            //            {
            //                LoadSanctionDivisionMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSDivisionRemarks + "</span>";
            //                LoadSanctionDivisionDocs = "<div class='mid-code'></div>";
            //                LoadSanctionDivisionAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2")
            //            {
            //                LoadSanctionDivisionMessge = "Load sanction approved by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSDivisionRemarks + "</span>";
            //                LoadSanctionDivisionDocs = "<div class='mid-green-code'></div>";
            //                LoadSanctionDivisionAccepted = "green-code";
            //            }

            //            // Load Sanction Circle   PopupStatus=7   [OfficeType='4']
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "1" && Session["CircleOffice"].ToString() == ds.Tables[0].Rows[i]["CircleCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 4)
            //            {
            //                LoadSanctionCircleMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSCircleRemarks + "</span>";
            //                LoadSanctionCircleDocs = "<a id='lnkLSCircleApprove' OfficeType='4' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusLS(this);' class='updateStatusLS' status='7' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                LoadSanctionCircleAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "1")
            //            {
            //                LoadSanctionCircleMessge = "Load sanction approval pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSCircleRemarks + "</span>";
            //                LoadSanctionCircleDocs = "<div class='mid-code'></div>";
            //                LoadSanctionCircleAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2")
            //            {
            //                LoadSanctionCircleMessge = "Load sanction approved by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LSCircleRemarks + "</span>";
            //                LoadSanctionCircleDocs = "<div class='mid-green-code'></div>";
            //                LoadSanctionCircleAccepted = "green-code";
            //            }

            //            //// Load Sanction Planning Division
            //            //if (ds.Tables[0].Rows[i]["LSPDStatus"].ToString() == "1")
            //            //{
            //            //    LoadSanctionPDMessge = "Load sanction approval pending by : <span> Planning Division</span>.<br/>Remarks :<span>" + LoadApproveRemarks + "</span>";
            //            //    LoadSanctionPDDocs = "<div class='mid-code'></div>";
            //            //    LoadSanctionPDAccepted = "code";
            //            //}
            //            //else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSPDStatus"].ToString() == "2")
            //            //{
            //            //    LoadSanctionPDMessge = "Load sanction approved by : <span> Planning Division </span>.<br/>Remarks :<span>" + LoadApproveRemarks + "</span>";
            //            //    LoadSanctionPDDocs = "<div class='mid-green-code'></div>";
            //            //    LoadSanctionPDAccepted = "green-code";
            //            //}
            //        }


            //        // Connection Load is < 50 then SDO Sanction of Load  [Load Approve] [OfficeType=3]
            //        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString().ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<a id='lnkSanctionLoad' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'      class='updateStatus' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                LoadSanctionAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1")
            //            {
            //                LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-code'></div>";
            //                LoadSanctionAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "1")
            //            {
            //                LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-code'></div>";
            //                LoadSanctionAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "2")
            //            {
            //                LoadSanctionMessge = "Sanctioning of load approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-green-code'></div>";
            //                LoadSanctionAccepted = "green-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                LoadSanctionMessge = "Sanctioning of load rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<a id='lnkSanctionLoad' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return UpdateStatus(this);' class='updateStatus' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                LoadSanctionAccepted = "red-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3")
            //            {
            //                LoadSanctionMessge = "Sanctioning of load rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-red-code'></div>";
            //                LoadSanctionAccepted = "red-code";
            //            }
            //        }
            //        //if Connection Load  >50 and <=500 then Division [OfficeType=5]
            //        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
            //            {
            //                LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<a id='lnkSanctionLoad' OfficeType='5' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'  onclick='return UpdateStatus(this);' class='updateStatus' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                LoadSanctionAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1")
            //            {
            //                LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-code'></div>";
            //                LoadSanctionAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "1")
            //            {
            //                LoadSanctionMessge = "Sanctioning of load is pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-code'></div>";
            //                LoadSanctionAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "2")
            //            {
            //                LoadSanctionMessge = "Sanctioning of load approved by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-green-code'></div>";
            //                LoadSanctionAccepted = "green-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
            //            {
            //                LoadSanctionMessge = "Sanctioning of load rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<a id='lnkSanctionLoad' OfficeType='5' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "'  onclick='return UpdateStatus(this);' class='updateStatus' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                LoadSanctionAccepted = "red-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["SanctionLoadStatus"]) == "3")
            //            {
            //                LoadSanctionMessge = "Sanctioning of load rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-red-code'></div>";
            //                LoadSanctionAccepted = "red-code";
            //            }
            //        }
            //        ////if Connection Load  >500 then Circle
            //        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //        {
            //            //if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" && Session["CircleOffice"].ToString() == ds.Tables[0].Rows[i]["CircleCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 4)
            //            //{
            //            //    LoadSanctionMessge = "Sanctioning of load is pending by : <span> Planning Division </span>.<br/>Remarks :<span>" + SanctionLoadRemarks + "</span>";
            //            //    LoadSanctionDocs = "<a id='lnkSanctionLoad' class='updateStatus' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //            //    LoadSanctionAccepted = "code";
            //            //}
            //            if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1")
            //            {
            //                LoadSanctionMessge = "Sanctioning of load is pending by : <span> Planning Division </span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-code'></div>";
            //                LoadSanctionAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2")
            //            {
            //                LoadSanctionMessge = "Load sanction by : <span> Planning Division </span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-green-code'></div>";
            //                LoadSanctionAccepted = "green-code";
            //            }

            //            //else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3" && Session["CircleOffice"].ToString() == ds.Tables[0].Rows[i]["CircleCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 4)
            //            //{
            //            //    LoadSanctionMessge = "Load rejected by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span>" + SanctionLoadRemarks + "</span>";
            //            //    LoadSanctionDocs = "<a id='lnkSanctionLoad' class='updateStatus' status='1' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //            //    LoadSanctionAccepted = "red-code";
            //            //}
            //            else if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3")
            //            {
            //                LoadSanctionMessge = "Load rejected by : <span> Planning Division </span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SanctionLoadRemarks + "</span>";
            //                LoadSanctionDocs = "<div class='mid-red-code'></div>";
            //                LoadSanctionAccepted = "red-code";
            //            }
            //        }
            //        // ************************* Load Approval  // Change   Demand Notice ************************************ 
            //        // Connection Load is < 50 then SDO [OfficeType='3']
            //        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                loadApprovedMessage = "Demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                LoadApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1")
            //            {
            //                loadApprovedMessage = "Demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-code'></div>";
            //                LoadApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "1")
            //            {
            //                loadApprovedMessage = "Demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-code'></div>";
            //                LoadApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "2")
            //            {
            //                loadApprovedMessage = "Demand notice approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-green-code'></div>";
            //                LoadApprovedAccepted = "green-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                loadApprovedMessage = "Demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='3' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                LoadApprovedAccepted = "red-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3")
            //            {
            //                loadApprovedMessage = "Demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-red-code'></div>";
            //                LoadApprovedAccepted = "red-code";
            //            }
            //        }
            //        //if Connection Load  >50 and <=500 then Division [OfficeType=5]
            //        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
            //            {
            //                loadApprovedMessage = "Demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='5' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                LoadApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1")
            //            {
            //                loadApprovedMessage = "Demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-code'></div>";
            //                LoadApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "1")
            //            {
            //                loadApprovedMessage = "Demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-code'></div>";
            //                LoadApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "2")
            //            {
            //                loadApprovedMessage = "Demand notice approved by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-green-code'></div>";
            //                LoadApprovedAccepted = "green-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
            //            {
            //                loadApprovedMessage = "Demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='5' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                LoadApprovedAccepted = "red-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3")
            //            {
            //                loadApprovedMessage = "Demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-red-code'></div>";
            //                LoadApprovedAccepted = "red-code";
            //            }
            //        }
            //        //if Connection Load  >500 then : Circle [OfficeType=4]
            //        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" && Session["CircleOffice"].ToString() == ds.Tables[0].Rows[i]["CircleCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 4)
            //            {
            //                loadApprovedMessage = "Demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='4' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                LoadApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1")
            //            {
            //                loadApprovedMessage = "Demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-code'></div>";
            //                LoadApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "1")
            //            {
            //                loadApprovedMessage = "Demand notice approval pending by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-code'></div>";
            //                LoadApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "2")
            //            {
            //                loadApprovedMessage = "Demand notice approved by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-green-code'></div>";
            //                LoadApprovedAccepted = "green-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3" && Session["CircleOffice"].ToString() == ds.Tables[0].Rows[i]["CircleCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 4)
            //            {
            //                loadApprovedMessage = "Demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<a id='lnkLoadApprove' OfficeType='4' load='" + ds.Tables[0].Rows[i]["ConnectedLoad"] + "' onclick='return updateStatusDN(this);' class='updateStatusDN' status='2' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                LoadApprovedAccepted = "red-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["LoadApproved"]) == "3")
            //            {
            //                loadApprovedMessage = "Demand notice rejected by : <span> " + ds.Tables[0].Rows[i]["CircleName"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + LoadApproveRemarks + "</span>";
            //                LoadApprovedDocs = "<div class='mid-red-code'></div>";
            //                LoadApprovedAccepted = "red-code";
            //            }
            //        }

            //        // ************************* Connection Feasibility Clearance   // Change  Demand Notice Payment Verification ************************************
            //        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                FeasibilityClearanceAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //                FeasibilityClearanceAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //                FeasibilityClearanceAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
            //                FeasibilityClearanceAccepted = "green-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                FeasibilityClearanceAccepted = "red-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
            //                FeasibilityClearanceAccepted = "red-code";
            //            }

            //        }
            //        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                FeasibilityClearanceAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //                FeasibilityClearanceAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //                FeasibilityClearanceAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
            //                FeasibilityClearanceAccepted = "green-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                FeasibilityClearanceAccepted = "red-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
            //                FeasibilityClearanceAccepted = "red-code";
            //            }

            //        }
            //        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                FeasibilityClearanceAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //                FeasibilityClearanceAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //                FeasibilityClearanceAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
            //                FeasibilityClearanceAccepted = "green-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatusDNPV' onclick='return updateStatusDNPV(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                FeasibilityClearanceAccepted = "red-code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
            //            {
            //                FeasibilityClearanceMessage = "Demand notice payment rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + FeasClearanceRemarks + "</span>";
            //                FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
            //                FeasibilityClearanceAccepted = "red-code";
            //            }

            //        }

            //        //if Connection Load >500 then Action (Division)
            //        //if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //        //{
            //        //    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatus' status='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //        //        FeasibilityClearanceAccepted = "code";
            //        //    }
            //        //    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //        //        FeasibilityClearanceAccepted = "code";
            //        //    }
            //        //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //        //        FeasibilityClearanceAccepted = "code";
            //        //    }
            //        //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance approved by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
            //        //        FeasibilityClearanceAccepted = "green-code";
            //        //    }
            //        //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["DivisonOffice"].ToString() == ds.Tables[0].Rows[i]["DivisionCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 5)
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatus' status='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //        //        FeasibilityClearanceAccepted = "red-code";
            //        //    }
            //        //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance rejected by : <span> " + ds.Tables[0].Rows[i]["DivisionName"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
            //        //        FeasibilityClearanceAccepted = "red-code";
            //        //    }
            //        //}
            //        //else  // SDO
            //        //{
            //        //    if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatus' status='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //        //        FeasibilityClearanceAccepted = "code";
            //        //    }
            //        //    else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1")
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //        //        FeasibilityClearanceAccepted = "code";
            //        //    }
            //        //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "1")
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<div class='mid-code'></div>";
            //        //        FeasibilityClearanceAccepted = "code";
            //        //    }
            //        //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2")
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<div class='mid-green-code'></div>";
            //        //        FeasibilityClearanceAccepted = "green-code";
            //        //    }
            //        //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<a id='lnkConnFeasibleApprove' class='updateStatus' status='3' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //        //        FeasibilityClearanceAccepted = "red-code";
            //        //    }
            //        //    else if (Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "3")
            //        //    {
            //        //        FeasibilityClearanceMessage = "Connection feasibility clearance rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + FeasClearanceRemarks + "</span>";
            //        //        FeasibilityClearanceDocs = "<div class='mid-red-code'></div>";
            //        //        FeasibilityClearanceAccepted = "red-code";
            //        //    }
            //        //}

            //        // ************************* New Added Test Report Verification ************************************
            //        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                TestReportApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
            //            {
            //                TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-code'></div>";
            //                TestReportApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
            //            {
            //                TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-code'></div>";
            //                TestReportApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2")
            //            {
            //                TestReportApprovedMessage = "Test report approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-green-code'></div>";
            //                TestReportApprovedAccepted = "green-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                TestReportApprovedAccepted = "red-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
            //            {
            //                TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-red-code'></div>";
            //                TestReportApprovedAccepted = "red-code";
            //            }
            //        }
            //        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                TestReportApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
            //            {
            //                TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-code'></div>";
            //                TestReportApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
            //            {
            //                TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-code'></div>";
            //                TestReportApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2")
            //            {
            //                TestReportApprovedMessage = "Test report approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-green-code'></div>";
            //                TestReportApprovedAccepted = "green-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                TestReportApprovedAccepted = "red-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
            //            {
            //                TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-red-code'></div>";
            //                TestReportApprovedAccepted = "red-code";
            //            }
            //        }
            //        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                TestReportApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
            //            {
            //                TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-code'></div>";
            //                TestReportApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "1")
            //            {
            //                TestReportApprovedMessage = "Test report approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-code'></div>";
            //                TestReportApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2")
            //            {
            //                TestReportApprovedMessage = "Test report approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-green-code'></div>";
            //                TestReportApprovedAccepted = "green-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<a id='lnkTestReportApprove' class='updateStatusTestRpt' onclick='return updateStatusTestRpt(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' status='3' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                TestReportApprovedAccepted = "red-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "3")
            //            {
            //                TestReportApprovedMessage = "Test report rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + TestReportRemarks + "</span>";
            //                TestReportApprovedDocs = "<div class='mid-red-code'></div>";
            //                TestReportApprovedAccepted = "red-code";
            //            }
            //        }


            //        //// ************************* Connection Feasible ************************************
            //        //if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //        //{
            //        //    MeterInstallMessage = "Connection feasible approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
            //        //    MeterInstallDocs = "<a id='lnkConnFeasible' class='updateStatus' status='4' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //        //    MeterInstallAccepted = "code";
            //        //}
            //        //else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "1")
            //        //{
            //        //    MeterInstallMessage = "Connection feasible approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
            //        //    MeterInstallDocs = "<div class='mid-code'></div>";
            //        //    MeterInstallAccepted = "code";
            //        //}
            //        //else if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "1")
            //        //{
            //        //    MeterInstallMessage = "Connection feasible approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
            //        //    MeterInstallDocs = "<div class='mid-code'></div>";
            //        //    MeterInstallAccepted = "code";
            //        //}
            //        //else if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "2")
            //        //{
            //        //    MeterInstallMessage = "Connection feasibile and approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
            //        //    MeterInstallDocs = "<div class='mid-green-code'></div>";
            //        //    MeterInstallAccepted = "green-code";
            //        //}
            //        //else if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //        //{
            //        //    MeterInstallMessage = "Connection feasibile rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "/<span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
            //        //    MeterInstallDocs = "<a id='lnkConnFeasible' class='updateStatus' status='4' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //        //    MeterInstallAccepted = "red-code";
            //        //}
            //        //else if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "3")
            //        //{
            //        //    MeterInstallMessage = "Connection feasibile rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span>" + MeterInstallRemarks + "</span>";
            //        //    MeterInstallDocs = "<div class='mid-red-code'></div>";
            //        //    MeterInstallAccepted = "red-code";
            //        //}

            //        // ************************* New Added SCO Generate  ************************************
            //        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                SCOGenerateApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                SCOGenerateApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
            //                SCOGenerateApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<div class='mid-green-code'></div>";
            //                SCOGenerateApprovedAccepted = "green-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "/<span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                SCOGenerateApprovedAccepted = "red-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<div class='mid-red-code'></div>";
            //                SCOGenerateApprovedAccepted = "red-code";
            //            }
            //        }
            //        else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                SCOGenerateApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                SCOGenerateApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
            //                SCOGenerateApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<div class='mid-green-code'></div>";
            //                SCOGenerateApprovedAccepted = "green-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "/<span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                SCOGenerateApprovedAccepted = "red-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<div class='mid-red-code'></div>";
            //                SCOGenerateApprovedAccepted = "red-code";
            //            }
            //        }
            //        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //        {
            //            if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                SCOGenerateApprovedAccepted = "code";
            //            }
            //            else if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSSDOStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSDivisionStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LSCircleStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-code'></div></a>";
            //                SCOGenerateApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "1")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approval pending by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<div class='mid-code'></div>";
            //                SCOGenerateApprovedAccepted = "code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate approved by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<div class='mid-green-code'></div>";
            //                SCOGenerateApprovedAccepted = "green-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3" && Session["SerialCode"].ToString() == ds.Tables[0].Rows[i]["UserCode"].ToString() && Convert.ToInt32(Session["OfficeType"]) == 3)
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "/<span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<a id='lnkSCOGenerateApprove' class='updateStatusSCOGen' onclick='return updateStatusSCOGen(this);' regNum='" + ds.Tables[0].Rows[i]["RegistrationNumber"] + "' dir='" + ds.Tables[0].Rows[i]["ID"] + "' href='javascript:void(0)'><div class='mid-red-code'></div></a>";
            //                SCOGenerateApprovedAccepted = "red-code";
            //            }
            //            else if (ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "3")
            //            {
            //                SCOGenerateApprovedMessage = "SCO generate rejected by : <span> " + ds.Tables[0].Rows[i]["SectionBy"].ToString() + "</span>.<br/>Remarks :<span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + SCOGenerateRemarks + "</span>";
            //                SCOGenerateApprovedDocs = "<div class='mid-red-code'></div>";
            //                SCOGenerateApprovedAccepted = "red-code";
            //            }
            //        }


            //        // M&P for CT/PT
            //        //if (Convert.ToString(ds.Tables[0].Rows[i]["DocumentStatus"]) == "2" && ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "2" && Convert.ToString(ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"]) == "2" && ds.Tables[0].Rows[i]["TestReportStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["SCOGenerateStatus"].ToString() == "2" && ds.Tables[0].Rows[i]["Approved"].ToString() == "1")
            //        //{
            //        //    ConnectionApprovedMessage = "Connection approval pending by : M&P for CT/PT Testing and sealing of MeterUpdate. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + ConnectionApproveRemarks + "</span>";
            //        //    ConnectionApprovedDocs = "<div class='mid-code'></div>";
            //        //    ConnectionApprovedAccepted = "code";
            //        //}
            //        //else 

            //        if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1")
            //        {
            //            ConnectionApprovedMessage = "Connection approval pending by : M&P for CT/PT Testing and sealing of MeterUpdate. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + ConnectionApproveRemarks + "</span>";
            //            ConnectionApprovedDocs = "<div class='mid-code'></div>";
            //            ConnectionApprovedAccepted = "code";

            //        }
            //        else if (ds.Tables[0].Rows[i]["Approved"].ToString() == "2")
            //        {
            //            ConnectionApprovedMessage = "Connection approved by : M&P for CT/PT Testing and sealing of MeterUpdate. <br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + ConnectionApproveRemarks + "</span>";
            //            ConnectionApprovedDocs = "<div class='mid-green-code'></div>";
            //            ConnectionApprovedAccepted = "green-code";
            //        }
            //        else if (ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
            //        {
            //            ConnectionApprovedMessage = "Connection rejected by : M&P for CT/PT Testing and sealing of MeterUpdate.<br/><span id='" + ds.Tables[0].Rows[i]["ID"] + "'>" + ConnectionApproveRemarks + "</span>";
            //            ConnectionApprovedDocs = "<div class='mid-red-code'></div>";
            //            ConnectionApprovedAccepted = "red-code";
            //        }

            //        // ************************* Progress Bar ************************************
            //        strData += "<div style='margin-top5px;' class='progress-bar'>";
            //        strData += "<ul class='group-bar'>";
            //        String officeType = "0";
            //        if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
            //        {
            //            officeType = "3";
            //        }
            //        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
            //        {
            //            officeType = "5";
            //        }
            //        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //        {
            //            officeType = "4";
            //        }

            //        if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
            //        {
            //            if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
            //            {
            //                SanctionOfLoadBy = "SDO";
            //            }
            //            //else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
            //            //{
            //            //    SanctionOfLoadBy = "Division";
            //            //}

            //            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 50)
            //            {
            //                FeasClearenceSectionby = "SDO";
            //            }
            //            //else if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //            //{
            //            //    FeasClearenceSectionby = "Division";
            //            //}

            //            // Document , Application Status , Application Fee Verification
            //            if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) > 0)
            //                {
            //                    strData += "<li style='width:303px;'>SDO (" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:303px;'>SDO(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:303px;'>SDO</li>";
            //            }

            //            // Load Sanction , Demand Notice
            //            if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) > 0)
            //                {
            //                    strData += "<li style='width:347px;'>" + SanctionOfLoadBy + " (" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:347px;'>" + SanctionOfLoadBy + "(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:347px;'>" + SanctionOfLoadBy + "</li>";
            //            }
            //            // Demand Notice Payment Verification , Test Report
            //            if (ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" || ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) > 0)
            //                {
            //                    strData += "<li style='width:276px;'>" + FeasClearenceSectionby + " (" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:276px;'>" + FeasClearenceSectionby + "(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:276px;'>" + FeasClearenceSectionby + "</li>";
            //            }
            //            //// Connection Feasible , SCO Genearate
            //            //if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "1" || ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "3")
            //            //{
            //            //    if (Convert.ToInt32(ds.Tables[0].Rows[i]["ClearanceDays"]) > 0)
            //            //    {
            //            //        strData += "<li style='width:237px;'>SDO (" + ds.Tables[0].Rows[i]["ClearanceDays"] + " Overdays)</li>";
            //            //    }
            //            //    else
            //            //    {
            //            //        strData += "<li style='width:237px;'>SDO(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ClearanceDays"]) * (-1) + " Days Left)</li>";
            //            //    }
            //            //}
            //            //else
            //            //{
            //            //    strData += "<li style='width:237px;'>SDO</li>";
            //            //}

            //            if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) > 0)
            //                {
            //                    strData += "<li style='width:128px;'>SDO/M&P(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:128px;'>SDO/M&P(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:128px;'>SDO/M&P</li>";
            //            }

            //            //strData += "<li title='M&P for CT/PT testing and sealing of meter.' style='width:131px;'></li>";
            //            strData += "</ul>";
            //            strData += "<ul>";
            //            // Document Verificaiton
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Docs Verification</div>";
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
            //            strData += "</div></div></li>";
            //            // Application Verification
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Application Status</div>";
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + applicationAccepted + " app_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + applicationDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message</b><div style='padding-left:10; padding-right:5'>" + applicationMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Application Fee Verification
            //            k = k + 1;
            //            strData += "<li><div class='heading'>App Fee Veri.</div>";
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message : </b><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
            //            strData += "</div></div></li>";
            //            k = k + 1;
            //            // Load Sanction 
            //            strData += "<li><div class='heading'>Load Approve / Connection Feasibile</div>"; //Load Sanction(PD) changes   Sanctioning of Load  to [Load Approve]
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + LoadSanctionAccepted + " la_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + LoadSanctionMessge + " </div>";
            //            strData += "</div></div></li>";
            //            // Demand Notice 
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Issue Demand Notice</div>"; //Load Approved  Changes [Demand Notice]
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + LoadApprovedAccepted + " dn_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + loadApprovedMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Demand Notice Payment Verification
            //            k = k + 1;
            //            strData += "<li><div class='heading'>DN Compliance</div>"; //Feasibility Clearance
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FeasibilityClearanceAccepted + " dnv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FeasibilityClearanceDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + FeasibilityClearanceMessage + "</div>";
            //            strData += "</div></div></li>";

            //            // TestReport Added
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Test Rpt. Verf.</div>"; //TestReport Added
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + TestReportApprovedAccepted + " trv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + TestReportApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + TestReportApprovedMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Connection Feasible
            //            //k = k + 1;
            //            //strData += "<li><div class='heading'>Connection Feasible</div>";
            //            //strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " cf_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
            //            //strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
            //            //strData += "</div></div></li>";

            //            // SCO Generate  Added
            //            k = k + 1;
            //            strData += "<li><div class='heading'>SCO Generate</div>";//Connection Feasible
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + SCOGenerateApprovedAccepted + " sco_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + SCOGenerateApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + SCOGenerateApprovedMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Connection Approved M&P
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Connection Release</div>";
            //            strData += "<div class='bar_area-last'> <center> <div class='" + ConnectionApprovedAccepted + "' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + ConnectionApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + ConnectionApprovedMessage + "</div>";
            //            strData += "</div></div></li>";

            //            strData += " </ul></div><hr/>";
            //        }
            //        // ConnectedLoad > 50 and  ConnectedLoad <=500
            //        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
            //        {

            //            if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
            //            {
            //                SanctionOfLoadBy = "Division";
            //            }

            //            if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 50 && Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) <= 500)
            //            {
            //                FeasClearenceSectionby = "SDO";
            //            }

            //            // Document , Application Status , Application Fee Verification
            //            if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) > 0)
            //                {
            //                    strData += "<li style='width:274px;'>SDO (" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:274px;'>SDO(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:274px;'>SDO</li>";
            //            }

            //            // Load Sanction , Demand Notice
            //            if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) > 0)
            //                {
            //                    strData += "<li style='width:414px;'>" + SanctionOfLoadBy + " (" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:414px;'>" + SanctionOfLoadBy + "(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:414px;'>" + SanctionOfLoadBy + "</li>";
            //            }
            //            // Demand Notice Payment Verification , Test Report
            //            if (ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" || ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) > 0)
            //                {
            //                    strData += "<li style='width:251px;'>" + FeasClearenceSectionby + " (" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:251px;'>" + FeasClearenceSectionby + "(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:251px;'>" + FeasClearenceSectionby + "</li>";
            //            }
            //            //// Connection Feasible , SCO Genearate
            //            //if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "1" || ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "3")
            //            //{
            //            //    if (Convert.ToInt32(ds.Tables[0].Rows[i]["ClearanceDays"]) > 0)
            //            //    {
            //            //        strData += "<li style='width:203px;'>SDO (" + ds.Tables[0].Rows[i]["ClearanceDays"] + " Overdays)</li>";
            //            //    }
            //            //    else
            //            //    {
            //            //        strData += "<li style='width:203px;'>SDO(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ClearanceDays"]) * (-1) + " Days Left)</li>";
            //            //    }
            //            //}
            //            //else
            //            //{
            //            //    strData += "<li style='width:203px;'>SDO</li>";
            //            //}

            //            if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) > 0)
            //                {
            //                    strData += "<li style='width:115px;'>SDO/M&P(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:115px;'>SDO/M&P(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:115px;'>SDO/M&P</li>";
            //            }
            //            //strData += "<li title='M&P for CT/PT testing and sealing of meter.' style='width:131px;'></li>";
            //            strData += "</ul>";
            //            strData += "<ul>";
            //            // Document Verificaiton
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Docs Verification</div>";
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
            //            strData += "</div></div></li>";
            //            // Application Verification
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Application Status</div>";
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + applicationAccepted + " app_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + applicationDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message</b><div style='padding-left:10; padding-right:5'>" + applicationMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Application Fee Verification
            //            k = k + 1;
            //            strData += "<li><div class='heading'>App Fee Veri.</div>";
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message : </b><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // New Added Load Sanction   SDO
            //            k = k + 1;
            //            strData += "<li><div class='heading'>FWD (SDO)</div>"; //Sanctioning of Load
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadSanctionSDOAccepted + " lssdo_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionSDODocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + LoadSanctionSDOMessge + " </div>";
            //            strData += "</div></div></li>";
            //            // Load Sanction  XEN [Division]
            //            k = k + 1;
            //            strData += "<li><div class='heading'>FWD (XEN)</div>"; //Sanctioning of Load
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='5' class='" + LoadSanctionDivisionAccepted + " lsxen_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDivisionDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + LoadSanctionDivisionMessge + " </div>";
            //            strData += "</div></div></li>";

            //            // Load Sanction  Planning Division  Changes [Load Approve]
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Load Approve / Connection Feasibile</div>"; //Load Sanction(PD) changes [Load Approve]  Sanctioning of Load
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' officeType='5' class='" + LoadSanctionAccepted + " la_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + LoadSanctionMessge + " </div>";
            //            strData += "</div></div></li>";
            //            // Demand Notice [ OfficeType='5' ]
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Issue Demand Notice</div>"; //Load Approved
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + LoadApprovedAccepted + " dn_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + loadApprovedMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Demand Notice Payment Verification
            //            k = k + 1;
            //            strData += "<li><div class='heading'>DN Compliance</div>"; //Feasibility Clearance
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FeasibilityClearanceAccepted + " dnv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FeasibilityClearanceDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + FeasibilityClearanceMessage + "</div>";
            //            strData += "</div></div></li>";

            //            // TestReport Added
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Test Rpt. Verf.</div>"; //Test Report
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + TestReportApprovedAccepted + " trv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + TestReportApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + TestReportApprovedMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Connection Feasible
            //            //k = k + 1;
            //            //strData += "<li><div class='heading'>Connection Feasible</div>";
            //            //strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " cf_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
            //            //strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
            //            //strData += "</div></div></li>";

            //            // SCO Generate  Added
            //            k = k + 1;
            //            strData += "<li><div class='heading'>SCO Generate</div>";//SCO Generate
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + SCOGenerateApprovedAccepted + " sco_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + SCOGenerateApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + SCOGenerateApprovedMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Connection Approved M&P
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Connection Release</div>";
            //            strData += "<div class='bar_area-last'> <center> <div class='" + ConnectionApprovedAccepted + "' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + ConnectionApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + ConnectionApprovedMessage + "</div>";
            //            strData += "</div></div></li>";

            //            strData += " </ul></div><hr/>";
            //        }
            //        // ConnectedLoad > 500 
            //        else if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //        {
            //            if (Convert.ToUInt64(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //            {
            //                SanctionOfLoadBy = "Circle";
            //            }

            //            if (Convert.ToInt32(ds.Tables[0].Rows[i]["ConnectedLoad"]) > 500)
            //            {
            //                FeasClearenceSectionby = "SDO";
            //            }

            //            // Document , Application Status , Application Fee Verification
            //            if (ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["DocumentStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["ApplicationFeeStatus"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) > 0)
            //                {
            //                    strData += "<li style='width:262px;'>SDO (" + ds.Tables[0].Rows[i]["DOCFeeDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:262px;'>SDO(" + Convert.ToInt32(ds.Tables[0].Rows[i]["DOCFeeDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:262px;'>SDO</li>";
            //            }

            //            // Load Sanction , Demand Notice
            //            if (ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "1" || ds.Tables[0].Rows[i]["SanctionLoadStatus"].ToString() == "3" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "1" || ds.Tables[0].Rows[i]["LoadApproved"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) > 0)
            //                {
            //                    strData += "<li style='width:440px;'>" + SanctionOfLoadBy + " (" + ds.Tables[0].Rows[i]["SectLoadDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:440px;'>" + SanctionOfLoadBy + "(" + Convert.ToInt32(ds.Tables[0].Rows[i]["SectLoadDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:440px;'>" + SanctionOfLoadBy + "</li>";
            //            }
            //            // Demand Notice Payment Verification , Test Report
            //            if (ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "1" || ds.Tables[0].Rows[i]["ConnectionFeasibilityClearance"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) > 0)
            //                {
            //                    strData += "<li style='width:242px;'>" + FeasClearenceSectionby + " (" + ds.Tables[0].Rows[i]["FeasabilityDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:242px;'>" + FeasClearenceSectionby + "(" + Convert.ToInt32(ds.Tables[0].Rows[i]["FeasabilityDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:242px;'>" + FeasClearenceSectionby + "</li>";
            //            }
            //            //// Connection Feasible , SCO Genearate
            //            //if (ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "1" || ds.Tables[0].Rows[i]["ConnectionFeasible"].ToString() == "3")
            //            //{
            //            //    if (Convert.ToInt32(ds.Tables[0].Rows[i]["ClearanceDays"]) > 0)
            //            //    {
            //            //        strData += "<li style='width:203px;'>SDO (" + ds.Tables[0].Rows[i]["ClearanceDays"] + " Overdays)</li>";
            //            //    }
            //            //    else
            //            //    {
            //            //        strData += "<li style='width:203px;'>SDO(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ClearanceDays"]) * (-1) + " Days Left)</li>";
            //            //    }
            //            //}
            //            //else
            //            //{
            //            //    strData += "<li style='width:203px;'>SDO</li>";
            //            //}

            //            if (ds.Tables[0].Rows[i]["Approved"].ToString() == "1" || ds.Tables[0].Rows[i]["Approved"].ToString() == "3")
            //            {
            //                if (Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) > 0)
            //                {
            //                    strData += "<li style='width:110px;'>SDO/M&P(" + ds.Tables[0].Rows[i]["ApproveDays"] + " Overdays)</li>";
            //                }
            //                else
            //                {
            //                    strData += "<li style='width:110px;'>SDO/M&P(" + Convert.ToInt32(ds.Tables[0].Rows[i]["ApproveDays"]) * (-1) + " Days Left)</li>";
            //                }
            //            }
            //            else
            //            {
            //                strData += "<li style='width:110px;'>SDO/M&P</li>";
            //            }
            //            //strData += "<li title='M&P for CT/PT testing and sealing of meter.' style='width:131px;'></li>";
            //            strData += "</ul>";
            //            strData += "<ul>";
            //            // Document Verificaiton
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Docs Verification</div>";
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + documentAccepted + " doc_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + Docs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + Message + "</div>";
            //            strData += "</div></div></li>";
            //            // Application Verification
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Application Status</div>";
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + applicationAccepted + " app_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + applicationDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message</b><div style='padding-left:10; padding-right:5'>" + applicationMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Application Fee Verification
            //            k = k + 1;
            //            strData += "<li><div class='heading'>App Fee Veri.</div>";
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + feeAccepted + " fee_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + feedocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message : </b><div style='padding-left:10; padding-right:5'>" + FeeMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // New Added Load Sanction   SDO
            //            k = k + 1;
            //            strData += "<li><div class='heading'>FWD (SDO)</div>"; //Sanctioning of Load
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + LoadSanctionSDOAccepted + " lssdo_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionSDODocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + LoadSanctionSDOMessge + " </div>";
            //            strData += "</div></div></li>";
            //            // Load Sanction  XEN [Division]
            //            k = k + 1;
            //            strData += "<li><div class='heading'>FWD (XEN)</div>"; //Sanctioning of Load
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='5' class='" + LoadSanctionDivisionAccepted + " lsxen_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDivisionDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + LoadSanctionDivisionMessge + " </div>";
            //            strData += "</div></div></li>";
            //            // Load Sanction  SE [Circle]
            //            k = k + 1;
            //            strData += "<li><div class='heading'>FWD (SE)</div>"; //Sanctioning of Load
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='4' class='" + LoadSanctionCircleAccepted + " lsse_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionCircleDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + LoadSanctionCircleMessge + " </div>";
            //            strData += "</div></div></li>";

            //            // Load Sanction  Planning Division  Changes [Load Approve]
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Connection Feasibile/Load Approve</div>"; //Load Sanction(PD) changes [Load Approve]  Sanctioning of Load
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='9' class='" + LoadSanctionAccepted + " lapd_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadSanctionDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + LoadSanctionMessge + " </div>";
            //            strData += "</div></div></li>";
            //            // Demand Notice [ OfficeType='5' ]
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Issue Demand Notice</div>"; //Load Approved
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='" + officeType + "' class='" + LoadApprovedAccepted + " dn_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + LoadApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + loadApprovedMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Demand Notice Payment Verification
            //            k = k + 1;
            //            strData += "<li><div class='heading'>DN Compliance</div>"; //Feasibility Clearance
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + FeasibilityClearanceAccepted + " dnv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + FeasibilityClearanceDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + FeasibilityClearanceMessage + "</div>";
            //            strData += "</div></div></li>";

            //            // TestReport Added
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Test Rpt. Verf.</div>"; //Test Report
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + TestReportApprovedAccepted + " trv_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + TestReportApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Messgae :</b><div style='padding-left:10; padding-right:5'>" + TestReportApprovedMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Connection Feasible
            //            //k = k + 1;
            //            //strData += "<li><div class='heading'>Connection Feasible</div>";
            //            //strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' class='" + MeterInstallAccepted + " cf_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + MeterInstallDocs + "";
            //            //strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + MeterInstallMessage + "</div>";
            //            //strData += "</div></div></li>";

            //            // SCO Generate  Added
            //            k = k + 1;
            //            strData += "<li><div class='heading'>SCO Generate</div>";//SCO Generate
            //            strData += "<div class='bar_area'> <center> <div id='" + ds.Tables[0].Rows[i]["ID"] + "' OfficeType='3' class='" + SCOGenerateApprovedAccepted + " sco_area' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + SCOGenerateApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + SCOGenerateApprovedMessage + "</div>";
            //            strData += "</div></div></li>";
            //            // Connection Approved M&P
            //            k = k + 1;
            //            strData += "<li><div class='heading'>Connection Release</div>";
            //            strData += "<div class='bar_area-last'> <center> <div class='" + ConnectionApprovedAccepted + "' onMouseOut='hideTooltip(t" + k + ")' onMouseOver='showTooltip(t" + k + ")'>" + ConnectionApprovedDocs + "";
            //            strData += "</div> </center><div style='display:none' id='t" + k + "'><b>Message :</b><div style='padding-left:10; padding-right:5'>" + ConnectionApprovedMessage + "</div>";
            //            strData += "</div></div></li>";

            //            strData += " </ul></div><hr/>";
            //        }

            //        k++;
            //    }
            //}
            //else
            //{
            //    strData += "<span><h4 style='margin-left:450px;margin-top:200px;'> No Record Found.</h4></span>";
            //    //strData += "<div style='margin-top:220px;'> <h4><span style='margin-left:450px;'>No Record Found.</span><h4/></div>";
            //}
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
            dtSE.DefaultView.RowFilter = "ConnectedLoad<=50";
            DataView dtAppStatusView = dtSE.DefaultView;
            dtAppStatusView.Sort = "Date DESC";
            dtSE = dtAppStatusView.ToTable();

            DataTable dtMD = ds.Tables[0];
            dtSE.DefaultView.RowFilter = "ConnectedLoad>50";
            DataView dtAppStatusViewMD = dtMD.DefaultView;
            dtAppStatusViewMD.Sort = "Date DESC";
            dtMD = dtAppStatusView.ToTable();

            String strDataEmail = "<table width='100%' border='1px' bordercolor='#000'><thead><th>Name</th><th>Address</th><th>Phone Number</th><th>Email Id</th><th>Applied Date</th><th></th></thead><tbody>";
            if (dtSE.Rows.Count > 0 && Convert.ToInt64(dtSE.Rows[0]["ConnectedLoad"]) <= 50)
            {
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
                    EmailID = "harpreet@weexcelindia.com";
                }
                for (int i = 0; i < dtSE.Rows.Count; i++)
                {
                    strDataEmail += "<tr><td>" + dtSE.Rows[i]["Name"] + "</td><td>" + dtSE.Rows[i]["FullAddress"] + "</td><td>" + dtSE.Rows[i]["PhoneNumber"] + "</td><td>" + dtSE.Rows[i]["EmailID"] + "</td><td>" + dtSE.Rows[i]["Date"] + "</td></tr>";
                }

                strDataEmail += "</tbody><table>";
                SendEmail(EmailID, "PendingApproval", strDataEmail);
            }
            if (dtMD.Rows.Count > 0 && Convert.ToInt64(dtSE.Rows[0]["ConnectedLoad"]) > 50)
            {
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
                    EmailID = "harpreet@weexcelindia.com";
                }
                for (int i = 0; i < dtMD.Rows.Count; i++)
                {
                    strDataEmail += "<tr><td>" + dtMD.Rows[i]["Name"] + "</td><td>" + dtMD.Rows[i]["FullAddress"] + "</td><td>" + dtMD.Rows[i]["PhoneNumber"] + "</td><td>" + dtMD.Rows[i]["EmailID"] + "</td><td>" + dtMD.Rows[i]["Date"] + "</td></tr>";
                }

                strDataEmail += "</tbody><table>";
                SendEmail(EmailID, "PendingApproval", strDataEmail);
            }
            GetNewConnection();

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
                mailBody.Append("<td>Hello <br /><p>Connection status approval is pending for these users and approval days for connection exceding the limit.</td>");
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
                from = ConfigurationManager.AppSettings["EmailID"].ToString();
                pwd = ConfigurationManager.AppSettings["EmailPwd"].ToString();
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

    protected void ddlCircleOffice_SelectedIndexChanged(object sender, EventArgs e)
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
            FillSubDivision();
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
}