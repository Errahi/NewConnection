<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TrackHTConnection.aspx.cs"
    Inherits="TrackHTConnection" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta content="" charset="utf-8" />
    <title>Track HTConnection</title>
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <link rel="stylesheet" type="text/css" href="css/animate-custom.css" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <link rel="stylesheet" href="../themes/font-awesome/css/font-awesome.min.css" />
    <!--[if IE 7]>
		  <link rel="stylesheet" href="themes/font-awesome/css/font-awesome-ie7.min.css" />
		<![endif]-->
    <!--page specific plugin styles-->
    <link rel="stylesheet" href="../themes/css/w8.min.css" />
    <!--fonts-->
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="../themes/css/w8.min.css" />
    <link rel="stylesheet" href="../themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="../themes/css/w8-skins.min.css" />
    <link href="Consumer/css/user-page-css.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        body
        {
            background: #fff url(../bootstrap/img/main-bg-2.png) repeat top left;
        }
        
        th
        {
            font-size: 13px;
        }
        table
        {
            border: 1px solid #DDDDDD;
        }
        .Apply
        {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-color: #1798C4 #1798C4 #1487AD !important;
            color: #333333;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            border-radius: 6px 6px 6px 6px !important;
            font-size: 16px !important;
            line-height: normal !important;
            padding: 9px 14px !important;
        }
        
        .uploadbutton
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
            width: 166px !important;
            height: 32px;
        }
        .btnsmall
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
            width: 80px !important;
            height: 32px;
        }
        select, input, textarea
        {
            margin: 0 !important;
        }
        .container
        {
            width: 1170px;
        }
        .user-conection span
        {
            color: Black !important;
        }
    </style>
