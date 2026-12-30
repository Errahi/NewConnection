<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="NewConnections.aspx.cs" Inherits="NewConnections" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style type="text/css">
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
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div class="alert alert-block alert-success accordion-body" id="collapseOne" style="height: auto;
        font-family: Arial Verdana Sans-Serif; font-size: 14px; font-style: normal; color: Black;">
        <div>
            <table style="width: 100%">
                <tr>
                    <td style="vertical-align: top;">
                        <asp:Label ID="lblFrom" runat="server" CssClass="lbl" Text="From"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtFromDate" runat="server" Width="100px" ClientIDMode="Static"
                            placeholder="dd-mm-yy" Style="border: solid 1px gray"></asp:TextBox>
                    </td>
                    <td style="vertical-align: top;">
                        <asp:Label ID="lblTo" runat="server" CssClass="lbl" Text="To"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtToDate" runat="server" placeholder="dd-mm-yy" Width="100px" ClientIDMode="Static"
                            Style="border: solid 1px gray"></asp:TextBox>
                    </td>
                    <td style="vertical-align: top;">
                        <asp:Label ID="lblFilterBy" Text="Filter By" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlFilterBy" Width="120px" runat="server">
                            <asp:ListItem Value="-1" Text="No Filter"></asp:ListItem>
                            <asp:ListItem Value="0" Text="Document Verificaiton"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Issue Application Fee"></asp:ListItem>
                            <asp:ListItem Value="2" Text="Application Fee"></asp:ListItem>
                            <asp:ListItem Value="3" Text="Connection Feasibile/Load Approve"></asp:ListItem>
                            <asp:ListItem Value="4" Text="Issue Demand Notice"></asp:ListItem>
                            <asp:ListItem Value="5" Text="DN Compliance Verification"></asp:ListItem>
                            <asp:ListItem Value="6" Text="Test Report Verification"></asp:ListItem>
                            <asp:ListItem Value="7" Text="SCO Genrate"></asp:ListItem>
                            <asp:ListItem Value="13" Text="Field Execution By Nigam"></asp:ListItem>
                            <asp:ListItem Value="8" Text="Installation & Chief Electrical"></asp:ListItem>
                            <asp:ListItem Value="9" Text="Foward to M&P"></asp:ListItem>
                            <asp:ListItem Value="10" Text="Connection Release"></asp:ListItem>
                            <asp:ListItem Value="11" Text="Connection Rejected"></asp:ListItem>
                            <asp:ListItem Value="12" Text="Connection Approved"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td style="vertical-align: top;">
                        <asp:Label ID="lblCircle" Visible="false" Text="Circle " runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlCircleOffice" Width="105" Visible="false" AutoPostBack="true"
                            runat="server" OnSelectedIndexChanged="ddlCircleOffice_SelectedIndexChanged">
                        </asp:DropDownList>
                    </td>
                    <td style="vertical-align: top;">
                        <asp:Label ID="lblSubDivision" Visible="false" Text="Sub Division" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlSubDivisionOffice" Width="105" Visible="false" runat="server">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td colspan="10" align="right">
                        <asp:Button ID="btnSearch" ClientIDMode="Static" class="btn btn-mini btn-danger no-radius btnsearch"
                            Text="Search" runat="server" OnClick="btnSearch_Click" />
                    </td>
                </tr>
            </table>
        </div>
    </div>
    <div style="margin-top: 5px; height: 38px;">
       <%-- <input type="button" id="btnEmail" class="btn btn-mini btn-danger no-radius" value="Email" />
        <input type="button" id="btnSms" class="btn btn-mini btn-danger no-radius" value="SMS" />--%>
        <input type="button" id="btnHTConnection" class="btn btn-mini btn-danger no-radius"
            value="Tracking Report" />
        <asp:Button ID="btnSendPendingMail" class="btn btn-mini btn-danger no-radius" Style="float: right;"
            Text="Pending Status Mail" runat="server" OnClick="btnSendPendingMail_Click" />
    </div>
    <!--  Paging For Search Summary -->
    <div class="all-things fl" style="margin-bottom: 10px;">
        <span class="pull-left">Results: <span runat="server" style="color: #efefef;" id="spanRecordDetail"
            class="records"></span></span><span class="pull-right">Pages:
                <div class="span_pageing pull-right">
                    <ul class="paging">
                        <asp:Button ID="btnPrevious" Text="<< Pre" CssClass="btn-info btn-minier" runat="server" Visible="false"
                            OnClick="btnPrevious_Click" />
                        <asp:Label ID="btnNumbering" Text="  1" Width="15px"  CssClass="btn-info btn-minier"
                            Style="padding-left: 5px;" runat="server" Visible="false" />
                        <asp:Button ID="btnNext" Text="Next >>" CssClass="btn-info btn-minier" runat="server" Visible="false"
                            OnClick="btnNext_Click" />
                        <input type="hidden" id="hdnvalue" runat="server" value="1" />
                        <input type="hidden" id="hdnPrev" runat="server" value="0" />
                        <input type="hidden" id="hdnNext" runat="server" value="0" />
                    </ul>
                </div>
            </span>
        <div class="clearfix">
        </div>
    </div>
    <div class="row-fluid" style="height: 825px; overflow-y: auto;">
        <div class="widget-box transparent">
            <div class="widget-header widget-header-flat">
                <h5>
                    <i class="icon-signal"></i>New Connections
                </h5>
                <div class="widget-toolbar">
                </div>
            </div>
        </div>
        <div id="NewConnection">
            <%=strData%>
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
                <a onclick="return EditApplicationFrom();" style='text-decoration: none; width: 100px;'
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
                    display: none; margin-bottom: 20px;" value="Save" id="inpBtnVerifyDocuments" />
            </div>
            <div class="clearfix">
            </div>
        </div>
    </div>
    <!-- Issue Application Fee -->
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
                    class='btn btn-small btn-danger no-radius'>Discard Connection</a></div>
            <div class='pull-left' style='margin-left: 735px; margin-top: -35px;'>
                <a onclick="return EditApplicationFrom();" style='text-decoration: none; width: 100px;'
                    class='btn btn-small no-radius'>Edit</a></div>
        </div>
        <div id="dvIssueFeeLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 102px; position: absolute; z-index: 100">
            <img id="img19" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvIssueFeeBody" style="height: 350px;">
            <div id="dvIssueApplicationFee" style="margin-top: 20px;">
                <table id="tblAppFee" class="table table-bordered table-striped" width="100">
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
                                onfocus="AddRemove(this.value);" onblur="Calculate(this.value,this);" maxlength="16" />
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
                        class="commonbutton" value="Save" onclick="return UpdateIssueApplicationFee();" />
                </div>
            </div>
        </div>
    </div>
    <!-- Show Application Approval Popup -->
    <div id="dvApproveModal" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span id="spnHeading" style="color: White;"></span>
            </h4>
        </div>
        <div id="dvApproveLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 102px; position: absolute; z-index: 100">
            <img id="img3" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvApproveModalBody">
            <div id="dvDetailApproveData" style="margin-top: 20px;">
                <table id="tblApplicationStatus" class="table table-bordered table-striped" width="100">
                    <tbody>
                        <tr>
                            <td align="center">
                                Status
                            </td>
                            <td align="center">
                                <select id="ddlProgressStatus">
                                    <option value="1">Pending</option>
                                    <option value="2">Accept</option>
                                    <option value="3">Reject</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Load Approved
                            </td>
                            <td>
                                <input type="text" id="txtLoadApproved" />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                Remarks
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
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
                        value="Save" onclick="return UpdateApplicationStatus();" />
                </div>
            </div>
        </div>
    </div>
    <!--  Demand Notice  [LoadApproved] -->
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
                <h4 style="text-align: center;" class="smaller lighter green">
                    <i class="icon-list alert-success"></i><span style="color: Green">Intimation of Acceptance</span></h4>
                <div id="dvApplyDNCharges" style="height: 200px; overflow-y: scroll; margin-bottom: 20px;">
                </div>
                <div id="dvDetailDN">
                    <table id="tblDemandNotice" class="table table-bordered table-striped" width="100">
                        <tbody>
                            <tr id="htWorkRequired">
                                <td align="center">
                                    <b>HT Work Required</b>
                                </td>
                                <td align="center">
                                    <select id="ddlCEIRequired">
                                        <option value="1">Yes</option>
                                        <option value="0">No</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <b>Field Execution by Nigam Or Consumer Self Execution</b>
                                </td>
                                <td align="center">
                                    <select id="ddlFieldExecution">
                                        <option value="1">Field Execution by Nigam</option>
                                        <option value="2">Consumer Self Execution</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Demand Notice No.
                                </td>
                                <td>
                                    <input type="text" id="txtDNNumber" class="numbersOnly" maxlength="16" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Demand Notice Amount.
                                </td>
                                <td>
                                    <input type="text" id="txtDNAmount" class="two-digits" maxlength="16" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Date of Issue of Demand Notice
                                </td>
                                <td>
                                    <input type="text" id="txtDNIssueDate" disabled="disabled" maxlength="10" />
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    Remarks
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <%--<input type="text" id="txtDNRemarks" onkeyup="return AlphaNumeric(this);" maxlength="200" />--%>
                                    <textarea class="message" id="txtDNRemarks" onkeyup="return AlphaNumeric(this);"
                                        rows="2" style="width: 880px;" cols="30" maxlength="200"></textarea>
                                    <br />
                                    Remaining characters :<span class="countdown" style="color: Red;">200</span>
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
                <i class="icon-list"></i><span style="color: White;">Demand Notice Payment Verification</span>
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
            <%--<div id="dvCEIDetail" style="margin-top: 20px; display: none;">
                <table id="tblFWDFeeDetail" class="table table-bordered table-striped" width="100">
                    <thead>
                        <tr>
                            <th>
                                <strong title="Upload  Single Line Diagram">Upload Single Line diagram</strong>
                            </th>
                            <th>
                                <strong title="Upload Performa">Upload Performa</strong>
                            </th>
                            <th>
                                <strong title="Upload CEI Fee Receipt">Upload CEI Fee Receipt</strong>
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr id="trSLD">
                            <td align="center">
                                <input type="file" name="SingleLindDiagram" id="inpFileSLD" onchange="return  UploadCEFileDetail(this,name);" />
                            </td>
                            <td align="center">
                                <input type="file" name="Performa" id="inpFilePerforma" onchange="return  UploadCEFileDetail(this,name);" />
                            </td>
                            <td align="center">
                                <input type="file" name="CEReceipt" id="inpCEIFeeReceipt" onchange="return  UploadFWDFileDetail(this);" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>--%>
            <div id="dvGetDNPaymentForVerification" style="margin-top: 20px;">
            </div>
            <table id="tblDNPayVeri" class="table table-bordered table-striped" width="100%"
                style="margin-top: 20px;">
                <tbody>
                    <tr>
                        <td align="center">
                            Status
                        </td>
                        <td align="center">
                            <select id="ddlPMVProgressStatus">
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
                            <textarea class="message" id="txtDNPaymentRemarks" onkeyup="return AlphaNumeric(this);"
                                rows="2" style="width: 900px;" cols="30" maxlength="200"></textarea>
                            <br />
                            Remaining characters :<span class="countdown" style="color: Red;">200</span>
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
                <i class="icon-list"></i><span style="color: White;">FWD to M&P</span>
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
                <i class="icon-list"></i><span style="color: White;">Test Report Verification </span>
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
                        <tr>
                            <td align="center">
                                Status
                            </td>
                            <td align="center">
                                <select id="ddlVerifyTestReport">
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
                                <textarea class="message" id="txtReportRemarks" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                <br />
                                Remaining characters :<span class="countdown" style="color: Red;">200</span>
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
                <i class="icon-list"></i><span style="color: White;">Generate SCO Number </span>
            </h4>
        </div>
        <div id="dvSCOLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 180px; position: absolute; z-index: 100">
            <img id="img9" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
            <strong>saving....</strong>
        </div>
        <div class="modal-body" id="dvSCOGenerateBody">
            <div id="dvDetailSCO" style="margin-top: 20px;">
                <table id="tblSCOGenerate" class="table table-bordered table-striped" width="100">
                    <tbody>
                        <%--<tr>
                            <td align="center">
                                Status
                            </td>
                            <td align="center">
                                <select id="ddlSCOGenerate">
                                    <option value="1">Pending</option>
                                    <option value="2">Approve</option>
                                    <option value="3">Reject</option>
                                </select>
                            </td>
                        </tr>--%>
                        <tr>
                            <td align="center">
                                Enter SCO No.
                            </td>
                            <td align="center">
                                <input type="text" id="txtSCONumber" class="numbersOnly" maxlength="16" />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Date of issue of SCO
                            </td>
                            <td>
                                <input type="text" id="txtSCODate" disabled="disabled" class="alphanumeric" />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                Remarks
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <%--<td>
                                     <input type="text" id="txtSCORemarks" class="alphanumeric" maxlength="100" />
                                </td>--%>
                                <textarea class="message" id="txtSCORemarks" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                <br />
                                Remaining characters : <span class="countdown" style="color: Red;">200</span>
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
                <i class="icon-list"></i><span style="color: White;">Installation & Chief Electrical</span>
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
            <div id="dvDocumentHistory" style="margin-top: 20px; height: 200px; overflow-y: auto;">
            </div>
            <div style="clear: both;">
            </div>
            <div id="dvHistoryRemarksDetail" style="height: 200px; overflow-y: auto;">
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
                <i class="icon-list"></i><span id="spnFENigam" style="color: White;">Field Execution
                    By Nigam</span>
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
    <!-- Hidden Area -->
    <div id="dvHiddenValues">
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnUserCode" ClientIDMode="Static" runat="server" />
        <input type="hidden" id="hdnStatus" />
        <input type="hidden" id="hdnApplicationId" />
        <input type="hidden" id="hdnRegNum" />
        <input type="hidden" id="hdnMessageId" />
        <input type="hidden" id="hdnApplicationLoad" />
        <input type="hidden" id="thisOfficeType" />
        <input type="hidden" id="hdnLoad" />
        <input type="hidden" id="hdnApplicantName" />
        <input type="hidden" id="hdnFENigamStatus" />
        <input type="hidden" id="hdnCEIStatus" />
        <input type="hidden" id="hdnConnectionType" />
        <asp:HiddenField ID="hdnOfficeType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSDOID" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="PrevCount" runat="server" />
    </div>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script src="Scripts/jquery.numeric.js" type="text/javascript"></script>
    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/NewConnections.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
    <script type="text/javascript">
        jQuery(function ($) {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();

            $('#txtFromDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            $('#txtToDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            //$('#txtSCODate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true });
            $('#inpPayDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            //$('#txtDNIssueDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true });
            $('#txtDueDate').datepicker({ dateFormat: 'dd/mm/yy', maxDate: new Date(currentYear, currentMonth, currentDate) }); // In Master Page
            $(".numeric").numeric();
        });

        function showTooltip(div, title, desc) {
            div.style.display = 'block';
            div.style.position = 'absolute';
            div.style.width = '170';
            div.style.backgroundColor = '#EFFCF0';
            div.style.border = 'dashed 1px black';
            div.style.padding = '10px';
            div.style.right = '0px';
            if ($.browser.chrome) {
                //div.style.margin = '5px 5px 5px 5px';
            } else if ($.browser.mozilla) {
                div.style.margin = '1px 1px 1px 1px';
            } else if ($.browser.msie) {

            }
        }

        function hideTooltip(div) {
            div.style.display = 'none';
        }

    </script>
</asp:Content>
