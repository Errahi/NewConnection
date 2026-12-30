<%@ Page Title="" Language="C#" MasterPageFile="~/ReportMaster.master" AutoEventWireup="true"
    CodeFile="ComparsionReport.aspx.cs" Inherits="ComparsionReport" %>

<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <at:SessionKeepAlive ID="SessionKeepAlive1" runat="server" />
    <style type="text/css">
        /* For Report Viewer Full Page Rendering*/
        div#content
        {
            width: 100%;
        }
        div#content span div table
        {
            width: 100%;
        }
        div#content span div table tr
        {
            width: 100% !important;
        }
        div#content span div table tr:nth-child(2)
        {
            width: 100% !important;
        }
        div#content span div table td[id*='oReportCell'] table
        {
            width: 100% !important;
        }
    </style>
    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <asp:Label ID="lblTile" Text="Comparsion Report" runat="server"></asp:Label>
        </div>
        <div class="space-6">
        </div>
        <div class="alert alert-block alert-success">
            <div id="DivMain" class="row-fluid">
                <table id="tblFilter" width="1100px">
                    <tr>
                        <td>
                            <span class="LabelClass">Circle</span>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlCircle" ClientIDMode="Static" runat="server" OnSelectedIndexChanged="ddlCircle_SelectedIndexChanged"
                                AutoPostBack="true" Width="90px" CssClass="combo">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <span class="LabelClass">Sub Division:</span>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlSubdivision" ClientIDMode="Static" Style="width: 110px;
                                margin: 0 !important;" runat="server">
                            </asp:DropDownList>
                        </td>
                        <td>
                            From Date :
                        </td>
                        <td>
                            <asp:TextBox ID="txtStartDate" autocomplete="off" ClientIDMode="Static" placeholder="dd/mm/yyyy"
                                CssClass="datepicker startdate nav-search-input" Width="100px" MaxLength="10"
                                runat="server"></asp:TextBox>
                        </td>
                        <td>
                            To Date :
                        </td>
                        <td>
                            <asp:TextBox ID="txtEndDate" autocomplete="off" ClientIDMode="Static" CssClass="datepicker EndDate nav-search-input"
                                placeholder="dd/mm/yyyy" MaxLength="10" Width="82px" runat="server"></asp:TextBox>
                        </td>
                        <td>
                            Area Type :
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlAreaType" ClientIDMode="Static" runat="server" Width="100px">
                                <asp:ListItem Value="0">ALL</asp:ListItem>
                                <asp:ListItem Value="R">Rural</asp:ListItem>
                                <asp:ListItem Value="U">Urban</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Filter
                        </td>
                        <td colspan="3">
                            <asp:DropDownList ID="ddlFilterType" runat="server" ClientIDMode="Static" Width="300px">
                                <asp:ListItem Value="1">New Connection</asp:ListItem>
                                <asp:ListItem Value="2">PDCO</asp:ListItem>
                                <asp:ListItem Value="3">MCO</asp:ListItem>
                                 <asp:ListItem Value="16">Meter Burnt(B-Code)</asp:ListItem>
                                <asp:ListItem Value="17">Meter Defected(D-Code)</asp:ListItem>
                                <asp:ListItem Value="18">Locked(L-Code)</asp:ListItem>
                                <asp:ListItem Value="19">No reading(N-Code)</asp:ListItem>
                                <asp:ListItem Value="20">Inconsistent(I-Code)</asp:ListItem>
                                <asp:ListItem Value="33">Not InSite(S-Code)</asp:ListItem>
                                <asp:ListItem Value="34">Glass Boken(G-Code)</asp:ListItem>
                                <asp:ListItem Value="21">MMC(OverAll)</asp:ListItem>
                                <asp:ListItem Value="28">MMC(0-40)</asp:ListItem>
                                <asp:ListItem Value="29">MMC(0-250)</asp:ListItem>
                                <asp:ListItem Value="30">MMC(250-500)</asp:ListItem>
                                <asp:ListItem Value="31">MMC(500-800)</asp:ListItem>
                                <asp:ListItem Value="32">MMC(>800)</asp:ListItem>
                                 <asp:ListItem Value="23">PDCO Defaulter</asp:ListItem>
                                <asp:ListItem Value="24">PDCO Defaulter Amount</asp:ListItem>
                                <asp:ListItem Value="25">Total No Of Defaulter</asp:ListItem>
                                <asp:ListItem Value="26">Total No of Defaulter Amount</asp:ListItem>
                                <asp:ListItem Value="4">Paid Total</asp:ListItem>
                                <asp:ListItem Value="5">Bill Units</asp:ListItem>
                                <asp:ListItem Value="6">Current Sop</asp:ListItem>
                                <asp:ListItem Value="7">Current FSA</asp:ListItem>
                                <asp:ListItem Value="8">Current ED</asp:ListItem>
                                <asp:ListItem Value="9">Current MCT</asp:ListItem>
                                <asp:ListItem Value="10">Fix Charges</asp:ListItem>
                                <asp:ListItem Value="11">Meter Rent</asp:ListItem>
                                <asp:ListItem Value="12">Net Total</asp:ListItem>
                                <asp:ListItem Value="13">No Of Consumer</asp:ListItem>
                                <asp:ListItem Value="14">Surcharge Collected</asp:ListItem>
                                <asp:ListItem Value="15">Surcharge Generated</asp:ListItem>                               
                                <asp:ListItem Value="22">Average Basis</asp:ListItem>
                               
                                <asp:ListItem Value="27">Collection Effeciency</asp:ListItem>
                                
                                <%--<asp:ListItem Value="26">Defaulter Recoverd</asp:ListItem>--%>
                            </asp:DropDownList>
                        </td>
                        <td colspan="3">
                            <div style="float: left; width: 300px;">
                                <table style="border: Solid 2px; width: 100%" cellpadding="2px" cellspacing="5px">
                                    <tr>
                                        <td>
                                            Compare On Tarriff
                                        </td>
                                        <td align="left">
                                            <asp:RadioButton ID="rdbtnTarriff" runat="server" Text="" Checked="true" GroupName="RPT"
                                                Style="margin-left: -11px; margin-top: -10px;" />
                                        </td>
                                        <td>
                                            Compare On Subdivision
                                        </td>
                                        <td align="left">
                                            <asp:RadioButton ID="rdbtnSubDiv" runat="server" Text="" GroupName="RPT" Style="margin-left: -13px;
                                                margin-top: -10px;" />
                                        </td>

                                    </tr>
                                </table>
                            </div>
                        </td>
                        <td>
                            <asp:Button ID="btnShowReport" runat="server" CssClass="btn btn-success showreport pull-right"
                                Text="Show Report" OnClientClick="return CheckValidation();" OnClick="btnShowReport_Click"
                                ClientIDMode="Static" Width="100px" />&nbsp;&nbsp;
                        </td>
                        <td>
                            <asp:Button ID="btnShowReportDetails" runat="server" CssClass="btn btn-success showreport pull-right"
                                Text="Show Detail" OnClientClick="return CheckValidation();" OnClick="btnShowReportDetails_Click"
                                ClientIDMode="Static" Width="100px" />
                        </td>
                        <td>
                            <asp:Button ID="btnAllCode" runat="server" CssClass="btn btn-success showreport pull-right"
                                Text="All Exception" OnClientClick="return CheckValidation();" OnClick="btnAllCode_Click"
                                ClientIDMode="Static" Width="100px" />
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <div class="row-fluid">
            <div id="content">
                <asp:Panel ID="ReportPanel" runat="server" ScrollBars="Auto" Width="100%">
                    <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%"
                        ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt">
                    </rsweb:ReportViewer>
                </asp:Panel>
            </div>
        </div>
    </div>
    <!-- Date Picker js -->
    
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('#txtStartDate').datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            $('#txtEndDate').datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            $("#txtStartDate").keypress(function (e) {
                return false;
            });
            $("#txtEndDate").keypress(function (e) {
                return false;
            });
        });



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

                var splitstartdate = $('.startdate').val().split('/');
                var splitEnddate = $('.EndDate').val().split('/');

                if ($('.startdate').val() == "" && $(".startdate").is(":visible")) {
                    alert('Select From date first.');
                    $('.startdate').focus();
                }
                else if ($('.EndDate').val() == "" && $(".EndDate").is(":visible")) {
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
                    $('#dvloading').show();
                }
                else if (parseInt(splitstartdate[0].toString()) <= parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) <= parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                    status = true;
                    $('#dvloading').show();
                }
                else {
                    status = true;
                    $('#dvloading').show();
                }
                return status;
            }
            else {
                status = true;
                $('#dvloading').show();
            }
        }
    </script>
</asp:Content>
