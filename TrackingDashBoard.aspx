<%@ Page Title="" Language="C#" MasterPageFile="~/Tracking.master" AutoEventWireup="true"
    CodeFile="TrackingDashBoard.aspx.cs" Inherits="TrackingDashBoard" %>

<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="dvPageContent">
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCompCode" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>
    <!--/.page-header-->
    <div class="row-fluid">
        <!--PAGE CONTENT BEGINS HERE-->
        <div class="row-fluid">
            <div class="span6">
                <div class="widget-box">
                    <div class="widget-header">
                        <h4 class="lighter">
                            <i class="icon-star orange"></i>MIS Report for the HT-Connection Detail
                        </h4>
                        <div class="widget-toolbar">
                            <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                            </a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="widget-main no-padding">
                            <table id="tblHTconnectionDetail" class="table table-bordered table-condensed table-striped table-design">
                                <thead>
                                    <tr>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Category Wise
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Status
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Category Wise
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Status
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkPendingConnections" href="javascript:void(0);" type="1" class="HTDetail"
                                                onclick="return HTConnection(this);">New Connection's Received Online</a>
                                        </td>
                                        <td>
                                            <b><span id="spanPendingConnections" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkAAndAFormDetail" href="javascript:void(0);" type="2" class="HTDetail" onclick="return HTConnection(this);">
                                                Submission of A&A Form detail Connection's </a>
                                        </td>
                                        <td>
                                            <b><span id="spanAAndAFormDetail" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a id="lnkLoadSanctioned" href="javascript:void(0);" type="3" class="HTDetail" onclick="return HTConnection(this);">
                                                Load Sanctioned Connections</a>
                                        </td>
                                        <td>
                                            <b><span id="spanLoadSanctioned" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkIssueDemandNotice" href="javascript:void(0);" type="4" class="HTDetail"
                                                onclick="return HTConnection(this);">Issue Demand Notice Connection's</a>
                                        </td>
                                        <td>
                                            <b><span id="spanIssueDemandNotice" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkDNCompVerification" href="javascript:void(0);" type="5" class="HTDetail"
                                                onclick="return HTConnection(this);">Compliance of DN Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spanDNCompVerification" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkTestReportVerified" href="javascript:void(0);" type="6" class="HTDetail"
                                                onclick="return HTConnection(this);">Test Report Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spanTestReportVerified" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a id="lnkFENigamVerified" href="javascript:void(0);" type="8" class="HTDetail" onclick="return HTConnection(this);">
                                                Completion of Field Work Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spanFENigamVerified" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkCEIVerified" href="javascript:void(0);" type="9" class="HTDetail" onclick="return HTConnection(this);">
                                                Chief Electrical Inspector Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spanCEIVerified" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkSCOGenerate" href="javascript:void(0);" type="7" class="HTDetail" onclick="return HTConnection(this);">
                                                Service Connection Order Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spnSCOGenerate" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkConnectionReleasePending" href="javascript:void(0);" type="10" class="HTDetail"
                                                onclick="return HTConnection(this);">Release Connection Pending</a>
                                        </td>
                                        <td>
                                            <b><span id="spanConnectionReleasePending" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a id="lnkConnectionApproved" href="javascript:void(0);" type="11" class="HTDetail"
                                                onclick="return HTConnection(this);">Connection Approved</a>
                                        </td>
                                        <td>
                                            <b><span id="spanConnectionApproved" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkConnectionRejected" href="javascript:void(0);" type="12" class="HTDetail"
                                                onclick="return HTConnection(this);">Connection Rejected</a>
                                        </td>
                                        <td>
                                            <b><span id="spanConnectionRejected" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkTotalLoadApplied" href="javascript:void(0);" type="13" class="HTDetail"
                                                onclick="return HTConnection(this);">Total Load Applied</a>
                                        </td>
                                        <td>
                                            <b><span id="spanTotalLoadApplied" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkNewConnection" href="javascript:void(0);" type="14" class="HTDetail" onclick="return HTConnection(this);">
                                                Connection Received Online + Offline</a>
                                        </td>
                                        <td>
                                            <b><span id="spanNewConnection" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a id="lnkLastOneWeek" href="javascript:void(0);" type="15" class="HTDetail" onclick="return HTConnection(this);">
                                                Last 1 Week Connection</a>
                                        </td>
                                        <td>
                                            <b><span id="spanLastOneWeek" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkLastOneMonth" href="javascript:void(0);" type="16" class="HTDetail" onclick="return HTConnection(this);">
                                                Last 1 Month Connection</a>
                                        </td>
                                        <td>
                                            <b><span id="spanLastOneMonth" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkOlderThanOneMonth" href="javascript:void(0);" type="17" class="HTDetail"
                                                onclick="return HTConnection(this);">Older than 1 Month Connection</a>
                                        </td>
                                        <td>
                                            <b><span id="spanOlderThanOneMonth" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkCEIPConn" href="javascript:void(0);" type="18" class="HTDetail" onclick="return HTConnection(this);">
                                                CEI Pending Connection</a>
                                        </td>
                                        <td>
                                            <b><span id="spnCEIPConnections" class="green">0</span></b>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                        <!--/widget-main-->
                    </div>
                    <!--/widget-body-->
                    <div class="vspw8">
                    </div>
                </div>
            </div>
            <div class="span6">
                <div class="widget-box">
                    <div class="widget-header">
                        <h4>
                            <i class="icon-unlock orange"></i>MIS Report for the release of HT-Connections Exception
                        </h4>
                        <div class="widget-toolbar">
                            <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                            </a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="widget-main no-padding">
                            <table id="tblExceptionList" class="table table-bordered table-condensed table-striped table-design">
                                <thead>
                                    <tr>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Sr. No
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Total Applications pending
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>No. [ For all Categories]
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tblMISReportDetail">
                                </tbody>
                            </table>
                        </div>
                        <!--/widget-main-->
                    </div>
                    <!--/widget-body-->
                </div>
            </div>
            <%-- <div class="span6">
                <div class="widget-box">
                    <div class="widget-header">
                        <h4 class="lighter">
                            <i class="icon-unlock orange"></i>HT Connection Detail
                        </h4>
                        <div class="widget-toolbar">
                            <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                            </a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="widget-main no-padding">
                            <table id="Table1" class="table table-bordered table-condesned table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Category Wise
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Status
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Category Wise
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Status
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkNewConnections" href="javascript:void(0);" type="1" class="HTDetail" onclick="return HTConnection(this);">
                                                New Connection's</a>
                                        </td>
                                        <td>
                                            <b><span id="spanNewConnections" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkAppFeeIssued" href="javascript:void(0);" type="4" class="HTDetail" onclick="return HTConnection(this);">
                                                Application Fee Issued </a>
                                        </td>
                                        <td>
                                            <b><span id="spanAppFeeIssued" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a id="lnkConnFeasLoadApprove" href="javascript:void(0);" type="6" class="HTDetail"
                                                onclick="return HTConnection(this);">Connection Feasible/Load Approve Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spanConnFeasLoadApprove" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkIssueDemandNotice" href="javascript:void(0);" type="7" class="HTDetail"
                                                onclick="return HTConnection(this);">Issue Demand Notice Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spanIssueDemandNotice" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkDNCompVerification" href="javascript:void(0);" type="8" class="HTDetail"
                                                onclick="return HTConnection(this);">Demand Notice Compliance Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spanDNCompVerification" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkTestReportVerified" href="javascript:void(0);" type="9" class="HTDetail"
                                                onclick="return HTConnection(this);">Test Report Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spanTestReportVerified" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a id="lnkSCOGenerate" href="javascript:void(0);" type="10" class="HTDetail" onclick="return HTConnection(this);">
                                                SCO Generate Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spnSCOGenerate" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkFENigamVerified" href="javascript:void(0);" type="11" class="HTDetail"
                                                onclick="return HTConnection(this);">Field Execution By Nigam Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spanFENigamVerified" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkCEIVerified" href="javascript:void(0);" type="12" class="HTDetail" onclick="return HTConnection(this);">
                                                Chief Electrical Inspector Verified</a>
                                        </td>
                                        <td>
                                            <b><span id="spanCEIVerified" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkFWDToMP" href="javascript:void(0);" type="13" class="HTDetail" onclick="return HTConnection(this);">
                                                Foward To M&P Verfied</a>
                                        </td>
                                        <td>
                                            <b><span id="spanFWDToMP" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a id="lnkConnectionApproved" href="javascript:void(0);" type="14" class="HTDetail"
                                                onclick="return HTConnection(this);">Connection Approved</a>
                                        </td>
                                        <td>
                                            <b><span id="spanConnectionApproved" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkConnectionReleasePending" href="javascript:void(0);" type="19" class="HTDetail"
                                                onclick="return HTConnection(this);">Connection Release Pending</a>
                                        </td>
                                        <td>
                                            <b><span id="spanConnectionReleasePending" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkConnectionRejected" href="javascript:void(0);" type="15" class="HTDetail"
                                                onclick="return HTConnection(this);">Connection Rejected</a>
                                        </td>
                                        <td>
                                            <b><span id="spanConnectionRejected" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkHTConnectionOverDays" href="javascript:void(0);" type="16" class="HTDetail"
                                                onclick="return HTConnection(this);">HTConnection Overdays</a>
                                        </td>
                                        <td>
                                            <b><span id="spanHTConnectionOverDays" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a id="lnkTotalLoadApplied" href="javascript:void(0);" type="17" class="HTDetail"
                                                onclick="return HTConnection(this);">Total Load Applied</a>
                                        </td>
                                        <td>
                                            <b><span id="spanTotalLoadApplied" class="green">0</span></b>
                                        </td>
                                        <td>
                                        </td>
                                        <td>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                        <!--/widget-main-->
                    </div>
                    <!--/widget-body-->
                    <div class="vspw8">
                    </div>
                </div>
            </div>
            <div class="span6">
                <div class="widget-box">
                    <div class="widget-header">
                        <h4 class="lighter">
                            <i class="icon-unlock orange"></i>HT Connection Exception
                        </h4>
                        <div class="widget-toolbar">
                            <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                            </a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="widget-main no-padding">
                            <table id="Table2" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Category Wise
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Status
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Category Wise
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Status
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr class="danger">
                                        <td>
                                            <a id="lnkIssueAppFeeEL" href="javascript:void(0);" type="2" class="HTDetail" onclick="return HTConnectionExceedingLimit(this);">
                                                Issue Application Fee </a>
                                        </td>
                                        <td>
                                            <b><span id="spanIssueAppFeeEL" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkConnFeasLoadAppLFiftyEL" href="javascript:void(0);" type="4" class="HTDetailEL"
                                                onclick="return HTConnectionExceedingLimit(this);">Connection Feasible/Load Approve
                                            </a>
                                        </td>
                                        <td>
                                            <b><span id="spanConnFeasLoadAppEL" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkIssueDNEL" href="javascript:void(0);" type="5" class="HTDetailEL" onclick="return HTConnectionExceedingLimit(this);">
                                                Issue Demand Notice</a>
                                        </td>
                                        <td>
                                            <b><span id="spanIssueDNEL" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkDNCVeriEL" href="javascript:void(0);" type="6" class="HTDetailEL" onclick="return HTConnectionExceedingLimit(this);">
                                                Demand Notice Compliance Verification</a>
                                        </td>
                                        <td>
                                            <b><span id="spanDNCVeriEL" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkTestRptVeriEL" href="javascript:void(0);" type="7" class="HTDetailEL" onclick="return HTConnectionExceedingLimit(this);">
                                                Test Report Verification</a>
                                        </td>
                                        <td>
                                            <b><span id="spanTestRptVeriEL" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkSCOGenerateEL" href="javascript:void(0);" type="8" class="HTDetailEL" onclick="return HTConnectionExceedingLimit(this);">
                                                SCO Generate Verification</a>
                                        </td>
                                        <td>
                                            <b><span id="spanSCOGenerateEL" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a id="lnkFENigamVerificationEL" href="javascript:void(0);" type="9" class="HTDetailEL"
                                                onclick="return HTConnectionExceedingLimit(this);">FENigam Verification </a>
                                        </td>
                                        <td>
                                            <b><span id="spanFENigamVerificationEL" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkCEIVerificationEL" href="javascript:void(0);" type="10" class="HTDetailEL"
                                                onclick="return HTConnectionExceedingLimit(this);">CEI Verification Load</a>
                                        </td>
                                        <td>
                                            <b><span id="spanCEIVerificationEL" class="green">0</span></b>
                                        </td>
                                    </tr>
                                    <tr class="success">
                                        <td>
                                            <a id="lnkFMPVeriEL" href="javascript:void(0);" type="11" class="HTDetailEL" onclick="return HTConnectionExceedingLimit(this);">
                                                Foward To M&P Verification</a>
                                        </td>
                                        <td>
                                            <b><span id="spanFMPVeriEL" class="green">0</span></b>
                                        </td>
                                        <td>
                                            <a id="lnkConnRelVeriEL" href="javascript:void(0);" type="12" class="HTDetailEL"
                                                onclick="return HTConnectionExceedingLimit(this);">Connection Release Verification</a>
                                        </td>
                                        <td>
                                            <b><span id="spanConnRelVeriEL" class="green">0</span></b>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                        <!--/widget-main-->
                    </div>
                    <!--/widget-body-->
                    <div class="vspw8">
                    </div>
                </div>
            </div>--%>
        </div>
        <!-- // END HT Connection Detail //-->
        <div class="hr hr32 hr-dotted">
        </div>
        <!--  HT Connection Tracking -->
        <div class=" row-fluid">
            <div class="span12">
                <div class="widget-box">
                    <div class="widget-header">
                        <h4 class="lighter">
                            <i class="icon-unlock orange"></i>HT Connection Tracking
                        </h4>
                        <div class="widget-toolbar">
                            <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                            </a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <div id="dvHTConnectionTracking" class="widget-main no-padding">
                        </div>
                        <!--/widget-main-->
                    </div>
                    <!--/widget-body-->
                    <div class="vspw8">
                    </div>
                </div>
            </div>
        </div>
        <div class="hr hr32 hr-dotted">
        </div>
        <div class="row-fluid">
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget-box" id="Target-box">
                        <div class="widget-header">
                            <h5 class="lighter smaller">
                                <i class="icon-rss orange"></i>Connection's
                            </h5>
                            <div class="widget-toolbar no-border">
                                <ul class="nav nav-tabs" id="Target-tab">
                                    <li class="active"><a id="ankCE" data-toggle="tab" href="#Billing-Tab">HT Connection's</a>
                                    </li>
                                </ul>
                            </div>
                        </div>
                        <div id="dvMailforChart">
                            <div class="widget-main padding-4">
                                <div class="tab-content padding-8">
                                    <div id="dvCf" style="float: left; width: 100%;">
                                        <div style="float: left; display: none;">
                                            <h2>
                                                HT Connections
                                            </h2>
                                        </div>
                                        <div style="clear: both;">
                                        </div>
                                        <div id="HTConnection_Summary" style="display: none;">
                                            <%=ConsumptionDefaulterSummary%>
                                        </div>
                                        <div id='jqxChart' style="width: 100%; height: 400px; float: left; margin-top: 5px;">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!--/widget-body-->
                    </div>
                    <!--/widget-box-->
                </div>
                <!--/span-->
                <!--/row-->
                <!--PAGE CONTENT ENDS HERE-->
            </div>
        </div>
        <div class="hr hr32 hr-dotted">
        </div>
        <!-- HT Connection Description -->
        <div id="dvHTConnectionDescription" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4>
                    <i class="icon-edit"></i><span id="spnHTConnection" style="color: #fff;">HT Connection
                        Detail</span>
                    <button id="btnExport" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </h4>
            </div>
            <div class="modal-body" id="dvConnDescriptionBody" style="height: 380px;">
                <%-- <div id="dvHeading">
                    <h4 style="text-align: center;" class="smaller lighter green">
                        <i class="icon-list alert-success"></i><span id='spnHTConnection' style="color: Green">
                        </span>
                    </h4>
                </div>--%>
                <div id="dvHTConnectionDetails">
                </div>
            </div>
        </div>
        <!--Main Icon Summary CLick Details-->
        <div id="dvDashBoardIconDetail" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4 id="H2" class="smaller white" style="text-align: left;">
                    <i class="icon-edit"></i><span id="spanHeadingDetail" style="color: #fff;"></span>
                </h4>
            </div>
            <div class="modal-body" style="height: 320px;">
                <div id="dvHTMLDetail">
                </div>
            </div>
        </div>
        <!-- HT Connection Exception Detail -->
        <div id="dvHTExceptionDescription" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4>
                    <i class="icon-edit"></i><span id="Span1" style="color: #fff;">HT Connection Exception</span>
                    <button id="Button1" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </h4>
            </div>
            <div class="modal-body" style="height: 380px;">
                <div id="dvHTExceptionDetails">
                </div>
            </div>
        </div>
        <!-- HT Connection Description Detail -->
        <div id="dvHTDescription" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4>
                    <i class="icon-edit"></i><span id="spnHTDescription" style="color: #fff;">HT Connection
                        Description</span>
                    <button onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </h4>
            </div>
            <div class="modal-body" style="height: 380px;">
                <div id="dvHTDescriptionDetail">
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="Scripts/jqx-all.js" type="text/javascript"></script>
    <script type="text/javascript" defer="defer" src="themes/js/jquery.slimscroll.min.js"></script>
    <script src="Scripts/Dashboard/TrackingDashBoard.js" type="text/javascript"></script>
    <script type="text/javascript">
    $(document).ready(function () {
    //GetHTConnectionAreaWise();
    //GetHTConnectionExceedingLimit();
    GetMISHTConnectionDetail();
    GetMISHTConnectionException();
    GetHTConnectionDetailCircleWise();
    $('li.grey').remove();
//    $('#lnkhome').attr('href','AreaWiseDashBoard.aspx');
//    $('#lnkReports').attr('href','Tracking.aspx');
    $('#dvDefaulterDetail').slimScroll({
        height: '155px'
    });
        var sampleData= <%=HtConnection %>;
           
            var settings = {
                title: "LT/HT Connection",
                description: "(This Graph represents applied,processing,approved and rejected connections for LT & HT.)",
                enableAnimations: true,
                showLegend: true,
                padding: { left: 5, top: 5, right: 5, bottom: 5 },
                titlePadding: { left: 90, top: 0, right: 0, bottom: 10 },
                source: sampleData,
                categoryAxis:
                    {
                        dataField: 'City',
                        valuesOnTicks: false
                    },
                colorScheme: 'scheme02',
                showToolTips: true,
                seriesGroups:
                    [
                        {
                            type: 'column',
                            columnsGapPercent: 50,
                            seriesGapPercent: 0,
                            valueAxis:
                            {
                                displayValueAxis: true,
                                unitInterval: 10,
                                minValue: 0,
                                maxValue: <%=MaximumConnection %>,
                                axisSize: 'auto',
                                tickMarksColor: '#888888',
                                description: 'HT Connection'
                            },

                          //  click: myEventHandler,
                            series: [
                                    { dataField: 'ToatlCon', displayText: 'Applied Connection' },
                                    //{ dataField: 'NewConnection', displayText: 'Document Uploded' },
                                    { dataField: 'ApproveCon', displayText: 'Approved Connection' },
                                    { dataField: 'RejectCon', displayText: 'Rejected Connection' }

                                ]
                        }
                    ]
            };

            function myEventHandler(e) {
                var eventData = '<div><b>Last Event: </b>' + e.event + '<b>, DataField: </b>' + e.serie.dataField + '<b>, Text: </b>' + e.serie.dataField + '<b>, Value: </b>' + e.elementValue + "</div>";   
            };

            $('#jqxChart').jqxChart(settings);

        });
    </script>
</asp:Content>
