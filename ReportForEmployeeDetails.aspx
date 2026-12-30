<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ReportForEmployeeDetails.aspx.cs"
    Inherits="ReportForEmployeeDetails" %>

<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .nav-search-input-1
        {
            border-color: #6fb3e0 !important;
            border-radius: 4px !important;
            border-width: 1px !important;
            color: #666 !important;
            font-size: 13px !important;
            height: 15px !important;
            transition: all 0.15s ease 0s !important;
            width: 180px;
            z-index: 11;
        }
        .commonbutton
        {
            background-color: #4ab3c6 !important;
            background-image: linear-gradient(#56c5eb, #4ab3c6) !important;
            background-repeat: repeat-x;
            border-color: #1798c4 #1798c4 #1487ad !important;
            border-radius: 6px !important;
            font-size: 12px !important;
            line-height: normal !important;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            width: 166px !important;
            color: Black;
            font-weight: bold;
            vertical-align: middle;
        }
        .table td
        {
            padding: 5px 5px 5px 5px;
            border: 1px solid gray;
        }
        
        
        
        
        .table tr
        {
            background: #b8d1f3;
        }
        /*  Define the background color for all the ODD background rows  */
        .table tr:nth-child(odd)
        {
            background: #b8d1f3;
        }
        /*  Define the background color for all the EVEN background rows  */
        .table tr:nth-child(even)
        {
            background: #dae5f4;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <table class="table" width="100%">
        <tr>
            <td colspan="5" style="background-color: #006dcc; font-weight: bold; color: White;
                height: 30px;" align="center">
                Fill Employee Details
            </td>
        </tr>
        <tr>
            <td style="font-weight: bold;">
                Enter Employee Code:
            </td>
            <td>
                <asp:TextBox ValidationGroup="a" CssClass="nav-search-input-1" ID="txtName" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ForeColor="Red" ID="rqTxtName" ControlToValidate="txtName"
                    ErrorMessage="Please Enter Employee Code" ValidationGroup="a" runat="server"></asp:RequiredFieldValidator>
            </td>
            <td style="font-weight: bold;">
                Select Month/Year:
            </td>
            <td align="left">
                <asp:TextBox ValidationGroup="a" runat="server" type="text" ID="txtSCReceiptDateCDN"
                    class="nav-search-input-1 datepicker receiptdate" placeholder="DD-MM-YYYY" MaxLength="10" />
                <asp:RequiredFieldValidator ForeColor="Red" ID="RequiredFieldValidator1" ControlToValidate="txtSCReceiptDateCDN"
                    ErrorMessage="Please Select Month/Year" ValidationGroup="a" runat="server"></asp:RequiredFieldValidator>
            </td>
            <td>
                <asp:Button ValidationGroup="a" ID="btnSubmit" CssClass="commonbutton" Text="Show Report"
                    runat="server" OnClick="btnSubmit_Click" />
            </td>
        </tr>
        <tr>
        </tr>
        <tr>
            <td colspan="5" style="background-color: #006dcc; font-weight: bold; color: White;
                height: 30px;" align="center">
                Salary Slip Details Report
            </td>
        </tr>
    </table>
    <table class="ttttt" width="100%">
        <tr>
            <td align="center">
                <div class="row-fluid">
                    <center>
                        <asp:Panel ID="pnk" runat="server" ScrollBars="Auto">
                            <rsweb:ReportViewer Width="100%" ID="ReportViewer1" runat="server" Style="min-height: 450px;
                                min-width: 980px;" ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True"
                                Font-Size="8pt" ShowParameterPrompts="false">
                            </rsweb:ReportViewer>
                        </asp:Panel>
                    </center>
                </div>
            </td>
        </tr>
    </table>
    <asp:ScriptManager ID="scer" runat="server">
    </asp:ScriptManager>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script type="text/javascript">

        jQuery(function ($) {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('.datepicker').datepicker({ dateFormat: 'mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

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
