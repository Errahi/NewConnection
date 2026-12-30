<%@ Page Language="C#" AutoEventWireup="true" CodeFile="RefundDuplicatePaymentDH.aspx.cs"
    Inherits="RefundDuplicatePaymentDH" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>MIS HT-Connection -
        <%=ApplicationName %>
        Haryana Bijli Vitran Nigam</title>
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
                <small class="brand"><a id="lnkHome" href="ConnectionDashboard.aspx" class="white"
                    style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    <li><a href="ConnectionDashboard.aspx" class="success" id="A1">Back To New Connection</a>
                    </li>
                    <%--<li><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px;
                        text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
                    </li>--%>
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
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>
    <!--/.page-header-->
    <div class="row-fluid">
        <div id="dvWholeDetail" style="padding: 10px 20px 0px 20px;">
            
            <table id="Table1" class="table table-bordered table-condensed">
                <tbody>
                    <tr class="success"><td colspan="5"><h1 style="text-align: center;">Refund Duplicate Payment</h1></td>
                   </tr>
                   <tr></tr>
                    <tr class="success">
                        <td class="bolder">
                            <span style="font-size: 16px; font-weight: bold; padding-left: 40px;">Enter Application
                                Number </span>
                        </td>
                        <td>
                            <input type="text" style="width: 60%; height: 20px" id="txtEFormNo" name="txtEFormNo" maxlength="20" />
                        </td>
                        <td class="bolder">
                            <span style="font-size: 16px; font-weight: bold; padding-left: 40px;">Enter Transaction Number </span>
                        </td>
                        <td>
                            <input type="text" style="width: 60%; height: 20px" id="txtTransactionNo" name="txtTransactionNo" maxlength="30" />
                        </td>

                        <td>
                            <input type="button" class="btn btn-success" title="click here to refund payment." id="btnRollback" style="font-size: 16px;
                                font-weight: bold;" value="Refund Duplicate Payment" onclick="return RefundDuplicatePayment();" />
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

         <div id="dvRefundProcess" class="modal hide fade in" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="false" style="display: none; width: 405px;
            left: 57%">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right  modalclose1" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
               
            </div>

            <div class="modal-body">
                
                <div class="table table-bordered table-condensed table-hover">

                <iframe name="refundIframe" scrolling="no" style="width:350px;"></iframe>
                    </div> 
            </div>

            
            
        </div>

    </div>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://www.google.com/jsapi"></script>
    <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/RefundDuplicatePaymentDH.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {
             $(".modalclose1").click(function () {
                $("#dvRefundProcess").hide();
            });

        });
    </script>
    </form>
</body>
</html>
