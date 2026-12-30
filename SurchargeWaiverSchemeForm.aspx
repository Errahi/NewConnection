<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SurchargeWaiverSchemeForm.aspx.cs" Inherits="SurchargeWaiverSchemeForm" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>Surcharge Waiver Scheme - Form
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

        input, textarea, .uneditable-input {
            width: 415px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
        <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;">
            <div style="margin: 175px 0 0 705px;">
                <img src="bootstrap/img/processing.gif" />
                <strong>loading....</strong>
            </div>
        </div>
        <div class="navbar navbar-inverse">
            <div class="navbar-inner">
                <div class="container-fluid">
                    <small class="brand"><a id="lnkHome" href="Login.aspx" class="white"
                        style="text-decoration: none;">
                        <img src="bootstrap/img/dhbvn_small.png" alt="" />
                        <%=ApplicationName%>
                    Dakshin Haryana Bijli Vitran Nigam </a></small>
                    <!--/.brand-->
                    <ul class="nav ace-nav pull-right">
                        <li><a href="Login.aspx" class="success" id="A1" title="click here to go home.">Back To Home</a>
                        </li>
                        <%--<li><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px;
                        text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
                    </li>--%>
                        <li class="light-blue user-profile" style="display: none;"><a data-toggle="dropdown" href="javascript:void(0);"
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
        <!--/.page-header-->
        <div class="row-fluid">
            <div id="dvWholeDetail" style="padding: 10px 20px 0px 20px;">
                <table class="table table-bordered table-condensed">
                    <tbody>
                        <tr class="success">
                            <td colspan="5">
                                <table width="100%">
                                    <tr>
                                        <td style="width: 90%">
                                            <h1 style="text-align: center; font-family: Calibri,sans-serif;">Surcharge Waiver Scheme for Disconnected Consumers</h1>
                                        </td>
                                        <td style="width: 10%; border: none !important;"><span><a href="DownloadFile/22_D_2024.pdf" id="SurchargeSchemePolicy" target="_blank" style="font-family: Calibri,sans-serif; font-size: 17px; text-decoration: underline;" title="click here to download policy.">Scheme Document</a></span></td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                        </tr>
                        <tr class="success">
                            <td class="bolder" id="td_lblRegisterdAccountNumber" style="text-align: center;">
                                <span style="font-size: 16px; font-weight: bold; padding-left: 40px; font-family: Calibri,sans-serif;">Enter Account Number</span>
                            </td>
                            <td id="td_txtAccountNumber" style="text-align: center;">
                                <input type="text" runat="server" style="width: 40%; height: 40px; font-family: Calibri,sans-serif;" maxlength="15"
                                    class="inp_field" id="txtAccountNumber" clientidmode="Static" />
                            </td>
                            <td style="text-align: center;">
                                <input type="button" id="btnsearch" class="btn btn-success" title="click here to search application."
                                    style="font-size: 16px; font-weight: bold; font-family: Calibri,sans-serif;" value="Search" onclick="return SearhApplication();" />
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30%;"></td>
                            <td style="width: 40%;">
                                <table id="tblapplicantdetail" width="100%" style="border: 1px solid black; font-family: Calibri,sans-serif; font-size: 16px; display: none;">
                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Circle Name</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spCircleName"></span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Division Name</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spDivisionName"></span>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Subdivision Name</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spSubdivision"></span>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Name</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spNameOfConsumer"></span>
                                        </td>
                                    </tr>

                                    <%-- <tr>
                                        <td style="width: 50%;">
                                            <span>Father Name</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnFatherName"></span>
                                        </td>
                                    </tr>--%>

                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Address</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnAddress"></span>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Account Number</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnAccountNumber"></span>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Date of Disconnection (dd/mm/yyyy)</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnDateofDisconnection"></span>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Category</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnCategory"></span>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Sanctioned Load (KW)</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnSanctionedLoad"></span>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Principal Defaulting Amount (Rs.)</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnPrincipalDefaultingAmt"></span>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Surcharge Amount (Rs.)</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnSurchargeAmount"></span>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td style="width: 50%;">
                                            <span>Total Defaulting Amount (Rs.)</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnTotalDefaultingAmount"></span>
                                        </td>
                                    </tr>
                                    <tr id="tr_PaymentDetailHeader" class="paymentdone">
                                        <td colspan="2" style="text-align: center; background-color: #dff0d8;"><span style="text-align: center; font-weight: bold; font-size: 20px;">Payment Detail</span></td>
                                    </tr>

                                    <tr id="tr_PaymentType" class="paymentdone">
                                        <td style="width: 50%;">
                                            <span>Payment Type</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnPaymentOption"></span>
                                        </td>
                                    </tr>

                                    <tr id="tr_PaidAmount" class="paymentdone">
                                        <td style="width: 50%;">
                                            <span>Paid Amount</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnPaidAmount"></span>
                                        </td>
                                    </tr>

                                    <tr id="tr_PaymentReceipt" class="paymentdone">
                                        <td style="width: 50%;">
                                            <span>Payment Receipt</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnPaymentReceipt"></span>
                                        </td>
                                    </tr>

                                    <tr id="tr_PaymentDate" class="paymentdone">
                                        <td style="width: 50%;">
                                            <span>Payment Date</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="spnPaymentDate"></span>
                                        </td>
                                    </tr>


                                    <tr id="tr_ApplySchemeHeader" class="paymentnot">
                                        <td colspan="2" style="text-align: center; background-color: #dff0d8;">
                                            <span style="text-align: center; font-weight: bold; font-size: 20px;">Apply For Scheme</span>

                                        </td>
                                    </tr>

                                     <tr id="tr_Alert" class="paymentnotAlert">
                                        <td colspan="2" style="text-align: center; background-color: #dff0d8;">
                                            <span style="text-align: center; font-weight: bold; font-size: 20px;">Please Contact to Respective Sub-Division Office.</span>

                                        </td>
                                    </tr>



                                    <tr id="tr_MobileNo" class="paymentnot">
                                        <td style="width: 50%;">
                                            <span>Enter Mobile Number</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <input id="txtMobileNumber" type="text" style="width: 200px;" maxlength="10" onkeypress="return validatealphanumeric(event);" />
                                        </td>
                                    </tr>
                                    <tr id="tr_EmailID" class="paymentnot">
                                        <td style="width: 50%;">
                                            <span>Enter Email ID</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <input id="txtEmailID" type="text" style="width: 200px;" maxlength="50" />
                                        </td>
                                    </tr>
                                    <tr id="tr_PaymentOption" class="paymentnot">
                                        <td style="width: 50%;">
                                            <span>Payment Option</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <select id="ddlPaymentOption">
                                                <option value="0">--Select--</option>
                                                <option value="1">Lumpsum</option>
                                                <option value="2">Installment</option>
                                            </select>
                                        </td>
                                    </tr>

                                    <tr id="tr_CalculatePayment" class="paymentamount">
                                        <td style="width: 50%;">
                                            <span>Payment Amount (Rs.)</span>
                                        </td>
                                        <td style="width: 50%;">
                                            <span id="txtPaymentAmount"></span>

                                        </td>
                                    </tr>

                                    <tr id="tr_btnPaycharges" class="paymentnot">
                                        <td colspan="2">
                                            <input type="button" id="btnApproveApplication" style="font-size: 16px; font-weight: bold; border: none; border-radius: 5px; margin-left: 150px; padding: 0 17px 1px; line-height: 23px;" class="btn btn-success" onclick="return UpdateDisconnectedConnectionData();" value="Pay" />
                                            <a id="btnBackToHome" title="click here to go home." style="font-size: 16px; font-weight: bold; border: none; border-radius: 5px; border-width: 10px; margin-left: 25px; padding: 0 17px 1px; line-height: 23px;" class="btn btn-success" href="Login.aspx">Back</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" style="text-align: center; background-color: #dff0d8;">
                                            <p><span style="font-weight: bold;">Note :</span> After payment please apply for Reconnection / New Connection online on <a href="https://econnection.dhbvn.org.in/" id="newconnectionlinle" target="_blank">econnection.dhbvn.org.in</a></p>
                                        </td>
                                    </tr>
                                   <%-- <tr>
                                      <td>
                                                
                                                <a href='#' onclick="PrintForm(100);" style='text-decoration: none; padding-left: 4px !important;'
                                                    title="click here to download application form" class='btn btn-mini btn-danger no-radius'>
                                                    Print Application Form</a>
                                            </td>
                                        </tr>--%>
                                </table>
                            </td>
                            <td style="width: 30%;"></td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <input type="hidden" value="0" id="hdnRegNum" />
            <input type="hidden" value="0" id="hdnDemand" />
            <input type="hidden" value="0" id="hdnPrincipalAmount" />
            <input type="hidden" value="0" id="hdnCircle" />
            <input type="hidden" value="0" id="hdnLoadStatus" />
            <br />
            <br />
        </div>

        <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
        <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
        <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
        <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
        <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
        <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
        <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
        <script type="text/javascript" src="https://www.google.com/jsapi"></script>
        <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
        <script src="Scripts/aes.js" type="text/javascript"></script>
        <script src="Scripts/Dashboard/SurchargeWaiverSchemeForm.js" type="text/javascript"></script>
        <script type="text/javascript">
            //function PrintForm(RType) {
            //    var RegNum = $('#hdnRegNum').val();
            //    if (RegNum != "0") {
            //        var RedirectToPage = 'ConnectionPrintPDF.aspx?RType=' + RType + '&&RegNum=' + RegNum + '';
            //        window.location.href = RedirectToPage;
            //        //window.open(RedirectToPage, '_blank');

            //    }
            //}



            $(document).ready(function () {

                $('#txtAccountNumber').on('keypress', function (event) {
                    var regex = new RegExp("^[\a-zA-Z0-9\]+$");
                    var key = String.fromCharCode(!event.charCode ? event.which : event.charCode);
                    if (!regex.test(key)) {
                        event.preventDefault();
                        return false;
                    }
                });


                $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, minDate: new Date(1990, 10 - 1, 01), maxDate: 0 });


                var lihtml = '<li><a href="login.aspx?t"><i class="icon-off"></i>Logout </a></li>';
                var lihtmlMD = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
                var lihtmlDivision = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
                var lihtmlSubDivision = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';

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
