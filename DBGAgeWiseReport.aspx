<%@ Page Title="" Language="C#" MasterPageFile="~/ReportMaster.master" AutoEventWireup="true" CodeFile="DBGAgeWiseReport.aspx.cs" Inherits="DBGAgeWiseReport" %>


<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<%@ Register Assembly="Anthem" Namespace="Anthem" TagPrefix="anthem" %>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    <at:SessionKeepAlive ID="SessionKeepAlive1" runat="server" />
    <style type="text/css">
        /*For Popup Message box Start*/
        .web_dialog_overlay {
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

        .web_dialog {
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

        .web_dialog_title {
            border-bottom: solid 2px #336699;
            background-color: #336699;
            padding: 4px;
            color: White;
            font-weight: bold;
        }

            .web_dialog_title a {
                color: White;
                text-decoration: none;
            }

        .align_right {
            text-align: right;
        }

        /*Pop Up End*/
        .LabelClass {
            font-family: Bookman Old Style;
            color: #000000;
            font-size: 16px;
            font-weight: normal;
        }

        .datepicker {
            font-family: Bookman Old Style;
            color: #000000;
            font-size: 13px;
            font-weight: normal;
            border: 1px solid #000;
            border-radius: 6px 6px 6px 6px;
        }
    </style>
    <div id="dvControl" runat="server" class="alert alert-block alert-success">
        <div id="DivMain" class="row-fluid">
            <div id="check" class="span12">
                <div class="span1" id="lblCircleid">
                    <span class="LabelClass">Circle</span>
                </div>
                <div class="span2" id="Circleid">
                    <anthem:DropDownList ID="ddDistrict" ClientIDMode="Static" runat="server" AutoUpdateAfterCallBack="true"
                        AutoPostBack="true" OnSelectedIndexChanged="ddDistrict_SelectedIndexChanged"
                        Width="90px" CssClass="combo">
                    </anthem:DropDownList>
                </div>
                <div id="divSubdivision1" class="span1">
                    <span class="LabelClass subdiv">SubDiv</span>
                </div>
                <div id="divSubdivision2" class="span2">
                    <anthem:DropDownList ID="ddSubDivison" ClientIDMode="Static" runat="server"
                        AutoUpdateAfterCallBack="true" Width="120px" CssClass="combo">
                    </anthem:DropDownList>
                </div>
                <div class="span4">
                    <asp:Button ID="btnIR" runat="server" CssClass="btn btn-info showreport pull-left"
                        Text="Show Report" ClientIDMode="Static" OnClick="btnIR_Click" />
                </div>
            </div>

        </div>
    </div>
    <div class="row-fluid">
        <div id="content">
            <asp:Panel ID="pnk" runat="server" ScrollBars="Auto">
                <rsweb:ReportViewer ID="ReportViewer1" runat="server" Style="min-height: 450px; min-width: 980px;"
                    ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt">
                </rsweb:ReportViewer>
            </asp:Panel>
        </div>
    </div>
    <script src="Scripts/jquery-1.10.2.min.js" type="text/javascript"></script>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <link href="texteditor/jquery-te-1.4.0.css" rel="stylesheet" type="text/css" />
    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
</asp:Content>

