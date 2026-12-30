<%@ Page Language="C#" AutoEventWireup="true" CodeFile="GeneralConsumerTracking.aspx.cs"
    Inherits="GeneralConsumerTracking" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Track Connection - DHBVN Haryana Bijli Vitran Nigam</title>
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
   <%-- <link rel="stylesheet" href="themes/css/w8-skins.min.css" />--%>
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
        
        .submitbtn
        {
            background-image: linear-gradient(#97c16b, #8ab959);
            border-bottom: 1px solid #648c3a;
            color: #fff;
            cursor: pointer;
            height: 35px;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            text-shadow: 1px 1px 0px rgba(0,0,0,0.3);
            overflow: hidden;
            outline: none;
            width: 200px;
        }
        
        .submitbtnNew
        {
            background-image: linear-gradient(#97c16b, #8ab959);
            border-bottom: 1px solid #648c3a;
            border-radius: 6px;
            color: #fff;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            height: 35px;
            outline: medium none;
            overflow: hidden;
            text-shadow: 1px 1px 0 rgba(0, 0, 0, 0.3);
            width: 100px;
        }
    </style>
</head>
<body style="font-family: 'Ubuntu', sans-serif !important;">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="True">
    </asp:ScriptManager>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand">
                    <img src="bootstrap/img/dhbvn_small.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                    Nigam </small>
                <!--/.brand-->
                <!-- <ul class="nav ace-nav pull-right">
                    <small class="brand">
                        <img src="bootstrap/img/dhbvn_small.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                        Nigam </small>
                </ul>-->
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
                                <div style="width: 87%; float: left;">
                                    <table style="width: 100%; font-family: Calibri !important;" class="table table-bordered table-striped table-condensed">
                                        <tr class="success">
                                            <td colspan="6">
                                                <a href="javascript:void(0)" class="btn btn-small btn-success pull-right" style="text-decoration: none;
                                                    cursor: pointer;" onclick='gotoback()'>Go to Login Page</a>
                                            </td>
                                        </tr>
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
                                                Name of Father/Husband/Director/Partner
                                            </td>
                                            <td>
                                                <span id="lblNameOfFather" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="bolder">
                                                Connected Load(KW)
                                            </td>
                                            <td>
                                                <span id="lblConnectedLoad" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Contract Demand(KVA)
                                            </td>
                                            <td>
                                                <span id="lblContractDemand" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                BHP
                                            </td>
                                            <td>
                                                <span id="lblBHP" style="color: Black;"></span>
                                            </td>
                                        </tr>
<%--                                        <tr id="tr_BDInfo" style='display: none;'>
                                            <td class="bolder">
                                                Payment Mode
                                            </td>
                                            <td>
                                                <span id="lblBDPaymentMode" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Initial Amount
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
                                        <tr id="tr_AdditionalPaymentInfo" style='display: none;'>
                                            <td class="bolder">
                                                Additional Payment Mode
                                            </td>
                                            <td>
                                                <span id="spnAdditionalPaymentMode" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Additional Amount
                                            </td>
                                            <td>
                                                <span id="spnAdditionalAmount" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Additional Payment Receipt No.
                                            </td>
                                            <td>
                                                <span id="spnAdditionalReceiptNo" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr id="tr_AdditionalPaymentReceiptDate" style="display: none;">
                                            <td class="bolder">
                                                Additional Payment Receipt Date
                                            </td>
                                            <td colspan="5">
                                                <span id="lblBDAdditionalPaymentReceiptDate" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr id="tr_ReconnNewMtrRequired" style='display: none;'>
                                            <td class="bolder">
                                                <span class="ReconnNewMtrRequired" style="color: Black;"></span>New Meter Payment
                                                Mode
                                            </td>
                                            <td>
                                                <span id="lblBDReconnNewMtrRequiredPaymentMode" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                <span class="ReconnNewMtrPaymentAmt" style="color: Black;"></span>New Meter Payment
                                                Amount
                                            </td>
                                            <td>
                                                <span id="lblBDReconnNewMtrPaymentAmt" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                <span class="ReconnNewMtrPaymentReceiptNo" style="color: Black;"></span>New Meter
                                                Payment Receipt No.
                                            </td>
                                            <td>
                                                <span id="lblBDReconnNewMtrPaymentReceiptNo" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr id="tr_BDDemandNoticeInfo" style='display: none;'>
                                            <td class="bolder">
                                                Demand Notice Payment Mode
                                            </td>
                                            <td>
                                                <span id="lblBDDemandNoticePaymentMode" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                DN Amount
                                            </td>
                                            <td>
                                                <span id="lblBDDemandNoticeAmtPaid" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                DN Receipt No.
                                            </td>
                                            <td>
                                                <span id="lblBDDemandNoticeReceiptNo" style="color: Black;"></span>
                                            </td>
                                        </tr>--%>
                                        <tr id="td_hepc" style="display: none;">
                                            <td class="bolder">
                                                Agency Name
                                            </td>
                                            <td colspan="2">
                                                <span id="spnAgencyName" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                CAF PIN
                                            </td>
                                            <td colspan="2">
                                                <span id="spnCAFPin" style="color: Black;"></span>
                                            </td>
                                        </tr>
<%--                                        <tr id="tr_ReceiptDate" style="display: none;">
                                            <td class="bolder">
                                                Intial Payment Receipt Date
                                            </td>
                                            <td colspan="5">
                                                <span id="lblBDReceiptDate" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr id="tr_ReconnReceiptDate" style="display: none;">
                                            <td class="bolder">
                                                New Meter Payment Receipt Date
                                            </td>
                                            <td colspan="5">
                                                <span id="lblBDReconnReceiptDate" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr id="tr_DNReceiptDate" style="display: none;">
                                            <td class="bolder">
                                                DN Payment Receipt Date
                                            </td>
                                            <td colspan="5">
                                                <span id="lblBDDNReceiptDate" style="color: Black;"></span>
                                            </td>
                                        </tr>--%>
                                        <tr>
                                            <td class="bolder">
                                                Address
                                            </td>
                                            <td colspan="3">
                                                <span id="lblPermanent" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Account No.
                                            </td>
                                            <td>
                                               <span id="lblAccountNumber" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr>
                                        <td class="bolder">
                                                Premises Type
                                            </td>
                                            <td>
                                               <span id="lblTypeofPremises" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                               Area
                                            </td>
                                            <td>
                                               <span id="spanArea" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder">
                                                Old ApplicationNumber
                                            </td>
                                            <td>
                                                <span id="lblOldApplicationNumber" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="bolder" id="tdDemandNotice">
                                                <span id="lblDemandNotice">Date of Demand Notice Issue</span>
                                            </td>
                                            <td id="inpDemandNoticeDate">
                                                <span id="spanDemandNotice" style="color: Black;"></span>
                                            </td>
                                            <td class="bolder" id="lblStatusDate">
                                                <span id="spanStatusName"></span>
                                            </td>
                                            <td colspan="3" id="inpStatusDate">
                                                <span id="spanStatusDate" style="color: Black;"></span>
                                            </td>
                                        </tr>
                                        <tr id="tr_RejectedRemarks" style="display: none;">
                                            <td class="bolder" id="td_Remarks">
                                                <span id="span_Remarks">Remarks</span>
                                            </td>
                                            <td colspan="5">
                                                <span id="lblRejectedRemarks" style="color: Red; font-weight: bold;"></span>
                                            </td>
                                        </tr>

                                         <tr id="tr_RefundDetail" style="display: none;">
                                            <td class="bolder" id="td1">
                                                <span id="span1">Initial Refund ID</span>
                                            </td>
                                            <td>
                                                <span id="spnRefundID"></span>
                                            </td>
                                            <td class="bolder" id="td2">
                                                <span id="span2">Refund Amount</span>
                                            </td>
                                            <td>
                                                <span id="spnRefundAmount"></span>
                                            </td>
                                            <td class="bolder" id="td3">
                                                <span id="span3">Refund Date (dd/mm/yyyy)</span>
                                            </td>
                                            <td>
                                                <span id="spnRefundDate"></span>
                                            </td>
                                        </tr>

                                         <tr id="tr_RefundDetailD" style="display: none;">
                                            <td class="bolder" id="td1D">
                                                <span id="span1D">Demand Refund ID</span>
                                            </td>
                                            <td>
                                                <span id="spnRefundIDD"></span>
                                            </td>
                                            <td class="bolder" id="td2D">
                                                <span id="span2D">Refund Amount</span>
                                            </td>
                                            <td>
                                                <span id="spnRefundAmountD"></span>
                                            </td>
                                            <td class="bolder" id="td3D">
                                                <span id="span3D">Refund Date (dd/mm/yyyy)</span>
                                            </td>
                                            <td>
                                                <span id="spnRefundDateD"></span>
                                            </td>
                                        </tr>




                                        <tr id="tr_RefundDetailA" style="display: none;">
                                            <td class="bolder" id="td1A">
                                                <span id="span1A">Additional Refund ID</span>
                                            </td>
                                            <td>
                                                <span id="spnRefundIDA"></span>
                                            </td>
                                            <td class="bolder" id="td2A">
                                                <span id="span2A">Refund Amount</span>
                                            </td>
                                            <td>
                                                <span id="spnRefundAmountA"></span>
                                            </td>
                                            <td class="bolder" id="td3A">
                                                <span id="span3A">Refund Date (dd/mm/yyyy)</span>
                                            </td>
                                            <td>
                                                <span id="spnRefundDateA"></span>
                                            </td>
                                        </tr>

                                        <tr id="tr_chargesnotpaid">
                                            <td colspan="6">
                                                <span style="color: Red;">Note: Consumer can also pay Application Fee and ACD Charges
                                                    online from here if he/she not paid yet.</span>
                                            </td>
                                        </tr>
                                        <tr id="tr3">
                                            <td colspan="6">
                                                <span style="color: Blue;"><b style="color: Blue;">Mandatory* : If consumer did not pay
                                                    charges please pay with in 7 days from the date of apply otherwise application will
                                                    be cancelled.</b></span>
                                            </td>
                                        </tr>
                                        <tr class="success">
                                            <td colspan="6">
                                                <a id="DemandNoticepayment" href='#' onclick="ComplianceOfDN();" style='text-decoration: none;
                                                    margin-right: 4px;' class='btn btn-mini btn-danger no-radius'>Demand Notice Payment</a>
                                                &nbsp; &nbsp; <a id="ApplicationFeePayment" onclick="FinalSaveOnConsumerTracking();"
                                                    style='text-decoration: none; margin-right: 4px;display:none;' class='btn btn-mini btn-danger no-radius'
                                                    title="Click here to pay Application Fee and ACD Charges Online.">Application Fee
                                                    Payment Online</a> &nbsp; <a id="ApplicationFeePaymentOther" onclick="FinalSaveOnConsumerTrackingOther();"
                                                        style='text-decoration: none; margin-right: 4px; display: none;' class='btn btn-mini btn-danger no-radius'
                                                        title="">Other Payment Online </a>&nbsp; <a id="a_ReconnectionNewMeterCharges" onclick="ReconnectionNewMeterCharges();"
                                                            style='text-decoration: none; margin-right: 4px; display: none;' class='btn btn-mini btn-danger no-radius'
                                                            title="">Reconnection New Meter Charges </a>
                                            </td>
                                        </tr>
                                     <%--   <tr class="success">
                                            <td colspan="6">
                                                   <a id="AcceptancePrint1"
                                                        target="_blank" href='javascript:void(0);'>Acknowledgement Report</a> &nbsp;
                                                &nbsp; <a id="ankSiteVisit1" target="_blank" href='javascript:void(0);'>Letter of Site
                                                    Inspection</a> &nbsp; &nbsp; <a href='javascript:void(0);' target="_blank" id="ankCertificateSiteVerification1">
                                                        Certificate of Site Verification</a>&nbsp; &nbsp; <a target="_blank" id="ankAuthorisation1"
                                                            href='javascript:void(0);'>Authorisation For Connection</a>&nbsp; &nbsp;
                                                <a target="_blank" id="ankDemandNotice1" href='javascript:void(0);'>Demand Notice</a>
                                                &nbsp; &nbsp;<a target="_blank" id="ankSelfExectionReport" href='javascript:void(0);'>Self
                                                    Execution Report</a> &nbsp; &nbsp;<a target="_blank" id="ankTestReport" href='javascript:void(0);'>Test
                                                        Report</a>
                                            </td>
                                        </tr>--%>
<%--                                        <tr class="success">
                                            <td colspan="3">
                                                        CEI Verification letter &nbsp; &nbsp; <a target="_blank" id="btnPrintServiceComplete1"
                                                            href='javascript:void(0);'>SCO letter</a> &nbsp; &nbsp; <a target="_blank" id="btnConsumerConnectionRelease"
                                                                href='javascript:void(0);' style="display: none;">ReleaseConnectionCertificate</a>
                                            </td>
                                            <td colspan="4">
                                                Current Status Of Application : <span id="LastUpdateStatusForConsumer"></span>
                                            </td>
                                        </tr>--%>
                                        <tr>
                                            <td colspan="7" class="bolder">
                                                Current Status Of Application : <span id="LastUpdateStatusForConsumer"></span>
												<a id="Feedback" style="text-align: center; margin-left:600px; font-size:16px;"  >Feedback</a>
												
                                            </td>
											
											
                                        </tr>
                                        <tr class="success" id="BackToDashBoardID" style="display: none;">
                                            <td colspan="7">
                                                <a class="btn btn-success" href="ConnectionDashBoard.aspx" style="margin-left: 400px;"
                                                    title="Back to Dashboard">Back</a>
                                            </td>
                                        </tr>
                                        <tr id="tr_DemandNoticeIssueAbove500kw" style="display: none;">
                                            <td colspan="7">
                                                <span style="margin-left: 0px; font-weight: bold;">Note :</span><span style="font-weight: bold;
                                                    margin-left: 5px; font-size: 14px;">The applicant/consumer should upload the receipt
                                                    of service connection charges along with receipt of CEI fee deposited and copy of
                                                    CEI/Chartered Engineer Report.</span>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <div style="width: 12%; float: right;">
                                    <table style="width: 100%;" class="table table-bordered table-striped table-condensed">
                                        <tr style="display:none;">
                                            <td style="border: 1px solid double;">
                                                <img id="UserPic" alt="User Pic" style="border: 1px solid double;" width="120px"
                                                    height="120px" />
                                            </td>
                                        </tr>
                                        <tr style="display:none;">
                                            <td>
                                            </td>
                                        </tr>
                                    </table>
                                    <table style="width: 100%; display: none;" class="table table-bordered table-striped table-condensed"
                                        id="tbl_uploaddocuments">
                                        <tr>
                                            <td>
                                                <a id="uploaddocuments" href='#' onclick="UploadConsumerDocs();" style='text-decoration: none;
                                                    width: 100px; margin-right: 4px;' class='btn btn-mini btn-danger no-radius'>Upload
                                                    Document</a>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <div id="dvIssueFeeLoader_Loading" style="display: none; margin-left: 35%; margin-top: 10%;
                                    position: absolute; z-index: 0;">
                                    <img id="img3" src="bootstrap/img/processing.gif" />
                                    <strong>loading....</strong>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div id="dvDemandNotice" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">Demand Notice Payment</span>
            </h4>
        </div>
        <div id="dvDNLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 128px; position: absolute; z-index: 100;">
            <img id="img10" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvDNBody" style="max-height: 350px;">
            <div id="dvGetDNPaymentForVerification" style="margin-top: 20px;">
            </div>
            <div id="dvGetIssuedDemandNotice" style="margin-top: 20px;">
            </div>
            <table id="tblComplianceDetail" class="table table-bordered table-striped table-condensed"
                width="100%" style="margin-top: 20px;">
                <tbody>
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
                        </tr>
                    </thead>
                    <tbody>
                        <tr style="display: none;">
                            <td class="bolder">
                                1.
                            </td>
                            <td class="bolder">
                                ACD charges
                            </td>
                            <td>
                                <input type="text" itemno="4" id="txtACDChargesCDN" class="nav-search-input-1 two-digits amount"
                                    style="width: 90px;" maxlength="16" />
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
                                <input type="text" itemno="2" id="txtMtrSecurityCDN" class="nav-search-input-1 two-digits amount"
                                    style="width: 90px;" maxlength="16" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                3.
                            </td>
                            <td class="bolder">
                                Meter Installation Charges
                            </td>
                            <td>
                                <input type="text" id="txtMeterInstallationCharges" class="nav-search-input-1 two-digits amount"
                                    style="width: 90px;" maxlength="16" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                4.
                            </td>
                            <td class="bolder">
                                Meter Cup Board Charges
                            </td>
                            <td>
                                <input type="text" id="txtCupBoardCharges" class="nav-search-input-1 two-digits numbersOnly"
                                    maxlength="17" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                5.
                            </td>
                            <td class="bolder">
                                Meter Testing Charges
                            </td>
                            <td>
                                <input type="text" itemno="3" id="txtMtrTestCDN" class="nav-search-input-1 two-digits amount"
                                    style="width: 90px;" maxlength="18" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                6.
                            </td>
                            <td class="bolder">
                                Fixed Service Connection Charges
                            </td>
                            <td>
                                <input type="text" itemno="1" id="txtSCChargesCDN" class="nav-search-input-1 two-digits amount"
                                    style="width: 90px;" maxlength="16" />
                            </td>
                        </tr>
                        <%--<tr>
                            <td class="bolder">
                                6.
                            </td>
                            <td class="bolder">
                                Supervision Charges
                            </td>
                            <td>
                                <input type="text" itemno="5" id="txtSuperChargesCDN" class="nav-search-input-1 two-digits amount"
                                    style="width: 90px;" maxlength="16" />
                            </td>
                        </tr>--%>
                        <tr>
                            <td class="bolder">
                                7.
                            </td>
                            <td class="bolder">
                                Additional Service Connection charges
                            </td>
                            <td>
                                <input type="text" id="txtAdditionalServiceConnectionCharges" class="nav-search-input-1 two-digits numbersOnly"
                                    maxlength="16" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                8.
                            </td>
                            <td class="bolder">
                                Estimated Cost for release of connection
                            </td>
                            <td>
                                <input type="text" id="txtEstimateCostForReleaseConnection" class="nav-search-input-1 two-digits numbersOnly"
                                    maxlength="16" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                                9.
                            </td>
                            <td class="bolder">
                                Charges for the inspection of installation by CEI
                            </td>
                            <td>
                                <input type="text" id="txtChargesfortheinspectionofinstallationbyCEI" class="nav-search-input-1 two-digits numbersOnly"
                                    maxlength="16" />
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
                                <input type="text" id="txtOtherCharges" class="nav-search-input-1 two-digits numbersOnly" />
                            </td>
                        </tr>
                        <tr>
                            <td class="bolder">
                            </td>
                            <td class="bolder">
                                TotalAmount
                            </td>
                            <td>
                                <input type="text" id="txtTotalDemandNoticeAmount" class="nav-search-input-1 two-digits numbersOnly" />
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
                       <%-- <tr id="tstUPloadControl">
                            <td class="bolder">
                                Test Report
                            </td>
                            <td colspan="3">
                                <input id="txtUploadFileTestReport" type="file" />
                                <input type="hidden" id="connload" value="0" />
                            </td>
                        </tr>
                        <tr id="SelfExecution">
                            <td class="bolder">
                                Self Execution Report
                            </td>
                            <td colspan="3">
                                <input id="inpSelfExecutionReport" type="file" />
                            </td>
                        </tr>--%>
                        <tr id="tr_SafetyEngineerRpt" style="display: none;">
                            <td class="bolder">
                                Safety Engineer/CEI Inspection Report
                            </td>
                            <td id="td_downloadCEIRpt" style="display: none;">
                                <a href="#" id="imgCEIRpt" style="border-color: lightgray; border-width: 3px; width: 100px;
                                    height: 100px;" target="_blank" runat="server">Download CEI/Safety Engineer Report</a>
                            </td>
                            <td id="td_uploadCEIRpt">
                                <input id="txtCEIInspectionRpt" type="file" accept=".jpeg,.jpg,.png,.pdf,.doc,.docx" />
                            </td>
                        </tr>
                        <tr id="tstNameOfLicenceContractor">
                            <td class="bolder">
                                Name of License / Contractor/Self
                            </td>
                            <td>
                                <input type="text" id="txtContratcorName" class="nav-search-input-1 alphanumeric"
                                    maxlength="30" />
                            </td>
                            <td class="bolder">
                                Date Of Uploading (dd-mm-yyyy) <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="txtTestReportDate" placeholder="DD-MM-YYYY" class="nav-search-input-1 datepicker" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <%-- <table id="tblDNPayVeri" class="table table-bordered table-striped table-condensed"
                width="100%" style="margin-top: 20px;">
                <tbody>
                    <tr>
                        <td class="bolder">
                            Date Of Complete Compliance Of Demand Notice (dd-mm-yyyy) <span class="red">*</span>
                        </td>
                        <td>
                            <input type="text" id="txtDateOfCompliance" placeholder="DD-MM-YYYY" class="nav-search-input-1 datepicker clsDatePicker" />
                        </td>
                    </tr>
                </tbody>
            </table>--%>
            <div>
                <%-- <input type="button" id="btnPaymentVerification" style="float: right; margin-bottom: 10px;"
                    class="commonbutton" value="Manual at subdivission" onclick="return DNPaymentVerification();" />--%>
                <input type="button" id="btnOnline" style="float: right; margin-bottom: 10px;" class="commonbutton"
                    value="Online Payment" onclick="return DNPaymentVerificationOnline();" />
            </div>
            <div id="dvIssueFeeLoader" style="display: none; margin-left: 410px; position: relative;
                z-index: 0;">
                <img id="img19" style="margin-left: 150px;" src="bootstrap/img/activity.gif" />
                <strong>saving....</strong>
            </div>
        </div>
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
            <img id="img1" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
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
                                <input type="file" style="width: 200px" id="txtDocFileUpload1" accept=".gif,.jpeg,.jpg,.png,.pdf" />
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
                                <input type="file" style="width: 200px" id="txtDocFileUpload2" accept=".gif,.jpeg,.jpg,.png,.pdf" />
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
                <img id="img2" style="margin-left: 150px;" src="bootstrap/img/activity.gif" />
                <strong>saving....</strong>
            </div>
        </div>
    </div>
    <div aria-hidden="false" aria-labelledby="myModalLabel" role="dialog" tabindex="-1"
        class="modal fade in" style="width: 500px; left: 69%; top: 20%; bottom: 10%;
        height: 400px; display: none;" id="dvConfirmBox">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="btn btn-xs btn-danger pull-right" data-dismiss="modal"
                        aria-hidden="true">
                        X</button>
                    <h2 style="color: White; font-size: 18px;" class="modal-title" id="H1">
                        Payment Detail</h2>
                </div>
                <div style="height: 278px; overflow-y: auto; margin-top: 0px;" class="modal-body"
                    id="dvpaymnet">
                    <table style="width: 100%; float: left; text-align: left;">
                        <tbody>
                            <tr>
                                <td>
                                    <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Total
                                        Fee is : <span style="font-weight: bold; margin-left: 5px">Rs.</span><span id="spnTotalAppFee"
                                            style="font-weight: bold;"> </span></span>
                                    <br />
                                    <ol type="a">
                                        <li><span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">Application Processing Fee :<span style="font-weight: bold; margin-left: 5px">Rs.</span>
                                            <span id="spnApplicationFee" style="font-weight: bold;"></span></span></li>
                                        <li id="tr_ACDCharges"><span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">Advance Consumption Deposit Fee : <span style="font-weight: bold;
                                                margin-left: 5px">Rs.</span><span id="spnACDCharges" style="font-weight: bold; text-align: right;"></span></span>
                                        </li>
                                        <li id="tr_reconnectioncharges"><span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">Reconnection Charges :<span style="font-weight: bold; margin-left: 5px">Rs.</span>
                                            <span id="spnReconnectionCharges" style="font-weight: bold; text-align: right;">
                                            </span></span></li>
                                        <li class="Demand"><span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">Meter Security/Meter cost : <span style="font-weight: bold; margin-left: 5px">
                                                Rs.</span><span id="spnMeterCost" style="font-weight: bold; text-align: right;"></span></span>
                                        </li>
                                        <li class="Demand"><span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;">
                                            Meter Installation Charges : <span style="font-weight: bold; margin-left: 5px">Rs.</span><span
                                                id="spnMeterInstlcharge" style="font-weight: bold; text-align: right;"></span></span>
                                        </li>
                                        <li class="Demand"><span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">Meter Cup Board Charges : <span style="font-weight: bold; margin-left: 5px">
                                                Rs.</span><span id="spnMeterCupcharge" style="font-weight: bold; text-align: right;"></span></span>
                                        </li>
                                        <li class="Demand"><span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">LT-CTs [set of 4] Charges : <span style="font-weight: bold; margin-left: 5px">
                                                Rs.</span><span id="spnLTCTsSet" style="font-weight: bold; text-align: right;"></span></span>
                                        </li>
                                        <li class="Demand"><span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">Meter Testing Charges :<span style="font-weight: bold; margin-left: 5px">Rs.</span>
                                            <span id="spnMeterTstcharge" style="font-weight: bold; text-align: right;"></span>
                                        </span></li>
                                        <li class="Demand"><span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">LT-CT Testing Charges :<span style="font-weight: bold; margin-left: 5px">Rs.</span>
                                            <span id="spnLTCTTesting" style="font-weight: bold; text-align: right;"></span></span>
                                        </li>
                                        <li class="Demand"><span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">Fixed Service Connection Charges :<span style="font-weight: bold;
                                                margin-left: 5px">Rs.</span> <span id="spnFixScocharge" style="font-weight: bold;
                                                    text-align: right;"></span></span></li>
                                    </ol>
                                    <br />
                            </tr>
                            <tr>
                                <td style="height: 5px;">
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <div id="dvOnlinePayment" align="center" class="submitbtn" style="width: 21%; float: right;
                                        margin-right: 170px; height: 25px;">
                                        <div style="padding-top: 2px; height: 21px">
                                            <a onclick="window.open('testpay.aspx?Circle='+document.getElementById('hdnCircle').value+'&Demand='+document.getElementById('hdnDemand').value+'&name='+document.getElementById('hdnRegistrationNumber').value,'_self')"
                                                title="Click here to pay fee online." style="color: white; text-decoration: none;
                                                font-size: 16px;" href="javascript: void(0)">Pay Now</a>
                                        </div>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;"
                        id="dvFinalSaveLoading">
                        <div style="margin: 154px 0 0 -400px">
                            <img src="bootstrap/img/activity.gif" id="img4">
                            <strong>saving....</strong>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div aria-hidden="false" aria-labelledby="myModalLabel" role="dialog" tabindex="-1"
        class="modal fade in" style="width: 500px; left: 69%; top: 20%; bottom: 10%;
        height: 390px; display: none;" id="dvConfirmBox1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="btn btn-xs btn-danger pull-right" data-dismiss="modal"
                        aria-hidden="true">
                        X</button>
                    <h2 style="color: White; font-size: 18px;" class="modal-title" id="H2">
                        Additional Payment Detail</h2>
                </div>
                <div style="height: 278px; overflow-y: auto; margin-top: 0px;" class="modal-body"
                    id="Div1">
                    <table style="width: 100%; float: left; text-align: left;">
                        <tbody>
                            <tr>
                                <td>
                                    <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">
                                        <span id="spnTotalAdditionalPaymentHeader" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">Total Additional Payment</span>:<span style="font-weight: bold;
                                                margin-left: 5px">Rs.</span> <span id="spnTotalAdditionalPaymentCharges" style="font-weight: bold;
                                                    margin-left: 3px;"></span></span>
                                    <br />
                                </td>
                            </tr>
                            <tr id="tr_DefaultingAmount">
                                <td>
                                    <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">
                                        1. <span id="spnDefaultingAmountHeader" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">Defaulting Amount</span>:<span style="font-weight: bold; margin-left: 5px">Rs.</span>
                                        <span id="spnDefaultingAmountTxt" style="font-weight: bold; margin-left: 3px;"></span>
                                    </span>
                                    <br />
                                </td>
                            </tr>
                            <tr id="tr_LineCharges">
                                <td>
                                    <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">
                                        2. <span id="spnLineChargesHeader" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px">Line Charges</span>:<span style="font-weight: bold; margin-left: 5px">Rs.</span>
                                        <span id="spnLineChargesTxt" style="font-weight: bold; margin-left: 3px;"></span>
                                    </span>
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">
                                        3. <span id="OtherPayment" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px"></span>:<span style="font-weight: bold; margin-left: 5px">Rs.</span>
                                        <span id="spnPaymnet" style="font-weight: bold; margin-left: 3px;"></span></span>
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 5px;">
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <div id="Div5" align="center" class="submitbtn" style="width: 21%; float: right;
                                        margin-right: 170px; height: 25px;">
                                        <div style="padding-top: 2px; height: 21px">
                                            <a onclick="window.open('testpay.aspx?Circle='+document.getElementById('hdnCircle').value+'&Demand='+document.getElementById('hdnDemand').value+'&name='+document.getElementById('hdnRegistrationNumber').value,'_self')"
                                                title="Click here to pay fee online." style="color: white; text-decoration: none;
                                                font-size: 16px;" href="javascript: void(0)">Pay Now</a>
                                        </div>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;"
                        id="Div6">
                        <div style="margin: 154px 0 0 -400px">
                            <img src="bootstrap/img/activity.gif" id="img5">
                            <strong>saving....</strong>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div aria-hidden="false" aria-labelledby="myModalLabel" role="dialog" tabindex="-1"
        class="modal fade in" style="width: 500px; left: 69%; top: 20%; bottom: 10%;
        height: 263px; display: none;" id="divReconnNewMeter">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="btn btn-xs btn-danger pull-right" data-dismiss="modal"
                        aria-hidden="true">
                        X</button>
                    <h2 style="color: White; font-size: 18px;" class="modal-title" id="H3">
                        Reconnection New Meter Payment Detail</h2>
                </div>
                <div style="height: 200px; overflow-y: auto; margin-top: 0px;" class="modal-body"
                    id="Div7">
                    <table style="width: 100%; float: left; text-align: left;">
                        <tbody>
                            <tr>
                                <td>
                                    <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">
                                        <span id="spnMeterDesc" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;
                                            margin-left: 5px"></span>:<span style="font-weight: bold; margin-left: 5px">Rs.</span>
                                        <span id="lblNewMeterReqCharges" style="font-weight: bold;"></span></span>
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 5px;">
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <div id="Div8" align="center" class="submitbtn" style="width: 21%; float: right;
                                        margin-right: 170px; height: 25px;">
                                        <div style="padding-top: 2px; height: 21px">
                                            <a onclick="window.open('testpay.aspx?Circle='+document.getElementById('hdnCircle').value+'&Demand='+document.getElementById('hdnDemand').value+'&name='+document.getElementById('hdnRegistrationNumber').value,'_self')"
                                                title="Click here to pay fee online." style="color: white; text-decoration: none;
                                                font-size: 16px;" href="javascript: void(0)">Pay Now</a>
                                        </div>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;"
                        id="Div10">
                        <div style="margin: 154px 0 0 -400px">
                            <img src="bootstrap/img/activity.gif" id="img6">
                            <strong>saving....</strong>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
    <asp:HiddenField ID="dbType" ClientIDMode="Static" runat="server" />
    <asp:HiddenField ID="hdnFinalStatus" ClientIDMode="Static" runat="server" />
    <input type="hidden" value="0" id="hdnRegNum" />
    <input type="hidden" value="0" id="hdnApplicationId" />
    <input type="hidden" value="0" id="hdnApplicantName" />
    <input type="hidden" value="0" id="hdnApplicationStatus" />
    <input type="hidden" value="0" id="hdnLoadStatus" />
    <input type="hidden" value="0" id="hdnSiteVerificationStatus" />
    <input type="hidden" value="0" id="hdnSanctionLoadApprovedStatus" />
    <input type="hidden" value="0" id="hdnLoad" />
    <input type="hidden" value="0" id="hdnConnectedLoadTo" />
    <input type="hidden" value="0" id="hdnConnectionFeasibility" />
    <input type="hidden" value="0" id="hdnTestReport" />
    <input type="hidden" value="0" id="hdnFieldExecutionStatus" />
    <input type="hidden" value="0" id="hdnCERequestStatus" />
    <input type="hidden" value="0" id="hdnSCOGenerateStatus" />
    <input type="hidden" value="0" id="hdnFenigumStatus" />
    <input type="hidden" id="hdnStatus" />
    <input type="hidden" id="hdnMessageId" />
    <input type="hidden" value="0" id="hdnIsOldConsumer" />
    <input type="hidden" value="0" id="hdnRegistrationNumber" />
    <input type="hidden" value="0" id="hdnCircle" runat="server" clientidmode="Static" />
    <input type="hidden" value="0" id="hdnTotalFeeAmont" />
    <input type="hidden" value="0" id="hdnConnectedLoadComparison" />
    <input id="hdnDemand" type="hidden" value="0" />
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
    <script src="Scripts/Dashboard/ConnectionConsumerDashBoard.js?v=1.23" type="text/javascript"></script>
<script src="Scripts/aes.js" type="text/javascript"></script>
    <script type="text/javascript">
        function PrintForm(RType) {
            var RegNum = $('#hdnApplicationId').val();
            if (RegNum != "0") {
                var RedirectToPage = 'ConnectionPrintPDF.aspx?RType=' + RType + '&&RegNum=' + RegNum + '';
                //window.location.href = RedirectToPage;
                window.open(RedirectToPage, '_blank');

            }
        }
        function gotoback() {
            window.location.replace('Login.aspx?t=' + $('#dbType').val())
        }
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
            $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, minDate: 0 });
            $('.datepickerNew').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, minDate: 0 });


            var lihtml = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlMD = '<li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li id="lblSubDivisionWiseReceiveUnit"><a class="reports" href="SubdivisionReceiveUnit.aspx"><i class=" icon-user"></i>SubDivision Wise Receive Unit</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlDivision = '<li id="FeederWiseRibTarget"><a class="reports" href="FeederWiseRibTarget.aspx"><i class="icon-hand-right"></i>Feeder Wise Rib Target Beta </a></li><li id="SubStationReading"><a class="reports" href="SubStationReading.aspx"><i class="icon-hand-right"></i>Sub-Station Reading</a></li><li id="ReceiveUnit"><a class="reports" href="FederReading.aspx"><i class="icon-tint"></i>Receive Unit </a></li><li id="FeederMaster"><a class="reports" href="Feeder.aspx"><i class=" icon-user"></i>Feeder</a></li><li id="RIBTarget"><a class="reports" href="RibTarget.aspx"><i class="icon-book"></i> RIB Target</a></li><li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li id="lblSubDivisionWiseReceiveUnit"><a class="reports" href="SubdivisionReceiveUnit.aspx"><i class=" icon-user"></i>SubDivision Wise Receive Unit</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlSubDivision = '<li id="Feeder"><a class="reports" href="Feeder.aspx"><i class=" icon-user"> </i>Feeder</a></li><li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li><a onclick="ShowPasswordPopup();" href="javascript:void(0);"><i class="icon-lock"></i>Change Password </a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';

            // Remove Welcome Links Based on Roles
            if ($('#hdnType').val() == "3") {
                $('ul#user_menu').html(lihtmlSubDivision);
                $('#lnkHome').prop('href', 'DashBoard.aspx');
                $('#btnSearchConnection').hide();
            }
            else if ($('#hdnType').val() == "2") {
                $('ul#user_menu').html(lihtmlMD);
                $('#lnkHome').prop('href', 'MDDashBoard.aspx');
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
                $('#lnkHome').prop('href', 'SCDashBoard.aspx');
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
                $('#lnkHome').prop('href', 'SCDashBoard.aspx');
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
        //**************************************************End***************************************************************************************
        //************************************************Showing Fill Demand Notice Details In Disabled Mode***************************************
        //Created By Hardeepinder Singh Dhindsa
        function DemandNoticeDetails() {

            var AppId = $('#hdnApplicationId').val();
            $.ajax({
                type: "POST",
                url: "GetDetailForHTConnection.asmx/GetDemandNoticeDetails",
                data: JSON.stringify({ ApplicationId: AppId }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (result) {

                    var strData = eval('(' + result.d + ')');


                    //            $('#txtServiceChargesIDN').val(strData.ApplicationForm[0].ServiceConnectionChargesDN.toString());
                    //            $('#txtMeterSecurityIDN').val(strData.ApplicationForm[0].MeterSecurityDN.toString());
                    //            $('#txtMtrChargesIDN').val(strData.ApplicationForm[0].MeterTestingChargesDN.toString());
                    //            $('#txtACDChargesIDN').val(strData.ApplicationForm[0].ACDChargesDN.toString());
                    //            $('#txtSupervisionChargesIDN').val(strData.ApplicationForm[0].SupervisionChargesDN.toString());
                    //            $('#txtOtherChargesIDN').val(strData.ApplicationForm[0].OtherChargesDN.toString());
                    //            $('#txtNewSubStation').val(strData.ApplicationForm[0].CreationOfNewSubstationDN.toString());
                    //            $('#txtPowerDistribution').val(strData.ApplicationForm[0].ErectionOfNewPowerDN.toString());
                    //            $('#txtHTLine').val(strData.ApplicationForm[0].CreationOfNewHTLineDN.toString());
                    //            $('#txtLTLine').val(strData.ApplicationForm[0].CreationOfNewLTLineDN.toString());
                    //            $('#txtAugmentSubStation').val(strData.ApplicationForm[0].AugmentationOfSubstationDN.toString());
                    //            $('#txtAugmentHTLine').val(strData.ApplicationForm[0].AugmentationOfHTLineDN.toString());
                    //            $('#txtAugmentLTLine').val(strData.ApplicationForm[0].AugmentationOfLTLineDN.toString());
                    //            $('#txtAugmentTransformer').val(strData.ApplicationForm[0].AugmentationOfTransformerDN.toString());
                    //            $('#txtDNAmount').val(strData.ApplicationForm[0].DemandNoticeAmount.toString());
                    //            $('#txtDNNumber').val(strData.ApplicationForm[0].DemandNoticeNumber.toString());


                    //            $('#txtDNIssueDate').val(strData.ApplicationForm[0].DemandNoticeIssueDate.toString());

                    //            $('#txtDNRemarks').val(strData.ApplicationForm[0].Remarks.toString());
                    //            $('#ddlFieldExecution option:selected').text(strData.ApplicationForm[0].FieldExecutionStatus.toString());
                    //            $('#ddlCEIRequired option:selected').text(strData.ApplicationForm[0].CERequestStatus.toString());

                    $('#txtServiceChargesIDN').val(strData.ApplicationForm[0].ServiceConnectionChargesDN.toString());
                    $('#txtMeterSecurityIDN').val(strData.ApplicationForm[0].MeterSecurityDN.toString());
                    $('#txtMtrChargesIDN').val(strData.ApplicationForm[0].MeterTestingChargesDN.toString());
                    $('#txtACDChargesIDN').val(strData.ApplicationForm[0].ACDChargesDN.toString());
                    $('#txtSupervisionChargesIDN').val(strData.ApplicationForm[0].SupervisionChargesDN.toString());
                    $('#txtOtherChargesIDN').val(strData.ApplicationForm[0].OtherChargesDN.toString());
                    $('#txtNewSubStation').val(strData.ApplicationForm[0].CreationOfNewSubstationDN.toString());
                    $('#txtPowerDistribution').val(strData.ApplicationForm[0].ErectionOfNewPowerDN.toString());
                    $('#txtHTLine').val(strData.ApplicationForm[0].CreationOfNewHTLineDN.toString());
                    $('#txtLTLine').val(strData.ApplicationForm[0].CreationOfNewLTLineDN.toString());
                    $('#txtAugmentSubStation').val(strData.ApplicationForm[0].AugmentationOfSubstationDN.toString());
                    $('#txtAugmentHTLine').val(strData.ApplicationForm[0].AugmentationOfHTLineDN.toString());
                    $('#txtAugmentLTLine').val(strData.ApplicationForm[0].AugmentationOfLTLineDN.toString());
                    $('#txtAugmentTransformer').val(strData.ApplicationForm[0].AugmentationOfTransformerDN.toString());
                    $('#txtDNAmount').val(strData.ApplicationForm[0].DemandNoticeAmount.toString());
                    $('#txtDNNumber').val(strData.ApplicationForm[0].DemandNoticeNumber.toString());


                    $('#txtDNIssueDate').val(strData.ApplicationForm[0].DemandNoticeIssueDate.toString());

                    $('#txtDNRemarks').val(strData.ApplicationForm[0].Remarks.toString());
                    $('#ddlFieldExecution option:selected').text(strData.ApplicationForm[0].FieldExecutionStatus.toString());
                    $('#ddlCEIRequired option:selected').text(strData.ApplicationForm[0].CERequestStatus.toString());

                    $('#inpTrackMeterCupBOardCharges').val(strData.ApplicationForm[0].MeterCupBoardCharges);
                    $('#inpTrackAdditionalServiceConnectionCharges').val(strData.ApplicationForm[0].AdditionServiceConnectionCharges);
                    $('#inpTrackEstimateReleaseConnection').val(strData.ApplicationForm[0].EstimateCost);
                    $('#inpTrackCEICharges').val(strData.ApplicationForm[0].ChargesForTheInsptectionConnection);

                    if (Number(strData.ApplicationForm[0].ConnectedLoad) > 20) {
                        $("#lblTestReport").text('Yes');
                    }
                    else {
                        $("#lblSelfCertification").text('Yes');
                    }

                    if (strData.ApplicationForm[0].DepartmentProcess.toString() == "1") {
                        $('#ddlDepartmentExecutionOfWork').val(strData.ApplicationForm[0].DepartmentProcess.toString()).attr("selected", "selected");

                        $('#inpUnit1').val(strData.ApplicationForm[0].Unit1.toString());
                        $('#inpUnit2').val(strData.ApplicationForm[0].Unit2.toString());
                        $('#inpUnit3').val(strData.ApplicationForm[0].Unit3.toString());
                        $('#inpUnit4').val(strData.ApplicationForm[0].Unit4.toString());
                        $('#inpUnit5').val(strData.ApplicationForm[0].Unit5.toString());
                        $('#inpUnit6').val(strData.ApplicationForm[0].Unit6.toString());
                        $('#inpQty1').val(strData.ApplicationForm[0].Qty1.toString());
                        $('#inpQty2').val(strData.ApplicationForm[0].Qty2.toString());
                        $('#inpQty3').val(strData.ApplicationForm[0].Qty3.toString());
                        $('#inpQty4').val(strData.ApplicationForm[0].Qty4.toString());
                        $('#inpQty5').val(strData.ApplicationForm[0].Qty5.toString());
                        $('#inpQty6').val(strData.ApplicationForm[0].Qty6.toString());
                        $('#inpCost1').val(strData.ApplicationForm[0].Cost1.toString());
                        // $('#inpCost2').val(strData.ApplicationForm[0].Cost2.toString());
                        $('#inpCost3').val(strData.ApplicationForm[0].Cost3.toString());
                        $('#inpCost4').val(strData.ApplicationForm[0].Cost4.toString());
                        $('#inpCost5').val(strData.ApplicationForm[0].Cost5.toString());
                        $('#inpCost6').val(strData.ApplicationForm[0].Cost6.toString());
                        $('#inpEquipmentNo').val(strData.ApplicationForm[0].EstimateNo.toString());
                        $('#inpEstimatedSanctionBY').val(strData.ApplicationForm[0].EstimateSanctionBY.toString());
                        $('#inpDateOfSanctionEstimate').val(strData.ApplicationForm[0].DateOfSanction.toString());
                        $('#dvEquipment').show();

                        $('#ddlDepartmentExecutionOfWork').val(strData.ApplicationForm[0].DepartmentProcess.toString()).attr("selected", "selected");

                        $('#inpUnit1').prop('disabled', true);
                        $('#inpUnit2').prop('disabled', true);
                        $('#inpUnit3').prop('disabled', true);
                        $('#inpUnit4').prop('disabled', true);
                        $('#inpUnit5').prop('disabled', true);
                        $('#inpUnit6').prop('disabled', true);
                        $('#inpQty1').prop('disabled', true);
                        $('#inpQty2').prop('disabled', true);
                        $('#inpQty3').prop('disabled', true);
                        $('#inpQty4').prop('disabled', true);
                        $('#inpQty5').prop('disabled', true);
                        $('#inpQty6').prop('disabled', true);
                        $('#inpCost1').prop('disabled', true);
                        // $('#inpCost2').prop('disabled', true);
                        $('#inpCost3').prop('disabled', true);
                        $('#inpCost4').prop('disabled', true);
                        $('#inpCost5').prop('disabled', true);
                        $('#inpCost6').prop('disabled', true);
                        $('#inpEquipmentNo').prop('disabled', true);
                        $('#inpEstimatedSanctionBY').prop('disabled', true);
                        $('#inpDateOfSanctionEstimate').prop('disabled', true);
                    }
                    else {
                        $('#dvEquipment').hide();
                    }
                    $('#ddlDepartmentExecutionOfWork').prop('disabled', true);


                },
                error: function () { alert('Problem Occured') }

            });
            $('#inpTrackMeterCupBOardCharges').prop('disabled', true);
            $('#inpTrackAdditionalServiceConnectionCharges').prop('disabled', true);
            $('#inpTrackEstimateReleaseConnection').prop('disabled', true);
            $('#inpTrackCEICharges').prop('disabled', true);
            $('#txtServiceChargesIDN').prop('disabled', true);
            $('#txtMeterSecurityIDN').prop('disabled', true);
            $('#txtMtrChargesIDN').prop('disabled', true);
            $('#txtACDChargesIDN').prop('disabled', true);
            $('#txtSupervisionChargesIDN').prop('disabled', true);
            $('#txtOtherChargesIDN').prop('disabled', true);
            $('#txtNewSubStation').prop('disabled', true);
            $('#txtPowerDistribution').prop('disabled', true);
            $('#txtHTLine').prop('disabled', true);
            $('#txtLTLine').prop('disabled', true);
            $('#txtAugmentSubStation').prop('disabled', true);
            $('#txtAugmentHTLine').prop('disabled', true);
            $('#txtAugmentLTLine').prop('disabled', true);
            $('#txtAugmentTransformer').prop('disabled', true);
            $('#txtDNAmount').prop('disabled', true); ;
            $('#txtDNNumber').prop('disabled', true);
            $('#txtDNIssueDate').prop('disabled', true);
            $('#txtDNRemarks').prop('disabled', true);
            $('#ddlFieldExecution').prop('disabled', true);
            $('#ddlCEIRequired').prop('disabled', true);
            $('#btnDNUpdate').show();
            $('#dvDemandNotice').modal('show');
        }
        //**************************************************End***************************************************************************************
        //************************************************Showing Compliance Of Demand Notice Details In Disabled Mode***************************************

            

    </script>
    </form>
</body>
</html>
