<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="HTConnections.aspx.cs" Inherits="HTConnections" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    <at:SessionKeepAlive ID="SessionKeepAlive1" runat="server" />
    <style type="text/css">
        .LabelClass
        {
            font-family: Bookman Old Style;
            color: #000000;
            font-size: 16px;
            font-weight: normal;
        }
        /*  Paging Style */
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
    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <span id="lblTile">Tracking</span>
        </div>
        <div class="space-6">
        </div>
        <div style="height: 103px;" class="alert alert-block alert-success">
            <table id="tblFilter" class="row-fluid">
                <tr>
                    <td>
                        <span class="LabelClass">Circle</span>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddDistrict" ClientIDMode="Static" runat="server" AutoPostBack="true"
                            Width="90px" CssClass="combo" OnSelectedIndexChanged="ddDistrict_SelectedIndexChanged">
                        </asp:DropDownList>
                    </td>
                    <td>
                        <span class="LabelClass">SubDiv</span>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddSubDivison" ClientIDMode="Static" runat="server" Width="145px"
                            CssClass="combo">
                        </asp:DropDownList>
                    </td>
                    <td>
                        <span class="LabelClass">From Date</span>
                    </td>
                    <td>
                        <asp:TextBox ID="txtStartDate" Width="100px" ClientIDMode="Static" CssClass="datepicker"
                            placeholder="dd-mm-yy" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <span class="LabelClass">To Date</span>
                    </td>
                    <td>
                        <asp:TextBox ID="txtEndDate" Width="100px" ClientIDMode="Static" CssClass="datepicker"
                            placeholder="dd-mm-yy" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        Filter
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlFilterBy" Width="120px" runat="server">
                            <asp:ListItem Value="-1" Text="No Filter"></asp:ListItem>
                            <asp:ListItem Value="0" Text="Document Verificaiton"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Issue Application Fee"></asp:ListItem>
                            <asp:ListItem Value="2" Text="ApplicationFee"></asp:ListItem>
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
                </tr>
                 <tr>
                    <td colspan="10" align="right">
                        <asp:Button ID="btnShowReport" runat="server" CssClass="btn btn-success btn-mini" Text="Search Summary"
                            ClientIDMode="Static" OnClientClick="return CheckValidation();" OnClick="btnShowReport_Click" />
                        <asp:Button ID="btnSearchSummary" runat="server" CssClass="btn btn-success btn-mini" Text="Search Detail"
                            ClientIDMode="Static" Width="117px" OnClientClick="return CheckValidation();"
                            OnClick="btnSearchSummary_Click" />
                    </td>
                </tr>
                <tr>
                    <td colspan="10">
                    </td>
                </tr>
                <tr>
                    <td colspan="10">
                        <asp:Button ID="btnSendPendingMail" ClientIDMode="Static" CssClass="btn btn-mini btn-danger no-radius pull-right"
                            Text="Pending Status Mail" runat="server" OnClick="btnSendPendingMail_Click"
                            Visible="false" />
                    </td>
                </tr>
                <tr>
                    <td colspan="10">
                        <asp:Label ID="lblmsg" runat="server" ForeColor="Black"></asp:Label>
                    </td>
                </tr>
            </table>
            <%--<div id="divSHowReport" class="row-fluid">
                <div class="pull-right">
                    <asp:Label ID="lblmsg" runat="server" ForeColor="Black"></asp:Label>
                    <asp:Button ID="btnShowReport" runat="server" CssClass="btn btn-success" Text="Search Summary"
                        ClientIDMode="Static" OnClick="btnShowReport_Click" />
                    <asp:Button ID="btnSearchSummary" runat="server" CssClass="btn btn-success" Text="Search Detail"
                        ClientIDMode="Static" OnClick="btnSearchSummary_Click" OnClientClick="return CheckValidation();" /><br />
                    <asp:Button ID="btnSendPendingMail" class="btn btn-small btn-danger no-radius" Style="float: right;
                        margin-top: 20px;" Text="Pending Status Mail" runat="server" Visible="false"
                        OnClick="btnSendPendingMail_Click" />
                </div>
            </div>
            <div id="dvPendingStatusMail" class="row-fluid">
            </div>--%>
        </div>
        <!--  Paging For Search Summary -->
        <div id="dvPaging" runat="server" class="all-things fl" style="margin-bottom: 10px;">
            <span class="pull-left">Results: <span runat="server" style="color: #efefef;" id="spanRecordDetail"
                class="records"></span></span><span class="pull-right">Pages:
                    <div class="pull-right">
                        <ul class="paging">
                            <asp:Button ID="btnPrevious" Text="<< Pre" CssClass="btn-info btn-minier" runat="server" Visible="false"
                                OnClick="btnPrevious_Click" />
                            <asp:Label ID="btnNumbering" Width="15px" Style="padding-left: 5px;"
                                Text="1" CssClass="btn-info btn-minier" runat="server" Visible="false" />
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
        <div class="row-fluid">
            <%=strDetail%>
        </div>
        <div style="overflow-y: auto; margin-top: 10px;" class="row-fluid">
            <%=strData%>
        </div>
        <center>
            <asp:Panel ID="pnk" runat="server" ScrollBars="Auto" Width="100%">
                <div class="row-fluid">
                    <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%"
                        ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt">
                    </rsweb:ReportViewer>
                </div>
            </asp:Panel>
        </center>
        <asp:HiddenField ID="PrevCount" runat="server" />
    </div>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/Tracking.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(function () {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();

            $("#txtStartDate").datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            $("#txtEndDate").datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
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
    </script>
</asp:Content>
