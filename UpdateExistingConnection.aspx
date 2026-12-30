<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeFile="UpdateExistingConnection.aspx.cs"
    Inherits="UpdateExistingConnection" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>MIS Search HT Connection -
        <%=ApplicationName %>
        Haryana Bijli Vitran Nigam</title>
    <meta name="description" content="This is page-header (.page-header &gt; h1)" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <!--basic styles-->
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="themes/font-awesome/css/font-awesome.min.css" />
    <!--[if IE 7]>
		  <link rel="stylesheet" href="themes/font-awesome/css/font-awesome-ie7.min.css" />
		<![endif]-->
    <!--page specific plugin styles-->
    <link rel="stylesheet" href="themes/css/prettify.css" />
    <!--fonts->-
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />

    
   
    <style type="text/css">
        
#ui-datepicker-div
    {
        z-index: 9999999;
    }
        .sendEmail
        {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-color: #1798C4 #1798C4 #1487AD !important;
            color: #333333;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            border-radius: 6px 6px 6px 6px !important;
            font-size: 12px !important;
            line-height: normal !important;
            padding: 9px 14px !important;
        }
        .all-things
        {
            background: linear-gradient(to bottom, #727A86 0%, #505864 100%) repeat scroll 0 0 rgba(0, 0, 0, 0);
            border-bottom: 2px solid #CCCCCC;
            color: #FFFFFF;
            font-size: 16px;
            padding: 6px 10px;
        }
        .span_pageing ul
        {
            margin: 0;
            padding: 0;
        }
        .span_pageing ul li
        {
            display: inline;
            list-style: none outside none;
            margin: 0;
            padding: 0;
        }
        .span_pageing ul li a
        {
            border: 1px solid #EFEFEF;
            color: #FFFFFF;
            font-size: 12px;
            margin-right: 2px;
            padding: 2px 5px;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <at:SessionKeepAlive ID="SessionKeepAlive1" runat="server" />
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img id="img27" src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
    </div>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    <li><a id="btnkBackToMIS" href="javascript:void(0);" class="success">Back To MIS</a>
                    </li>
                    <li><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px;
                        text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
                    </li>
                    <li class="light-blue user-profile"><a data-toggle="dropdown" href="javascript:void(0);"
                        class="user-menu dropdown-toggle">
                        <img class="nav-user-photo" src="themes/images/user.png" alt="Jason's Photo" />
                        <span id="user_info"><small>Welcome,</small>
                            <%=UserName%>
                        </span><i class="icon-caret-down"></i></a>
                        <ul class="pull-right dropdown-menu dropdown-yellow dropdown-caret dropdown-closer"
                            id="user_menu">
                        </ul>
                    </li>
                </ul>
                <!--/.w8-nav-->
            </div>
            <!--/.container-fluid-->
        </div>
        <!--/.navbar-inner-->
    </div>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div id="dvWholeDetail" style="padding: 0px 20px 0px 20px;">
        <div id="dvFilterRecord">
            <table class="table table-bordered table-condensed  alert-success">
                <tr>
                    <td>
                        <b>E-Form No. :</b> <span class="red">*</span>
                    </td>
                    <td>
                        <asp:TextBox ID="txtEFormNo" CssClass="EFormNumber input-medium nav-search-input-1"
                            MaxLength="15" onkeypress="return CheckField(this);" Style="width: 180px;" runat="server"
                            ClientIDMode="Static"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Button ID="btnSearch" ClientIDMode="Static" class="btn btn-mini btn-danger no-radius btnsearch"
                            Text="Search" runat="server" OnClientClick="return CheckFilter();" OnClick="btnSearch_Click"
                            Style="margin-left: 4px;" />
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <input type="button" id="btnMISSearch" class="btn btn-mini btn-danger no-radius pull-right"
                            value="Advance Search" onclick="return ShowHTPopup();" />
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <label id="lblMessage" runat="server" class="red" style="display: none;">
                        </label>
                    </td>
                </tr>
            </table>
        </div>
        <div class="row-fluid" style="height: auto;">
            <div class="widget-box transparent">
                <div class="widget-header widget-header-flat">
                    <h5>
                        <i class="icon-signal"></i>Connections Detail
                    </h5>
                    <div class="widget-toolbar">
                    </div>
                </div>
            </div>
            <div id="NewConnection" runat="server" visible="false">
                <%=strData%>
                <%--<div class="new-conection">
                <div class="pull-right">
                    <div>
                        <div class="pull-left detailarea">
                            <span class="textlabel"><strong>E-Form No. :</strong></span>&nbsp;<span class="textlabel">A11-8-2</span></div>
                        <div class="pull-left detailarea">
                            <span class="textlabel"><strong>Applicant Name :</strong></span>&nbsp;<span class="textlabel">ANKUR
                                SHARMA</span></div>
                        <div class="pull-left detailarea">
                            <span class="textlabel"><strong>Email ID :</strong></span>&nbsp;<span class="textlabel">ankur@weexcelindia.com</span></div>
                    </div>
                    <div>
                        <div class="pull-left detailarea">
                            <span class="textlabel"><strong>Phone Number :</strong></span>&nbsp;<span class="textlabel">0172256345</span></div>
                        <div class="pull-left detailarea">
                            <span class="textlabel"><strong>Connection Load :</strong></span>&nbsp;<span class="textlabel ApploadValue">45
                                KW</span></div>
                        <div class="pull-left detailarea">
                            <span class="textlabel"><strong>Applied Date :</strong></span>&nbsp;<span class="textlabel">08/09/2014</span></div>
                    </div>
                    <div>
                        <div class="pull-left detailarea">
                            <span class="textlabel"><strong>Load found at the time of site Verification :</strong></span>&nbsp;<span>
                                30 KVA</span></div>
                        <div class="pull-left detailarea">
                            <span class="textlabel"><strong>Days Pass :</strong></span>&nbsp;<span class="textlabel"
                                style="color: green;">1</span></div>
                        <div class="pull-left detailarea">
                            <span class="textlabel"><strong>Days Left :</strong></span>&nbsp;<span class="textlabel"
                                style="color: red;">29</span></div>
                    </div>
                    <div class="clearfix">
                    </div>
                    <div style="margin-left: 600px; margin-top: -14px;" class="pull-left">
                        <a class="btn btn-mini btn-danger no-radius" style="text-decoration: none; width: 100px;"
                            id="A2" href="PrintConnectionReport.aspx?RType=NewCon&amp;&amp;ID=5906">Print</a>

                        <a class="btn btn-mini btn-danger no-radius" style="text-decoration: none; width: 40px;"
                            onclick="return HistoryDetail(this);" href="javascript:void(0);" id="5906">History</a>

                        <a count="0" id="5906" href="javascript:void(0);" onclick="return GetLatestMessages(this);"
                            style="text-decoration: none; margin: top:5px;" class="btn btn-mini btn-danger no-radius">
                            Unread Messages <span style="color: green;">( 0 ) </span></a>
                    </div>
                    <div>
                    </div>
                </div>
                <div class="clearfix">
                </div>
            </div>
            <table class="table table-bordered table-condensed">
                <tbody>
                    <tr class="field-area">
                        <td>
                            <div class="heading-txt">
                                Activity Detail</div>
                            <div class="conndays-txt btn-info">
                                Time Line</div>
                            <div class="status-bar center btn-info">
                                Status</div>
                        </td>
                        <td>
                            <div class="heading-txt">
                                Submission of A&A Form Details</div>
                            <div class="conndays-txt">
                                (3 Days Left)</div>
                            <div class="status-bar progress-status btn-i">
                                <center>
                                    <div class="app_area center" id="5906">
                                        Approved
                                    </div>
                                </center>
                            </div>
                        </td>
                        <td>
                            <div class="heading-txt">
                                Fill Load Sanction Details</div>
                            <div class="conndays-txt">
                                (3 Days)</div>
                            <div class="status-bar pending-status">
                                <center>
                                    <div class="la_area" id="Div6">
                                        <a href="javascript:void(0);" uname="ANKUR SHARMA" regnum="490970338759" dir="5906"
                                            status="0" ceistatus="0" fenstatus="1" loadkvatype="KVA" loadkva="30" loadtype="KW"
                                            load="45" officename="A11(SDIV NO. 1)" class="updateStatus" officetype="3" onclick="return UpdateIssueAppFeeStatus(this);"
                                            id="A1">Pending </a>
                                    </div>
                                </center>
                            </div>
                        </td>
                        <td>
                            <div class="heading-txt">
                                Fill Demand Notice Details</div>
                            <div class="conndays-txt">
                                (4 Days)</div>
                            <div class="status-bar">
                                <center>
                                    <div class="dn_area" officetype="3" id="5906">
                                        Pending
                                    </div>
                                </center>
                            </div>
                        </td>
                        <td>
                            <div class="heading-txt">
                                Compliance of D.N
                            </div>
                            <div class="conndays-txt">
                                (2 Days)</div>
                            <div class="status-bar">
                                <center>
                                    <div class="dnv_area" officetype="3" id="5906">
                                        Pending
                                    </div>
                                </center>
                            </div>
                        </td>
                        <td>
                            <div class="heading-txt">
                                Verification of Test Report</div>
                            <div class="conndays-txt">
                                (3 Days)</div>
                            <div class="status-bar">
                                <center>
                                    <div class="trv_area" officetype="3" id="5906">
                                        Pending
                                    </div>
                                </center>
                            </div>
                        </td>
                        <td>
                            <div class="heading-txt">
                                Status For Field Exc. Work</div>
                            <div class="conndays-txt">
                                (5 Days)</div>
                            <div class="status-bar">
                                <center>
                                    <div class="fen_area" officetype="3" id="Div2">
                                        Pending
                                    </div>
                                </center>
                            </div>
                        </td>
                        <td>
                            <div class="heading-txt">
                                Detail of NOC from CEI</div>
                            <div class="conndays-txt">
                                (2 Days)</div>
                            <div class="status-bar">
                                <center>
                                    <div class="sco_area" officetype="3" id="Div4">
                                        Pending
                                    </div>
                                </center>
                            </div>
                        </td>
                        <td>
                            <div class="heading-txt">
                                Issue Service Connection Order
                            </div>
                            <div class="conndays-txt">
                                (3 Days)</div>
                            <div class="status-bar">
                                <center>
                                    <div class="sco_area" officetype="3" id="5906">
                                        Pending
                                    </div>
                                </center>
                            </div>
                        </td>
                        <td>
                            <div class="heading-txt">
                                Release Connection
                            </div>
                            <div class="conndays-txt">
                                (3 Days)</div>
                            <div class="status-bar">
                                <center>
                                    <div class="fwd_mp" id="5906">
                                        Pending
                                    </div>
                                </center>
                            </div>
                        </td>
                    </tr>
                </tbody>
            </table>
            <hr>--%>
            </div>
        </div>
    </div>
    <!-- Show Document Detail -->
    <div id="dvViewDocuments" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Verify Documents</span>
            </h4>
        </div>
        <div class="modal-body" id="dvModalBody">
            <div id="divDocsLoading" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 4px; position: absolute;">
                <img id="img1" style="margin-left: 350px;" src="bootstrap/img/Dashloader.gif" />
                <strong>loading....</strong>
            </div>
            <div id="divDocuments" style="margin-top: 20px;">
            </div>
        </div>
    </div>
    <!---------------------------------- Old Code --------------------------------->
    <!-- Show Document Detail -->
    <div id="dvShowDocuments" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Document Acceptance</span>
            </h4>
            <div class='pull-left' style='margin-left: 570px; margin-top: -35px;'>
                <a onclick="return DiscardApplicationFrom();" style='text-decoration: none; width: 131px;'
                    class='btn btn-small btn-danger no-radius'>Discard Connection</a></div>
            <div class='pull-left' style='margin-left: 735px; margin-top: -35px;'>
                <a  onclick="return EditApplicationFrom();" style='text-decoration: none; width: 100px;'
                    class='btn btn-small no-radius'>Edit Form</a></div>
        </div>
        <div class="modal-body" id="dvAppendChart" style="height: 350px;">
            <div id="dvdocLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 102px; position: absolute;">
                <img id="imgloader" style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
                <strong>loading....</strong>
            </div>
            <div id="dvSaveLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 290px; position: absolute;">
                <img id="img2" style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
                <strong>Saving....</strong>
            </div>
            <table id="tblInstructions" class="table table-bordered table-striped" width="100%">
                <tr>
                    <th>
                        Document Details
                    </th>
                    <th>
                        Approved & Rejected Documents
                    </th>
                </tr>
                <tbody>
                    <tr>
                        <td>
                            <a href="javascript:void(0)" style="text-decoration: none;" id="lnkdocDetails">List
                                of documents to be attached</a>
                        </td>
                        <td>
                            <a href="javascript:void(0)" style="text-decoration: none;" id="lnkApprovedDocuments">
                                Show Documents</a>
                        </td>
                    </tr>
                </tbody>
            </table>
            <div id="dvDocumentVerificationStatus">
                <div id="dvDocumentsVerify" style="margin-top: 20px;">
                    <div id="dvGetDocuments" style="height: 230px; overflow-y: auto;">
                    </div>
                    <div id="dvNotifyUser" style="margin-top: 10px; display: none;">
                        <table id="tblAcceptApplication" class="table table-bordered table-striped" width="100">
                            <tbody>
                                <tr>
                                    <td colspan="2">
                                        Remarks
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <textarea class="message" id="inpRemarks" onkeyup="return AlphaNumeric(this);" rows="2"
                                            style="width: 900px;" cols="30" maxlength="200"></textarea>
                                        <br />
                                        Remaining characters :<span class="countdown" style="color: Red;">200</span>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <%--<div id="dvBtnNofity">
                        <input type="button" id="btnNofiyUser" style="float: right; margin-bottom: 10px;"
                            class="commonbutton" value="Save" />
                    </div>--%>
                    </div>
                </div>
                <div style="margin-top: 20px;">
                    <input type="button" class="commonbutton" onclick="return VerifyDocument();" style="float: right;
                        display: none; margin-bottom: 20px;" value="Approve Document" id="inpBtnVerifyDocuments" />
                </div>
            </div>
            <div class="clearfix">
            </div>
            <%--<div id="dvIssueApplicationFee" style="margin-top: 20px;">
                <center>
                    <h4>
                        </b>Issue Application Fee<b></h4>
                </center>
                <table class="table table-bordered table-striped" width="100">
                    <tr>
                        <td>
                            Sr. No.
                        </td>
                        <td style="width: 450px;">
                            Item*
                        </td>
                        <td>
                            Amount (in Rs)
                        </td>
                    </tr>
                    <tr>
                        <td>
                            1.
                        </td>
                        <td>
                            Application Processing fee <span style="color: Red;" class="error">*</span>
                        </td>
                        <td>
                            <input type="text" class="IssAppFee two-digits" id="txtApplicaitonProcessingfee"
                                onfocus="AddRemove(this.value);" onblur="Calculate(this.value,this);" maxlength="16" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            2.
                        </td>
                        <td>
                            Consumption Security <span style="color: Red;" class="error">*</span>
                        </td>
                        <td>
                            <input type="text" class="IssAppFee two-digits" id="txtConsumption" onfocus="AddRemove(this.value);"
                                onblur="Calculate(this.value,this);" maxlength="16" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            3.
                        </td>
                        <td>
                            Meter security (if applicable)
                        </td>
                        <td>
                            <input type="text" class="IssAppFee two-digits" id="txtMeterSecurity" onfocus="AddRemove(this.value);"
                                onblur="Calculate(this.value,this);" maxlength="16" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            4.
                        </td>
                        <td>
                            Meter testing fee (if applicable)
                        </td>
                        <td>
                            <input type="text" class="IssAppFee two-digits" id="txtmeterTestingfee" onfocus="AddRemove(this.value);"
                                onblur="Calculate(this.value,this);" maxlength="16" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            5.
                        </td>
                        <td>
                            Applicable Service connection Charges as per HERC Regulation / Orders.<span style="color: Red;"
                                class="error">*</span>
                        </td>
                        <td>
                            <input type="text" class="IssAppFee two-digits" id="txtApplicationServiceConnection"
                                onfocus="AddRemove(this.value,this);" onblur="Calculate(this.value);" maxlength="16" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            6.
                        </td>
                        <td>
                            ACD Charges
                        </td>
                        <td>
                            <input type="text" class="IssAppFee two-digits" id="txtACDCharges" onfocus="AddRemove(this.value);"
                                onblur="Calculate(this.value,this);" maxlength="16" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            7.
                        </td>
                        <td>
                            Any other item.
                        </td>
                        <td>
                            <input type="text" class="IssAppFee two-digits" id="txtAnyOtherITem" onfocus="AddRemove(this.value);"
                                onblur="Calculate(this.value,this);" maxlength="16" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                        </td>
                        <td>
                            Total
                        </td>
                        <td>
                            <span id="total" style="color: Black;"></span>
                            <input type="hidden" id="hdnTOTAL" value="0" />
                        </td>
                    </tr>
                </table>
                <table>
                    <tr>
                        <td colspan="2">
                            Remarks
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <textarea class="message" id="txtIssueFeeRemarks" onkeyup="return AlphaNumeric(this);"
                                rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                            <br />
                            Remaining characters :<span class="countdown" style="color: Red;">200</span>
                        </td>
                    </tr>
                </table>
                <div>
                    <input type="button" id="btnIssueAppFee" style="float: right; margin-bottom: 10px;"
                        class="commonbutton" value="Issue Fee" onclick="return UpdateIssueApplicationFee();" />
                </div>
            </div>--%>
        </div>
    </div>
    <!-- Issue Application Fee -->
    <asp:Panel ID="pnlAppFee" runat="server">
        <div id="dvIssueAppFee" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i><span style="color: White;">Issue Application Fee</span>
                </h4>
                <div class='pull-left' style='margin-left: 570px; margin-top: -35px;'>
                    <a onclick="return DiscardApplicationFrom();" style='text-decoration: none; width: 131px;'
                        class='btn btn-small btn-danger no-radius dicardConnection'>Discard Connection</a></div>
                <div class='pull-left' style='margin-left: 735px; margin-top: -35px;'>
                    <a onclick="return EditApplicationFrom();" style='text-decoration: none; width: 100px;'
                        class='btn btn-small no-radius editForm'>Edit</a></div>
            </div>
            <div id="dvIssueFeeLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 102px; position: absolute; z-index: 100">
                <img id="img19" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
                <strong>saving....</strong>
            </div>
            <div class="modal-body" id="dvIssueFeeBody" style="height: 350px;">
                <div id="dvIssueApplicationFee" style="margin-top: 20px;">
                    <center>
                        <i class="icon-list"></i><span class="bolder">Document List</span>
                    </center>
                   
                   <%-- <table class="table table-bordered table-striped table-condensed" width="100%">
                        <tr>
                            <td>
                                <b>A&A form Number</b> <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" onkeyup="return AlphaNumeric(this);" class="nav-search-input-1"
                                    id="txtEFormNumber" maxlength="20" />
                            </td>
                            <td>
                                <b>Select Date of A&A form </b><span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" placeholder="DD-MM-YYYY" class="nav-search-input-1 datepicker clsDatePicker"
                                    readonly="readonly" id="txtDateOfEFormNumber" maxlength="10" />
                            </td>
                        </tr>
                    </table>--%>
                   <%-- <center>
                        <i class="icon-list"></i><span class="bolder">Document submitted by Applicant</span>
                    </center>--%>
                  <%--  <table id="tblDocumentSubmitted" class="table table-bordered table-striped table-condensed">
                        <thead>
                            <tr>
                                <td class="bolder">
                                    Sr. No.
                                </td>
                                <td class="bolder">
                                    Document Name
                                </td>
                                <td class="bolder">
                                    Document Detail
                                </td>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="bolder">
                                    1.
                                </td>
                                <td>
                                    <input type="text" id="txtDoc1" style="width: 180px;" class="alphanumeric nav-search-input-1 docname"
                                        maxlength="50" />
                                </td>
                                <td>
                                    <input type="text" id="txtDocDetail1" style="width: 180px;" class="alphanumeric nav-search-input-1 docdetail"
                                        maxlength="100" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    2.
                                </td>
                                <td>
                                    <input type="text" id="txtDoc2" style="width: 180px;" class="alphanumeric nav-search-input-1 docname"
                                        maxlength="50" />
                                </td>
                                <td>
                                    <input type="text" id="txtDocDetail2" style="width: 180px;" class="alphanumeric nav-search-input-1 docdetail"
                                        maxlength="100" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    3.
                                </td>
                                <td>
                                    <input type="text" id="txtDoc3" style="width: 180px;" class="alphanumeric nav-search-input-1 docname"
                                        maxlength="50" />
                                </td>
                                <td class="bolder">
                                    <input type="text" id="txtDocDetail3" style="width: 180px;" class="alphanumeric nav-search-input-1 docdetail"
                                        maxlength="100" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    4.
                                </td>
                                <td>
                                    <input type="text" id="txtDoc4" style="width: 180px;" class="alphanumeric nav-search-input-1 docname"
                                        maxlength="50" />
                                </td>
                                <td>
                                    <input type="text" id="txtDocDetail4" style="width: 180px;" class="alphanumeric nav-search-input-1 docdetail"
                                        maxlength="100" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    5.
                                </td>
                                <td>
                                    <input type="text" id="txtDoc5" style="width: 180px;" class="alphanumeric nav-search-input-1 docname"
                                        maxlength="50" />
                                </td>
                                <td>
                                    <input type="text" id="txtDocDetail5" style="width: 180px;" class="alphanumeric nav-search-input-1 docdetail"
                                        maxlength="100" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    6.
                                </td>
                                <td>
                                    <input type="text" id="txtDoc6" style="width: 180px;" style="width: 180px;" class="alphanumeric nav-search-input-1 docname"
                                        maxlength="50" />
                                </td>
                                <td>
                                    <input type="text" id="txtDocDetail6" style="width: 180px;" style="width: 180px;"
                                        class="alphanumeric nav-search-input-1 docdetail" maxlength="100" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    7.
                                </td>
                                <td>
                                    <input type="text" id="txtDoc7" style="width: 180px;" class="alphanumeric nav-search-input-1 docname"
                                        maxlength="50" />
                                </td>
                                <td>
                                    <input type="text" id="txtDocDetail7" style="width: 180px;" class="alphanumeric nav-search-input-1 docdetail"
                                        maxlength="100" />
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <center>
                        <i class="icon-list"></i><span class="bolder">Detail of Charges </span>
                    </center>
                    <table id="tblAppFee" class="table table-bordered table-striped table-condensed"
                        width="100">
                        <thead>
                            <tr>
                                <td class="bolder">
                                    Sr. No.
                                </td>
                                <td class="bolder" style="width: 450px;">
                                    Item*
                                </td>
                                <td class="bolder">
                                    Amount (in Rs)
                                </td>
                                <td class="bolder">
                                    Receipt No.
                                </td>
                                <td class="bolder">
                                    Receipt Date
                                </td>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="bolder">
                                    1.
                                </td>
                                <td class="bolder">
                                    Application Processing fee <span style="color: Red;" class="error">*</span>
                                </td>
                                <td>
                                    <input type="text" id="txtApplicaitonProcessingfee" class="nav-search-input-1 IssAppFee two-digits numbersOnly"
                                        style="width: 90px;" onfocus="AddRemove(this.value);" onblur="Calculate(this.value,this);"
                                        maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="txtAppReceiptNumber" class="nav-search-input-1 receiptno"
                                        onkeyup="return AlphaNumeric(this);" style="width: 90px;" maxlength="20" />
                                </td>
                                <td>
                                    <input type="text" id="txtAppReceiptDate" class="nav-search-input-1 datepicker" placeholder="DD-MM-YYYY"
                                        style="width: 120px;" maxlength="10" />
                                </td>
                            </tr>
                           
                            <tr>
                                <td class="bolder">
                                    2.
                                </td>
                                <td class="bolder">
                                    Meter security (if applicable)
                                </td>
                                <td>
                                    <input type="text" id="txtMeterSecurity" class="nav-search-input-1 IssAppFee two-digits numbersOnly"
                                        onfocus="AddRemove(this.value);" onblur="Calculate(this.value,this);" style="width: 90px;"
                                        maxlength="16" />
                                </td>
                                <td>
                                    <input id="txtMeterReceiptNo" type="text" class="nav-search-input-1 Receipt3 receiptno"
                                        onkeyup="return AlphaNumeric(this);" style="width: 90px;" maxlength="20" />
                                </td>
                                <td>
                                    <input id="txtMeterReceiptDate" type="text" class="nav-search-input-1 RptDate3 datepicker"
                                        placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    3.
                                </td>
                                <td class="bolder">
                                    Meter testing fee (if applicable)
                                </td>
                                <td>
                                    <input type="text" id="txtmeterTestingfee" class="nav-search-input-1 IssAppFee two-digits numbersOnly"
                                        style="width: 90px;" onfocus="AddRemove(this.value);" onblur="Calculate(this.value,this);"
                                        maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="txtMeterTestingReceiptNo" class="nav-search-input-1 Receipt4 receiptno"
                                        onkeyup="return AlphaNumeric(this);" style="width: 90px;" maxlength="20" />
                                </td>
                                <td>
                                    <input type="text" id="txtMeterTestingReceiptDate" class="nav-search-input-1 RptDate4 datepicker"
                                        placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    4.
                                </td>
                                <td class="bolder">
                                    Applicable Service connection Charges as per HERC Regulation / Orders
                                </td>
                                <td>
                                    <input type="text" id="txtApplicationServiceConnection" class="nav-search-input-1 IssAppFee two-digits numbersOnly"
                                        style="width: 90px;" onfocus="AddRemove(this.value);" onblur="Calculate(this.value,this);"
                                        maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="txtServiceReceiptNo" class="nav-search-input-1 Receipt5 receiptno"
                                        onkeyup="return AlphaNumeric(this);" style="width: 90px;" maxlength="20" />
                                </td>
                                <td>
                                    <input type="text" id="txtServiceReceiptDate" class="nav-search-input-1 RptDate5 datepicker"
                                        placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    5.
                                </td>
                                <td class="bolder">
                                    ACD Charges
                                </td>
                                <td>
                                    <input type="text" id="txtACDCharges" class="nav-search-input-1 IssAppFee two-digits  numbersOnly"
                                        style="width: 90px;" onfocus="AddRemove(this.value);" onblur="Calculate(this.value,this);"
                                        maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="txtACDReceiptNo" class="nav-search-input-1 Receipt6 receiptno"
                                        onkeyup="return AlphaNumeric(this);" style="width: 90px;" maxlength="20" />
                                </td>
                                <td>
                                    <input type="text" id="txtACDReceiptDate" class="nav-search-input-1 RptDate6 datepicker"
                                        placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    6.
                                </td>
                                <td class="bolder">
                                    Any other item.
                                </td>
                                <td>
                                    <input type="text" id="txtAnyOtherITem" class="nav-search-input-1 IssAppFee two-digits  numbersOnly"
                                        style="width: 90px;" onfocus="AddRemove(this.value);" onblur="Calculate(this.value,this);"
                                        maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="txtAnyReceiptNo" class="nav-search-input-1 Receipt7 receiptno"
                                        onkeyup="return AlphaNumeric(this);" style="width: 90px;" maxlength="20" />
                                </td>
                                <td>
                                    <input type="text" id="txtAnyReceiptDate" class="nav-search-input-1 RptDate7 datepicker"
                                        placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                </td>
                                <td class="bolder">
                                    Total
                                </td>
                                <td class="bolder" colspan="3">
                                    <span id="total" style="color: Black;"></span>
                                    <input type="hidden" id="hdnTOTAL" value="0.00" />
                                </td>
                            </tr>
                        </tbody>
                    </table>--%>
                    <table class="table table-bordered table-striped table-condensed" width="100%">  
                    <tr>
                    <td>                                             
                        <asp:Image ID="Image2" BorderColor="lightgray" BorderWidth="3px" width="100px" height ="100px"  runat="server" AlternateText="Photo"  onclick="DisplayFullImage(this);"/>                            
                    </td>
                    <td>                     
                        <asp:Image ID="Image3" BorderColor="lightgray" BorderWidth="3px" width="100px" height ="100px"  runat="server" AlternateText="Signature" onclick="DisplayFullImage(this);"/>                            
                    </td>
                    <td>                     
                        <asp:Image ID="Image4" BorderColor="lightgray" BorderWidth="3px" width="100px" height ="100px"  runat="server" AlternateText="Owner Certificate" onclick="DisplayFullImage(this);"/>                            
                    </td>
                    <td>                     
                        <asp:Image ID="Image5" BorderColor="lightgray" BorderWidth="3px" width="100px" height ="100px"  runat="server" AlternateText="Itentity"  onclick="DisplayFullImage(this);"/>                            
                    </td>
                    </tr>
                    <tr>
                            <td class="bolder" colspan="2">
                                Application Fee :
                            </td>
                            <td>
                            <label id="lblApplicaitonFee" >NA</label>
                            </td>
                        </tr>  
                    <tr>
                            <td class="bolder" colspan="2">
                                Site Visit Date :
                            </td>
                            <td>
                            <input type="text" placeholder="DD-MM-YYYY" class="nav-search-input-1 datepicker clsDatePicker"
                                    readonly="readonly" id="txtSiteVisitdate" maxlength="10" />
                            </td>
                        </tr>                 
                        <tr>
                            <td class="bolder" colspan="4">
                                Remarks
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4">
                                <textarea class="message" id="txtIssueFeeRemarks" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 890px;" cols="30" maxlength="200"></textarea>
                                <br />
                                <b>Remaining characters :</b><span class="countdown" style="color: Red;">200</span>
                            </td>
                        </tr>
                    </table>
                    <div>
                        <input type="button" id="btnIssueAppFee" style="float: right; margin-bottom: 10px;"
                            class="commonbutton" value="Save" onclick="return UpdateIssueApplicationFee();" />
                    </div>
                </div>
            </div>
        </div>
    </asp:Panel>
    <!-- Show Application Approval Popup -->
    <div id="dvApproveModal" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Fill Load Sanction Details</span>
            </h4>
        </div>
        <div id="dvApproveLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 102px; position: absolute; z-index: 100">
            <img id="img3" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvApproveModalBody">
            <i class="icon-list"></i><span id="spanCompulsory" class="bolder red">Fields marked
                with * sign are compulsory to fill.</span>
            <div id="dvDetailApproveData" style="margin-top: 10px;">
                <table id="tblApplicationStatus" class="table table-bordered table-striped table-condensed"
                    width="100">
                    <tbody>
                        <tr>
                            <td class="bolder">
                                Load Sanctioned
                            </td>
                            <td>
                                <input type="text" id="txtLoadApproved" class="nav-search-input-1 OnlyNumbers" maxlength="4" />&nbsp;&nbsp;<span
                                    id="spnLaodKW"></span>
                            </td>
                            <td class="bolder">
                                Contract Demand Sanctioned
                            </td>
                            <td>
                                <input type="text" id="txtLoadApprovedKVA" class="nav-search-input-1 OnlyNumbers"
                                    maxlength="4" />&nbsp;&nbsp;<span id="spnLoadKVA"></span>
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                Date of Load Sanctioned <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="txtDateLoadSanctioned" maxlength="10" class="nav-search-input-1 datepicker"
                                    placeholder="DD-MM-YYYY" />
                            </td>
                            <td class="bolder">
                              Voltage Level <%-- Load Sanctioned by [ SDO /XEN/SE/CE /Director/WTD/BOD]--%>
                            </td>
                            <td> <select id="ddlVoltageSupplyReq" tabindex="46">
                                            
                                            <option value="0">LT</option>
                                            <option value="1">11 KV</option>
                                            <option value="2">33 KV</option>
                                            <option value="3">Above 33 KV</option>
                                            
                                        </select>
                               <%-- <select id="ddlSanctionedBy">
                                    <option value="SDO">SDO</option>
                                    <option value="XEN">XEN</option>
                                    <option value="SE">SE</option>
                                    <option value="CE">CE</option>
                                    <option value="DIRECTOR">DIRECTOR</option>
                                    <option value="WTD">WTD</option>
                                    <option value="BOD">BOD</option>
                                </select>--%>
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                Name of Sub-station
                            </td>
                            <td>
                                <input type="text" id="txtNameOfSubstation" class="nav-search-input-1 alphanumeric"
                                    maxlength="30" />
                            </td>
                            <td class="bolder">
                                Name of 11 KV Fedeer
                            </td>
                            <td>
                                <input type="text" id="txtNameOfFeeder" class="nav-search-input-1 alphanumeric" maxlength="30" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                Type of Fedeer
                            </td>
                            <td>
                                <select id="ddlTypeOfFeeder">
                                    <option value="Urban">Urban</option>
                                    <option value="Mix Urban">Mix Urban</option>
                                    <option value="RDS">RDS</option>
                                    <option value="AP">AP</option>
                                    <option value="Independent">Independent</option>
                                    <option value="Industrial">Industrial</option>
                                </select>
                            </td>
                            <td class="bolder">
                                Name of Distribution Transformer
                            </td>
                            <td>
                                <input type="text" id="txtDistributionTransformer" class="nav-search-input-1 alphanumeric"
                                    maxlength="30" />
                            </td>
                        </tr>
                        <tr class="success">
                            <td class="bolder" colspan="2">
                                Status
                            </td>
                            <td align="center" colspan="2">
                                <select id="ddlProgressStatus" class="btn-info">
                                    <option value="1">Pending</option>
                                    <option value="2">Accept</option>
                                    <option value="3">Reject</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder" colspan="4">
                                Remarks
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4">
                                <textarea class="message" id="inpRemarksDetail" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                <br />
                                Remaining characters :<span class="countdown" style="color: Red;">200</span>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div>
                    <input type="button" id="btnUpdateDetail" style="float: right;" class="commonbutton"
                        value="Save" onclick="return UpdateLoadApproveStatus();" />
                </div>
            </div>
        </div>
    </div>
    <!--  IssueDemand Notice  [LoadApproved] -->
    <div id="dvDemandNotice" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Issue Demand Notice</span>
            </h4>
        </div>
        <div id="dvDNLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 128px; position: absolute; z-index: 100;">
            <img id="img10" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvDNBody" style="max-height: 350px;">
            <div id="dvDNDetail" style="margin-top: 20px;">
                <div id="dvDetailDN">
                    <table id="tblWrokRequired" class="table table-bordered table-striped table-condensed"
                        width="100">
                        <tbody>
                           <%-- <tr id="htWorkRequired" class="success">
                                <td class="bolder">
                                    Field Execution Required (Yes / No)
                                </td>
                                <td>
                                    <select id="ddlFieldExecution" class="btn-info">
                                        <option value="1">Yes</option>
                                        <option value="2">No</option>
                                    </select>
                                </td>
                            </tr>--%>
                            <tr class="success">
                                <td class="bolder">
                                    Department Execution Of Work (Yes / No)
                                </td>
                                <td>
                                   <%-- <select id="ddlSelfExecutionOfWork" class="btn-info">
                                        <option value="1">Yes</option>
                                        <option value="0">No</option>
                                    </select>--%>
                                     <select id="ddlDepartmentExecutionOfWork" class="btn-info">
                                        <option value="0">No</option>
                                        <option value="1">Yes</option>                                        
                                    </select>
                                </td>
                            </tr>
                            <tr class="success">
                                <td class="bolder">
                                    Additional Service Connection Charges (Yes / No)
                                </td>
                                <td>
                                   <%-- <select id="ddlSelfExecutionOfWork" class="btn-info">
                                        <option value="1">Yes</option>
                                        <option value="0">No</option>
                                    </select>--%>
                                     <select id="ddlAdditionalServiceConnection" class="btn-info">
                                        <option value="0">No</option>
                                        <option value="1">Yes</option>                                        
                                    </select>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    
                   <div id="dvEquipment" style="display:none;" >
                   <h4 class="smaller center">
                        <i class="icon-list"></i><span class="bolder">Estimate Of Release Connection</span>
                    </h4>
                       <table id="tblEquipmentDetail " class="table table-bordered table-striped table-condensed"  width="100">
                       <thead>
                        <tr>
                       <th class="bolder">
                                    Sr. No.
                                </th>
                                <th class="bolder">
                                    Particular Of Work
                                </th>
                                <th class="bolder">
                                    Unit
                                </th>
                                <th class="bolder">
                                    Qty.
                                </th>
                                <th class="bolder">
                                    Estimated Cost [Rs] [Material + Labour
                                </th>
                                </tr>
                       </thead>
                       <tbody>
                        <tr>
                                <td class="bolder">
                                    1.
                                </td>
                                <td class="bolder">
                                    Providing service Line 
                                </td>
                                <td>
                                    <input type="text" id="inpUnit1" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpQty1" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpCost1" class="nav-search-input-1" onfocus="AddRemoveCost(this.value);" onblur="CalculateCost(this.value,this);" maxlength="16" />
                                    <input type="hidden" id="hdnCost" value="0.00" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    2.
                                </td>
                                <td class="bolder">
                                    Erection of New HT/LT Lines 
                                </td>
                                <td>
                                    <input type="text" id="inpUnit2" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpQty2" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpCost2" class="nav-search-input-1" onfocus="AddRemoveCost(this.value);" onblur="CalculateCost(this.value,this);" maxlength="16" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    3.
                                </td>
                                <td class="bolder">
                                    Erection of New DT 
                                </td>
                                <td>
                                    <input type="text" id="inpUnit3" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpQty3" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpCost3" class="nav-search-input-1" onfocus="AddRemoveCost(this.value);" onblur="CalculateCost(this.value,this);" maxlength="16" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    4.
                                </td>
                                <td class="bolder">
                                    Augmentation of Existing DT 
                                </td>
                                <td>
                                    <input type="text" id="inpUnit4" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpQty4" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpCost4" class="nav-search-input-1" onfocus="AddRemoveCost(this.value);" onblur="CalculateCost(this.value,this);" maxlength="16" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    5.
                                </td>
                                <td class="bolder">
                                    Erection  of new Sub-station 
                                </td>
                                <td>
                                    <input type="text" id="inpUnit5" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpQty5" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpCost5" onfocus="AddRemoveCost(this.value);" onblur="CalculateCost(this.value,this);" class="nav-search-input-1" maxlength="16" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    6.
                                </td>
                                <td class="bolder">
                                    Providing Circuit breaker and controlling equipment at sub-stations 
                                </td>
                                <td>
                                    <input type="text" id="inpUnit6" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpQty6" class="nav-search-input-1" maxlength="16" />
                                </td>
                                <td>
                                    <input type="text" id="inpCost6" class="nav-search-input-1" onfocus="AddRemoveCost(this.value);" onblur="CalculateCost(this.value,this);" maxlength="16" />
                                </td>
                            </tr>
                       </tbody>
                       </table>
                        <table id="tblEstimate" class="table table-bordered table-striped table-condensed" width="100">
                        <thead>
                            <tr>
                                <td class="bolder">
                                    1.
                                </td>
                                <td class="bolder">
                                    Equipment No
                                </td>
                                <td class="bolder">
                                    <input type="text" id="inpEquipmentNo" class="nav-search-input-1 numbersOnly" maxlength="16"  />
                                </td>
                            </tr>
                            <tr>
                            <td>
                            2.
                            </td>
                            <td class="bolder">Estimated Sanction BY</td>
                            <td>
                            <input type="text" id="inpEstimatedSanctionBY" class="nav-search-input-1" maxlength="16"  />
                            </td>
                            </tr>
                            <tr>
                            <td>
                            3.
                            </td>
                            <td class="bolder">Date of Sanction of Estimate</td>
                            <td>
                            <input type="text" id="inpDateOfSanctionEstimate" placeholder="dd-mm-yyy" class="nav-search-input-1 datepicker" maxlength="10"  />
                            </td>
                            </tr>
                       </table>
                       </div>
                       <div style="clear:both;" ></div>
                    <h4 class="smaller center">
                        <i class="icon-list"></i><span class="bolder">Amount /Test Report /Equipment to be Deposited</span>
                    </h4>
                    <table id="tblEquipmentDeposited " class="table table-bordered table-striped table-condensed"
                        width="100">
                        <thead>
                            <tr>
                                <th class="bolder">
                                    Sr. No.
                                </th>
                                <th class="bolder">
                                    Equipment
                                </th>
                                <th class="bolder">
                                    Amount
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="bolder">
                                    1.
                                </td>
                                <td class="bolder">
                                    Service Connection Charges /Estimated Cost
                                </td>
                                <td>
                                    <input type="text" id="txtServiceChargesIDN" class="nav-search-input-1 two-digits numbersOnly"
                                        maxlength="16" onfocus="AddRemoveDN(this.value);" onblur="CalculateDN(this.value,this);" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    2.
                                </td>
                                <td class="bolder">
                                    Meter Security/Meter cost
                                </td>
                                <td>
                                    <input type="text" id="txtMeterSecurityIDN" class="nav-search-input-1 two-digits numbersOnly"
                                        maxlength="16" onfocus="AddRemoveDN(this.value);" onblur="CalculateDN(this.value,this);" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    3.
                                </td>
                                <td class="bolder">
                                    Meter Cup Board Charges
                                </td>
                                <td>
                                    <input type="text" id="txtCupBoardCharges" class="nav-search-input-1 two-digits numbersOnly"
                                        maxlength="16" onfocus="AddRemoveDN(this.value);" onblur="CalculateDN(this.value,this);" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    4.
                                </td>
                                <td class="bolder">
                                    Meter Testing Charges
                                </td>
                                <td>
                                    <input type="text" id="txtMtrChargesIDN" class="nav-search-input-1 two-digits numbersOnly" maxlength="16"
                                        onfocus="AddRemoveDN(this.value);" onblur="CalculateDN(this.value,this);" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    5.
                                </td>
                                <td class="bolder">
                                    ACD charges
                                </td>
                                <td>
                                    <input type="text" id="txtACDChargesIDN" class="nav-search-input-1 two-digits numbersOnly" maxlength="16"
                                        onfocus="AddRemoveDN(this.value);" onblur="CalculateDN(this.value,this);" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    6.
                                </td>
                                <td class="bolder">
                                    Additional Service Connection charges
                                </td>
                                <td>
                                    <input type="text" id="txtAdditionalServiceConnectionCharges" class="nav-search-input-1 two-digits numbersOnly" maxlength="16"
                                        onfocus="AddRemoveDN(this.value);" onblur="CalculateDN(this.value,this);" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    7.
                                </td>
                                <td class="bolder">
                                    Estimated Cost  for release of connection
                                </td>
                                <td>
                                    <input type="text" id="txtEstimateCostForReleaseConnection" class="nav-search-input-1 two-digits numbersOnly" maxlength="16"
                                        onfocus="AddRemoveDN(this.value);" onblur="CalculateDN(this.value,this);" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    8.
                                </td>
                                <td class="bolder">
                                    Charges for the inspection of installation by CEI
                                </td>
                                <td>
                                    <input type="text" id="txtChargesfortheinspectionofinstallationbyCEI" class="nav-search-input-1 two-digits numbersOnly" maxlength="16"
                                        onfocus="AddRemoveDN(this.value);" onblur="CalculateDN(this.value,this);" />
                                </td>
                            </tr>                            
                            <tr>
                                <td class="bolder">
                                    9.
                                </td>
                                <td class="bolder">
                                    Supervision charges
                                </td>
                                <td>
                                    <input type="text" id="txtSupervisionChargesIDN" class="nav-search-input-1 two-digits numbersOnly"
                                        maxlength="16" onfocus="AddRemoveDN(this.value);" onblur="CalculateDN(this.value,this);" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    10.
                                </td>
                                <td class="bolder">
                                    Other charges (if any)
                                </td>
                                <td>
                                    <input type="text" id="txtOtherChargesIDN" class="nav-search-input-1 two-digits numbersOnly"
                                        maxlength="16" onfocus="AddRemoveDN(this.value);" onblur="CalculateDN(this.value,this);" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    11.
                                </td>
                                <td class="bolder">
                                    Test report from licensed contractor for connection greater than 20 KW
                                </td>
                                <td>
                                    <label id="lblTestReport">NA</label>
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    12.
                                </td>
                                <td class="bolder">
                                   Self certification of connected load for connections upto 20 KW
                                </td>
                                <td>
                                    <label id="lblSelfCertification">NA</label>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                  
                    <table id="tblDemandNotice" class="table table-bordered table-striped table-condensed"
                        width="100">
                        <tbody>
                            <tr>
                                <td class="bolder">
                                    Total Demand Notice Amount
                                </td>
                                <td>
                                    <input type="text" id="txtDNAmount" class="nav-search-input-1 two-digits" maxlength="16" />
                                    <input type="hidden" id="hdnTotalDNAmount" value="0.00" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    Demand Notice Number <span class="red">*</span>
                                </td>
                                <td>
                                    <input type="text" id="txtDNNumber" class="nav-search-input-1 numbersOnly" maxlength="16" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    Date of Issue of Demand Notice <span class="red">*</span>
                                </td>
                                <td>
                                    <input type="text" id="txtDNIssueDate" placeholder="dd-mm-yyy" class="nav-search-input-1 datepicker"
                                        maxlength="10" />
                                </td>
                            </tr>
                            <%--<tr>
                                <td>
                                    Charges /Documents/ equipment to be submitted by the applicant
                                </td>
                                <td>
                                    <select id="ddlChargesSubmit">
                                        <option value="Yes">Yes</option>
                                        <option value="No">No</option>
                                    </select>
                                </td>
                            </tr>--%>
                            <tr>
                                <td class="bolder" colspan="2">
                                    Remarks
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <%--<input type="text" id="txtDNRemarks" onkeyup="return AlphaNumeric(this);" maxlength="200" />--%>
                                    <textarea class="message" id="txtDNRemarks" onkeyup="return AlphaNumeric(this);"
                                        rows="2" style="width: 880px;" cols="30" maxlength="200"></textarea>
                                    <br />
                                    <b>Remaining characters :</b><span class="bolder countdown" style="color: Red;">200</span>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <div>
                    <input type="button" id="btnDNUpdate" style="float: right; margin-bottom: 10px;"
                        class="commonbutton" value="Save" onclick="return UpdateDemandNotice();" />
                </div>
            </div>
        </div>
    </div>
    <!-- Demand Notice Payment Verification -->
    <div id="dvDemandNoticePmtVeri" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Compliance of Demand Notice
                </span>
            </h4>
        </div>
        <div id="dvPaymentVeriLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 102px; position: absolute; z-index: 100">
            <img id="img13" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>loading....</strong>
        </div>
        <div id="dvDNPVLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 102px; position: absolute; z-index: 100">
            <img id="img14" style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
            <strong>Saving....</strong>
        </div>
        <div class="modal-body" id="dvPMBody">
            <div id="dvGetDNPaymentForVerification" style="margin-top: 20px;">
            </div>
            <div id="dvGetIssuedDemandNotice" style="margin-top: 20px;">
            </div>
            <table id="tblComplianceDetail" class="table table-bordered table-striped table-condensed"
                width="100%" style="margin-top: 20px;">
                <tbody>
                    <tr class="success">
                        <td class="bolder">
                            Field Execution Reqired (Yes / No)
                        </td>
                        <td>
                            <select id="ddlFeildExeRequied" class="btn-gray">
                                <option value="1">Yes</option>
                                <option value="2">No</option>
                            </select>
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder">
                            Option For Applicant for Self Execution (Yes / No)
                        </td>
                        <td>
                            <select id="ddlSelfExecution" class="btn-gray">
                                <option value="1">Yes</option>
                                <option value="0">No</option>
                            </select>
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder">
                            Supply Of Meter And Meter Equipment
                        </td>
                        <td>
                            <select id="ddlSupplyMtrEquipment">
                                <option value="1">Yes</option>
                                <option value="2">No</option>
                            </select>
                        </td>
                    </tr>
                </tbody>
            </table>
            <div id="dvFieldWorkDetail">
                <h4 class="smaller center">
                    <i class="icon-list"></i><span class="bolder">Amount /Test Report /Equipment Deposited</span>
                </h4>
                <table id="tblFEWorkDetail" class="table table-bordered table-striped table-condensed"
                    width="100">
                    <thead>
                        <tr>
                            <td class="bolder">
                                Sr. No.
                            </td>
                            <td class="bolder" style="width: 450px;">
                                Item*
                            </td>
                            <td class="bolder">
                                Amount (in Rs)
                            </td>
                            <td class="bolder">
                                Receipt No.
                            </td>
                            <td class="bolder">
                                Receipt Date
                            </td>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td class="bolder">
                                1.
                            </td>
                            <td class="bolder">
                                Service Connection Charges /Estimated Cost
                            </td>
                            <td>
                                <input type="text" itemno="1" id="txtSCChargesCDN" class="nav-search-input-1 two-digits amount numbersOnly"
                                    style="width: 90px;" maxlength="16" />
                            </td>
                            <td>
                                <input type="text" id="txtSCReceiptCDN" class="nav-search-input-1 receiptno" onkeyup="return AlphaNumeric(this);"
                                    style="width: 90px;" maxlength="20" />
                            </td>
                            <td>
                                <input type="text" id="txtSCReceiptDateCDN" class="nav-search-input-1 datepicker receiptdate"
                                    placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                2.
                            </td>
                            <td class="bolder">
                                Meter Security / Meter Cost
                            </td>
                            <td>
                                <input type="text" itemno="2" id="txtMtrSecurityCDN" class="nav-search-input-1 two-digits amount numbersOnly"
                                    style="width: 90px;" maxlength="16" />
                            </td>
                            <td>
                                <input type="text" id="txtMSReceiptCDN" class="nav-search-input-1 receiptno" onkeyup="return AlphaNumeric(this);"
                                    style="width: 90px;" maxlength="20" />
                            </td>
                            <td>
                                <input type="text" id="txtMSReceiptDateCDN" class="nav-search-input-1 datepicker receiptdate"
                                    placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                3.
                            </td>
                            <td class="bolder">
                                Meter Testing Charges
                            </td>
                            <td>
                                <input type="text" itemno="3" id="txtMtrTestCDN" class="nav-search-input-1 two-digits amount numbersOnly"
                                    style="width: 90px;" maxlength="16" />
                            </td>
                            <td>
                                <input type="text" id="txtMtrTestReceptCDN" class="nav-search-input-1 receiptno"
                                    onkeyup="return AlphaNumeric(this);" style="width: 90px;" maxlength="20" />
                            </td>
                            <td>
                                <input type="text" id="txtMtrTestReceiptDateCDN" class="nav-search-input-1 datepicker receiptdate"
                                    placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                4.
                            </td>
                            <td class="bolder">
                                ACD charges
                            </td>
                            <td>
                                <input type="text" itemno="4" id="txtACDChargesCDN" class="nav-search-input-1 two-digits amount numbersOnly"
                                    style="width: 90px;" maxlength="16" />
                            </td>
                            <td>
                                <input type="text" id="txtACDReceiptCDN" class="nav-search-input-1 receiptno" onkeyup="return AlphaNumeric(this);"
                                    style="width: 90px;" maxlength="20" />
                            </td>
                            <td>
                                <input type="text" id="txtACDReceiptDateCDN" class="nav-search-input-1 datepicker receiptdate"
                                    placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                5.
                            </td>
                            <td class="bolder">
                                Supervision Charges
                            </td>
                            <td>
                                <input type="text" itemno="5" id="txtSuperChargesCDN" class="nav-search-input-1 two-digits amount numbersOnly"
                                    style="width: 90px;" maxlength="16" />
                            </td>
                            <td>
                                <input type="text" id="txtSuperReceiptCDN" class="nav-search-input-1 receiptno" onkeyup="return AlphaNumeric(this);"
                                    style="width: 90px;" maxlength="20" />
                            </td>
                            <td>
                                <input type="text" id="txtSuperReceiptDateCDN" class="nav-search-input-1 datepicker receiptdate"
                                    placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <div id="dvMeterEquipmentDetail">
                <h4 class="smaller center">
                    <i class="icon-list"></i><span class="bolder">Details of Meter and Meter equipment
                    </span>
                </h4>
                <table id="tblMeterEquipDetail" class="table table-bordered table-striped table-condensed"
                    width="100%" style="margin-top: 20px;">
                    <tbody>
                        <tr>
                            <td class="bolder">
                                Test Report Submitted
                            </td>
                            <td colspan="3">
                                <select id="ddlTestReport">
                                    <option value="1">Yes</option>
                                    <option value="2">No</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                Name of License / Contractor
                            </td>
                            <td>
                                <input type="text" id="txtContratcorName" class="nav-search-input-1 alphanumeric"
                                    maxlength="30" />
                            </td>
                            <td class="bolder">
                                Date Of Test Report (dd-mm-yyyy) <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="txtTestReportDate" placeholder="DD-MM-YYYY" class="nav-search-input-1 datepicker" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <table id="tblDNPayVeri" class="table table-bordered table-striped table-condensed"
                width="100%" style="margin-top: 20px;">
                <tbody>
                    <tr class="success">
                        <td class="bolder">
                            Application Status
                        </td>
                        <td align="center">
                            <select id="ddlPMVProgressStatus" class="btn-info">
                                <option value="2">Accept</option>
                                <option value="3">Reject</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td class="bolder">
                            Date Of Complete Compliance Of Demand Notice (dd-mm-yyyy) <span class="red">*</span>
                        </td>
                        <td>
                            <input type="text" id="txtDateOfCompliance" placeholder="DD-MM-YYYY" class="nav-search-input-1 datepicker" />
                        </td>
                    </tr>
                    <tr>
                        <td class="bolder" colspan="2">
                            Remarks
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <textarea class="message" id="txtDNPaymentRemarks" onkeyup="return AlphaNumeric(this);"
                                rows="2" style="width: 900px;" cols="30" maxlength="200"></textarea>
                            <br />
                            <b>Remaining characters :</b><span class="bolder countdown" style="color: Red;">200</span>
                        </td>
                    </tr>
                </tbody>
            </table>
            <div>
                <input type="button" id="btnPaymentVerification" style="float: right; margin-bottom: 10px;"
                    class="commonbutton" value="Save" onclick="return DNPaymentVerification();" />
            </div>
        </div>
    </div>
    <!-- Upload Demand Notice -->
    <div id="dvUploadDemandNotice" class="modal hide fade" tabindex="-1" role="dialog"
        style="height: 445px;" aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Demand Notice</span>
            </h4>
        </div>
        <div id="dvDemandSaving" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 280px; position: absolute; z-index: 50;">
            <img id="img16" style="margin-left: 350px;" src="../bootstrap/img/loading.gif" />
            <strong>saving....</strong>
        </div>
        <div id="dvDemandLoading" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 240px; position: absolute; z-index: 50;">
            <img id="imgload" style="margin-left: 350px;" src="../bootstrap/img/loading.gif" />
            <strong>loading....</strong>
        </div>
        <h4 style="text-align: center;" class="smaller lighter green">
            <i class="icon-list alert-success"></i><span style="color: Green">Instruction </span>
        </h4>
        <p style="margin: 10px; font-family: Arial Verdana sans-serif; font-size: 14px; color: Green;
            font-weight: bold;">
            Please fill the correct information of date of issue ,Demand notice number and demand
            notice file. Otherwise form will be rejected.</p>
        <div style="margin-top: 10px;" id="dvDetail">
            <div class="modal-body" id="dvDemandBody" style="max-height: 265px;">
                <div id="dvGetDemandNotice" style="margin: 5px;">
                </div>
                <table id="tblUploadDemandNotice" class="table table-bordered table-striped" width="100">
                    <tbody>
                        <tr>
                            <td align="center">
                                Amount
                            </td>
                            <td align="center">
                                <input type="text" id="txtDemandNoticeAmount" class="two-digits" onkeyup="format(this);"
                                    maxlength="10" />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Upload Demand Notice:
                            </td>
                            <td>
                                <input type="file" name="DemandNotice" id="inpDemandNoticeFile" onchange="return  GetImagesByType(this);" />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Demand Notice:
                            </td>
                            <td>
                                <img id="imgDemandNoticePic" width="50" height="50" style="height: 50px; width: 50px;" />
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div style="margin-top: 40px;">
                    <input type="button" id="btnPayDemandNotice" style="float: right;" class="commonbutton"
                        value="Upload Demand Notice" onclick="return SaveDemandNoticeDetailBySDO();" />
                </div>
            </div>
        </div>
    </div>
    <!-- Show Fee Approval Popup Detail -->
    <div id="dvFeeApprovalModal" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Fee Approval</span>
            </h4>
            <div class='pull-left' style='margin-left: 570px; margin-top: -35px;'>
                <a onclick="return DiscardApplicationFrom();" style='text-decoration: none; width: 131px;'
                    class='btn btn-small btn-danger no-radius'>Discard Connection</a></div>
            <div class='pull-left' style='margin-left: 735px; margin-top: -35px;'>
                <a onclick="return EditApplicationFrom();" style='text-decoration: none; width: 100px;'
                    class='btn btn-small no-radius'>Edit</a></div>
        </div>
        <div class="modal-body" id="dvFeeApprovalModalBody" style="max-height: 350px;">
            <div id="dvAppFeeLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 102px; position: absolute;">
                <img id="img12" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
                <strong>loading....</strong>
            </div>
            <div id="dvfeeloader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 80px; position: absolute;">
                <img id="imgFeeLoader" style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
                <strong>saving....</strong>
            </div>
            <div id="dvFeeDetail" style="margin-top: 20px;">
                <div id="dvFeeApprovalCheck" style="margin-top: 10px;">
                </div>
                <div id="dvUpdateFeeStatus" style="margin-top: 10px; display: block;">
                    <table id="tblFeeStatus" class="table table-bordered table-striped">
                        <tbody>
                            <tr>
                                <td align="center">
                                    Status
                                </td>
                                <td align="center">
                                    <select id="ddlFeeStatus">
                                        <option value="1">Pending</option>
                                        <option value="2">Accept</option>
                                        <option value="3">Reject</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Application Number
                                </td>
                                <td>
                                    <input type="text" id="inpApplicationNumber" onkeyup="return AlphaNumeric(this);"
                                        maxlength="20" />
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    Remarks
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <textarea class="message" id="inpFeeRemarks" onkeyup="return AlphaNumeric(this);"
                                        rows="2" style="width: 900px;" cols="30" maxlength="200"></textarea>
                                    <br />
                                    Remaining characters :<span class="countdown" style="color: Red;">200</span>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div id="Div8">
                        <input type="button" id="btnFeeUpdateStatus" style="float: right; margin-bottom: 10px;"
                            class="commonbutton" value="Save" />
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Document Detail -->
    <div id="dvDocumentDetailInstrucitons" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Document Details</span>
            </h4>
        </div>
        <div class="modal-body" id="dvModalBodyDocDetail">
            <div id="dvDocumentsLimit" style="margin-top: 20px;">
                <h4 style="text-align: center;" class="smaller lighter green">
                    <i class="icon-list alert-success"></i><span style="color: Green">List of documents
                        to be attached: - </span>
                </h4>
                <p>
                    List of documents to be attached with A&A Form (if required, Specimen of indemnity
                    bond and resolution is available at SDO office)</p>
                <p>
                    1. Copy of registration deed/ Municipal or Panchayat Tax Assessment Notice/ Allotment
                    letter by HUDA/HSIDC/ Lease Deed / Rent Receipt.</p>
                <p>
                    2. Consent of landlord or Indemnity Bond if consent of landlord not available, in
                    case of tenant seeking connection.</p>
                <p>
                    3. General power of attorney in favor of signatory, in case of joint ownership &
                    partnership firms; Certified true copy of the resolution, authorizing the signatory
                    to deal with the UHBVN, passed by the Board of Directors, in case of companies (as
                    applicable).</p>
                <p>
                    4. Self attested photocopy of the partnership deed in case of partnership firms
                    / Memorandum & Article of association in case of companies (as applicable).</p>
                <p>
                    5. Copy of the Lay Out Plan of the factory premises showing proposed location of
                    meter & metering equipments i.e. meter & metering equipments should be located in
                    a separate room at the main entrance of the factory premises having direct access
                    from the main road.</p>
                <p>
                    6. No objection certificate from Haryana Water & Air Pollution Control Board (if
                    applicable)</p>
                <p>
                    7. Attested copy of any one of documents Ration Card No./Voter Identity Card No.
                    / Pan No. /Driving License No (Any one).
                </p>
            </div>
        </div>
    </div>
    <!-- Show All  Documents -->
    <div id="dvApprovedDocuments" class="modal hide fade" tabindex="-1" role="dialog"
        style="height: 500px !important;" aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Document's</span>
            </h4>
        </div>
        <div class="modal-body" id="dvBodyApprovedDocs">
            <div id="dvApprovedDocs" style="margin-top: 20px;">
            </div>
        </div>
    </div>
    <!-- LS SDO,Action,Circle Load Sanction Forward -->
    <div id="dvLoadSanction" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span id="spnHeadingLS" style="color: White;">Load Sanction</span>
            </h4>
        </div>
        <div id="dvLSLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 129px; position: absolute; z-index: 100">
            <img id="img7" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvModalBodyLS">
            <table id="tblLoadSanction" class="table table-bordered table-striped" width="100">
                <tbody>
                    <tr>
                        <td align="center">
                            Forward Load
                        </td>
                        <td align="center">
                            <select id="ddlLoadSanctionStatus">
                                <option value="2">Yes</option>
                                <option value="3">No</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            Remarks
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <textarea class="message" id="txtRemarksLS" onkeyup="return AlphaNumeric(this);"
                                rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                            <br />
                            Remaining characters :<span class="countdown" style="color: Red;">200</span>
                        </td>
                    </tr>
                </tbody>
            </table>
            <div>
                <input type="button" id="btnApproveLoad" style="float: right;" class="commonbutton"
                    value="Save" onclick="return ApproveLoadSanction();" />
            </div>
            <input type="hidden" id="hdnStatusLS" />
            <input type="hidden" id="hdnIdLS" />
            <input type="hidden" id="hdnMessageIdLS" />
        </div>
    </div>
    <!-- Show Application Status -->
    <!----------------------------------- Send Email ------------------------------>
    <div id="dvSendEmail" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Send Email</span>
            </h4>
        </div>
        <div id="dvEmailLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 4px; position: absolute; z-index: 50;">
            <img id="img4" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
            <strong>loading....</strong>
        </div>
        <div class="modal-body">
            <div id="dvEmailDetails" style="margin-top: -5px;">
                <table class="table table-bordered table-striped" width="100">
                    <tr>
                        <td>
                            Circle
                        </td>
                        <td>
                            <select id="ddlCircle" onchange="return BindSubDivision();">
                                <option value="0">--- Select some option ---</option>
                            </select>
                        </td>
                        <td>
                            Sub Division
                        </td>
                        <td>
                            <select id="ddlSubDivision">
                                <option value="0">--- Select some option ---</option>
                            </select>
                        </td>
                    </tr>
                </table>
                <table style="margin-top: 3px;" class="table table-bordered table-striped" width="100">
                    <tr>
                        <td>
                            To :
                        </td>
                        <td>
                            <input type="text" id="inpEmailId" disabled="disabled" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Subject :
                        </td>
                        <td>
                            <input type="text" id="inpSubject" style="width: 510px;" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            Description :
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <textarea id="inpDescription" class="message alphanumeric" rows="5" maxlength="100"
                                cols="10" style="width: 913px; height: 80px;"></textarea>
                            <br />
                            Remaining characters :<span class="countdown" style="color: Red;">200</span>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <input type="button" style="float: right;" id="btnSendEmail" class="sendEmail" value="Send Email" />
                        </td>
                    </tr>
                </table>
            </div>
        </div>
    </div>
    <!----------------------------------- Send SMS ------------------------------>
    <div id="dvSendSMS" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Send SMS</span>
            </h4>
        </div>
        <div id="dvSmsLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 4px; position: absolute; z-index: 50;">
            <img id="img5" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
            <strong>loading....</strong>
        </div>
        <div class="modal-body">
            <div id="dvSMSDetail" style="margin-top: 20px;">
                <table class="table table-bordered table-striped" width="100">
                    <tr>
                        <td>
                            Circle
                        </td>
                        <td>
                            <select id="ddlCircleSMS" onchange="return BindSubDivision();">
                                <option value="0">--- Select some option ---</option>
                            </select>
                        </td>
                        <td>
                            Sub Division
                        </td>
                        <td>
                            <select id="ddlSubDivisionSMS">
                                <option value="0">--- Select some option ---</option>
                            </select>
                        </td>
                    </tr>
                </table>
                <table style="margin-top: 10px;" class="table table-bordered table-striped" width="100">
                    <tr>
                        <td>
                            Mobile Number :
                        </td>
                        <td>
                            <input type="text" id="inpMobileNumber" disabled="disabled" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            Description :
                        </td>
                    </tr>
                    <tr>
                        <td colspan="10">
                            <textarea id="txtMessageDetail" rows="5" class="message alphanumeric" maxlength="100"
                                cols="10" style="width: 913px; height: 80px;"></textarea>
                            <br />
                            Remaining characters :<span class="countdown" style="color: Red;">200</span>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <input type="button" style="float: right;" id="btnSendSMS" style="width: 920px; height: 78px;"
                                class="sendEmail" value="Send SMS" />
                        </td>
                    </tr>
                </table>
            </div>
        </div>
    </div>
    <!-- Final Connection Approval Message SDO Install Meter -->
    <div id="dvMeterInstallApproval" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Connection Release</span><%--FWD to M&P--%>
            </h4>
        </div>
        <div id="dvFWDDetailLoading" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 4px; position: absolute; z-index: 50;">
            <img id="img22" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
            <strong>loading....</strong>
        </div>
        <div id="dvMeterInstallLoading" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 4px; position: absolute; z-index: 50;">
            <img id="img6" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvModalBodyApproval" style="height: 350px;">
            <div id="dvMpMaster" style="height: 200px; overflow-y: scroll;">
            </div>
            <div style="clear: both;">
            </div>
            <div id="dvFinalVerification" style="margin-top: 20px;">
                <table id="tblFinalApproval" class="table table-bordered table-striped" width="100">
                    <tbody>
                        <tr>
                            <td align="center">
                                Meter Installed
                            </td>
                            <td align="center">
                                <select id="ddlMeterInstallStatus" tabindex="1">
                                    <option value="2">Yes</option>
                                    <option value="3">No</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Meter Number
                            </td>
                            <td>
                                <input type="text" tabindex="2" class="alphanumeric" id="inpMeterNumber" maxlength="20" />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                Remarks
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <%--<td>
                                   <input type="text" tabindex="3" id="inpFinalRemarks" class="alphanumeric" maxlength="200" />
                                </td>--%>
                                <textarea class="message" id="inpMeterRemarks" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 900px;" cols="30" maxlength="200"></textarea>
                                <br />
                                Remaining characters :<span class="countdown" style="color: Red;">200</span>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <input type="button" style="float: right" tabindex="4" id="btnMeterInstall" class="commonbutton"
                                    onclick="return SDOInstallMeter();" value="Save" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <!-- Test Report Verification  -->
    <div id="dvTestRptVeriModal" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Verification of Test Report</span>
            </h4>
        </div>
        <div id="dvTRLoading" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 102px; position: absolute; z-index: 100">
            <img id="img15" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>loading....</strong>
        </div>
        <div id="dvTestRepLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 102px; position: absolute; z-index: 100">
            <img id="img8" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvTestBody">
            <div id="dvTestReportVerification">
            </div>
            <div id="dvTestReport" style="margin-top: 20px;">
                <table id="tblTestReport" class="table table-bordered table-striped" width="100">
                    <tbody>
                    <tr class="success">
                            <td class="bolder">
                                <span id="lblSelfExecutino" >Self Execution Report</span>
                            </td>
                        
                            <td>
                               <asp:Image ID="imgTestSelpReport" BorderColor="lightgray" BorderWidth="3px" width="100px" height ="100px"  runat="server" onclick="DisplayFullImage(this);"/>
                            </td>
                        </tr>

                        <tr class="success">
                            <td class="bolder">
                                Status
                            </td>
                            <td>
                                <select id="ddlVerifyTestReport" class="btn-info">
                                    <option value="2">Accept</option>
                                    <option value="3">Reject</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                Date of verification (dd-mm-yyyy) <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="txtTRVerificationDate" maxlength="10" class="nav-search-input-1 datepicker"
                                    placeholder="DD-MM-YYYY" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder" colspan="2">
                                Remarks
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <textarea class="message" id="txtReportRemarks" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                <br />
                                <b>Remaining characters :</b><span class="bolder countdown" style="color: Red;">200</span>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div>
                    <input type="button" id="btnVerifyTestReport" style="float: right;" class="commonbutton"
                        value="Save" onclick="return VerifyTestReport();" />
                </div>
            </div>
        </div>
    </div>
    <!-- Upload Test Report By SDO -->
    <div id="dvTestReportUploading" class="modal hide fade" tabindex="-1" role="dialog"
        style="height: 445px;" aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Upload Test Report</span>
            </h4>
        </div>
        <div id="dvTestReportSaveLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 240px; position: absolute; z-index: 50;">
            <img id="img17" style="margin-left: 350px;" src="../bootstrap/img/loading.gif" />
            <strong>saving....</strong>
        </div>
        <div id="dvTRUploading" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 240px; position: absolute; z-index: 50;">
            <img id="img18" style="margin-left: 350px;" src="../bootstrap/img/loading.gif" />
            <strong>uploading....</strong>
        </div>
        <h4 style="text-align: center;" class="smaller lighter green">
            <i class="icon-list alert-success"></i><span style="color: Green">Instruction </span>
        </h4>
        <p style="margin: 10px; font-family: Arial Verdana sans-serif; font-size: 14px; color: Green;
            font-weight: bold;">
            Please fill the correct information of date, test report. Otherwise form will be
            rejected.</p>
        <div style="margin-top: 10px;" id="dvTestReportDetail">
            <div class="modal-body" id="dvModalBodyTestReport">
                <table id="tblTestReportUploading" class="table table-bordered table-striped" width="100">
                    <tbody>
                        <tr>
                            <td>
                                Upload Test Report:
                            </td>
                            <td>
                                <input type="file" id="inpFileTestReport" name="TestReport" onchange="return   GetImagesByType(this);" />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Test Report:
                            </td>
                            <td>
                                <img id="imgTestReport" width="50" height="50" style="height: 50px; width: 50px;" />
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div style="margin-top: 40px;">
                    <input type="button" id="btnTestReportUpload" style="float: right;" class="commonbutton"
                        onclick="return SaveTestReportBySDO();" value="Save" />
                </div>
            </div>
        </div>
    </div>
    <!-- Generate SCO  -->
    <div id="dvGenerateSCO" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Detail of Service Connection Order</span>
            </h4>
        </div>
        <div id="dvSCOLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 180px; position: absolute; z-index: 100">
            <img id="img9" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvSCOGenerateBody">
            <div id="dvDetailSCO" style="margin-top: 20px;">
                <table id="tblSCOGenerate" class="table table-bordered table-striped table-condensed">
                    <tbody>
                        <tr class="success">
                            <td class="bolder">
                                Status
                            </td>
                            <td align="center">
                                <select id="ddlSCOGenerate" class="btn-info">
                                    <option value="1">Pending</option>
                                    <option value="2">Approve</option>
                                    <option value="3">Reject</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                Enter SCO Number <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="txtSCONumber" class="nav-search-input-1 OnlyNumbers" maxlength="16" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                Date of issue of SCO <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="txtSCODate" placeholder="dd-mm-yyyy" class="nav-search-input-1 datepicker" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder" colspan="2">
                                Remarks (Indicate the reason for Pending/Rejection)
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <textarea class="message" id="txtSCORemarks" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                <br />
                                <b>Remaining characters :</b> <span class="bolder countdown" style="color: Red;">200</span>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div>
                    <input type="button" id="btnSCO" style="float: right;" class="commonbutton" value="Save"
                        onclick="return SaveSCONumber();" />
                </div>
            </div>
        </div>
    </div>
    <!-- Payment Verification Detail -->
    <div id="dvPaymentVerification" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Application Fee</span>
            </h4>
        </div>
        <div id="uploadReceiptLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 240px; position: absolute; z-index: 50;">
            <img id="img11" style="margin-left: 350px;" src="../bootstrap/img/loading.gif" />
            <strong>saving....</strong>
        </div>
        <h4 style="text-align: center;" class="smaller lighter green">
            <i class="icon-list alert-success"></i><span style="color: Green">Instruction </span>
        </h4>
        <p style="margin: 10px; font-family: Arial Verdana sans-serif; font-size: 14px; color: Green;
            font-weight: bold;">
            Please fill the correct information of date,amount and fee. Otherwise form will
            be rejected.</p>
        <div style="margin-top: 10px;" id="dvFeeInstruction">
            <div class="modal-body" id="dvFeeModalBody" style="max-height: 300px;">
                <div id="DVISSUEPaymentData" style="margin-top: 20px;">
                </div>
                <div id="dvPayFee" style="margin-top: 10px; display: block;">
                    <table id="tblPayFee" class="table table-bordered table-striped" width="100">
                        <tbody>
                            <tr>
                                <td align="center">
                                    Date
                                </td>
                                <td align="center">
                                    <input type="text" id="inpPayDate" maxlength="10" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Amount
                                </td>
                                <td>
                                    <input type="text" id="inpAmount" class="two-digits" maxlength="10" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Upload receipt:
                                </td>
                                <td>
                                    <input type="file" id="inpFeeReciept" onchange="return   GetFeePic(this);" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Fee receipt:
                                </td>
                                <td>
                                    <img id="imgFeeRecipt" width="50" height="50" style="height: 50px; width: 50px;" />
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div id="dvContent" style="margin-top: 40px;">
                        <input type="button" id="btnPayFee" style="float: right; margin-bottom: 5px;" class="commonbutton"
                            value="Pay Fee" />
                    </div>
                </div>
            </div>
            <%--<input type="hidden" id="Hidden1" /> Registration Number --%>
        </div>
    </div>
    <!-- SDO Foward To M&P -->
    <div id="dvFWDToMP" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Status For CEI Inspection</span>
                <%--Installation & Chief Electrical--%>
            </h4>
        </div>
        <div id="dvCERLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 4px; position: absolute; z-index: 50;">
            <img id="img20" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
            <span>saving....</span>
        </div>
        <div class="modal-body" id="dvFWDToMBody" style="height: 350px;">
            <div style="clear: both;">
            </div>
            <div id="dvFWDToMPDetail" style="margin-top: 20px;">
                <div id="dvGetReceiptDetail">
                </div>
                <div id="dvUploadDetail">
                    <div>
                        <span style="font-family: Arial Verdana sans-serif; font-size: 14px; color: Green;
                            font-weight: bold;">Instruction for Uploading File:- File name does not contain
                            any special character.<br />
                            For Single Line Diagram and Upload Performa <strong>Please upload .rar or .zip files
                                only. No other extension are allowed for these.</strong> The file name should
                            be eg : ChiefElectReceipt(.jpg, .jpeg, .png). Otherwise connection will be rejected.
                        </span>
                    </div>
                    <div id="CEUploadDetail">
                    </div>
                </div>
                <table id="tblFWD" class="table table-bordered table-striped" width="100">
                    <tbody>
                        <tr id="trddlFWDTOMP">
                            <td align="center">
                                Status
                            </td>
                            <td align="center">
                                <select id="ddlFWDToMP" tabindex="1">
                                    <option value="2">Accept</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                Remarks
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <textarea class="message" id="txtRemarksFWDToMP" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 900px;" cols="30" maxlength="200"></textarea>
                                <br />
                                Remaining characters :<span class="countdown" style="color: Red;">200</span>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <input type="button" style="float: right" tabindex="4" id="btnFWDToMP" class="commonbutton"
                                    onclick="return FowardToMP();" value="Save" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <!----History Div Start-->
    <div id="dvHistory" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">History</span>
            </h4>
        </div>
        <div id="dvHistoryLoading" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 9px; position: absolute; z-index: 50;">
            <img id="img21" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
            <strong>Loading....</strong>
        </div>
        <div class="modal-body" id="dvHistoryModalBody" style="height: 350px;">
            <%-- <div id="dvDocumentHistory" style="margin-top: 20px; height: 200px; overflow-y: auto;">
            </div>--%>
            <div style="clear: both;">
            </div>
            <div id="dvHistoryRemarksDetail">
            </div>
        </div>
    </div>
    <!--For History End Div-->
    <!-- SDO Upload Chief Electrical Receipt -->
    <div id="dvUploadCEReceipt" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Upload Chief Electrical Receipt</span>
            </h4>
        </div>
        <div id="dvUploadCERLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 4px; position: absolute; z-index: 50;">
            <img id="img23" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
            <span>saving....</span>
        </div>
        <div class="modal-body" id="Div3" style="height: 350px;">
            <div style="clear: both;">
            </div>
            <div id="dvUploadDetailCEReceipt" style="margin-top: 20px;">
                <table id="tblUploadCEReceipt" class="table table-bordered table-striped" width="100">
                    <tbody>
                        <tr>
                            <td align="center">
                                Upload chief electrical fee receipt
                            </td>
                            <td align="center">
                                <input type="file" name="CEReceipt" id="inpFileCDFR" onchange="return  UploadFWDFileDetail(this);" />
                            </td>
                            <td>
                                <img id="imgCEFR" style="height: 60px; width: 60px;" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <div>
                <input type="button" style="float: right" tabindex="4" id="btnSDOCEReceiptUpload"
                    class="commonbutton" onclick="return UploadSDOCEReceipt();" value="Save" />
            </div>
        </div>
    </div>
    <!--  New Added Field Execution by Nigam  -->
    <div id="dvFieldExecutionByNigam" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span id="spnFENigam" style="color: White;">Status For Field
                    Exc. By Nigam</span><%--Field Execution By Nigam--%>
            </h4>
        </div>
        <div id="dvFENigamSaving" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 102px; position: absolute; z-index: 100">
            <img alt="" id="imgFENigamSaving" style="margin-left: 439px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvModalBodyFENigam">
            <div id="dvInstructions">
                <span style="color: red; font-style: inherit; font-weight: bold; font-family: Times new Roman,verdana,Sans-serif;
                    font-size: 14px;">Instruction for Uploading File:- Field marked with double asterik
                    sign (**) and asterik sign (<span class="red">*</span>) are compulsory to upload.
                    File name does not contain any special character. Field marked with double asterik
                    sign (**) are accepting only .zip, .rar file.<br />
                    It should be eg. : image01(.jpg, .jpeg, .png).</span>
            </div>
            <div id="dvCEIDetail" style="margin-top: 20px; display: none;">
                <table id="tblSLDPerformaDetail" class="table table-bordered table-condensed table-hover"
                    width="100">
                    <thead>
                        <tr>
                            <th>
                                Sr. No.
                            </th>
                            <th>
                                Document
                            </th>
                            <th>
                                Action
                            </th>
                            <%--<th>
                                <strong title="Upload CEI Fee Receipt">Upload CEI Fee Receipt <span class="red">*</span></strong>
                            </th>--%>
                        </tr>
                    </thead>
                    <tbody>
                        <tr class="success">
                            <td>
                                1
                            </td>
                            <td>
                                <strong title="Upload  Single Line Diagram">Upload Single Line diagram <span class="red">
                                    **</span></strong>
                            </td>
                            <td align="center">
                                <input type="file" name="SingleLindDiagram" id="inpFileSLD" isresubmission="0" doctype="1"
                                    onchange="return  UploadCEFileDetail(this,name);" />
                            </td>
                            <%-- <td align="center">
                                <input type="file" name="CEReceipt" id="inpCEIFeeReceipt" onchange="return  UploadFWDFileDetail(this);" />
                            </td>--%>
                        </tr>
                        <tr class="danger">
                            <td>
                                2
                            </td>
                            <td>
                                <strong title="Upload Performa">Upload Performa <span class="red">**</span></strong>
                            </td>
                            <td align="center">
                                <input type="file" name="Performa" id="inpFilePerforma" isresubmission="0" doctype="2"
                                    onchange="return  UploadCEFileDetail(this,name);" />
                            </td>
                        </tr>
                    </tbody>
                </table>
                <table id="tblCEIDocuments" width="100%" class="table table-bordered table-condensed table-hover">
                    <tr class="danger">
                        <th>
                            Sr. No.
                        </th>
                        <th>
                            Document
                        </th>
                        <th>
                            Document Title
                        </th>
                        <th>
                            File
                        </th>
                        <th>
                            Image
                        </th>
                    </tr>
                    <tbody>
                        <tr class="success">
                            <td>
                                3
                            </td>
                            <td>
                                CEI Fee Receipt <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="inpDocTitle3" maxlength="150" style="width: 90px;" onblur="return CheckDocumentTitle(this.value,this.id);"
                                    class="alphanumeric inpdocTitle" />
                            </td>
                            <td>
                                <input type="file" id="inpFileUpd3" isresubmission="0" doctype="3" onchange="return GetDocumentPic(this);" />
                            </td>
                            <td class="imageupload">
                                <a href="javascript:void(0);">
                                    <img alt="" height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                </a>
                            </td>
                        </tr>
                        <tr class="danger">
                            <td>
                                4
                            </td>
                            <td>
                                Completion and Test Report <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="inpDocTitle4" maxlength="150" style="width: 90px;" onblur="return CheckDocumentTitle(this.value,this.id);"
                                    class="alphanumeric inpdocTitle" />
                            </td>
                            <td>
                                <input type="file" id="inpFileUpd4" isresubmission="0" doctype="4" onchange="return GetDocumentPic(this);" />
                            </td>
                            <td class="imageupload">
                                <a href="javascript:void(0);">
                                    <img alt="" height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                </a>
                            </td>
                        </tr>
                        <tr class="success">
                            <td>
                                5
                            </td>
                            <td>
                                Manufacturer’s Test Certificate and invoice of the electrical apparatus /cable or
                                supply line <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="inpDocTitle5" maxlength="150" onblur="return CheckDocumentTitle(this.value,this.id);"
                                    style="width: 90px;" class="alphanumeric inpdocTitle" />
                            </td>
                            <td>
                                <input type="file" id="inpFileUpd5" isresubmission="0" doctype="5" onchange="return GetDocumentPic(this);" />
                            </td>
                            <td>
                                <a href="javascript:void(0);">
                                    <img alt="" height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                </a>
                            </td>
                        </tr>
                        <tr class="danger">
                            <td>
                                6
                            </td>
                            <td>
                                NOC from Fire Department/Test Certificate of the Fire Extinguishers <span class="red">
                                    *</span>
                            </td>
                            <td>
                                <input type="text" id="inpDocTitle6" maxlength="150" onblur="return CheckDocumentTitle(this.value,this.id);"
                                    style="width: 90px;" class="alphanumeric inpdocTitle" />
                            </td>
                            <td>
                                <input type="file" id="inpFileUpd6" isresubmission="0" doctype="6" onchange="return GetDocumentPic(this);" />
                            </td>
                            <td>
                                <a href="javascript:void(0);">
                                    <img alt="" height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                </a>
                            </td>
                        </tr>
                        <tr class="success">
                            <td>
                                7
                            </td>
                            <td>
                                Statutory clearances /approval from Authorities <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="inpDocTitle7" maxlength="150" style="width: 90px;" onblur="return CheckDocumentTitle(this.value,this.id);"
                                    class="alphanumeric inpdocTitle" />
                            </td>
                            <td>
                                <input type="file" id="inpFileUpd7" isresubmission="0" doctype="7" onchange="return GetDocumentPic(this);" />
                            </td>
                            <td>
                                <a href="javascript:void(0);">
                                    <img alt="" height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                </a>
                            </td>
                        </tr>
                        <tr class="danger">
                            <td>
                                8
                            </td>
                            <td>
                                Treasury Challan of inspection fees as per schedule <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="inpDocTitle8" maxlength="150" onblur="return CheckDocumentTitle(this.value,this.id);"
                                    style="width: 90px;" class="alphanumeric inpdocTitle" />
                            </td>
                            <td>
                                <input type="file" id="inpFileUpd8" isresubmission="0" doctype="8" onchange="return GetDocumentPic(this);" />
                            </td>
                            <td>
                                <a href="javascript:void(0);">
                                    <img alt="" height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                </a>
                            </td>
                        </tr>
                        <tr class="success">
                            <td>
                                9
                            </td>
                            <td>
                                Undertaking of the owner that he shall maintain and operate the installations in
                                a condition free from danger and as recommended by the manufacturer and/or by the
                                relevant Code of Practice of the Bureau of Indian Standards and/ or by the Electrical
                                Inspector <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="inpDocTitle9" maxlength="150" onblur="return CheckDocumentTitle(this.value,this.id);"
                                    style="width: 90px;" class="alphanumeric inpdocTitle" />
                            </td>
                            <td>
                                <input type="file" id="inpFileUpd9" isresubmission="0" doctype="9" onchange="return GetDocumentPic(this);" />
                            </td>
                            <td>
                                <a href="javascript:void(0);">
                                    <img alt="" height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                </a>
                            </td>
                        </tr>
                        <tr class="success">
                            <td colspan="5">
                                <input type="button" class="commonbutton" onclick="return UploadCEIDocuments();"
                                    style="float: right;" value="Upload Document" id="inpBtnUpload" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <div id="dvFENigamApproved" style="margin-top: 20px; display: none;">
                <table id="tblFENigam" class="table table-bordered table-striped" width="100">
                    <tbody>
                        <tr>
                            <td align="center">
                                Status
                            </td>
                            <td align="center">
                                <select id="ddlFENigam">
                                    <option value="2">Accept</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                Remarks
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <textarea class="message" id="txtFENigamRemarks" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                <br />
                                Remaining characters :<span class="countdown" style="color: Red;">200</span>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div>
                    <input type="button" id="btnFENigamSave" style="float: right;" class="commonbutton"
                        value="Save" onclick="return UpdateFENigamStatus();" />
                </div>
            </div>
        </div>
    </div>
    <!-- New Added Status For Field Execution Work -->
    <div id="dvFENigamWork" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Field Execution Work</span>
            </h4>
        </div>
        <div id="FENigamWorkloader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 102px; position: absolute; z-index: 100">
            <img id="img25" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvFENigamWorkModalBody">
            <div id="dvFENigam" style="margin-top: 20px;">
                <table id="tblFENigamWork" class="table table-bordered table-striped table-condensed">
                    <tbody>
                        <tr class="success">
                            <td class="bolder">
                                Status
                            </td>
                            <td align="center">
                                <select id="ddlFENigamWork" class="btn-info">
                                    <option value="1">Pending</option>
                                    <option value="2">Approved</option>
                                    <option value="3">Reject</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                Date of completion of field work <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="txtFieldWorkDate" maxlength="10" class="nav-search-input-1 datepicker"
                                    placeholder="DD-MM-YYYY" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                Date of intimation to CEI for inspection <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="txtCEIWorkDate" maxlength="10" class="nav-search-input-1 datepicker"
                                    placeholder="DD-MM-YYYY" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder" colspan="2">
                                Remarks
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <textarea class="message" id="txtFENigamWorkRemarks" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                <br />
                                <b>Remaining characters :</b><span class="bolder countdown" style="color: Red;">200</span>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div>
                    <input type="button" id="btnFENigamWork" style="float: right;" class="commonbutton"
                        value="Save" onclick="return UpdateFENigamStatus();" />
                </div>
            </div>
        </div>
    </div>
    <!-- SDO CEI Detail -->
    <div id="dvCEIPopup" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Installation & Chief Electrical</span>
            </h4>
        </div>
        <div id="dvCEIloader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 4px; position: absolute; z-index: 50;">
            <img id="img24" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
            <span>saving....</span>
        </div>
        <div class="modal-body" id="dvCEIMBody" style="height: 350px;">
            <div id="dvCEIMainDetail" style="margin-top: 20px;">
                <table id="tblCEI" class="table table-bordered table-striped table-condensed">
                    <tbody>
                        <tr id="trCEI" class="success">
                            <td class="bolder">
                                Status
                            </td>
                            <td align="center">
                                <select id="ddlCEI" tabindex="1" class="btn-info">
                                    <option value="1">Pending</option>
                                    <option value="2">Accept</option>
                                    <option value="3">Reject</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                Date of NOC from CEI <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="txtNOCDate" maxlength="10" class="nav-search-input-1 datepicker"
                                    placeholder="DD-MM-YYYY" style="width: 205px;" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder" colspan="2">
                                Remarks (Indicate the reason for Pending/Rejection)
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <textarea class="message" id="txtCEIRemarks" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 900px;" cols="30" maxlength="200"></textarea>
                                <br />
                                <b>Remaining characters :</b><span class="bolder countdown" style="color: Red;">200</span>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <input type="button" style="float: right" tabindex="4" id="btnCEIVerifyDetail" class="commonbutton"
                                    onclick="return SaveCEIVerifyFiles();" value="Save" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <!-- Show Approve Connection -->
    <div id="dvApproveConnection" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span id="Span1" style="color: White;">Release Connection</span>
            </h4>
        </div>
        <div id="dvfinalloader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 90px; position: absolute; z-index: 50;">
            <img id="img26" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvConnectionDetail">
            <div id="dvApprovedApplicaiton">
                <div id="dvConnection" style="margin-top: 10px; display: block;">
                    <table id="tblApproveConnection" class="table table-bordered table-striped table-condensed">
                        <tbody>
                            <tr class="success">
                                <td class="bolder">
                                    Status
                                </td>
                                <td>
                                    <select id="ddlWorkStatus" class="btn-info">
                                        <option value="2">Accept</option>
                                        <option value="3">Reject</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    Date of connection release <span class="red">*</span>
                                </td>
                                <td>
                                    <input type="text" id="txtConnReleaseDate" readonly="readonly" placeholder="dd-mm-yyyy" class="nav-search-input-1 datepicker alphanumeric"
                                        style="width: 205px;" />
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder" colspan="2">
                                    Remarks (In case of reject indicate the reason for rejection)
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <textarea class="message alphanumeric" id="txtConnRelRemarks" rows="2" style="width: 900px;"
                                        cols="30" maxlength="200"></textarea>
                                    <br />
                                    <b>Remaining characters :</b><span class="bolder countdown" style="color: Red;">200</span>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div id="dvConnApprove">
                        <input type="button" id="btnApproveApplication" style="float: right;" class="commonbutton"
                            value="Save" />
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- User Comments -->
    <div id="dvUserComments" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">User Message</span>
            </h4>
        </div>
        <div class="modal-body" id="dvUCModalBody" style="height: 350px;">
            <div id="dvUserCommentsDetail" style="margin-top: 20px; height: 200px; overflow-y: auto;">
            </div>
        </div>
    </div>
    <!-- Show HTConnection Detail -->
    <div id="dvAdvanceSearch" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Search HT-Connection</span>
            </h4>
        </div>
        <div class="modal-body" id="dvSearchBody">
            <div id="dvHTSearchLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 4px; position: absolute;">
                <img style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
                <strong>loading....</strong>
            </div>
            <table class="table table-bordered table-condensed">
                <tr>
                    <td>
                        Enter Applicant Name :
                    </td>
                    <td>
                        <input type="text" id="txtName" class="nav-search-input-1 alphanumeric" />
                    </td>
                    <td>
                        Enter Mobile Number :
                    </td>
                    <td>
                        <input type="text" id="txtMobileNumber" class="nav-search-input-1 OnlyNumbers" maxlength="10" />
                    </td>
                    <td>
                        Enter Email ID :
                    </td>
                    <td>
                        <input type="text" id="txtEmailID" class="nav-search-input-1 EmailID" />
                    </td>
                </tr>
                <tr>
                    <td colspan="6">
                        <input type="button" id="btnMISConnection" class="btn btn-small btn-success pull-right"
                            value="Search HT-Connection" onclick="return SearchMISConnection();" />
                    </td>
                </tr>
            </table>
            <div id="dvHTConnections" style="margin-top: 20px;">
            </div>
        </div>
    </div>
    <!-- Hidden Area -->
    <div id="dvHiddenValues">
        <asp:HiddenField ID="hdnEFormNumber" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnUserCode" ClientIDMode="Static" runat="server" />
        <input type="hidden" id="hdnStatus" />
        <input type="hidden" id="hdnApplicationId" />
        <input type="hidden" id="hdnRegNum" />
        <input type="hidden" id="hdnMessageId" />
        <input type="hidden" id="hdnApplicationLoad" />
        <input type="hidden" id="thisOfficeType" />
        <input type="hidden" id="hdnOfficeName" />
        <input type="hidden" id="hdnLoad" />
        <input type="hidden" id="hdnLoadType" />
        <input type="hidden" id="hdvLoadKVAKW" />
        <input type="hidden" id="hdnLoadKVAKWType" />
        <input type="hidden" id="hdnApplicantName" />
        <input type="hidden" id="hdnFENigamStatus" />
        <input type="hidden" id="hdnCEIStatus" />
        <input type="hidden" id="hdnConnectionType" />
        <input type="hidden" id="hdnVoltageID" />
        <asp:HiddenField ID="hdnOfficeType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSDOID" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="PrevCount" runat="server" />
        <asp:HiddenField ID="AppliedDate" ClientIDMode="Static" runat="server" />
    </div>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <!--w8 scripts-->
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/jquery.numeric.js" type="text/javascript"></script>
    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/UpdateExistingConnection.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/ShowingDetailsInDisableMode.js" type="text/javascript"></script>
      
    <script type="text/javascript">

        jQuery(function ($) {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            


            //$('.AAndAFormDate').datepicker({ dateFormat: 'dd-mm-yy', minDate: new Date(new Date($("#AppliedDate").val().split('/')[2], $("#AppliedDate").val().split('/')[1] - 1, $("#AppliedDate").val().split('/')[0])), maxDate: new Date(currentYear, currentMonth, currentDate) });

            $('#txtFromDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            $('#txtToDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            //$('#txtSCODate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true });
            $('#inpPayDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            //$('#txtDNIssueDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true });
            $('#txtDueDate').datepicker({ dateFormat: 'dd/mm/yy', maxDate: new Date(currentYear, currentMonth, currentDate) }); // In Master Page
            $(".numeric").numeric();

            var lihtml = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlMD = '<li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li id="lblSubDivisionWiseReceiveUnit"><a class="reports" href="SubdivisionReceiveUnit.aspx"><i class=" icon-user"></i>SubDivision Wise Receive Unit</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlDivision = '<li id="FeederWiseRibTarget"><a class="reports" href="FeederWiseRibTarget.aspx"><i class="icon-hand-right"></i>Feeder Wise Rib Target Beta </a></li><li id="SubStationReading"><a class="reports" href="SubStationReading.aspx"><i class="icon-hand-right"></i>Sub-Station Reading</a></li><li id="ReceiveUnit"><a class="reports" href="FederReading.aspx"><i class="icon-tint"></i>Receive Unit </a></li><li id="FeederMaster"><a class="reports" href="Feeder.aspx"><i class=" icon-user"></i>Feeder</a></li><li id="RIBTarget"><a class="reports" href="RibTarget.aspx"><i class="icon-book"></i> RIB Target</a></li><li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li id="lblSubDivisionWiseReceiveUnit"><a class="reports" href="SubdivisionReceiveUnit.aspx"><i class=" icon-user"></i>SubDivision Wise Receive Unit</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            //var lihtmlSubDivision = '<li id="SubStationReading"><a class="reports" href="SubStationReading.aspx"><i class="icon-hand-right"></i>Sub-Station Reading</a></li><li id="LedgerMaster"><a class="reports" href="Ledger.aspx"><i class="icon-shopping-cart"></i>Ledger</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlSubDivision = '<li id="Feeder"><a class="reports" href="Feeder.aspx"><i class=" icon-user"> </i>Feeder</a></li><li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li><a onclick="ShowPasswordPopup();" href="javascript:void(0);"><i class="icon-lock"></i>Change Password </a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';

            // Remove Welcome Links Based on Roles
            if ($('#hdnType').val() == "3") {
                $('ul#user_menu').html(lihtmlSubDivision);
            }
            else if ($('#hdnType').val() == "2") {
                $('ul#user_menu').html(lihtmlMD);
            }
            else if ($('#hdnType').val() == "4" && $('#hdnCompCode').val() == "102") {
                $('ul#user_menu').html(lihtml);
            }
            else if (($('#hdnType').val() == "4" || $('#hdnType').val() == "5") && $('#hdnCompCode').val() == "102") {
                $('ul#user_menu').html(lihtmlDivision);
            }
        });

        function showTooltip(div, title, desc) {
            div.style.display = 'block';
            div.style.position = 'absolute';
            div.style.width = '170';
            div.style.backgroundColor = '#EFFCF0';
            div.style.border = 'dashed 1px black';
            div.style.padding = '10px';
            div.style.overflow = 'auto';
            div.style.margin = '1px 1px 1px 1px';
        }

        function hideTooltip(div) {
            div.style.display = 'none';
        }

        function CheckFilter() {
            var status = false;
            if ($('#txtEFormNo').val() == "") {
                $('#lblMessage').html('Please enter E-Form Number');
                $('#lblMessage').show();
                $('#txtEFormNo').focus();
            }
            else {
                $('#lblMessage').html('');
                $('#lblMessage').hide();
                status = true;
            }
            return status;
        }

        function CheckField(data) {
            if ($(data).val() != "") {
                $('#lblMessage').html('');
                $('#lblMessage').hide();
            }
        }

        $('#btnkBackToMIS').click(function () {
            window.location = "MisReport.aspx";
        });
    </script>

  
    </form>
</body>
</html>
