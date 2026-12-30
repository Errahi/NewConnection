<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ImportBilldeskUHData.aspx.cs"
    Inherits="ImportBilldeskUHData" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Dakshin Haryana Bijli Vitran Nigam</title>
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
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    <script type="text/javascript">
        (function (i, s, o, g, r, a, m) {
            i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
                (i[r].q = i[r].q || []).push(arguments)
            }, i[r].l = 1 * new Date(); a = s.createElement(o),
        m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
        })(window, document, 'script', '//www.google-analytics.com/analytics.js', 'ga');
        ga('create', 'UA-5596104-18', '112.196.3.243');
        ga('send', 'pageview');
    </script>
    <style type="text/css">
        rect {
            width: 120px !important;
            height: 90px !important;
        }
        g {
            width: 120px !important;
            height: 90px !important;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
    </div>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand"><a id="lnkHome" href="ConnectionDashboard.aspx" class="white"
                    style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                   <%-- <li><a href="ConnectionDashboard.aspx" class="success" id="A1">Back To New Connection</a>
                    </li>--%>
                    <%--<li><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px;
                        text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
                    </li>--%>
                     <li style="display: none;" id="RptPaymentConsolidate"><a class="success" id="ConnectionStatus" href="RptCompareBilldeskData.aspx">
                        Payment Consolidate Report </a></li>
                    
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
    <div class="row-fluid">
        <div id="dvWholeDetail" style="padding: 10px 20px 0px 20px;">
            <table id="Table1" class="table table-bordered table-condensed">
                <tbody>
                    <tr class="success">
                        <td colspan="2">
                            <h1 style="text-align: center;">
                                Import Billdesk Data</h1>
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder">
                            <asp:FileUpload ID="FileUpload1" Style="font-size: 16px; font-weight: bold; margin-left: 400px;"
                                runat="server" />
                        </td>
                        <td>
                            <asp:Button ID="btnUpload" class="btn btn-success" Style="font-size: 16px; font-weight: bold;
                                margin-right: 300px; float: left;" value="Revised" title="Upload billdesk data"
                                runat="server" Text="Upload" OnClick="btnUpload_Click" />
                        </td>
                    </tr>
                    <tr class="bolder" runat="server" id="tr_Process" visible="false">
                        <td>
                         <input type="text" id="txtStartDate" style="margin-left: 400px; height:20px;" runat="server" placeholder="dd-mm-yyyy" readonly="readonly"
                            class="datepicker startdate nav-search-input-1" />
                        </td>
                        <td>
                            <asp:Button ID="btnProcess" class="btn btn-success" Style="font-size: 16px;
                                font-weight: bold; margin-right: 300px; float: left;" value="Revised" title="click here to process billdesk data" ClientIDMode="Static" OnClientClick="return CheckValidation();"
                                runat="server" Text="Process" OnClick="btnProcess_Click" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2px;">
                            <asp:Label ID="lblMessage" Font-Size="Medium" runat="server" Text=""></asp:Label>
                        </td>
                    </tr>
                </tbody>
            </table>
            <br />
             <table id="Table2" class="table table-bordered table-condensed">
                <tbody>
                    <tr class="success">
                        <td colspan="2">
                            <h1 style="text-align: center;">
                                Import ChargeBack Data</h1>
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder">
                            <asp:FileUpload ID="FileUpload2" Style="font-size: 16px; font-weight: bold; margin-left: 400px;"
                                runat="server" />
                        </td>
                        <td>
                            <asp:Button ID="Button1" class="btn btn-success" Style="font-size: 16px; font-weight: bold;
                                margin-right: 300px; float: left;" value="Revised" title="Upload billdesk data"
                                runat="server" Text="Upload" OnClick="btnchargeback_Click" />
                        </td>
                    </tr>
                    
                </tbody>
            </table>
            <br />
             <table id="Table3" class="table table-bordered table-condensed">
                <tbody>
                    <tr class="success">
                        <td colspan="2">
                            <h1 style="text-align: center;">
                                Import Refund Data</h1>
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder">
                            <asp:FileUpload ID="FileUpload3" Style="font-size: 16px; font-weight: bold; margin-left: 400px;"
                                runat="server" />
                        </td>
                        <td>
                            <asp:Button ID="btnRefund" class="btn btn-success" Style="font-size: 16px; font-weight: bold;
                                margin-right: 300px; float: left;" value="Revised" title="Upload billdesk Refund data"
                                runat="server" Text="Upload" onclick="btnRefund_Click"  />
                        </td>
                    </tr>
                    
                </tbody>
            </table>


 <br />
             <table id="Table4" class="table table-bordered table-condensed">
                <tbody>
                    <tr class="success">
                        <td colspan="2">
                            <h1 style="text-align: center;">Update Payment Update New Connection</h1>
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder">
                            <asp:FileUpload ID="file_payment_update_new_connection" Style="font-size: 16px; font-weight: bold; margin-left: 400px;"
                                runat="server" />
                        </td>
                        <td>
                            <asp:Button ID="btn_payment_update_new_connection" class="btn btn-success" Style="font-size: 16px; font-weight: bold;
                                margin-right: 300px; float: left;" value="Revised" title="Upload Payment Update New Connection"
                                runat="server" Text="Upload" onclick="btn_payment_update_new_connection_Click"  />
                        </td>
                    </tr>
                </tbody>
            </table>

                        <br />

        </div>
        <%--<table>
        <tr>
        <td>
        <asp:Panel ID="Panel1" runat="server">
                <asp:FileUpload ID="FileUpload1" runat="server" />
                <asp:Button ID="btnUpload" runat="server" Text="Upload" OnClick="btnUpload_Click" />
                <br />
                <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
            </asp:Panel>
        </td>
        </tr>
        </table>--%>
    </div>
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://www.google.com/jsapi"></script>
    <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('#txtStartDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });


            var lihtml = '<li><a href="login.aspx?t=' + $('#dbType').val() + '&logo=0"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlMD = '<li><a href="login.aspx?t=' + $('#dbType').val() + '&logo=0"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlDivision = '<li><a href="login.aspx?t=' + $('#dbType').val() + '&logo=0"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlSubDivision = '<li><a href="login.aspx?t=' + $('#dbType').val() + '&logo=0"><i class="icon-off"></i>Logout </a></li>';
            // Remove Welcome Links Based on Roles
            if ($('#hdnType').val() == "3") {
                $('ul#user_menu').html(lihtmlSubDivision);
                //                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                //                $('#A1').prop('href', 'ConnectionDashBoard.aspx');

            }
            else if ($('#hdnType').val() == "2" || $('#hdnType').val() == "15" || $('#hdnType').val() == "16") {
                $('ul#user_menu').html(lihtmlMD);
            }
            else if ($('#hdnType').val() == "4") {
                $('ul#user_menu').html(lihtml);
            }
            else if (($('#hdnType').val() == "4" || $('#hdnType').val() == "5")) {
                $('ul#user_menu').html(lihtmlDivision);
            }

            if ($('#hdnType').val() == "2") {
                $("#RptPaymentConsolidate").show();
            }
        });

        function CheckValidation() {
            var status = false;

            if ($("#txtStartDate").val().trim() == '') {
                alert('Please select date.');
                $('#txtStartDate').focus();
            }

            else if ($("#txtStartDate").val().trim() != '') {
                status = true;
            }

            return status;
        }
        </script>
    </form>
</body>
</html>