</head>
<body>
    <form runat="server">
    <div class="container" style="background: #eee; margin: 20px auto;">
        <div id="container_demo" class="alert-block alert-Msg">
            <div id="wrapper" style="min-height: 50px !important;">
                <div id="dvTitle">
                    <div id="dvDescription" style="padding: 12px 0 0 29px; vertical-align: top; font-size: 14px;
                        line-height: 28px;">
                        <center>
                            <h4>
                                <span>HARYANA BIJLI VITRAN NIGAM TRACKING OF ONLINE NEW CONNECTION</span>
                            </h4>
                        </center>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div style="background: #fff;" class="container">
        <table id="tblTrackConnection" class="table table-bordered table-condensed table-hover">
            <tr class="success">
                <td>
                    <a style="text-decoration: none; cursor: pointer;" class="btn btn-small btn-success pull-right"
                        href="http://econnection.dhbvn.org.in/ApplicationForm/Login.aspx">Go to Login Page</a>
                </td>
            </tr>
            <tr class="success">
                <td class="bolder">
                    <center>
                        Current Status Of Application</center>
                </td>
            </tr>
        </table>
        <div id="dvHTConnectionTracking" runat="server" visible="false">
            <div id="dvDemandNoticeDays">
                <div style="margin-left: 370px;">
                    <b>
                        <asp:Label ID="lblDemandNoticeMessage" Visible="false" Style="color: Red;" runat="server"></asp:Label>
                    </b>
                </div>
            </div>
            <div id="dvHTConnection">
                <%=strData%>
            </div>
        </div>
    </div>
    <!--------------------------------  All Popups ---------------------------------------->
    <div id="dvPopups">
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
                    <%--<div class='pull-left' style='margin-left: 570px; margin-top: -35px;'>
                    <a onclick="return DiscardApplicationFrom();" style='text-decoration: none; width: 131px;'
                        class='btn btn-small btn-danger no-radius'>Discard Connection</a></div>
                <div class='pull-left' style='margin-left: 735px; margin-top: -35px;'>
                    <a onclick="return EditApplicationFrom();" style='text-decoration: none; width: 100px;'
                        class='btn btn-small no-radius'>Edit</a></div>--%>
                </div>
                <div id="dvIssueFeeLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                    margin-top: 102px; position: absolute; z-index: 100">
                    <img id="img19" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
                    <strong>saving....</strong>
                </div>
                <div class="modal-body" id="dvIssueFeeBody" style="height: 350px;">
                    <div id="dvIssueApplicationFee" style="margin-top: 20px;">
                        <center>
                            <i class="icon-list"></i><span class="bolder">A&A Form Detail</span>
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
                                    <input type="text" placeholder="DD-MM-YYYY" class="nav-search-input-1 datepicker"
                                        readonly="readonly" id="txtDateOfEFormNumber" maxlength="10" />
                                </td>
                            </tr>
                        </table>
                        <center>
                            <i class="icon-list"></i><span class="bolder">Document submitted by Applicant</span>
                        </center>
                        <table id="tblDocumentSubmitted" class="table table-bordered table-striped table-condensed">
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
                                        <input type="text" id="txtApplicaitonProcessingfee" class="nav-search-input-1 IssAppFee two-digits"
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
                                        <input type="text" id="txtMeterSecurity" class="nav-search-input-1 IssAppFee two-digits"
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
                                        <input type="text" id="txtmeterTestingfee" class="nav-search-input-1 IssAppFee two-digits"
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
                                        <input type="text" id="txtApplicationServiceConnection" class="nav-search-input-1 IssAppFee two-digits"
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
                                        <input type="text" id="txtACDCharges" class="nav-search-input-1 IssAppFee two-digits"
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
                                        <input type="text" id="txtAnyOtherITem" class="nav-search-input-1 IssAppFee two-digits"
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
                        </table>
                        <table class="table table-bordered table-striped table-condensed" width="100%">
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
                    <i class="icon-list"></i><span id="spnHeading" style="color: White;">Load Sanction</span>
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
                                        </td>
                                <%--<td class="bolder">
                                    Load Sanctioned by [ SDO /XEN/SE/CE /Director/WTD/BOD]
                                </td>
                                <td>
                                    <select id="ddlSanctionedBy">
                                        <option value="SDO">SDO</option>
                                        <option value="XEN">XEN</option>
                                        <option value="SE">SE</option>
                                        <option value="CE">CE</option>
                                        <option value="DIRECTOR">DIRECTOR</option>
                                        <option value="WTD">WTD</option>
                                        <option value="BOD">BOD</option>
                                    </select>
                                </td>--%>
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
                                    <input type="text" id="inpTrackMeterCupBOardCharges" class="nav-search-input-1 two-digits numbersOnly"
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
                                         />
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
                                    <input type="text" id="inpTrackAdditionalServiceConnectionCharges" class="nav-search-input-1 two-digits numbersOnly" maxlength="16"
                                         />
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
                                    <input type="text" id="inpTrackEstimateReleaseConnection" class="nav-search-input-1 two-digits numbersOnly" maxlength="16"
                                         />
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
                                    <input type="text" id="inpTrackCEICharges" class="nav-search-input-1 two-digits numbersOnly" maxlength="16"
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
                        <%--<tr class="success">
                            <td class="bolder">
                                Field Execution Reqired (Yes / No)
                            </td>
                            <td>
                                <select id="ddlFeildExeRequied" class="btn-gray">
                                    <option value="1">Yes</option>
                                    <option value="2">No</option>
                                </select>
                            </td>
                        </tr>--%>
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
                       <%-- <tr class="success">
                            <td class="bolder">
                                Supply Of Meter And Meter Equipment
                            </td>
                            <td>
                                <select id="ddlSupplyMtrEquipment">
                                    <option value="1">Yes</option>
                                    <option value="2">No</option>
                                </select>
                            </td>
                        </tr>--%>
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
                            <tr>
                                <td class="bolder">
                                    1.
                                </td>
                                <td class="bolder">
                                    Service Connection Charges /Estimated Cost
                                </td>
                                <td>
                                    <input type="text" itemno="1" id="txtSCChargesCDN" class="nav-search-input-1 two-digits amount"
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
                                    Meter Cup Board Charges
                                </td>
                                <td>
                                    <input type="text" id="txtCupBoardCharges" class="nav-search-input-1 two-digits numbersOnly"
                                        maxlength="17" />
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
                                    <input type="text" itemno="3" id="txtMtrTestCDN" class="nav-search-input-1 two-digits amount"
                                        style="width: 90px;" maxlength="18" />
                                </td>
                               <%-- <td>
                                    <input type="text" id="txtMtrTestReceptCDN" class="nav-search-input-1 receiptno"
                                        onkeyup="return AlphaNumeric(this);" style="width: 90px;" maxlength="20" />
                                </td>
                                <td>
                                    <input type="text" id="txtMtrTestReceiptDateCDN" class="nav-search-input-1 datepicker receiptdate"
                                        placeholder="DD-MM-YYYY" style="width: 120px;" maxlength="10" />
                                </td>--%>
                            </tr>
                            <tr>
                                <td class="bolder">
                                    5.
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
                                    6.
                                </td>
                                <td class="bolder">
                                    Supervision Charges
                                </td>
                                <td>
                                    <input type="text" itemno="5" id="txtSuperChargesCDN" class="nav-search-input-1 two-digits amount"
                                        style="width: 90px;" maxlength="16" />
                                </td>                              
                            </tr>
                             <tr>
                                <td class="bolder">
                                    7.
                                </td>
                                <td class="bolder">
                                    Additional Service Connection charges
                                </td>
                                <td>
                                    <input type="text" id="txtAdditionalServiceConnectionCharges" class="nav-search-input-1 two-digits numbersOnly" maxlength="16"  />
                                </td>
                            </tr>
                             <tr>
                                <td class="bolder">
                                    8.
                                </td>
                                <td class="bolder">
                                    Estimated Cost  for release of connection
                                </td>
                                <td>
                                    <input type="text" id="txtEstimateCostForReleaseConnection" class="nav-search-input-1 two-digits numbersOnly" maxlength="16"  />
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
                                    <input type="text" id="txtChargesfortheinspectionofinstallationbyCEI" class="nav-search-input-1 two-digits numbersOnly" maxlength="16" />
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
                                    <input type="text" id="txtOtherCharges" class="nav-search-input-1 two-digits numbersOnly"  />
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
                            <tr id="tstUPloadControl" >
                                <td class="bolder">
                                Test Report    <%-- Test Report Submitted--%>
                                </td>
                                <td colspan="3">
                                <input id="txtUploadFileTestReport" type="file" />
                                    <%--<select id="ddlTestReport">
                                        <option value="1">Yes</option>
                                        <option value="2">No</option>
                                    </select>--%>
                                    <input type="hidden" id="connload" value="0" />

                                </td>
                            </tr>
                            <tr id="SelfExecution" >
                                <td class="bolder">
                                Self Execution Report   <%-- Test Report Submitted--%>
                                </td>
                                <td colspan="3">
                                <input id="inpSelfExecutionReport" type="file" />                           
                                </td>
                            </tr>
                            <tr id="tstNameOfLicenceContractor" >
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
                       <%-- <tr class="success">
                            <td class="bolder">
                                Application Status
                            </td>
                            <td align="center">
                                <select id="ddlPMVProgressStatus" class="btn-info">
                                    <option value="2">Accept</option>
                                    <option value="3">Reject</option>
                                </select>
                            </td>
                        </tr>--%>
                        <tr>
                            <td class="bolder">
                                Date Of Complete Compliance Of Demand Notice (dd-mm-yyyy) <span class="red">*</span>
                            </td>
                            <td>
                                <input type="text" id="txtDateOfCompliance" placeholder="DD-MM-YYYY" class="nav-search-input-1 datepicker clsDatePicker" />
                            </td>
                        </tr>
                       <%-- <tr>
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
                        </tr>--%>
                    </tbody>
                </table>
                <div>
                    <input type="button" id="btnPaymentVerification" style="float: right; margin-bottom: 10px;"
                        class="commonbutton" value="Save" onclick="return DNPaymentVerification();" />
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
                                        <input type="text" id="txtConnReleaseDate" placeholder="dd-mm-yyyy" class="nav-search-input-1 datepicker alphanumeric"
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
    </div>
     <input type="hidden" id="hdnStatus" />
        <input type="hidden" id="hdnApplicationId" />
        <input type="hidden" id="hdnRegNum" />
        <input type="hidden" id="hdnMessageId" />
        <input type="hidden" id="hdnApplicantName" />
    </form>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.2.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <!--w8 scripts-->
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/jquery.numeric.js" type="text/javascript"></script>
    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/TrackHTShowingDetailsInDisableMode.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {

            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            window.location.hash = "no-back-button";
            window.location.hash = "Again-No-back-button"; //again because google chrome don't insert first hash into history
            window.onhashchange = function () { window.location.hash = "no-back-button"; }           

        });
        function CheckValidation() {
            var status = false;
            if ($('#txtEFormNo').val() == "") {
                alert('Please enter E-Form number.');
                $('#txtEFormNo').focus();
            }
            else {
                status = true;
            }
            return status;
        }

        function showTooltip(div, title, desc) {
            div.style.display = 'inline';
            div.style.position = 'absolute';
            div.style.width = '170';
            div.style.backgroundColor = '#EFFCF0';
            div.style.border = 'dashed 1px black';
            div.style.padding = '10px';

        }

        function hideTooltip(div) {
            div.style.display = 'none';
        }



        // AlphaNumeric
        $('.alphanumeric').keyup(function () {
            var initVal = $(this).val();
            outputVal = initVal.replace(/[^0-9a-zA-Z .\-\s]/, "");
            if (initVal != outputVal) {
                $(this).val(outputVal);
            }
        });
    </script>
</body>
</html>
