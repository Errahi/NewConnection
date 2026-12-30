<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HEPCConnectionDashBoardDetail.aspx.cs"
    Inherits="HEPCConnectionDashBoardDetail" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Dashboard - UHBVN Haryana Bijli Vitran Nigam</title>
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
    <!--fonts-->
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.minHT.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    <link href="bootstrap/css/table.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        /* jQuery lightBox plugin - Gallery style */
        #gallery
        {
            background-color: #444;
            padding: 10px;
            width: 520px;
        }
        
        #gallery ul
        {
            list-style: none;
        }
        .margin
        {
            margin-bottom: 0px;
        }
        
        #gallery ul li
        {
            display: inline;
        }
        
        #gallery ul img
        {
            border: 5px solid #3e3e3e;
            border-width: 5px 5px 20px;
        }
        
        #gallery ul a:hover img
        {
            border: 5px solid #fff;
            border-width: 5px 5px 20px;
            color: #fff;
        }
        
        #gallery ul a:hover
        {
            color: #fff;
        }
        
        /*               .equipmentinput{
line-height:0px;
margin-bottom:0px;
padding:0px;
}*/
        #divContainer input[type="text"]
        {
            line-height: 0px;
            margin-bottom: 0px;
            padding: 0px;
        }
        /*  #dvGenerateSCO input[type="text"]
        {
            line-height: 0px;
            margin-bottom: 0px;
            padding: 0px;
        }
        */
        .scrollup
        {
            background: url("images/icon_gototop.png") no-repeat scroll 0 0 transparent;
            bottom: 20px;
            display: none;
            height: 40px;
            position: fixed;
            right: 20px;
            text-indent: -9999px;
            width: 40px;
            border: 0px;
        }
        
        .web_dialog_overlay
        {
            position: fixed;
            top: 0;
            right: 0;
            bottom: 0;
            left: 0;
            height: 100%;
            width: 100%;
            margin: 0;
            padding: 0;
            background: #000000;
            opacity: .15;
            filter: alpha(opacity=15);
            -moz-opacity: .15;
            z-index: 101;
            display: none;
        }
        
        .web_dialog
        {
            display: none;
            position: fixed;
            width: 380px;
            height: 150px;
            top: 50%;
            left: 50%;
            margin-left: -190px;
            margin-top: -100px;
            background-color: #ffffff;
            border: 2px solid #336699;
            padding: 0px;
            z-index: 102;
            font-family: Verdana;
            font-size: 10pt;
        }
        
        .web_dialog_title
        {
            border-bottom: solid 2px #336699;
            background-color: #336699;
            padding: 4px;
            color: White;
            font-weight: bold;
        }
        
        .web_dialog_title a
        {
            color: White;
            text-decoration: none;
        }
        
        .align_right
        {
            text-align: right;
        }
        
        .LabelClass
        {
            font-family: Bookman Old Style;
            color: #000000;
            font-size: 16px;
            font-weight: normal;
        }
        /*  Toop tip color*/
        .tooltip-inner
        {
            background-color: #438EB9;
        }
        
        .datatable_holder_2
        {
            background-color: #f8f8f8;
            border: 1px solid #999999;
            clear: both;
            margin: 3px;
            padding: 5px;
            vertical-align: top;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand"><a id="lnkHome" href="javascript:void(0);" class="white" style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    <li><a href="javascript:void(0);" class="success" id="OverallSummary" onclick="return ShowOverallSummary();">
                        Overall Summary</a> </li>
                    <li><a href="javascript:void(0);" class="success" id="SearchHTConnection" onclick="return ShowMISSearch();">
                        Search HT-Connection</a> </li>
                    <li><a href="javascript:void(0);" class="success" id="btnHTTrack" onclick="return ShowMISHTReport();">
                        HT-Connection Report </a></li>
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
    <asp:HiddenField ID="hdnApplicationNumber" runat="server" ClientIDMode="Static" Value="0" />
    <div class="span12 infobox-container">
        <div class="row-fluid">
            <div class="span12">
                <div class="widget-box">
                    <div class="widget-body">
                        <div class="widget-main">
                            <div class="span12">
                                <div style="width: 90%; float: left;">
                                    <table style="width: 100%;" class="table table-bordered table-striped table-condensed">
                                        <tr>
                                            <td class="bolder">
                                                Operation Sub-division:
                                            </td>
                                            <td>
                                                <span id="lblSubdivision" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Application Number:
                                            </td>
                                            <td>
                                                <span id="lblApplicationNumber" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Date of Application:
                                            </td>
                                            <td>
                                                <span id="ApplicationDate" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="bolder">
                                                Application For:
                                            </td>
                                            <td>
                                                <span id="lblApplicationFor" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Category of Supply
                                            </td>
                                            <td>
                                                <span id="lblSupplyCategory" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Type of Supply:
                                            </td>
                                            <td>
                                                <span id="lblTypeOfSupply" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="bolder">
                                                Type of Applicant
                                            </td>
                                            <td>
                                                <span id="lblTypeOfApplicant" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Name of the Applicant
                                            </td>
                                            <td>
                                                <span id="lblNameOfApplicant" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Name of Father
                                            </td>
                                            <td>
                                                <span id="lblNameOfFather" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="bolder">
                                                Connected Load
                                            </td>
                                            <td>
                                                <span id="lblConnectedLoad" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Contract Demand
                                            </td>
                                            <td>
                                                <span id="lblContractDemand" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Purpose of Supply
                                            </td>
                                            <td>
                                                <span id="lblPurposeOfSupply" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr id="tr_BDInfo" style='display: none;'>
                                            <td class="bolder">
                                                Payment Mode
                                            </td>
                                            <td>
                                                <span id="lblBDPaymentMode" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Initial Amount Paid
                                            </td>
                                            <td>
                                                <span id="lblBDAmtPaid" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Payment Receipt No.
                                            </td>
                                            <td>
                                                <span id="lblBDReceiptNo" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr id="tr_ReceiptDate" style="display: none;">
                                            <td class="bolder">
                                                Receipt Date
                                            </td>
                                            <td colspan="5">
                                                <span id="lblBDReceiptDate" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="bolder">
                                                Address
                                            </td>
                                            <td colspan="5">
                                                <span id="lblPermanent" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td colspan="7">
                                                <a target='_blank' href='#' id="Signature" style='text-decoration: none; margin-right: 4px;'>
                                                    View Download Signature </a>&nbsp; &nbsp; <a target='_blank' href='#' id="IdentityProof"
                                                        style='text-decoration: none; margin-right: 4px;'>View Download Identity Proof
                                                </a>&nbsp; &nbsp; <a target='_blank' href='#' id="OwnerShipProof" style='text-decoration: none;
                                                    margin-right: 4px;'>View Download Owner Ship</a> &nbsp; &nbsp;<a id="ancValidDoc1"
                                                        style="display: none;" target="_blank" href='#'>Document1</a> &nbsp; &nbsp;<a id="ancValidDoc2"
                                                            style="display: none;" target="_blank" href='#'>Document2</a>
                                            </td>
                                        </tr>
                                        <%-- <tr class="sucess">
                                            <td style="text-align: right;" colspan="1">
                                                <a target='_blank' href='javascript:void(0);' id="btnPrintProcessingApp" style='text-decoration: none;
                                                    margin-right: 4px;' class='btn btn-mini btn-danger no-radius'>Print Processing of
                                                    Applications </a>
                                            </td>
                                            <td colspan="1">
                                                <a target='_blank' href='javascript:void(0);' id="btnPrintAdvisepayment" style='text-decoration: none;
                                                    margin-right: 4px;' class='btn btn-mini btn-danger no-radius'>Print Advise for Payment
                                                </a>
                                            </td>
                                            <td>
                                                <a class="btn btn-mini btn-danger no-radius" id="ancNOC" target='_blank' style="display: none;"
                                                    href='javascript:void(0);'>NOC</a>
                                            </td>
                                        </tr>--%>
                                        <%-- <tr class="sucess">
                                            <td style="text-align: right;" colspan="1">
                                                <a target="_blank" href='javascript:void(0);' id="btnPrintProcessingApp"
                                                    style="text-decoration: none; margin-right: 4px;" class="btn btn-mini btn-danger no-radius">
                                                    Print Processing of Applications </a>
                                            </td>
                                            <td colspan="1">
                                                <a class="btn btn-mini btn-danger no-radius" style="text-decoration: none; margin-right: 4px;
                                                    display: inline-block;" id="btnPrintAdvisepayment" href='javascript:void(0);'
                                                    target="_blank">Print Advise for Payment </a>
                                            </td>
                                            <td colspan="1">
                                                <a class="btn btn-mini btn-danger no-radius" id="AcceptancePrint1" target="_blank"
                                                    style="display: none;" href='javascript:void(0);'>Acknowledgement
                                                    Report</a>
                                            </td>
                                            <td colspan="1">
                                                <a class="btn btn-mini btn-danger no-radius" id="ankSiteVisit1" target="_blank" style="display: none;"
                                                    href='javascript:void(0);'>Inspection Report</a>
                                            </td>
                                            <td colspan="2">
                                                <a href='javascript:void(0);' style="display: none;" target="_blank"
                                                    id="ankCertificateSiteVerification1" class="btn btn-mini btn-danger no-radius">Certificate
                                                    of Site Verification</a>
                                            </td>
                                            <td>
                                                <a class="btn btn-mini btn-danger no-radius" id="ancNOC" target="_blank" style="display: none;"
                                                   href='javascript:void(0);'>NOC</a>
                                            </td>
                                        </tr>--%>
                                        <tr>
                                            <td colspan="6">
                                                <%--<a target="_blank" href='javascript:void(0);' id="btnPrintProcessingApp" style="text-decoration: none;
                                                    margin-right: 4px; display: none;">Print Processing of Applications </a>&nbsp;
                                                &nbsp; <a style="text-decoration: none; margin-right: 4px; display: none;" id="btnPrintAdvisepayment"
                                                    href='javascript:void(0);' target="_blank">Print Advise for Payment </a>--%><a id="AcceptancePrint1"
                                                        target="_blank" href='javascript:void(0);'>Acknowledgement Report</a> &nbsp;
                                                &nbsp; <a id="ankSiteVisit1" target="_blank" href='javascript:void(0);'>Letter of Site
                                                    Inspection</a> &nbsp; &nbsp; <a href='javascript:void(0);' target="_blank" id="ankCertificateSiteVerification1">
                                                        Certificate of Site Verification</a>&nbsp; &nbsp; <a target="_blank" id="ankAuthorisation1"
                                                            href='javascript:void(0);'>Authorisation For Connection</a>&nbsp; &nbsp;
                                                <a target="_blank" id="ankDemandNotice1" href='javascript:void(0);'>Demand Notice</a>
                                                &nbsp; &nbsp;<a target="_blank" id="ankSelfExectionReport" href='javascript:void(0);'>Self
                                                    Execution Report</a> &nbsp; &nbsp;<a target="_blank" id="ankTestReport" href='javascript:void(0);'>Test
                                                        Report/Self Execution</a>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td colspan="4">
                                                <a target="_blank" id="btnCEITestReport1" href='javascript:void(0);'>CEI inspection
                                                    letter</a> &nbsp; &nbsp;<a target="_blank" id="btnPrintCEIComplete1" href='javascript:void(0);'>
                                                        CEI Verification letter</a>&nbsp; &nbsp; <a target="_blank" id="btnPrintServiceComplete1"
                                                            href='javascript:void(0);'>SCO letter</a>&nbsp; &nbsp; <a target="_blank" id="btnConsumerConnectionRelease"
                                                                href='javascript:void(0);' style="display: none;">ReleaseConnectionCertificate</a>
                                                <%--&nbsp; &nbsp;<a id="ancNOC" target="_blank" href='javascript:void(0);'>NOC</a>--%>
                                            </td>
                                            <td colspan="2">
                                                Last Status : <span id="LastUpdateStatusForConsumer"></span>
                                            </td>
                                        </tr>
                                        <tr id="tr_NewApplicationForReceipt" style="display: none;">
                                            <td colspan="6">
                                               <span style="margin-left: 0px;
                                                        font-weight: bold;">Note :</span><span style="font-weight: bold; margin-left:5px; font-size:14px;"> In case of offline payment concerned SDO has to intimate with in 24 hours about payment receipt.</span>
                                            </td>
                                        </tr>
                                        <tr id="tr_feasibilityreportperforma" style="display: none;">
                                            <td colspan="6">
                                                <a href="SiteVerificationReportPerforma.pdf" id="btnFeasibilityReportPerforma" title="click here to download blank site verification report."
                                                    download>Download the blank site verification report. </a><span style="margin-left: 10px;
                                                        font-weight: bold;">Note :</span>
                                                <span style="font-weight: bold"> Concerned SDO should email the filled signed copy of feasibility report with in two days on the performa already circulated.</span>
                                                
                                                <%--<span style="font-weight: bold"> Concerned SDO should email the filled signed copy of feasibility report to CGM Commercial with in two days on the performa already circulated.</span>--%>
                                            </td>
                                        </tr>
                                        <tr id="tr_SanctionofLoadAboveFiveHundredKW" style="display: none;">
                                            <td colspan="6">
                                               <span style="margin-left: 0px;
                                                        font-weight: bold;">Note :</span><span style="font-weight: bold; margin-left:5px; font-size:14px;">The concerned SDO should upload the copy of sanctioned estimate and consent of the consumer whether he/she want to execute the work under self execution scheme or department.</span>
                                            </td>
                                        </tr>
                                         <tr id="tr_TestReportAboveFiveHundredKW" style="display: none;">
                                            <td colspan="6">
                                               <span style="margin-left: 0px;
                                                        font-weight: bold;">Note :</span><span style="font-weight: bold; margin-left:5px; font-size:14px;">The concerned SDO should email to CGM Commercial the test report duly verified with in 24 hours after its receipt from applicant.</span>
                                            </td>
                                        </tr>
                                          <tr id="tr_TestReportForCGMCommercial" style="display: none;">
                                            <td colspan="6">
                                               <span style="margin-left: 0px; font-weight: bold;">Note :</span>
                                               <span style="font-weight: bold; margin-left:5px; font-size:14px;">The Test Report of particular applicant has demanded from concerned SDO on dated : </span><span style="margin-left:3px; font-weight:bold;" id="spn_IntimateforTestRepDate"></span>
                                            </td>
                                        </tr>
                                        <%-- <tr class="sucess">
                                            <td style="text-align: right;" colspan="1">
                                                <a class="btn btn-mini btn-danger no-radius" style="display: none;" target="_blank" id="ankAuthorisation1"
                                                    href='javascript:void(0);'>Authorisation For Connection</a>
                                            </td>
                                            <td colspan="1">
                                                <a class="btn btn-mini btn-danger no-radius" style="" target="_blank" id="ankDemandNotice1"
                                                    href='javascript:void(0);'>Demand Notice</a>
                                            </td>
                                            <td colspan="1">
                                                <a class="btn btn-mini btn-danger no-radius" style="display: none;" target="_blank" id="btnCEITestReport1"
                                                    href='javascript:void(0);'>CEI inspection letter</a>
                                            </td>
                                            <td colspan="1">
                                                <a class="btn btn-mini btn-danger no-radius" style="display: none;" target="_blank" id="btnPrintCEIComplete1"
                                                    href='javascript:void(0);'>CEI Verification letter</a>
                                            </td>
                                            <td colspan="2">
                                                <a class="btn btn-mini btn-danger no-radius" style="display: none;" target="_blank" id="btnPrintServiceComplete1"
                                                    href='javascript:void(0);'>SCO letter</a>
                                            </td>
                                            <td>
                                               <%-- <a class="btn btn-mini btn-danger no-radius" id="a3" target="_blank" style="display: none;"
                                                    href="ConnectionPrintPDF.aspx?RType=7&amp;&amp;RegNum=36492">NOC</a>--%>
                                        <%-- </td>
                                        </tr>--%>
                                        <%-- <tr>
                                            <td>
                                                <a class="btn btn-mini btn-danger no-radius" id="AcceptancePrint1" target='_blank'
                                                    style="display: none;" href='javascript:void(0);'>Acknowledgement Report</a>
                                                <a class="btn btn-mini btn-danger no-radius" id="ankSiteVisit1" target='_blank' style="display: none;"
                                                    href='javascript:void(0);'>Inspection Report</a>
                                            </td>
                                            <td>
                                                <a class="btn btn-mini btn-danger no-radius" id="ankCertificateSiteVerification1"
                                                    target='_blank' style="display: none;" href='javascript:void(0);'>Certificate of
                                                    Site Verification</a> <a class="btn btn-mini btn-danger no-radius" style="display: none;"
                                                        target="_blank" id="ankAuthorisation1" href="javascript:void(0);">Authorisation
                                                        For Connection</a>
                                            </td>
                                            <td>
                                                <a class="btn btn-mini btn-danger no-radius" style="display: none;" target="_blank"
                                                    id="ankDemandNotice1" href="javascript:void(0);">Demand Notice</a> <a class="btn btn-mini btn-danger no-radius"
                                                        style="display: none;" target="_blank" id="btnCEITestReport1" href="javascript:void(0);">
                                                        CEI inspection letter</a>
                                            </td>
                                            <td>
                                                <a class="btn btn-mini btn-danger no-radius" style="display: none;" target="_blank"
                                                    id="btnPrintCEIComplete1" href="javascript:void(0);">CEI Verification letter</a>
                                                <a class="btn btn-mini btn-danger no-radius" style="display: none;" target="_blank"
                                                    id="btnPrintServiceComplete1" href="javascript:void(0);">SCO letter</a>
                                            </td>
                                        </tr>--%>
                                    </table>
                                </div>
                                <div style="width: 9%; float: right;">
                                    <table style="width: 100%;" class="table table-bordered table-striped table-condensed">
                                        <tr>
                                            <td style="border: 1px solid double;">
                                                <img id="UserPic" alt="User Pic" style="border: 1px solid double;" width="100px"
                                                    height="100px" />
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <a target='_blank' href='javascript:void(0);' id="printForm" style='text-decoration: none;
                                                    width: 100px; margin-right: 4px;' class='btn btn-mini btn-danger no-radius'>Print</a>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div id="divAcceptanceBox" style="display: none;" class="widget-box">
                    <div id="divAceeptanceClassStatus" class="widget-header">
                        <div class="widget-toolbar">
                            <a style="color: #000 !important; width: 1120px;" id="StatusAcceptance" href="javascript:void(0);"
                                data-action="collapse"><i class="icon-chevron-down"></i><span style="width: 600px !important;">
                                    Acceptance of Application by Nigam </span>&nbsp; &nbsp; &nbsp;&nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Status
                                &nbsp; :&nbsp; <span id="spanAcceptanceStatus">Pending</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                Acceptance Date : &nbsp;<span id="AcceptanceDate"></span></a>
                        </div>
                    </div>
                    <div id="dvApplicationStatus" class="widget-body">
                        <table id="tblFeeRequired" width="100%" class="table table-bordered table-striped table-condensed">
                            <tbody>
                                <tr>
                                    <td class="bolder" style="border-left:none !important;">
                                        Status
                                    </td>
                                    <td class="bolder" style="border-left:none !important;">
                                        <select id="ddlApplicationProgressStatus">
                                            <option value="1">Pending</option>
                                            <option selected="selected" value="2">Accept</option>
                                            <option value="3">Reject</option>
                                        </select>
                                        <label id="lblApplicationProgressStatus" style="display: none;">
                                        </label>
                                    </td>
                                    <td style="margin-left: 100px; border-left:none !important;" class="bolder">
                                        Payment Mode
                                    </td>
                                    <td class="bolder" style="border-left:none !important;">
                                        <select id="ddlApplicationPaymentMode">
                                            <option value="1">Manual Mode</option>
                                            <option value="2">Online Mode</option>
                                        </select>
                                        <label id="lblApplicationPaymentMode" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder" style="margin-left: 100px !important; border-left:none !important;">
                                        Receipt No.
                                    </td>
                                    <td colspan="3" class="bolder" style="border-left:none !important;">
                                        <input type="text" id="txtPaymentReceiptNo" maxlength="50" style="height: 15px !important;
                                            width: 450px;" />
                                        <label id="lblPaymentReceiptNo" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder" style="border-left:none !important;">
                                        <span>Application Fee</span>
                                    </td>
                                    <td class="bolder" style="border-left:none !important;">
                                        <input class="two-digits numbersOnly" style="text-align: right; height: 15px !important;"
                                            maxlength="7" type="text" id="txtApplicationFee" disabled="disabled" />
                                        <label id="lblApplicationFee" style="display: none;">
                                        </label>
                                    </td>
                                    <td style="margin-left: 50px; border-left:none !important;" class="bolder">
                                        <span>ACD Fee</span>
                                    </td>
                                    <td class="bolder" style="border-left:none !important;">
                                        <input class="two-digits numbersOnly" style="text-align: right; height: 15px !important;"
                                            maxlength="10" type="text" id="txtACDChargesFee" disabled="disabled" />
                                    </td>
                                    <td class="bolder">
                                        Payment Date
                                    </td>
                                    <td class="bolder" style="border-left:none !important;">
                                        <input type="text" class="datepickerPaymentDate" id="txtInitalPaymentDate" style="height: 15px !important;" />
                                        <label id="lblInitialPaymentDate" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder" style="border-left:none !important;">
                                        <span>Site Visit Required</span>
                                    </td>
                                    <td class="bolder" style="border-left:none !important;">
                                        <select id="ddlApplicationSiteVist" style="width:100px;">
                                            <option value="1">Yes</option>
                                        </select>
                                        <label id="lblApplicationSiteVist" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder" style="border-left:none !important;">
                                        <span id="dateofSiteVisit">Date of site visit</span>
                                    </td>
                                    <td class="bolder" style="border-left:none !important;">
                                        <input type="text" class="datepickerNew" id="txtSiteVisitIntimation" style="height: 15px !important;" />
                                        <label id="lblSiteVisitIntimation" style="display: none;">
                                        </label>
                                    </td>
                                    <td style="margin-left: 20px; border-left:none !important;" class="bolder">
                                        <span>Remarks</span>
                                    </td>
                                    <td class="bolder" style="border-left:none !important;">
                                        <textarea rows="5" cols="3" style="height: 35px; resize: none;" maxlength="200" id="txtIssueFeeRemarks"> </textarea>
                                        <label id="lblfeeRemarks" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder" id="td_consumerdocsrequired" style="display: none; padding-bottom: 30px;">
                                        <input type="checkbox" style="margin-left: 33px;" id="chkdocsrequired" />
                                    </td>
                                    <td class="bolder" id="lbl_td_consumerdocsrequired" style="display: none; border-left:none !important;">
                                        <span style="float: left;">Documents Required By Consumer</span>
                                        <label id="lbldocsrequired" style="display: none;">
                                        </label>
                                    </td>
                                    <td colspan="2" id="td_consumerdocsupload" style="display: none; border-left:none !important;" class="bolder">
                                        <a id="uploaddocuments" href='#' onclick="UploadConsumerDocs();" style='text-decoration: none;
                                            width: 200px; margin-right: 4px;' class='btn btn-mini btn-danger no-radius'>Upload
                                            Documents</a>
                                        <label id="lbldocsupload" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: center;" colspan="8">
                                        <input type="button" id="btnSaveFeeStatus" class="btn btn-success" onclick="return UpdateIssueApplicationFee();"
                                            value="Submit" />
                                        <a class="btn btn-success" id="AcceptancePrint" target='_blank' style="display: none;"
                                            href='javascript:void(0);'>Acknowledgement letter</a> <a class="btn btn-success"
                                                target="_blank" id="ankSiteVisit" style="display: none;" href='javascript:void(0);'>
                                                Inspection Report</a> <a class="btn btn-success" href="ConnectionDashBoard.aspx">Back</a>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div style="display: none;" id="DivSiteVisitDetails" class="widget-box">
                    <div class="widget-header">
                        <div class="widget-toolbar">
                            <a style="color: #000 !important; width: 1120px;" id="StatusSiteVisit" href="javascript:void(0);"
                                data-action="collapse"><i class="icon-chevron-down"></i><span style="width: 600px !important;">
                                    Site Visit </span>&nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                                &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                                &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                                &nbsp;&nbsp; &nbsp; &nbsp;&nbsp;Status &nbsp; :&nbsp; <span id="spanSiteVisitStatus">
                                    Pending</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Acceptance Date : &nbsp;<span
                                        id="SiteVisitDate"></span></a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <table id="tblSiteVisitDetails" class="table table-bordered table-striped table-condensed"
                            width="100">
                            <tbody>
                                <tr>
                                    <td class="bolder">
                                        Fix the point of supply and the place
                                    </td>
                                    <td>
                                        <textarea maxlength="200" cols="900" id="txtsitevisitDetailsRemarks" style="resize: none;"
                                            rows="1"> </textarea>
                                        <label id="lblsitevisitDetailsRemarks" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder">
                                        Correct the full address and mention the landmarks
                                    </td>
                                    <td>
                                        <textarea maxlength="200" cols="900" id="txtsitevisitDetailsAddress" style="resize: none;"
                                            rows="1"> </textarea>
                                        <label id="lblsitevisitDetailsAddress" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Status
                                    </td>
                                    <td class="bolder">
                                        <select id="ddlSiteVerifiedStatus">
                                            <option value="1">Pending</option>
                                            <option selected="selected" value="2">Accept</option>
                                            <option value="3">Reject</option>
                                        </select>
                                        <label id="Label2" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder">
                                        Site Visit Date
                                    </td>
                                    <td>
                                        <input type="text" id="inpSiteVisitDate" class="datepicker" maxlength="10" style="height: 20px;" />
                                        <label id="lblSiteVisitDate" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Feeder Name
                                    </td>
                                    <td>
                                        <textarea maxlength="20" cols="900" id="txtsiteFeederName" style="resize: none;"
                                            rows="1"></textarea>
                                        <label id="lblsiteFeederName" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder">
                                        Feeder Code
                                    </td>
                                    <td>
                                        <textarea maxlength="14" cols="900" id="txtsiteFeederCode" style="resize: none;"
                                            rows="1"></textarea>
                                        <label id="lblsiteFeederCode" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Name Of Distribution
                                    </td>
                                    <td>
                                        <textarea maxlength="100" cols="900" id="txtNameofdistribution" style="resize: none;"
                                            rows="1"> </textarea>
                                        <label id="lblNameofdistribution" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder">
                                        Capacity Of Distribution
                                    </td>
                                    <td>
                                        <textarea maxlength="100" cols="900" id="txtCapacityofdistribution" style="resize: none;"
                                            rows="1"> </textarea>
                                        <label id="lblCapacityofdistribution" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        CIN Number
                                    </td>
                                    <td>
                                        <textarea maxlength="18" cols="900" id="txtCinNumber" style="resize: none;" rows="1"> </textarea>
                                        <label id="lblCinNumber" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder">
                                        Property Situated Area
                                    </td>
                                    <td>
                                        <textarea maxlength="100" cols="900" id="txtSiteArea" style="resize: none;" rows="1"> </textarea>
                                        <label id="lblSiteArea" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Detail of any other connection and defaulting amount with A/C no.
                                    </td>
                                    <td>
                                        <textarea maxlength="100" cols="900" id="txtSiteDetail" style="resize: none;" rows="1"> </textarea>
                                        <label id="lblSiteDetail" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder">
                                        LL-1 No.
                                    </td>
                                    <td>
                                        <textarea maxlength="100" cols="900" id="txtSiteLL1" style="resize: none;" rows="1"> </textarea>
                                        <label id="lblSiteLL1" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Concerned LDC, give the detail of amount due against the account No.
                                    </td>
                                    <td>
                                        <textarea maxlength="100" cols="900" id="txtSiteLDC" style="resize: none;" rows="1"> </textarea>
                                        <label id="lblSiteLDC" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder">
                                        Extension/Augmentation of Distribution system is required than mentioned the estimate
                                        No.
                                    </td>
                                    <td>
                                        <textarea maxlength="100" cols="900" id="txtSiteEstimate" style="resize: none;" rows="1"> </textarea>
                                        <label id="lblSiteEstimate" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Ledge/Binder code of other consumes on the above mentioned DT/Area
                                    </td>
                                    <td>
                                        <textarea maxlength="100" cols="900" id="txtSiteBinder" style="resize: none;" rows="1"> </textarea>
                                        <label id="lblSiteBinder" style="display: none;">
                                        </label>
                                    </td>
                                    <td class="bolder">
                                        Remarks
                                    </td>
                                    <td>
                                        <textarea maxlength="200" cols="900" id="txtSiteVisitRemarks" style="resize: none;"
                                            rows="1"> </textarea>
                                        <label id="lblSiteVisitRemarks" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: center;" colspan="4">
                                        <input type="button" id="btnSaveSiteVisitStatus" class="btn btn-success" onclick="return SiteVerificationDate();"
                                            value="Submit" />
                                        &nbsp;&nbsp;&nbsp; <a class="btn btn-success" style="display: none;" target="_blank"
                                            id="ankCertificateSiteVerification" href="javascript:void(0);">Certificate Of Site
                                            Verification</a> &nbsp;&nbsp;&nbsp; <a class="btn btn-success" target="_blank" id="a2"
                                                style="display: none;" href='javascript:void(0);'>Site Verification Certificate</a>
                                        &nbsp;&nbsp;&nbsp; <a class="btn btn-success" href="ConnectionDashBoard.aspx">Back</a>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div style="display: none;" id="DivSiteVerificationByCGM" class="widget-box" style="display: none;">
                    <div class="widget-header">
                        <div class="widget-toolbar">
                            <a style="color: #000 !important; width: 1120px;" id="A3" href="javascript:void(0);"
                                data-action="collapse"><i class="icon-chevron-down"></i><span style="width: 600px !important;">
                                    Upload Site Verification Report </span>&nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp;&nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;&nbsp;
                                &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                                &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;&nbsp; &nbsp; &nbsp;&nbsp;</a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <table id="tblSiteVerificationByCGM" class="table table-bordered table-striped table-condensed">
                            <tbody>
                                <tr id="tr3" class="success">
                                    <td class="bolder">
                                        Status
                                    </td>
                                    <td align="center">
                                        <select id="ddlSiteVerifyStatus" tabindex="1" class="btn-info">
                                            <option value="1">Pending</option>
                                            <option selected="selected" value="2">Accept</option>
                                            <option value="3">Reject</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Date of Site Verification <span class="red">*</span>
                                    </td>
                                    <td>
                                        <input type="text" id="txtDateOfSiteVerification" maxlength="10" class="nav-search-input-1 datepicker"
                                            placeholder="DD-MM-YYYY" style="width: 205px;" />
                                    </td>
                                </tr>
                                <tr id='td_SiteverificationUpload'>
                                    <td width="30" class="label_holder">
                                        <span class="right"><span class="bolder">Upload Site Verification Report:</span><span
                                            class="red">*</span></span>
                                    </td>
                                    <td width="20">
                                        <input id="txtSiteVerifyUpload" tabindex="28" type="file" accept=".jpg,.jpeg,.png,.pdf" />
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder" colspan="2">
                                        Remarks (In case of reject indicate the reason for rejection)
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <textarea class="message alphanumeric" id="txtSiteVerificationRemarks" rows="2" style="width: 900px;"
                                            cols="30" maxlength="200"></textarea>
                                        <label id="Label1" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <%--<tr id='Tr5' style="display:none;">
                                    <td width="30" class="label_holder">
                                        <span class="right"><span>CEI Report:</span><span class="red">*</span></span>
                                    </td>
                                    <td width="20">
                                       <a href="#" id="A3" style="border-color: lightgray; border-width: 3px;
                                            width: 100px; height: 100px;" target="_blank" runat="server">Download CEI Report</a>
                                    </td>
                                </tr>--%>
                                <tr>
                                    <td style="text-align: center;" colspan="2">
                                        <input type="button" id="Button2" class="btn btn-success" onclick="return SaveSiteVerificationFiles();"
                                            value="Save" />&nbsp;&nbsp;&nbsp; <a class="btn btn-success" href="ConnectionDashBoard.aspx">
                                                Back</a>
                                        <%-- &nbsp;&nbsp;&nbsp; <a target='_blank' href='javascript:void(0);' id="A4"
                                            style='text-decoration: none; margin-right: 4px; display: none;' class='btn btn-success'>
                                            CEI Verification Report </a>--%>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div id="divLoadSectionDt" style="display: none;" class="widget-box">
                    <div class="widget-header">
                        <div class="widget-toolbar">
                            <a style="color: #000 !important; width: 1120px;" id="StatusLoadSection" href="javascript:void(0);"
                                data-action="collapse"><i class="icon-chevron-down"></i><span style="width: 600px !important;">
                                    Load Sanction by Nigam </span>&nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp;
                                &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; Status &nbsp; :&nbsp; <span
                                    id="spanLoadSection">Pending</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Acceptance
                                Date : &nbsp;<span id="SiteLoadSection"></span></a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <table class="table table-bordered table-striped table-condensed equipmentinput"
                            style="width: 100%;">
                            <tr>
                                <td class="bolder">
                                    Load Sanctioned :
                                </td>
                                <td>
                                    <input type="text" id="txtLoadApproved" style="margin-bottom: 0px; text-align: right;"
                                        disabled="disabled" maxlength="4" />
                                    <label id="lblloanApproved" style="display: none;">
                                    </label>
                                </td>
                                <td class="bolder">
                                    <span>Contract Demand Sanctioned :</span>
                                </td>
                                <td>
                                    <input type="text" id="txtLoadApprovedKVA" style="margin-bottom: 0px; text-align: right;"
                                        maxlength="4" />
                                    <label id="lblLoadApprovedKVA" style="display: none;">
                                    </label>
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    <span>Date Of Load Sanctioned :</span>
                                </td>
                                <td>
                                    <input type="text" id="txtDateLoadSanctioned" style="margin-bottom: 0px;" class="datepicker"
                                        maxlength="10" placeholder="DD-MM-YYYY" />
                                    <label id="lblDateLoadSanctioned" style="display: none;">
                                    </label>
                                </td>
                                <td class="bolder">
                                    <span>Voltage Type :</span>
                                </td>
                                <td>
                                    <select id="ddlVoltageSupplyReq" style="margin-bottom: 0px;" tabindex="46">
                                        <option value="0">LT</option>
                                        <option value="1">11 KV</option>
                                        <option value="2">33 KV</option>
                                        <option value="3">66 KV</option>
                                        <option value="4">Above 66 KV</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    <span>Name Of Substation :</span>
                                </td>
                                <td>
                                    <input type="text" id="txtNameOfSubstation" style="margin-bottom: 0px;" maxlength="30" />
                                    <label id="lblNameOfSubstation" style="display: none;">
                                    </label>
                                </td>
                                <td class="bolder">
                                    <span>Name Of Feeder :</span>
                                </td>
                                <td>
                                    <input type="text" id="txtNameOfFeeder" style="margin-bottom: 0px;" maxlength="30" />
                                    <label id="lblNameOfFeeder" style="display: none;">
                                    </label>
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    <span>Type Of Feeder :</span>
                                </td>
                                <td>
                                    <select style="margin-bottom: 0px;" id="ddlTypeOfFeeder">
                                        <option value="Urban">Urban</option>
                                        <option value="Mix Urban">Mix Urban</option>
                                        <option value="RDS">RDS</option>
                                        <option value="AP">AP</option>
                                        <option value="Independent">Independent</option>
                                        <option value="Industrial">Industrial</option>
                                    </select>
                                    <label id="lblTypeOfFeeder" style="display: none;">
                                    </label>
                                </td>
                                <td class="bolder">
                                    <span>Name Of Distribution Transformer :</span>
                                </td>
                                <td>
                                    <input style="margin-bottom: 0px;" type="text" id="txtDistributionTransformer" maxlength="30" />
                                    <label id="lblDistributionTransformer" style="display: none;">
                                    </label>
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    Status
                                </td>
                                <td>
                                    <select style="margin-bottom: 0px;" id="ddlProgressStatus">
                                        <option value="1">Pending</option>
                                        <option value="2" selected="selected">Accept</option>
                                        <option value="3">Reject</option>
                                    </select>
                                </td>
                                <td class="bolder">
                                    <span>Remarks :</span>
                                </td>
                                <td>
                                    <textarea maxlength="200" cols="900" id="inpRemarksDetail" style="resize: none; margin-bottom: 0px;"
                                        rows="5"> </textarea>
                                    <label id="lblRemarksDetail" style="display: none;">
                                    </label>
                                </td>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    <span>Phase Type :</span>
                                </td>
                                <td>
                                    <select id="ddlPhase" style="margin-bottom: 0px;" tabindex="46">
                                        <option value="0">Select Phase</option>
                                        <option value="1">Single Phase</option>
                                        <option value="3">Three Phase</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td style="text-align: center;" colspan="4">
                                    <input type="button" class="btn btn-success" value="Submit" id="btnSanctionLoad"
                                        onclick="return UpdateLoadApproveStatus();" />
                                    &nbsp;&nbsp;&nbsp; <a class="btn btn-success" style="display: none;" target="_blank"
                                        id="ankAuthorisation" href="javascript:void(0);">Authorisation For Connection</a>
                                    &nbsp;&nbsp;&nbsp; <a class="btn btn-success" href="ConnectionDashBoard.aspx">Back</a>
                                </td>
                            </tr>
                        </table>
                    </div>
                </div>
                <div style="display: none;" id="DvIssueDemandNoticeDetails" class="widget-box">
                    <div class="widget-header">
                        <div class="widget-toolbar">
                            <a style="color: #000 !important; width: 1120px;" id="StatusIssueDemandNotice" href="javascript:void(0);"
                                data-action="collapse"><i class="icon-chevron-down"></i><span style="width: 600px !important;">
                                    Demand Notice Issue </span>&nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                                &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; Status &nbsp; :&nbsp; <span id="spanIssueDemandNotice">
                                    Pending</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Acceptance Date : &nbsp;<span
                                        id="SiteIssueDemandNotice">NA</span></a>
                        </div>
                    </div>
                    <div class="widget-body" id="divContainer">
                        <table id="tblWrokRequired" class="table table-bordered table-striped table-condensed"
                            width="100">
                            <tbody>
                                <tr style="display: none;">
                                    <td class="bolder">
                                        Department Execution Of Work (Yes / No)
                                    </td>
                                    <td>
                                        <select style="margin-bottom: 0px;" id="ddlDepartmentExecutionOfWork">
                                            <option value="0">No</option>
                                            <option value="1">Yes</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr style="display: none;">
                                    <td class="bolder">
                                        Additional Service Connection Charges (Yes / No)
                                    </td>
                                    <td>
                                        <select style="margin-bottom: 0px;" id="ddlAdditionalServiceConnection">
                                            <option value="0">No</option>
                                            <option value="1">Yes</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        CEI Inspection (Yes / No)
                                    </td>
                                    <td>
                                        <select style="margin-bottom: 0px;" id="ddlCeiInspection" disabled="disabled">
                                            <option value="0">No</option>
                                            <option value="1">Yes</option>
                                        </select>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <div id="dvEquipment">
                            <h4 class="smaller center">
                                <i class="icon-list"></i><span class="bolder">Estimate Of Release Connection</span>
                            </h4>
                            <table id="tblEquipmentDetail " class="table table-bordered table-striped table-condensed equipmentinput"
                                width="100%">
                                <thead>
                                    <tr>
                                        <th class="bolder" style="text-align: left; width: 12%">
                                            Sr. No.
                                        </th>
                                        <th class="bolder" style="text-align: left; width: 63%;">
                                            Particular Of Work
                                        </th>
                                        <%--<th class="bolder">
                                            Unit
                                        </th>--%>
                                        <th class="bolder" style="text-align: left; width: 25%">
                                        </th>
                                        <%-- <th class="bolder">
                                            Estimated Cost [Rs] [Material + Labour
                                        </th>--%>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td class="bolder">
                                            1.
                                        </td>
                                        <td class="bolder" style="padding-left: 10px;">
                                            Length of Service line / LT Line / HT Line (meters)
                                        </td>
                                        <%-- <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpUnit1" class="nav-search-input-1"
                                                maxlength="7" />
                                            <label id="lblUnit1" style="display: none;">
                                            </label>
                                        </td>--%>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpQty1" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="10" onkeyup="AddRemoveEstimatedCost(this);" />
                                            <label id="lblQty1" style="display: none; text-align: right;">
                                            </label>
                                        </td>
                                        <%-- <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpCost1" class="nav-search-input-1 two-digits numbersOnly"
                                                onkeyup="AddRemoveEstimatedCost1(this);" maxlength="7" />
                                            <input type="hidden" id="hdnCost" value="0.00" />
                                            <input type="hidden" id="hdnEstimateCost" value="0.00" />
                                            <label id="lblCost1" style="display: none; text-align: right;">
                                            </label>
                                        </td>--%>
                                    </tr>

                                       <tr>
                                        <td class="bolder">
                                            2.
                                        </td>
                                        <td class="bolder">
                                            <table>
                                                <tr>
                                                    <td style="border-left: 0px; width: 500px;">
                                                        <span>Actual Estimated Cost for release of connection [department execution] (Rs.)</span>
                                                    </td>
                                                   <%-- <td style="border-left: 0px; width: 200px;">
                                                        <span>[Line cost + Breaker cost(if any)]</span>
                                                    </td>--%>
                                                    <%--<td style="border-left: 0px;">
                                                        <input type="text" style="margin-bottom: 0px; text-align: right; margin-left: 10px"
                                                            id="txtErectionNewDTKVA" class="nav-search-input-1" maxlength="7" />
                                                        <label id="lblErectionNewDTKVA" style="display: none;">
                                                        </label>
                                                    </td>--%>
                                                </tr>
                                            </table>
                                            <%-- <span>Erection of New DT(No.)</span>
                                             <span style="margin-left: 50px">
                                                KVA</span>
                                            <input type="text" style="margin-bottom: 0px; text-align: right; margin-left: 10px"
                                                id="txtErectionNewDTKVA" class="nav-search-input-1" maxlength="7" />--%>
                                        </td>
                                        <%--<td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpUnit3" class="nav-search-input-1"
                                                maxlength="7" />
                                            <label id="lblUnit3" style="display: none;">
                                            </label>
                                        </td>--%>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpDeptExce" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="12" />
                                            <label id="lblDeptExce" style="display: none;">
                                            </label>
                                        </td>
                                        <%-- <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpCost3" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="7" />
                                            <label id="lblCost3" style="display: none;">
                                            </label>
                                        </td>--%>
                                    </tr>


                                    <tr>
                                        <td class="bolder">
                                            3.
                                        </td>
                                        <td class="bolder">
                                            <table>
                                                <tr>
                                                    <td style="border-left: 0px; width: 500px;">
                                                        <span>Actual Estimated Cost for release of connection [self execution] (Rs.)</span>
                                                    </td>
                                                    <%--<td style="border-left: 0px; width: 200px;">
                                                        <span>[Line cost + Breaker cost(if any)]</span>
                                                    </td>--%>
                                                    <%--<td style="border-left: 0px;">
                                                        <input type="text" style="margin-bottom: 0px; text-align: right; margin-left: 10px"
                                                            id="txtErectionNewDTKVA" class="nav-search-input-1" maxlength="7" />
                                                        <label id="lblErectionNewDTKVA" style="display: none;">
                                                        </label>
                                                    </td>--%>
                                                </tr>
                                            </table>
                                            <%-- <span>Erection of New DT(No.)</span>
                                             <span style="margin-left: 50px">
                                                KVA</span>
                                            <input type="text" style="margin-bottom: 0px; text-align: right; margin-left: 10px"
                                                id="txtErectionNewDTKVA" class="nav-search-input-1" maxlength="7" />--%>
                                        </td>
                                        <%--<td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpUnit3" class="nav-search-input-1"
                                                maxlength="7" />
                                            <label id="lblUnit3" style="display: none;">
                                            </label>
                                        </td>--%>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpQty3" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="12" />
                                            <label id="lblQty3" style="display: none;">
                                            </label>
                                        </td>
                                        <%-- <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpCost3" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="7" />
                                            <label id="lblCost3" style="display: none;">
                                            </label>
                                        </td>--%>
                                    </tr>


                                    <%--       <tr>
                                        <td class="bolder">
                                            3.
                                        </td>
                                        <td class="bolder">
                                            <table>
                                                <tr>
                                                    <td style="border-left: 0px; width: 180px;">
                                                        <span>Augmentation of Existing DT</span>
                                                    </td>
                                                    <td style="border-left: 0px; width: 60px;">
                                                        <span style="margin-left: 0px">KVA From</span>
                                                    </td>
                                                    <td style="border-left: 0px;">
                                                        <input type="text" style="margin-bottom: 0px; text-align: right; margin-left: 10px"
                                                            id="txtAugumentationErectionDTFrom" class="nav-search-input-1" maxlength="7" />
                                                        <label id="lblAugumentationErectionDTFrom" style="display: none;">
                                                        </label>
                                                    </td>
                                                    <td style="border-left: 0px; width: 60px;">
                                                        <span style="margin-left: 10px">KVA To</span>
                                                    </td>
                                                    <td style="border-left: 0px;">
                                                        <input type="text" style="margin-bottom: 0px; text-align: right; margin-left: 10px"
                                                            id="txtAugumentationErectionDTTo" class="nav-search-input-1" maxlength="7" />
                                                        <label id="lblAugumentationErectionDTTo" style="display: none;">
                                                        </label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpUnit4" class="nav-search-input-1"
                                                maxlength="7" />
                                            <label id="lblUnit4" style="display: none;">
                                            </label>
                                        </td>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpQty4" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="7" />
                                            <label id="lblQty4" style="display: none;">
                                            </label>
                                        </td>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpCost4" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="7" />
                                            <label id="lblCost4" style="display: none;">
                                            </label>
                                        </td>
                                    </tr>--%>
                                    <%--        <tr>
                                        <td class="bolder">
                                            4.
                                        </td>
                                        <td class="bolder">
                                            <table>
                                                <tr>
                                                    <td style="border-left: 0px; width: 180px;">
                                                        <span>Erection of new Sub-station</span>
                                                    </td>
                                                    <td style="border-left: 0px; width: 60px;">
                                                        <span style="margin-left: 0px">KVA</span>
                                                    </td>
                                                    <td style="border-left: 0px;">
                                                        <input type="text" style="margin-bottom: 0px; text-align: right; margin-left: 10px"
                                                            id="txtErectionNewSubStationKVA" class="nav-search-input-1" maxlength="7" />
                                                        <label id="lblErectionNewSubStationKVA" style="display: none;">
                                                        </label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpUnit5" class="nav-search-input-1"
                                                maxlength="7" />
                                            <label id="lblUnit5" style="display: none;">
                                            </label>
                                        </td>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpQty5" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="7" />
                                            <label id="lblQty5" style="display: none;">
                                            </label>
                                        </td>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpCost5" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="7" />
                                            <label id="lblCost5" style="display: none;">
                                            </label>
                                        </td>
                                    </tr>--%>
                                    <%--  <tr>
                                        <td class="bolder">
                                            5.
                                        </td>
                                        <td class="bolder" style="padding-left: 10px;">
                                            Providing Circuit breaker and controlling equipment at sub-stations(No.)
                                        </td>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpUnit6" class="nav-search-input-1"
                                                maxlength="7" />
                                            <label id="lblUnit6" style="display: none;">
                                            </label>
                                        </td>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpQty6" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="7" />
                                            <label id="lblQty6" style="display: none;">
                                            </label>
                                        </td>
                                        <td>
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpCost6" class="nav-search-input-1 two-digits numbersOnly"
                                                maxlength="7" />
                                            <label id="lblCost6" style="display: none;">
                                            </label>
                                        </td>
                                    </tr>--%>
                                    <%-- <tr>
                                        <td class="bolder">
                                            6.
                                        </td>
                                        <td style="padding-left: 10px;" class="bolder">
                                            Other Charges
                                            <input type="text" class="nav-search-input-1" id="txtOtherCharges" style="margin-bottom: 0px;
                                                text-align: right; margin-left: 183px; width: 287px" />
                                            <label id="lblOtherChargesHeader" style="display: none;">
                                            </label>
                                        </td>
                                        <td>
                                        </td>
                                        <td style="padding-left: 10px;" class="bolder">
                                            Amount
                                        </td>
                                        <td>
                                            <input type="text" maxlength="7" class="nav-search-input-1 two-digits numbersOnly"
                                                id="txtOtherChargesAmt" style="margin-bottom: 0px; text-align: right;" />
                                            <label id="lblOtherChargesAmt" style="display: none;">
                                            </label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="bolder">
                                            7.
                                        </td>
                                        <td class="bolder" style="padding-left: 10px;">
                                            <label style="display: none;" id="lblTotalCostofEstReleaseHeader">
                                            </label>
                                        </td>
                                        <td>
                                        </td>
                                        <td style="padding-left: 10px;" class="bolder">
                                            Total
                                        </td>
                                        <td>
                                            <input type="text" maxlength="7" class="nav-search-input-1 two-digits numbersOnly"
                                                id="txtTotalCostofEstReleaseConn" disabled="disabled" style="margin-bottom: 0px;
                                                text-align: right;" />
                                            <label id="lblTotalCostofEstReleaseConn" style="display: none;">
                                            </label>
                                        </td>
                                    </tr>--%>
                                </tbody>
                            </table>
                            <table id="tblEstimate" class="table table-bordered table-striped table-condensed equipmentinput"
                                width="100%">
                                <thead>
                                    <tr>
                                        <td class="bolder" style="width: 12%;">
                                            4.
                                        </td>
                                        <td class="bolder" style="text-align: left; width: 63%;">
                                            Estimate No
                                        </td>
                                        <td class="bolder" style="width: 25%;">
                                            <input style="margin-bottom: 0px; text-align: right;" type="text" id="inpEquipmentNo"
                                                class="nav-search-input-1" maxlength="20" />
                                            <label id="lblEquipmentNo" style="display: none;">
                                            </label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="bolder" style="width: 12%;">
                                            5.
                                        </td>
                                        <td class="bolder" style="width: 63%; text-align: left;">
                                            Estimate Sanction By (SDO/XEN/SE)
                                        </td>
                                        <td class="bolder" style="width: 25%;">
                                            <input style="margin-bottom: 0px;" type="text" id="inpEstimatedSanctionBY" class="nav-search-input-1"
                                                maxlength="20" />
                                            <label id="lblEstimatedSanctionBY" style="display: none;">
                                            </label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="bolder" style="width: 12%;">
                                            6.
                                        </td>
                                        <td class="bolder" style="width: 63%; text-align: left;">
                                            Date of Sanction of Estimate
                                        </td>
                                        <td class="bolder" style="width: 25%;">
                                            <input style="margin-bottom: 0px;" type="text" id="inpDateOfSanctionEstimate" placeholder="dd-mm-yyy"
                                                class="nav-search-input-1 datepicker" maxlength="10" />
                                            <label id="lblDateOfSanctionEstimate" style="display: none;">
                                            </label>
                                        </td>
                                    </tr>
                                </thead>
                            </table>
                        </div>
                        <div style="clear: both;">
                        </div>
                        <h4 class="smaller center">
                            <i class="icon-list"></i><span class="bolder">Demand Notice Charges</span>
                        </h4>
                        <table id="tblEquipmentDeposited " class="table table-bordered table-striped table-condensed equipmentinput"
                            width="100">
                            <thead>
                                <tr>
                                    <th class="bolder" style="text-align: left; width: 12%;">
                                        Sr. No.
                                    </th>
                                    <th class="bolder" style="text-align: left; width: 63%;">
                                        Particulars
                                    </th>
                                    <th class="bolder" style="text-align: left; width: 25%;">
                                        Amount
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <%-- <tr>
                                    <td class="bolder">
                                        1.
                                    </td>
                                    <td class="bolder">
                                        Advance Consumption deposit charges
                                    </td>
                                    <td>
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtACDChargesIDN"
                                            class="nav-search-input-1 numbersOnly" value="0.00" maxlength="16" />
                                        <label id="lblACDChargesIDN" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>--%>
                                <tr>
                                    <td class="bolder">
                                        1.
                                    </td>
                                    <td class="bolder">
                                        Meter Security/Meter cost [Rs.]
                                    </td>
                                    <td>
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtMeterSecurityIDN"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblMeterSecurityIDN" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        2.
                                    </td>
                                    <td class="bolder">
                                        Meter Installation Charges [Rs.]
                                    </td>
                                    <td>
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtMeterInstallationCharges"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblMeterInstallationCharges" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        3.
                                    </td>
                                    <td class="bolder">
                                        Meter Cup Board Charges [Rs.]
                                    </td>
                                    <td>
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtCupBoardCharges"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblCupBoardCharges" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        4.
                                    </td>
                                    <td class="bolder">
                                        Meter/Metering Equipment Testing Charges(Including CT PT and Combo Unit) [Rs.]
                                    </td>
                                    <td>
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtMtrChargesIDN"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblMtrChargesIDN" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        5.
                                    </td>
                                    <td class="bolder">
                                        Fixed Service Connection Charges [Length upto 150 meters] [Rs.]
                                    </td>
                                    <td>
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtServiceChargesIDN"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblServiceChargesIDN" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        6.
                                    </td>
                                    <td class="bolder">
                                        Additional Service Connection charges [Length above 150 meters] [Rs.]
                                    </td>
                                    <td>
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtAdditionalServiceConnectionCharges"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblAdditionalServiceConnectionCharges" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        7.
                                    </td>
                                    <td class="bolder">
                                        Total Service Connection charges(5 + 6) [Rs.]
                                    </td>
                                    <td>
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtTotalOfFixedServiceConnectionChargesAdditionalCharges"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblTotalOfFixedServiceConnectionChargesAdditionalCharges" style="display: none;
                                            text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                 <tr>
                                    <td class="bolder">
                                        8.
                                    </td>
                                    <td class="bolder">
                                        Estimated Cost for release of connection[in case of department execution] [Rs.]
                                    </td>
                                    <td>
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtEstimateCostForReleaseConnection_departmentExec"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="LBLEstimateCostForReleaseConnection_departmentExec" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        9.
                                    </td>
                                    <td class="bolder">
                                        Estimated Cost for release of connection[in case of self execution] [Rs.]
                                    </td>
                                    <td>
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtEstimateCostForReleaseConnection"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblEstimateCostForReleaseConnection" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr style="display:none;">
                                    <td class="bolder">
                                        10.
                                    </td>
                                    <td class="bolder">
                                        Charges for the inspection of installation by CEI [Rs.]
                                    </td>
                                    <td>
                                        <input type="text" style="margin-bottom: 0px; text-align: right;" id="txtChargesfortheinspectionofinstallationbyCEI"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblChargesfortheinspectionofinstallationbyCEI" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        10.
                                    </td>
                                    <td class="bolder">
                                        Other charges (if any) [Rs.]
                                    </td>
                                    <td>
                                        <input type="text" style="margin-bottom: 0px; text-align: right;" id="txtOtherChargesIDN"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblOtherChargesIDN" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        11.
                                    </td>
                                    <td class="bolder">
                                        Supervision charges @ 1.5 % of Estimated Cost [for self execution of work] [Rs.]
                                    </td>
                                    <td>
                                        <input type="text" style="margin-bottom: 0px; text-align: right;" id="txtSupervisionchargesof_estimatecost"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblSupervisionchargesof_estimatecost" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>

                                <tr style="display:none;">
                                    <td class="bolder">
                                    </td>
                                    <td class="bolder">
                                        Total Demand Notice Amount (With Estimated Cost) (1 + 2 + 3 + 4 + 8 + 9 + 10)
                                    </td>
                                    <td>
                                        <input type="text" style="margin-bottom: 0px; text-align: right;" id="txtPartialDNWithEstimateCost"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblPartialDNWithEstimateCost" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr style="display:none;">
                                    <td class="bolder">
                                    </td>
                                    <td class="bolder">
                                        Total Demand Notice Amount (With Service Connection Charges) (1 + 2 + 3 + 4 + 5
                                        + 6 + 9 + 10)
                                    </td>
                                    <td>
                                        <input type="text" style="margin-bottom: 0px; text-align: right;" id="txtPartialDNWithServiceConnectionCharges"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblPartialDNWithServiceConnectionCharges" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <table id="tblDemandNotice" class="table table-bordered table-striped table-condensed equipmentinput"
                            width="100%">
                            <tbody>
                                <tr>
                                    <td class="bolder">
                                        Total Demand Notice Amount(In case of department execution) [Rs.]
                                    </td>
                                    <td style="width: 25%">
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtDNAmount"
                                            class="nav-search-input-1" maxlength="16" />
                                        <input type="hidden" id="hdnTotalDNAmount" value="0.00" />
                                        <label id="lblDNAmount" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        <span style="color: Red; font-weight: bold; font-size: 16px;">* </span>Total Demand
                                        Notice Amount(In case of self execution) [Rs.]
                                    </td>
                                    <td style="width: 25%">
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtTotalDNAmountSE"
                                            class="nav-search-input-1" maxlength="16" />
                                        <input type="hidden" id="hdnTotalDNAmountSE" value="0.00" />
                                        <label id="lblTotalDNAmountSE" style="display: none; text-align: right;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Demand Notice Number <span class="red">*</span>
                                    </td>
                                    <td style="width: 25%">
                                        <input style="margin-bottom: 0px; text-align: right;" type="text" id="txtDNNumber"
                                            class="nav-search-input-1 numbersOnly" maxlength="16" />
                                        <label id="lblDNNumber" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Date of Issue of Demand Notice <span class="red">*</span>
                                    </td>
                                    <td style="width: 25%">
                                        <input style="margin-bottom: 0px;" type="text" id="txtDNIssueDate" placeholder="dd-mm-yyy"
                                            class="nav-search-input-1 datepicker" maxlength="10" />
                                        <label id="lblDNIssueDate" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder" colspan="2">
                                        Remarks
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <textarea class="message" id="txtDNRemarks" rows="2" style="margin-bottom: 0px; width: 880px;
                                            resize: none;" cols="33" maxlength="500"></textarea>
                                        <br />
                                        <label id="lblDNRemarks" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <span style="color: Red; font-weight: bold; font-size: 18px;">* </span>Total Demand
                                        Notice Amount(In case of self execution)
                                        <br />
                                        1. if Estimate cost is greater than Total Service Connection Charges then (1.5 %
                                        of Estimate Cost + Other common charges).
                                        <br />
                                        2. if Total Service Connection Charges greater than Estimate cost then (1.5 % of
                                        Estimate Cost + (Total Service Connection - Estimate Cost + Other common charges)).
                                        <br />
                                        <span style="color: Red; font-weight: bold; font-size: 18px;">* </span>Supervision
                                        charges @ 1.5 % of Estimated Cost [for self execution of work]
                                        <br />
                                        <span style="color: Red; font-weight: bold;">* </span>Test report from licensed
                                        contractor for connection greater than 20 KW
                                        <br />
                                        <span style="color: Red; font-weight: bold;">* </span>Self certification of connected
                                        load for connections upto 20 KW
                                        <br />
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: center;" colspan="2">
                                        <input type="button" id="btnDNUpdate" class="btn btn-success" value="Save" onclick="return UpdateDemandNotice();" />
                                        &nbsp;&nbsp;&nbsp; <a class="btn btn-success" id="ankDemandNotice" target="_blank"
                                            style="display: none;" href='javascript:void(0);'>Demand Notice</a> &nbsp;&nbsp;&nbsp;
                                        <a class="btn btn-success" href="ConnectionDashBoard.aspx">Back</a>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div style="display: none;" id="DivCheckingDocumentDemandNoticeDetails" class="widget-box">
                    <div class="widget-header">
                        <div class="widget-toolbar">
                            <a style="color: #000 !important; width: 1120px;" id="StatusVerificationTest" href="javascript:void(0);"
                                data-action="collapse"><i class="icon-chevron-down"></i><span style="width: 600px !important;">
                                    Verification of Test Report/Self certification </span>&nbsp; &nbsp; &nbsp;&nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                                &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; Status &nbsp;
                                :&nbsp; <span id="spanVerificationTest">Pending</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                Acceptance Date : &nbsp;<span id="VerificationTestDate">NA</span></a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <table id="tblTestReport" class="table table-bordered table-striped" width="100">
                            <tbody>
                                <tr id="tr_SelfexecutionUpload">
                                    <td class="bolder">
                                        <span id="lblSelfExecutino">Self Execution Report</span>
                                    </td>
                                    <td id="td_downloadtestRpt">
                                        <a href="#" id="imgTestSelpReport" style="border-color: lightgray; border-width: 3px;
                                            width: 100px; height: 100px;" target="_blank" runat="server">Download Test Report</a>
                                        <%--<asp:Image ID="imgTestSelpReport" BorderColor="lightgray" BorderWidth="3px" Width="100px"
                                            Height="100px" runat="server" onclick="DisplayFullImage(this);" />--%>
                                    </td>
                                    <td id="td_uploadtestRpt">
                                        <input id="txtUploadFileTestReport" type="file" />
                                        <input type="hidden" id="connload" value="0" />
                                    </td>
                                </tr>
                                <tr id="tr_VerifyTestRptStatus">
                                    <td class="bolder">
                                        Status
                                    </td>
                                    <td>
                                        <select id="ddlVerifyTestReport">
                                            <option selected="selected" value="2">Accept</option>
                                            <option value="3">Reject</option>
                                        </select>
                                        <label id="lblVerifyTestReport" style="display: none;">
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Date of verification (dd-mm-yyyy) <span class="red">*</span>
                                    </td>
                                    <td>
                                        <input type="text" id="txtTRVerificationDate" maxlength="10" class="nav-search-input-1 datepicker"
                                            placeholder="DD-MM-YYYY" />
                                        <label id="lblTRVerificationDate" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Payment Type
                                    </td>
                                    <td>
                                        <select id="txtDemandPayemtType">
                                            <option value="1">Manual Mode</option>
                                            <option value="2">Online Mode</option>
                                        </select>
                                        <label id="lblDemandPayemtType" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Receipt Number<span class="red">*</span>
                                    </td>
                                    <td>
                                        <input style="" type="text" id="txtDemandReceipt" maxlength="50" class="nav-search-input-1"
                                            placeholder="Receipt Number" />
                                        <label id="lblDemandReceipt" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Receipt Date (dd-mm-yyyy)<span class="red">*</span>
                                    </td>
                                    <td>
                                        <input style="" type="text" id="txtDNReceiptDate" maxlength="10" class="nav-search-input-1 datepicker"
                                            placeholder="DD-MM-YYYY" />
                                        <label id="lblDemandReceiptDate" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder" colspan="2">
                                        Remarks
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <textarea class="message" id="txtReportRemarks" rows="2" style="width: 908px; resize: none;"
                                            cols="30" maxlength="200"></textarea>
                                        <label id="lblReportRemarks" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: center;" colspan="2">
                                        <input type="button" id="btnVerifyTestReport" class="btn btn-success" value="Save"
                                            onclick="return VerifyTestReport();" />
                                        &nbsp;&nbsp;&nbsp; <a target='_blank' href='javascript:void(0);' id="btnCEITestReport"
                                            style='text-decoration: none; margin-right: 4px; display: none;' class='btn btn-success'>
                                            CEI inspection letter </a>
                                        <%--  <a class="btn btn-success" id="anktestReport" target="_blank"
                                            style="display: none;" href='#' onclick="PrintForm(4);">Print</a> --%>
                                        &nbsp;&nbsp;&nbsp; <a class="btn btn-success" href="ConnectionDashBoard.aspx">Back</a>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                <%---- CEI----%>
                <div style="display: none;" id="dvCEIInformation" class="widget-box">
                    <div class="widget-header">
                        <div class="widget-toolbar">
                            <a style="color: #000 !important; width: 1120px;" id="A1" href="javascript:void(0);"
                                data-action="collapse"><i class="icon-chevron-down"></i><span style="width: 600px !important;">
                                    Installation & Chief Electrical </span>&nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp;&nbsp;&nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp;&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;&nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                Status &nbsp; :&nbsp; <span id="span1">Pending</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                Acceptance Date : &nbsp;<span id="spnCEIDate">NA</span></a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <table id="tblCEI" class="table table-bordered table-striped table-condensed">
                            <tbody>
                                <tr id="trCEI" class="success">
                                    <td class="bolder">
                                        Status
                                    </td>
                                    <td align="center">
                                        <select id="ddlCEI" tabindex="1" class="btn-info">
                                            <option value="1">Pending</option>
                                            <option selected="selected" value="2">Accept</option>
                                            <option value="3">Reject</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Date of NOC from Charted Engineer/CEI (optional)
                                    </td>
                                    <td>
                                        <input type="text" id="txtNOCDate" maxlength="10" class="nav-search-input-1 datepicker"
                                            placeholder="DD-MM-YYYY" style="width: 205px;" />
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder" colspan="2">
                                        Remarks (Indicate the reason for Pending/Rejection/Charted Engineer report not required.)
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <textarea class="message" id="txtCEIRemarks" rows="2" style="width: 900px;" cols="30"
                                            maxlength="500"></textarea>
                                    </td>
                                </tr>
                                <tr id='upload_CEI'>
                                    <td width="30" class="label_holder">
                                        <span class="right"><span>Upload Charted Engineer/CEI Report (optional):</span></span>
                                    </td>
                                    <td width="20">
                                        <input id="txtuploadCEI" tabindex="28" type="file" accept=".jpg,.jpeg,.png" />
                                    </td>
                                </tr>
                                <tr id='download_CEI' style="display: none;">
                                    <td width="30" class="label_holder">
                                        <span class="right"><span>CEI Report:</span><span class="red">*</span></span>
                                    </td>
                                    <td width="20">
                                        <a href="#" id="ImgCEIReport" style="border-color: lightgray; border-width: 3px;
                                            width: 100px; height: 100px;" target="_blank" runat="server">Download CEI Report</a>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: center;" colspan="2">
                                        <input type="button" id="btnCEIVerifyDetail" class="btn btn-success" onclick="return SaveCEIVerifyFiles();"
                                            value="Save" />
                                        &nbsp;&nbsp;&nbsp; <a target='_blank' href='javascript:void(0);' id="btnPrintCEIComplete"
                                            style='text-decoration: none; margin-right: 4px; display: none;' class='btn btn-success'>
                                            CEI Verification Report </a>&nbsp;&nbsp;&nbsp; <a class="btn btn-success" href="ConnectionDashBoard.aspx">
                                                Back</a>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                <%---- Issue Service Connection Order----%>
                <div style="display: none;" id="dvGenerateSCO" class="widget-box">
                    <div class="widget-header">
                        <div class="widget-toolbar">
                            <a style="color: #000 !important; width: 1120px;" id="StatusDetailsSCO" href="javascript:void(0);"
                                data-action="collapse"><i class="icon-chevron-down"></i><span style="width: 600px !important;">
                                    Detail of Service Connection Order </span>&nbsp; &nbsp; &nbsp;&nbsp; &nbsp;
                                &nbsp;&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;&nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp;&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; Status &nbsp; :&nbsp; <span id="spanDetailsSCO">Pending</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                Acceptance Date : &nbsp;<span id="DetailsSCODate">NA</span></a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <table id="tblSCOGenerate" class="table table-bordered table-striped table-condensed">
                            <tbody>
                                <tr>
                                    <td class="bolder">
                                        Status
                                    </td>
                                    <td align="center">
                                        <select id="ddlSCOGenerate">
                                            <option value="1">Pending</option>
                                            <option value="2" selected="selected">Approve</option>
                                            <option value="3">Reject</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Enter SCO Number <span class="red">*</span>
                                    </td>
                                    <td>
                                        <input type="text" id="txtSCONumber" class="nav-search-input-1 OnlyNumbers" style="text-align: right;"
                                            maxlength="16" />
                                        <label id="lblSCONumber" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Date of issue of SCO <span class="red">*</span>
                                    </td>
                                    <td>
                                        <input type="text" id="txtSCODate" placeholder="dd-mm-yyyy" class="nav-search-input-1 datepicker" />
                                        <label id="lblSCODate" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder" colspan="2">
                                        Remarks (Indicate the reason for Pending/Rejection)
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <textarea class="message" id="txtSCORemarks" rows="2" style="width: 908px;" cols="30"
                                            maxlength="200"></textarea>
                                        <label id="lblSCORemarks" style="display: none;">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: center;" colspan="2">
                                        <input type="button" id="btnSCO" class="btn btn-success" value="Save" onclick="return SaveSCONumber();" />
                                        &nbsp;&nbsp;&nbsp; <a target='_blank' href='javascript:void(0);' id="btnPrintServiceComplete"
                                            style='text-decoration: none; margin-right: 4px; display: none;' class='btn btn-success'>
                                            SCO Letter </a>&nbsp;&nbsp;&nbsp; <a class="btn btn-success" href="ConnectionDashBoard.aspx">
                                                Back</a>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
                <%---- Release The Connection----%>
                <div style="display: none;" id="dvApproveConnection" class="widget-box">
                    <div class="widget-header">
                        <div class="widget-toolbar">
                            <a style="color: #000 !important; width: 1120px;" id="StatusReleaseConnection" href="javascript:void(0);"
                                data-action="collapse"><i class="icon-chevron-down"></i><span style="width: 600px !important;">
                                    Release Connection </span>&nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp;&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;&nbsp;&nbsp; &nbsp; &nbsp;&nbsp;&nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;&nbsp;&nbsp;
                                &nbsp; &nbsp;&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;&nbsp;&nbsp; &nbsp; &nbsp;&nbsp;&nbsp; &nbsp; &nbsp;
                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;&nbsp;&nbsp;
                                Status &nbsp; :&nbsp; <span id="spanReleaseConnection">Pending</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                Acceptance Date : &nbsp;<span id="ReleaseConnectionDate">NA</span></a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <table id="tblApproveConnection" class="table table-bordered table-striped table-condensed">
                            <tbody>
                                <tr>
                                    <td class="bolder">
                                        Status
                                    </td>
                                    <td>
                                        <select id="ddlWorkStatus">
                                            <option value="2" selected="selected">Accept</option>
                                            <option value="3">Reject</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Make of Meter <span class="red">*</span>
                                    </td>
                                    <td>
                                        <input type="text" id="txtMeterMake" class="nav-search-input-1 alphanumeric" style="width: 205px;" />
                                        <label id="lblMeterMake">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Serial Number <span class="red">*</span>
                                    </td>
                                    <td>
                                        <input type="text" id="txtserialno" class="nav-search-input-1 alphanumeric" style="width: 205px;" />
                                        <label id="lblserialno">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Meter Type <span class="red">*</span>
                                    </td>
                                    <td>
                                        <select id="ddlMeterType">
                                            <option value="1">Single Phase</option>
                                            <option value="2">Three Phase</option>
                                            <option value="3">LT CT</option>
                                            <option value="3">HT-PT</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Consumer Account No. <span class="red">*</span>
                                    </td>
                                    <td>
                                        <input type="text" id="txtConsumerAccNo" class="nav-search-input-1 alphanumeric"
                                            style="width: 205px;" />
                                        <label id="lblConsumerAccountNo">
                                        </label>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="bolder">
                                        Date of connection release <span class="red">*</span>
                                    </td>
                                    <td>
                                        <input type="text" id="txtConnReleaseDate" placeholder="dd-mm-yyyy"
                                            class="nav-search-input-1 alphanumeric" style="width: 205px;" />
                                        <label id="lblConnReleaseDate" style="display: none;">
                                        </label>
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
                                        <label id="lblConnRelRemarks" style="display: none;">
                                        </label>
                                        <%--<br />
                                            <b>Remaining characters :</b><span class="bolder countdown" style="color: Red;">200</span>--%>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: center;" colspan="2">
                                        <div id="dvConnApprove">
                                            <input type="button" id="btnApproveApplication" class="btn btn-success" value="Save" />
                                            &nbsp;&nbsp;&nbsp; <a class="btn btn-success" href="ConnectionDashBoard.aspx">Back</a>
                                        </div>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnOfficeName" ClientIDMode="Static" runat="server" />
        <input type="hidden" value="0" id="hdnRegNum" />
        <input type="hidden" value="0" id="hdnApplicationId" />
        <input type="hidden" value="0" id="hdnApplicantName" />
        <input type="hidden" value="0" id="hdnApplicationStatus" />
        <input type="hidden" value="0" id="hdnLoadStatus" />
        <input type="hidden" value="0" id="hdnSiteVerificationStatus" />
        <input type="hidden" value="0" id="hdnSanctionLoadApprovedStatus" />
        <input type="hidden" value="0" id="hdnLoad" />
        <input type="hidden" value="0" id="hdnConnectionFeasibility" />
        <input type="hidden" value="0" id="hdnTestReport" />
        <input type="hidden" value="0" id="hdnFieldExecutionStatus" />
        <input type="hidden" value="0" id="hdnCERequestStatus" />
        <input type="hidden" value="0" id="hdnSCOGenerateStatus" />
        <input type="hidden" value="0" id="hdnFenigumStatus" />
        <input type="hidden" value="0" id="hdnVoltageTypeID" />
        <input type="hidden" value="0" id="hdnCategoryID" />
        <input type="hidden" value="0" id="hdnIsOldConsumer" />
        <input type="hidden" value="0" id="hdnContractDemand" />
        <input type="hidden" value="0" id="hdCategory" />
        <input type="hidden" value="0" id="hdnNewConectionReceonnectionType" />
        <input type="hidden" value="0" id="hdnConnectedLoad" />
        <input type="hidden" value="0" id="hdnConnectedLoadTo" />
        <input type="hidden" value="0" id="hdnConnectedLoadComparison" />
        
    </div>
    <div id="dvIssueFeeLoader" style="display: none; margin-left: 45%; margin-top: 20%;
        position: absolute; z-index: 0;">
        <img id="img19" src="bootstrap/img/processing.gif" />
        <strong>saving....</strong>
    </div>
    <div id="dvIssueDemandNoticeLoader" style="display: none; margin-left: 45%; margin-top: 65%;
        position: absolute; z-index: 0;">
        <img id="img1" src="bootstrap/img/processing.gif" />
        <strong>saving....</strong>
    </div>
    <div id="dvIssueFeeLoader_Loading" style="display: none; margin-left: 45%; margin-top: 20%;
        position: absolute; z-index: 0;">
        <img id="img4" src="bootstrap/img/processing.gif" />
        <strong>loading....</strong>
    </div>
    <div id="dvuploadconsumerdocs" style="margin-top: 20px;">
    </div>
    <div id="divUploadUserDocs" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Upload Documents</span>
            </h4>
        </div>
        <div id="Div2" style="display: none; margin-left: 110px; margin-bottom: 10px; margin-top: 128px;
            position: absolute; z-index: 100;">
            <img id="img2" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="Div3" style="max-height: 350px;">
            <div id="divUploadUserDetail">
                <h4 class="smaller center">
                    <i class="icon-list"></i><span class="bolder">Details of Upload Documents </span>
                </h4>
                <table id="Table3" class="table table-bordered table-striped table-condensed" width="100%"
                    style="margin-top: 20px;">
                    <tbody>
                        <tr id="Tr1">
                            <td style="width: 100px" class="bolder">
                                Document 1 Name
                            </td>
                            <td style="width: 100px;">
                                <input type="text" style="width: 130px" maxlength="30" class="nav-search-input-1 alphanumeric"
                                    id="textdocName1" />
                            </td>
                            <td colspan="1" style="width: 150px">
                                <input type="file" style="width: 200px" id="txtDocFileUpload1" accept='.jpeg,.png,.jpg,.gif' />
                                <input type="hidden" id="Hidden1" value="0" />
                            </td>
                            <td class="bolder">
                                Reason
                            </td>
                            <td>
                                <input type="text" maxlength="30" class="nav-search-input-1 alphanumeric" id="txtreason1"
                                    style="width: 200px" />
                            </td>
                        </tr>
                        <tr id="Tr2">
                            <td style="width: 200px" class="bolder">
                                Document 2 Name
                            </td>
                            <td>
                                <input type="text" style="width: 130px" maxlength="30" class="nav-search-input-1 alphanumeric"
                                    id="textdocName2" />
                            </td>
                            <td colspan="1">
                                <input type="file" style="width: 200px" id="txtDocFileUpload2" accept='.jpeg,.png,.jpg,.gif' />
                                <input type="hidden" id="Hidden2" value="0" />
                            </td>
                            <td class="bolder">
                                Reason
                            </td>
                            <td>
                                <input type="text" maxlength="200" class="nav-search-input-1 alphanumeric" id="txtreason2"
                                    style="width: 200px" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <div>
                <input type="button" id="Button1" style="float: right; margin-bottom: 10px;" class="commonbutton"
                    value="Submit" onclick="return InsertUploadDocData();" />
                <%-- <input type="button" id="Button2" style="float: right; margin-bottom: 10px;" class="commonbutton"
                    value="Online Payment" onclick="return DNPaymentVerificationOnline();" />--%>
            </div>
            <div id="Div9" style="display: none; margin-left: 410px; position: relative; z-index: 0;">
                <img id="img3" style="margin-left: 150px;" src="bootstrap/img/activity.gif" />
                <strong>saving....</strong>
            </div>
        </div>
    </div>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script defer="defer" src="Scripts/jquery-1.8.3.min.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery-ui-1.10.3.custom.min.js"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery.ui.touch-punch.min.js"></script>
    <!--w8 scripts-->
    <script defer="defer" type="text/javascript" src="themes/js/w8-elements.min.js"></script>
    <script defer="defer" type="text/javascript" src="themes/js/w8.min.js"></script>
    <script src="Scripts/Dashboard/HEPCConnectionDashboardDetail.js" type="text/javascript"></script>
    <script type="text/javascript">
        //        function PrintForm(RType) {
        //            var RegNum = $('#hdnApplicationId').val();
        //            if (RegNum != "0") {
        //                var RedirectToPage = 'ConnectionPrintPDF.aspx?RType=' + RType + '&&RegNum=' + RegNum + '';
        //                window.location.href = RedirectToPage;
        //                //document.getElementById("btnPrintProcessingApp").target = "_blank";
        //                $('#btnPrintProcessingApp a').attr('target', '_blank');
        //                $('#btnPrintInspectionofSite a').attr('target', '_blank');
        //                return false;
        //            }
        //        }
        function validate_date(txtDate) {
            var currVal = txtDate;
            if (currVal == '')
                return false;

            var rxDatePattern = /^(\d{1,2})(\/|-)(\d{1,2})(\/|-)(\d{4})$/; //Declare Regex
            var dtArray = currVal.match(rxDatePattern); // is format OK?

            if (dtArray == null)
                return false;

            //Checks for mm/dd/yyyy format.
            dtMonth = dtArray[3];
            dtDay = dtArray[1];
            dtYear = dtArray[5];

            if (dtMonth < 1 || dtMonth > 12)
                return false;
            else if ((dtDay < 1 || dtDay > 31 || dtArray[1].length != 2))
                return false;
            else if ((dtMonth == 4 || dtMonth == 6 || dtMonth == 9 || dtMonth == 11) && dtDay == 31)
                return false;
            else if (dtMonth == 2) {
                var isleap = (dtYear % 4 == 0 && (dtYear % 100 != 0 || dtYear % 400 == 0));
                if (dtDay > 29 || (dtDay == 29 && !isleap))
                    return false;
            }
            return true;
        }
        function CheckValidation() {
            var status = false;
            if ($(".startdate").is(":visible") && $(".EndDate").is(":visible")) {
                var StartDate = $('.startdate').val();
                var EndDate = $('.EndDate').val();

                var splitstartdate = $('.startdate').val().split('-');
                var splitEnddate = $('.EndDate').val().split('-');

                if ($('.startdate').val() == "") {
                    alert('Select From date first.');
                    $('.startdate').focus();
                }
                else if ($('.EndDate').val() == "") {
                    alert('Select To date first.');
                    $('.EndDate').focus();
                }
                else if (StartDate != "" && validate_date(StartDate) == false) {
                    alert('Please enter a valid start date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
                else if (EndDate != "" && validate_date(EndDate) == false) {
                    alert('Please enter a valid end date.');
                    $('.EndDate').val('');
                    $('.EndDate').focus();
                }
                else if (parseInt(splitstartdate[2].toString()) > parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
                    alert('Please enter a small date to End Date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
                else if (parseInt(splitstartdate[1].toString()) > parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {

                    alert('Please enter a small date to End Date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
                else if (parseInt(splitstartdate[0].toString()) > parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) == parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
                    alert('Please enter a small date to End Date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
                else if (parseInt(splitstartdate[2].toString()) < parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                    status = true;
                    BindMISDetailAndException();
                }
                else if (parseInt(splitstartdate[0].toString()) <= parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) <= parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                    status = true;
                    BindMISDetailAndException();
                }
                else {
                    status = true;
                    BindMISDetailAndException();
                }
                return status;
            }
            else {
                status = true;
                BindMISDetailAndException();
            }
        }


        $(document).ready(function () {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('#txtConnReleaseDate').val((currentDate <= 9 ? '0' + currentDate : currentDate) + '-' + ((currentMonth + 1) <= 9 ? '0' + (currentMonth + 1) : (currentMonth + 1)) + '-' + currentYear);
            //$('#txtDNReceiptDate').val((currentDate <= 9 ? '0' + currentDate : currentDate) + '-' + ((currentMonth + 1) <= 9 ? '0' + (currentMonth + 1) : (currentMonth + 1)) + '-' + currentYear);
            $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            // $('.datepickerNew').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, minDate: new Date(currentYear, currentMonth, currentDate) });

            $('.datepickerNew').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true });

            $('.datepickerPaymentDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true });

            var lihtml = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlMD = '<li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li id="lblSubDivisionWiseReceiveUnit"><a class="reports" href="SubdivisionReceiveUnit.aspx"><i class=" icon-user"></i>SubDivision Wise Receive Unit</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlDivision = '<li id="FeederWiseRibTarget"><a class="reports" href="FeederWiseRibTarget.aspx"><i class="icon-hand-right"></i>Feeder Wise Rib Target Beta </a></li><li id="SubStationReading"><a class="reports" href="SubStationReading.aspx"><i class="icon-hand-right"></i>Sub-Station Reading</a></li><li id="ReceiveUnit"><a class="reports" href="FederReading.aspx"><i class="icon-tint"></i>Receive Unit </a></li><li id="FeederMaster"><a class="reports" href="Feeder.aspx"><i class=" icon-user"></i>Feeder</a></li><li id="RIBTarget"><a class="reports" href="RibTarget.aspx"><i class="icon-book"></i> RIB Target</a></li><li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li id="lblSubDivisionWiseReceiveUnit"><a class="reports" href="SubdivisionReceiveUnit.aspx"><i class=" icon-user"></i>SubDivision Wise Receive Unit</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlSubDivision = '<li id="Feeder"><a class="reports" href="Feeder.aspx"><i class=" icon-user"> </i>Feeder</a></li><li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li><a onclick="ShowPasswordPopup();" href="javascript:void(0);"><i class="icon-lock"></i>Change Password </a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';

            // Remove Welcome Links Based on Roles
            if ($('#hdnType').val() == "3") {
                $('ul#user_menu').html(lihtmlSubDivision);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#btnSearchConnection').hide();
            }
            else if ($('#hdnType').val() == "2" || $('#hdnType').val() == "15" || $('#hdnType').val() == "20") {
                $('ul#user_menu').html(lihtmlMD);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }
            else if ($('#hdnType').val() == "4") {
                $('ul#user_menu').html(lihtml);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }
            //hdnCompCode.Value = Session["CmpCode"].ToString();
            else if ($('#hdnType').val() == "5") {
                $('ul#user_menu').html(lihtmlDivision);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }

            $("#ddlApplicationPaymentMode").change(function () {
                if ($("#ddlApplicationPaymentMode option:selected").val() == 2) {
                    $("#txtApplicationFee").show();
                    $("#lblApplicationFee").hide();
                }
                else {
                    $("#txtApplicationFee").hide();
                    $("#lblApplicationFee").show();
                }
            });
            $("#ddlApplicationSiteVist").change(function () {
                if ($("#ddlApplicationSiteVist option:selected").val() == 2) {
                    $("#dateofSiteVisit").hide();
                    $("#txtSiteVisitIntimation").hide();
                }
                else {
                    $("#dateofSiteVisit").show();
                    $("#txtSiteVisitIntimation").show();
                }
            });

        });

        //Show Tooltip
        function CaptionTooltip(data) {
            $(data).tooltip('show');
        }

        function ApplyNewConnection() {
            var CircleCode = $('#hdnCircleCode').val();
            var SubDivisionCode = $('#hdnSubDivisionCode').val();
            if (CircleCode != "" && SubDivisionCode != "") {
                var RedirectToPage = 'OnLineNewConnection.aspx?CCode=' + CircleCode + '&&SDCode=' + SubDivisionCode + '';
                window.location.href = RedirectToPage;
            }
        }

        function UpdateConnection() {
            var RedirectToPage = 'UpdateExistingConnection.aspx';
            window.location.href = RedirectToPage;
            //$('#dvUpdateForm').modal('show');
        }

        // AlphaNumeric
        $('.EFormNumber').keyup(function () {
            var initVal = $(this).val();
            outputVal = initVal.replace(/[^0-9a-zA-Z .\-\s]/, "");
            if (initVal != outputVal) {
                $(this).val(outputVal);
            }
        });

        function ShowMISHTReport() {
            window.location = "MISHTTracking.aspx";
        }
        function ShowOverallSummary() {
            window.location = "CompleteConsumerTracking.aspx";
        }

    </script>
    </form>
</body>
</html>
