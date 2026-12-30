<%@ Page Title="" Language="C#" MasterPageFile="~/ConnectionMaster.master" AutoEventWireup="true"
    CodeFile="HTDashBoard.aspx.cs" Inherits="HTDashBoard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script src="Scripts/jquery-1.4.3.min.js" type="text/javascript"></script>
    <style type="text/css">
        textarea
        {
            resize: none;
        }
    </style>
    <!--/.page-header-->
    <div class="row-fluid">
        <!--PAGE CONTENT BEGINS HERE-->
        <div class="row-fluid">
            <div onclick="HTDetail(1,this)" class="infobox infobox-green ht">
                <div class="infobox-icon">
                    <i class="icon-dashboard"></i>
                </div>
                <div class="infobox-data ht_text">
                    <span id="NewConn" class="infobox-data-number con">0</span>
                    <div class="infobox-content">
                        New Connection</div>
                </div>
            </div>
            <div onclick="HTDetail(2,this)" class="infobox infobox-blue ht">
                <div class="infobox-icon">
                    <i class="icon-comments-alt"></i>
                </div>
                <div class="infobox-data ht_text">
                    <span id="PendingCOnnCount" class="infobox-data-number con">0</span>
                    <div class="infobox-content">
                        Rejected Conn.</div>
                </div>
            </div>
            <div onclick="HTDetail(3,this)" class="infobox infobox-pink ht">
                <div class="infobox-icon">
                    <i class="icon-list-alt"></i>
                </div>
                <div class="infobox-data ht_text">
                    <span id="ApproveConnCOunt" class="infobox-data-number con">0</span>
                    <div class="infobox-content">
                        Conn. Release</div>
                </div>
            </div>
            <div onclick="HTDetail(4,this)" class="infobox infobox-red ht">
                <div class="infobox-icon">
                    <i class="icon-list"></i>
                </div>
                <div class="infobox-data ht_text">
                    <span id="TodayApproveCon" class="infobox-data-number con">0</span>
                    <div class="infobox-content">
                        Today Approval</div>
                </div>
            </div>
            <div onclick="HTDetail(5,this)" class="infobox infobox-orange2 ht">
                <div class="infobox-chart">
                    <span class="sparkline" data-values="196,128,202,177,154,94,100,170,224"></span>
                </div>
                <div class="infobox-data ht_text">
                    <span id="TotalHTCount" class="infobox-data-number con">0</span>
                    <div class="infobox-content">
                        Total HT</div>
                </div>
            </div>
            <div onclick="HTDetail(6,this)" class="infobox infobox-blue2 ht">
                <div class="infobox-progress">
                    <div class="easy-pie-chart percentage" data-percent="42" data-size="46">
                        <span id="TotalLTCOunt" class="percent con">0</span>
                    </div>
                </div>
                <div class="infobox-data ht_text">
                    <span class="infobox-text">Total LT</span>
                </div>
            </div>
        </div>
        <div class="hr hr32 hr-dotted">
        </div>
        <div id="dvHiddenValues">
            <!-- Hidden Area -->
            <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnUserCode" ClientIDMode="Static" runat="server" />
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
                            <asp:TextBox ID="txtFromDate" placeholder="Start Date" runat="server" Width="100px"
                                ClientIDMode="Static" Style="border: solid 1px gray"></asp:TextBox>
                        </td>
                        <td style="vertical-align: top;">
                            <asp:Label ID="lblTo" runat="server" CssClass="lbl" Text="To"></asp:Label>
                        </td>
                        <td>
                            <asp:TextBox ID="txtToDate" runat="server" placeholder="End Date" Width="100px" ClientIDMode="Static"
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
                                <%--Sanction Load--%>
                                <asp:ListItem Value="4" Text="Issue Demand Notice"></asp:ListItem>
                                <%--Load Approved--%>
                                <asp:ListItem Value="5" Text="DN Compliance Verification"></asp:ListItem>
                                <%--Feasibility Clearance--%>
                                <asp:ListItem Value="11" Text="Test Report Verification"></asp:ListItem>
                                <%--  <asp:ListItem Value="6" Text="Connection Feasible"></asp:ListItem>--%>
                                <asp:ListItem Value="12" Text="SCO Genrate"></asp:ListItem>
                                <asp:ListItem Value="13" Text="Installation"></asp:ListItem>
                                <asp:ListItem Value="8" Text="Connection Pending"></asp:ListItem>
                                <asp:ListItem Value="9" Text="Connection Rejected"></asp:ListItem>
                                <asp:ListItem Value="7" Text="Connection Release"></asp:ListItem>
                                <%-- <asp:ListItem Value="10" Text="Final Connection Approval"></asp:ListItem>--%>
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
                        <td align="right">
                            <asp:Button ID="btnSearch" ClientIDMode="Static" class="btn btn-small btn-danger no-radius btnsearch"
                                Text="Search" runat="server" OnClick="btnSearch_Click" />
                        </td>
                    </tr>
                    <tr>
                        <td align="right">
                            <input type="button" id="btnEmail" class="btn btn-small btn-danger no-radius" value="Email" />
                        </td>
                        <td align="left" colspan="8">
                            <input type="button" id="btnSms" style="margin: 20px;" class="btn btn-small btn-danger no-radius"
                                value="SMS" />
                        </td>
                        <td align="right">
                            <input type="button" id="btnHTConnection" class="btn btn-small btn-danger no-radius"
                                style="float: right;" value="Tracking Report" />
                        </td>
                        <td align="right">
                            <asp:Button ID="btnSendPendingMail" class="btn btn-small btn-danger no-radius" Style="float: right;"
                                Text="Pending Status Mail" runat="server" OnClick="btnSendPendingMail_Click" />
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <div class="row-fluid" style="height: 825px; overflow-y: auto;">
            <div id="NewConnection">
                <%=strData%>
            </div>
        </div>
        <!-- Show Document Detail -->
        <div id="dvViewDocuments" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i><span style="color: White;">Verify Documents</span>
                </h4>
            </div>
            <div class="modal-body" id="dvAppendChart">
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
                            Approved Documents
                        </th>
                        <th>
                            Total Document's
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
                            <td>
                                7
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div id="dvDocumentsVerify" style="margin-top: 20px;">
                    <div id="dvGetDocuments" style="margin-top: 10px;">
                    </div>
                    <input type="hidden" id="hiddenAppFormID" />
                    <div id="dvNotifyUser" style="margin-top: 10px; display: block;">
                        <table id="tblAcceptApplication" class="table table-bordered table-striped" width="100">
                            <tbody>
                                <tr>
                                    <td align="center">
                                        Status
                                    </td>
                                    <td align="center">
                                        <select id="ddlWorkStatus">
                                            <option value="1">Pending</option>
                                            <option value="2">Approve</option>
                                            <option value="3">Reject</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        Remarks
                                    </td>
                                    <%--<td>
                                    <input type="text" id="inpRemarks" onkeyup="return AlphaNumeric(this);" maxlength="200" />
                                </td>--%>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <%--<input type="text" id="inpRemarksDetail" class="alphabets" maxlength="200" />--%>
                                        <textarea class="message" id="inpRemarks" onkeyup="return AlphaNumeric(this);" rows="2"
                                            style="width: 908px;" cols="30" maxlength="200"></textarea>
                                        <br />
                                        Remaining characters :<span class="countdown" style="color: Red;">200</span>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <div id="dvBtnNofity">
                            <input type="button" id="btnNofiyUser" style="float: right;" class="commonbutton"
                                value="Update Detail" />
                        </div>
                    </div>
                </div>
                <div style="margin-top: 20px;">
                    <input type="button" class="commonbutton" onclick="return VerifyDocument();" style="float: right;
                        display: none; margin-bottom: 20px;" value="Verify Document" id="inpBtnVerifyDocuments" />
                </div>
                <div class="clearfix">
                </div>
                <input type="hidden" id="hdnRegistrationNumber" />
                <input type="hidden" id="hdnAppId" />
            </div>
        </div>
        <!-- Issue Fee status   -->
        <!-- Issue Application Fee -->
        <div id="dvIssueAppFee" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i><span style="color: White;">Issue Application Fee</span>
                </h4>
            </div>
            <div id="dvIssueFeeLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 102px; position: absolute; z-index: 100">
                <img id="img19" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
                <strong>saving....</strong>
            </div>
            <div class="modal-body" id="dvIssueFeeBody">
                <div id="dvIssueApplicationFee" style="margin-top: 20px;">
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
                                Application Processing fee
                            </td>
                            <td>
                                <input type="text" id="txtApplicaitonProcessingfee" onkeyup="format(this);" onfocus="AddRemove(this.value);"
                                    onblur="Calculate(this.value);" maxlength="16" />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                2.
                            </td>
                            <td>
                                Consumption Security
                            </td>
                            <td>
                                <input type="text" id="txtConsumption" onkeyup="format(this);" onfocus="AddRemove(this.value);"
                                    onblur="Calculate(this.value);" maxlength="16" />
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
                                <input type="text" id="txtMeterSecurity" onkeyup="format(this);" onfocus="AddRemove(this.value);"
                                    onblur="Calculate(this.value);" maxlength="16" />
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
                                <input type="text" id="txtmeterTestingfee" onkeyup="format(this);" onfocus="AddRemove(this.value);"
                                    onblur="Calculate(this.value);" maxlength="16" />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                5.
                            </td>
                            <td>
                                Applicable Service connection Charges as per HERC Regulation / Orders.
                            </td>
                            <td>
                                <input type="text" id="txtApplicationServiceConnection" onkeyup="format(this);" onfocus="AddRemove(this.value);"
                                    onblur="Calculate(this.value);" maxlength="16" />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                6.
                            </td>
                            <td>
                                Any other item.
                            </td>
                            <td>
                                <input type="text" id="txtAnyOtherITem" onkeyup="format(this);" onfocus="AddRemove(this.value);"
                                    onblur="Calculate(this.value);" maxlength="16" />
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
                            class="commonbutton" value="Update Detail" onclick="return UpdateIssueApplicationFee();" />
                    </div>
                </div>
            </div>
        </div>
        <!-- End Fee Status -->
        <!-- Show Application Approval Popup -->
        <div id="dvApproveModal" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                                        <option value="2">Approve</option>
                                        <option value="3">Reject</option>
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
                                    <textarea class="message" id="inpRemarksDetail" onkeyup="return AlphaNumeric(this);"
                                        rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                    <br />
                                    Remaining characters :<span class="countdown" style="color: Red;">200</span>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div style="padding-bottom: 40px;">
                        <input type="button" id="btnUpdateDetail" style="float: right;" class="commonbutton"
                            value="Update Detail" onclick="return UpdateIssueApplicationFee();" />
                    </div>
                </div>
            </div>
        </div>
        <!--  Demand Notice  [LoadApproved] -->
        <div id="dvDemandNotice" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i><span style="color: White;">Demand Notice</span>
                </h4>
            </div>
            <div id="dvDNLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 128px; position: absolute; z-index: 100;">
                <img id="img10" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
                <strong>saving....</strong>
            </div>
            <div class="modal-body" id="dvDNBody">
                <div id="dvDNDetail" style="margin-top: 20px;">
                    <table id="tblDemandNotice" class="table table-bordered table-striped" width="100">
                        <tbody>
                            <tr>
                                <td align="center">
                                    Status
                                </td>
                                <td align="center">
                                    <select id="ddlProgressStatusDN">
                                        <option value="2">Approve</option>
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
                                        rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                    <br />
                                    Remaining characters :<span class="countdown" style="color: Red;">200</span>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div>
                        <input type="button" id="btnDNUpdate" style="float: right;" class="commonbutton"
                            value="Save" onclick="return UpdateDemandNotice();" />
                    </div>
                </div>
            </div>
        </div>
        <!-- Demand Notice Payment Verification -->
        <div id="dvDemandNoticePmtVeri" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                <div id="dvGetDNPaymentForVerification" style="margin-top: 20px;">
                </div>
                <table id="tblDNPayVeri" class="table table-bordered table-striped" width="100" style="margin-top: 20px;">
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
                                <%--<input type="text" id="txtDNPaymentRemarks" onkeyup="return AlphaNumeric(this);"
                                maxlength="200" />--%>
                                <textarea class="message" id="txtDNPaymentRemarks" onkeyup="return AlphaNumeric(this);"
                                    rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                <br />
                                Remaining characters :<span class="countdown" style="color: Red;">200</span>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div>
                    <input type="button" id="btnPaymentVerification" style="float: right;" class="commonbutton"
                        value="Verify Payment" onclick="return DNPaymentVerification();" />
                </div>
            </div>
        </div>
        <!-- Upload Demand Notice -->
        <div id="dvUploadDemandNotice" class="modal hide fade" tabindex="-1" role="dialog"
            style="height: 445px;" aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                <div class="modal-body" id="dvDemandBody">
                    <table id="tblUploadDemandNotice" class="table table-bordered table-striped" width="100">
                        <tbody>
                            <tr>
                                <td align="center">
                                    Amount
                                </td>
                                <td align="center">
                                    <input type="text" id="txtDemandNoticeAmount" onkeyup="format(this);" maxlength="10" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Upload Demand Notice:
                                </td>
                                <td>
                                    <input type="file" id="inpDemandNoticeFile" onchange="return  GetDemandNoticePic(this);" />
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
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i><span style="color: White;">Fee Approval</span>
                </h4>
            </div>
            <div class="modal-body" id="dvFeeApprovalModalBody">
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
                        <table id="tblFeeStatus" class="table table-bordered table-striped" width="100">
                            <tbody>
                                <tr>
                                    <td align="center">
                                        Status
                                    </td>
                                    <td align="center">
                                        <select id="ddlFeeStatus">
                                            <option value="1">Pending</option>
                                            <option value="2">Approve</option>
                                            <option value="3">Reject</option>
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
                                        <%--<td>
                                    <input type="text" id="inpFeeRemarks" onkeyup="return AlphaNumeric(this);" maxlength="200" />
                                </td>--%>
                                        <textarea class="message" id="inpFeeRemarks" onkeyup="return AlphaNumeric(this);"
                                            rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                        <br />
                                        Remaining characters :<span class="countdown" style="color: Red;">200</span>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <div id="Div8">
                            <input type="button" id="btnFeeUpdateStatus" style="float: right;" class="commonbutton"
                                value="Update Detail" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Document Detail -->
        <div id="dvDocumentDetailInstrucitons" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                                <%--<td>
                                   <input type="text" id="txtRemarksLS" onkeyup="return AlphaNumeric(this);" maxlength="200" />
                                </td>--%>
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
                        value="Approve Load" onclick="return ApproveLoadSanction();" />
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
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i><span style="color: White;">Intall Meter</span>
                </h4>
            </div>
            <div id="dvMeterInstallLoading" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 4px; position: absolute; z-index: 50;">
                <img id="img6" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
                <strong>saving....</strong>
            </div>
            <div class="modal-body" id="dvModalBodyApproval">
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
                                        rows="2" style="width: 908px;" cols="30" maxlength="200"></textarea>
                                    <br />
                                    Remaining characters :<span class="countdown" style="color: Red;">200</span>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <input type="button" style="float: right" tabindex="4" id="btnMeterInstall" class="commonbutton"
                                        onclick="return SDOInstallMeter();" value="Install Meter" />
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
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                                    <%--<td>
                                    <input type="text" id="txtReportRemarks" onkeyup="return AlphaNumeric();" maxlength="200" />
                                </td>--%>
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
                            value="Verity Report" onclick="return VerifyTestReport();" />
                    </div>
                </div>
            </div>
        </div>
        <!-- Upload Test Report By SDO -->
        <div id="dvTestReportUploading" class="modal hide fade" tabindex="-1" role="dialog"
            style="height: 412px;" aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                                    <input type="file" id="inpFileTestReport" onchange="return   GetTestReportPic(this);" />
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
                            onclick="return SaveTestReportBySDO();" value="Upload Test Report" />
                    </div>
                </div>
            </div>
        </div>
        <!-- Generate SCO  -->
        <div id="dvGenerateSCO" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                            <tr>
                                <td align="center">
                                    Status
                                </td>
                                <td align="center">
                                    <select id="ddlSCOGenerate">
                                        <option value="2">Approve</option>
                                    </select>
                                </td>
                            </tr>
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
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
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
                <div class="modal-body" id="dvFeeModalBody">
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
                                        <input type="text" id="inpAmount" class="OnlyNumbers two-digits" maxlength="10" />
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
                            <input type="button" id="btnPayFee" style="float: right;" class="commonbutton" value="Pay Fee" />
                        </div>
                    </div>
                </div>
                <%--<input type="hidden" id="Hidden1" /> Registration Number --%>
            </div>
        </div>
        <!-- HT Connection Description -->
        <div id="dvHTConnectionDescription" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h4>
                    <i class="icon-edit"></i><span style="color: #fff;">HT Connection Detail
                </h4>
            </div>
            <div class="modal-body" id="dvConnDescriptionBody">
                <div id="dvHeading">
                    <h4 style="text-align: center;" class="smaller lighter green">
                        <i class="icon-list alert-success"></i><span id='spnHTConnection' style="color: Green">
                        </span>
                    </h4>
                </div>
                <div id="dvHTConnectionDetails">
                </div>
            </div>
        </div>
        <input type="hidden" id="hdnStatus" />
        <input type="hidden" id="hdnApplicationId" />
        <input type="hidden" id="hdnRegNum" />
        <input type="hidden" id="hdnMessageId" />
        <input type="hidden" id="hdnApplicationLoad" />
        <input type="hidden" id="thisOfficeType" />
        <input type="hidden" id="hdnLoad" />
        <input type="hidden" id="hdnApplicantName" />
        <asp:HiddenField ID="hdnOfficeType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSDOID" ClientIDMode="Static" runat="server" />
        <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
        <!--Load the AJAX API-->
        <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
        <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
        <script src="Scripts/jquery.numeric.js" type="text/javascript"></script>
        <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
        <script src="Scripts/Dashboard/NewConnections.js" type="text/javascript"></script>
        <script type="text/javascript">
            $(document).ready(function () {
                $(".Month").blur(function () {
                    if ($(this).val() > 12) {
                        $(this).focus();
                        $(this).val('');
                        alert("Enter right month between 1 to 12.");
                        return false;
                    }

                });
            });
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


                if ($('#hdnOfficeType').val() == "2" && window.location.href.split('/')[5] == "AdvanceSearch.aspx") {
                    $('#lnkhome').attr('href', 'MDDashboard.aspx');
                }
                else if ($('#hdnOfficeType').val() == "4" || $('#hdnType').val() == "5") {
                    $('#lnkhome').attr('href', 'SCDashboard.aspx');
                }
                else {
                    $('#lnkhome').attr('href', 'Dashboard.aspx');
                }

            });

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


            // Function GetHTConnectionDescription

            function HTDetail(type, e) {
                var status = true;
                if ($(e).find('span.con').html() == "0") {
                    status = false;
                }
                else {
                    __doPostBack('Click', 'ViewConnectionDetail_' + type + '');
                }
                return status;
            }
        </script>
    </div>
</asp:Content>
