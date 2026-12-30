<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ApplicantTracking.aspx.cs" Inherits="ApplicantTracking" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>MIS HT-Connection -
        <%=ApplicationName %>
       Dakshin Haryana Bijli Vitran Nigam</title>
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
        rect
        {
            width: 120px !important;
            height: 90px !important;
        }
        g
        {
            width: 120px !important;
            height: 90px !important;
        }
        
        input, textarea, .uneditable-input
        {
            width: 415px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
    </div>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand"><a id="lnkHome" href="Login" class="white"
                    style="text-decoration: none;">
                    <img src="bootstrap/img/dhbvn_small.png" alt=""/>
                    <%=ApplicationName%>
                    Dakshin Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    <li><a href="./" class="success" id="A1" title="click here to go home.">Back To New Connection</a>
                    </li>
                    <%--<li><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px;
                        text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
                    </li>--%>
                    <li class="light-blue user-profile" style="display:none;"><a data-toggle="dropdown" href="javascript:void(0);"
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
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnIsOTPVerified" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnApplicationID" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnAlreadyRefundID" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>
    <!--/.page-header-->
    <div class="row-fluid">
        <div id="dvWholeDetail" style="padding: 10px 20px 0px 20px;">
            <table id="Table1" class="table table-bordered table-condensed">
                <tbody>
                    <tr class="success">
                        <td colspan="5">
                            <h1 style="text-align: center;">
                                Consumer Login</h1>
                        </td>
                    </tr>
                    <tr>
                    </tr>
                    <tr class="success">
                        <td class="bolder" id="td_lblRegisterApplicationNo" runat="server">
                            <span style="font-size: 16px; font-weight: bold; padding-left: 40px;">Enter Application Number</span>
                        </td>
                        <td id="td_txtRegisterApplicationNo" runat="server">
                            <%--<input type="text" runat="server" style="width: 40%; height: 40px" maxlength="15"
                                class="inp_field" id="txtApplicationNumber" clientidmode="Static" />--%>
                            <asp:TextBox ID="txtApplicationNumber" runat="server" style="width: 40%; height: 40px" maxlength="15" class="inp_field"></asp:TextBox>
                        </td>
                        <td id="td_lblOTP" runat="server" class="bolder" style="">
                            <span style="font-size: 16px; font-weight: bold; padding-left: 40px;">Enter OTP
                            </span>
                        </td>
                        <td id="td_txtOTP" runat="server" style="">
                            <%--<input type="text" runat="server" style="width: 40%; height: 40px;" title="Enter OTP send on mobile number"
                                maxlength="10" class="inp_field" id="txtOTP" clientidmode="Static" />--%>
                            <asp:TextBox ID="txtOTP" runat="server" style="width: 40%; height: 40px" maxlength="10" class="inp_field" title="Enter OTP send on mobile number"></asp:TextBox>
                        </td>
                        <td>
                            <%--<input type="button" id="btnsendOTP" class="btn btn-success" title="click here to send OTP."
                                style="font-size: 16px; font-weight: bold;" value="Generate OTP" onclick="return checkmobile();" />--%>
                            <asp:Button ID="btnsendOTP" runat="server" Text="Generate OTP"  class="btn btn-success" title="click here to send OTP." style="font-size: 16px; font-weight: bold;" OnClick="btnCheckMobile" />
                            
                            <%--<input type="button" id="btnVerifyOTP" class="btn btn-success" title="click here to verify OTP."
                                style="font-size: 16px; font-weight: bold; display: none;" value="Verify OTP"
                                onclick="return VerifyOTP();" />--%>
                            <asp:Button ID="btnVerifyOTP" runat="server" Text="Verify OTP"  class="btn btn-success" title="click here to verify OTP." style="font-size: 16px; font-weight: bold; " OnClick="btn_VerifyOTP" />

                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <br />
        <br />
    </div>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jqueryNew.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
<%--    <script defer="defer" type="text/javascript" src="themes/js/jquery-ui-1.10.3.custom.min.js"></script>--%>
<%--    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery.ui.touch-punch.min.js"></script>--%>
    <!--w8 scripts-->
<%--    <script defer="defer" type="text/javascript" src="themes/js/w8-elements.min.js"></script>
    <script defer="defer" type="text/javascript" src="themes/js/w8.min.js"></script>--%>
    <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://www.google.com/jsapi"></script>
    <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
        <script src="Scripts/aes.js" type="text/javascript"></script>
    <%--<script src="Scripts/Dashboard/ApplicantTracking.js" type="text/javascript"></script>--%>
    <script type="text/javascript">
        $(document).ready(function () {
            var lihtml = '<li><a href="login?t"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlMD = '<li><a href="login"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlDivision = '<li><a href="login"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlSubDivision = '<li><a href="login"><i class="icon-off"></i>Logout </a></li>';

            if ($('#hdnType').val() == "3" || $('#hdnType').val() == "5") {
                $('ul#user_menu').html(lihtmlDivision);
            }

            $(".modalclose").click(function () {
                $("#dvAlreadyRefundedHeader").hide();
            });

            $(".modalclose1").click(function () {
                $("#dvRefundProcess").hide();
            });

            
        });
        

    </script>
    </form>
</body>
</html>
