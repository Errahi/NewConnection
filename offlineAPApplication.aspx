<%@ Page Language="C#" AutoEventWireup="true" CodeFile="offlineAPApplication.aspx.cs" Inherits="offlineAPApplication" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html" />
    <title>DHBVN AP ENERGY EFFICIENT PUMP COST DEPOSIT FORM </title>
    <meta name="author" content="Jake Rocheleau" />
    <%--<link rel="stylesheet" type="text/css" href="bootstrap/css/bootstrap.min.css" />--%>
    <style type="text/css">
        .datatable {
            width: 99%;
        }

        .submitbtn {
            background-image: linear-gradient(#97c16b, #8ab959);
            border-bottom: 1px solid #648c3a;
            color: #fff;
            cursor: pointer;
            height: 35px;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            text-shadow: 1px 1px 0px rgba(0,0,0,0.3);
            overflow: hidden;
            outline: none;
            width: 200px;
        }

        .submitbtnNew {
            background-image: linear-gradient(#97c16b, #8ab959);
            border-bottom: 1px solid #648c3a;
            border-radius: 6px;
            color: #fff;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            height: 35px;
            outline: medium none;
            overflow: hidden;
            text-shadow: 1px 1px 0 rgba(0, 0, 0, 0.3);
            width: 100px;
        }

        button, input, span, select, textarea, a {
            font-size: 12px !important;
        }

        tr {
            height: 35px !important;
        }

        .modal.fade.in {
            top: 5%;
        }

        .modal.fade {
            top: -25%;
            transition: opacity 0.3s linear 0s, top 0.3s ease-out 0s;
        }

        .fade.in {
            opacity: 1;
        }

        .modal {
            background-clip: padding-box;
            background-color: #fff;
            border: 1px solid rgba(0, 0, 0, 0.3);
            border-radius: 6px;
            box-shadow: 0 3px 7px rgba(0, 0, 0, 0.3);
            left: 50%;
            margin-left: -487px;
            outline: 0 none;
            position: fixed;
            top: 10%;
            width: 971px;
            z-index: 1050;
        }

        .fade {
            opacity: 0;
            transition: opacity 0.15s linear 0s;
        }

        .modal-header {
            background: #006dcc none repeat scroll 0 0;
            border-bottom: 3px solid #000000;
            padding: 9px 15px;
        }

        .btn:first-child {
        }

        button.btn, input.btn[type="submit"] {
            left: 0;
            top: 0;
        }

        .pull-right {
            float: right;
        }

        .btn-danger {
            background-color: #da4f49;
            background-image: linear-gradient(to bottom, #ee5f5b, #bd362f);
            background-repeat: repeat-x;
            border-color: #bd362f #bd362f #802420;
            color: #fff;
            text-shadow: 0 -1px 0 rgba(0, 0, 0, 0.25);
        }

        .btn {
            background-color: #f5f5f5;
            background-image: linear-gradient(to bottom, #fff, #e6e6e6);
            background-repeat: repeat-x;
            border-bottom: 0 none #b3b3b3;
            border-radius: 4px;
            border-right: 0 none #e6e6e6;
            border-top: 0 none #e6e6e6;
            box-shadow: 0 1px 0 rgba(255, 255, 255, 0.2) inset, 0 1px 2px rgba(0, 0, 0, 0.05);
            color: #333;
            cursor: pointer;
            display: inline;
            font-size: 14px;
            line-height: 20px;
            margin-bottom: 0;
            padding: 0px 12px;
            text-align: center;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.75);
            vertical-align: middle;
        }

        .modal-body {
            max-height: 400px;
            overflow-y: auto;
            padding: 15px;
            position: relative;
        }

        label {
            display: block;
            margin-bottom: 5px;
            padding-top: 10px;
        }
    </style>
    <link href="css/NewConStyle.css" rel="Stylesheet" type="text/css" />
    <link href="css/CalendarControl.css" rel="stylesheet" type="text/css" />
    <link href="css/wss.css" rel="stylesheet" type="text/css" />
    <script>
        (function (i, s, o, g, r, a, m) {
            i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
                (i[r].q = i[r].q || []).push(arguments)
            }, i[r].l = 1 * new Date(); a = s.createElement(o),
  m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
        })(window, document, 'script', '//www.google-analytics.com/analytics.js', 'ga');

        ga('create', 'UA-75630360-2', 'auto');
        ga('send', 'pageview');

    </script>
</head>
<body>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;">
        <div style="margin: 175px 0 0 0px;">
            <img id="img1" src="bootstrap/img/processing.gif" />
            <strong>loading....</strong>
        </div>
    </div>
    <div id="dvSaveloading" style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;">
        <div style="margin: 175px 0 0 0px;">
            <img id="img2" src="bootstrap/img/processing.gif" />
            <strong>saving....</strong>
        </div>
    </div>
    <form onsubmit="return false">
        <%--<a href="javascript: void(0)" class="submitbtn" style="padding-top: 10px; width: 30%;"
        onclick="window.open('http://112.196.3.254/testpay.aspx?name='+document.getElementById('hdnRegistrationNumber').value)">
        Online Payment </a>--%>
        <div class="container">
            <div class="header">
                <div style="background-color: #7EBAE7;" class="navbar-inner">
                    <div style="width: 49%; float: left;">
                        <img src="bootstrap/img/dhbvn_small.png">
                        <h2 style="float: right; margin-right: 84px; margin-top: 14px; font-family: 'Ubuntu', sans-serif !important;">Dakshin Haryana Bijli Vitran Nigam
                        </h2>
                    </div>
                    <%--                <div style="width: 50%; float: right;">
                    <img src="bootstrap/img/dhbvn_small.png">
                    <h2 style="float: right; margin-right: 84px;">
                        Dakshin Haryana Bijli Vitran Nigam
                    </h2>
                </div>--%>
                </div>
            </div>
            <div class="clear">
            </div>
            <div class="wrapper">
                <!-- left navigation starts -->
                <table width="100%" border="0" cellspacing="0" cellpadding="0">
                    <tr>
                        <td class="content_td">
                            <!-- page content starts -->
                            <div id="dvApply" class="page_content">
                                <table width="100%" border="0" cellspacing="0" cellpadding="0">
                                    <tr>
                                        <td id="centralcolumn">
                                            <!--Page Title Starts-->
                                            <div class="title_container">
                                                <h1 style="margin-left: 250px; font-family: 'Ubuntu', sans-serif !important;">Energy Efficient Pump Cost Deposit Module - Offline
                                                </h1>
                                            </div>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>

                                            <table class="datatable BorderThin" id="Table1" width="100%" cellspacing="0" cellpadding="0"
                                                border="0">
                                                <tbody>
                                                    <tr class="td_even">
                                                        <td>
                                                            <span class="right"><span id="ConsumerCategoryResource">Circle :</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <select tabindex="1" style="width: 33%" id="ddlCircle" class="select_field">
                                                                    <option value="0">--- Select ---</option>
                                                                </select>
                                                            </span>
                                                        </td>



                                                    </tr>
                                                    <tr class="td_even">

                                                        <td>
                                                            <span class="right"><span id="Others">SubDivision:</span></span>
                                                        </td>
                                                        <td>
                                                            <select tabindex="2" style="width: 33%" id="ddlSubDivision" class="select_field">
                                                                <option value="0">--- Select ---</option>
                                                            </select>
                                                        </td>


                                                    </tr>
                                                    <tr class="td_even">

                                                        <td>
                                                            <span class="right"><span id="Others1">Application No.:<span style="color: Red;" class="error">*</span></span></span>
                                                        </td>
                                                        <td>
                                                            <input id="aaNo" maxlength="15" class="special"
                                                                tabindex="3"
                                                                style="width: 170px;" autocomplete="off" />
                                                        </td>


                                                    </tr>

                                                    <tr class="td_odd">
                                                        <td>
                                                            <span class="right"><span>Application Date:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <input type="text" tabindex="4" id="txtDate" readonly="readonly" style="width: 170px;" value="" class="nav-search-input input-large datepicker" />
                                                            </span>

                                                        </td>



                                                    </tr>
                                                    <tr class="td_odd">
                                                        <td>
                                                            <span class="right"><span>Name :<span style="color: Red;" class="error">*</span>:</span></span>
                                                        </td>

                                                        <td>

                                                            <input id="inpApplicantName" class="inp_field validname UserName Letter" maxlength="98"
                                                                runat="server" onblur="return ValidateName(this);" name="experience" tabindex="5"
                                                                style="width: 170px;" autocomplete="off" />

                                                        </td>
                                                    </tr>

                                                    <tr class="td_even">
                                                        <td class="label_holder">
                                                            <span id="Label30" class="right"><span id="mobileNumber">Mobile:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span id="Label225" class="left">
                                                                <input name="txtSupplyMobileNumber" style="text-align: left; width: 170px;" onkeypress="return validatealphanumeric(event);"
                                                                    runat="server" type="text" tabindex="6" maxlength="10" id="txtTelephonePermanent" clientidmode="Static" autocomplete="off"
                                                                    class="inp_field" size="20" /></span> <span style="float: left;"></span>
                                                        </td>

                                                    </tr>
                                                    <tr class="td_even">

                                                        <td class="label_holder">
                                                            <span id="Label12432" class="right"><span id="emailResource">Email:</span></span>
                                                        </td>
                                                        <td>
                                                            <span id="Label24" class="left">
                                                                <input name="txtSupplyEmail" type="text" maxlength="50" id="inpEmailID" tabindex="7"
                                                                    runat="server" class="inp_field" size="20" style="width: 170px;" clientidmode="Static" autocomplete="off" /></span>
                                                            <div id="dvEmailLoader" style="display: none; margin: padding: 0 0px 0 65px; position: absolute;">
                                                                <img id="img3" style="margin-left: 350px;" src="bootstrap/img/Dashloader.gif" />
                                                                <strong>checking....</strong>
                                                            </div>
                                                        </td>

                                                    </tr>
                                                    
                                                    <tr class="td_odd">
                                                        <td>
                                                            <span class="right"><span>Village:</span><span class="red">*</span></span>

                                                        </td>

                                                        <td>
                                                            <span class="left" id="spnVillage">
                                                                <input tabindex="8" style="width: 170px" maxlength="50" class="village inp_field" runat="server" clientidmode="Static" autocomplete="off"
                                                                    id="txtVillage" /></span>
                                                        </td>
                                                    </tr>
                                                    <tr class="td_even">
                                                        <td>
                                                            <span class="right"><span>Address:</span><span class="red">*</span></span>

                                                        </td>

                                                        <td>
                                                            <span class="left" id="Span9">
                                                                <input tabindex="9" style="width: 635px" maxlength="2000" class="address inp_field" runat="server" clientidmode="Static" autocomplete="off"
                                                                    id="txtPermanentAddress" /></span>
                                                        </td>
                                                    </tr>

                                                    <tr class="td_odd">
                                                        <td>
                                                            <span class="right"><span>BHP :<span style="color: Red;" class="error">*</span>:</span></span>
                                                        </td>

                                                        <td>

                                                            <select style="width: 33%" id="txtBHP" class="select_field" tabindex="10">
                                                            <option value="0">--Select--</option> 
                                                               <option value="3">3</option>
                                                              <option value="5">5</option>
                                                              <option value="7.5">7.5</option>
                                                              <option value="10">10</option>
                                                              <option value="12.5">12.5</option>
                                                               <option value="15">15</option>
                                                               <option value="17.5">17.5</option>
                                                               <option value="20">20</option>
                                                            <option value="22.5">22.5</option>
                                                              <option value="25">25</option>
                                                              <option value="27.5">27.5</option>
                                                              <option value="30">30</option>
                                                            </select>

                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>

                                        </td>
                                    </tr>
                                </table>

                                <div class="button_holder">
                                    <button tabindex="7" onclick="return ApplyForUHBVN();" style="text-decoration: none; cursor: pointer;"
                                        class="submitbtn">
                                        Submit</button>
                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <button id="btnBack" tabindex="8" onclick="return BackToPage();" style="text-decoration: none; cursor: pointer;"
                                    class="submitbtn">
                                    Back</button>
                                </div>
                            </div>
                        </td>
                    </tr>
                </table>
                <div class="separator">
                </div>
                <div id="dvProceed" class="datatable_holder_2" style="display: none;">
                    <table width="100%" cellspacing="0" cellpadding="0" border="0" class="datatable">
                        <tbody>
                            <tr>
                                <td style="text-align: center;" colspan="2">
                                    <span style="padding-top: 10px; font-size: 14px">Your application has been submitted
                                    successfully . Your application No is : </span><span id="CreatedAppNo" style="font-size: 14px;"
                                        style="padding-top: 10px;"></span>
                                    <br />
                                    <br />
                                    <span style="font-size: 14px"><a href="javascript:void(0);" id="A1" onclick="return PrintView();"
                                        class="Apply" style="padding-top: 10px; font-size: 14px">Please download the application
                                    from here </a>and check all the columns carefully. </span>
                                    <br />
                                </td>
                            </tr>
                            <br />
                            <tr>
                                <td style="text-align: center; width: 100%; font-size: 12px;">
                                    <span style="font-size: 14px;">Are you sure you want to submit the application finally
                                    ?</span>
                                </td>
                            </tr>
                            <tr id="dvEdit" style="float: left;">
                                <td style="width: 500px"></td>
                                <td style="text-align: center; width: 40%;">
                                    <button id="lnkFinalSave" class="submitbtn" onclick="return FinalSave();" style="padding-top: 10px; width: 100%;">
                                        Yes Submit</button>
                                </td>
                                <td style="text-align: center; width: 33%; display: none;">
                                    <button style="padding-top: 10px; width: 100%; margin-left: 80px;" class="submitbtn"
                                        onclick="return Edit();" id="lnkEdit">
                                        No I want to edit</button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <div id="dvSuccess" class="datatable_holder_2" style="display: none;">
                    <div>
                        <div id="dvConnApplied" style="width: 100%; margin: 46px 10px 10px;">
                            <div>
                                <h4 style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">You have applied successfully.</h4>
                                <br />
                                <strong><span style="display: none; font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Your Registration Number is :</span> &nbsp;&nbsp;&nbsp;&nbsp;<span id="spnRegistrationNumber"
                                    style="display: none; font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;"></span></strong><br />
                                <strong><span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">E-Form Number is : </span>&nbsp;&nbsp;&nbsp;&nbsp;<span id="spnApplicationNumber"
                                    style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;"></span></strong><br />
                                <strong><span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Your payment mode is offline. Please pay at the subdivision.</span></strong><br />
                                <strong><span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Application form will be sent to the S/Division for processing and S/Division will
                                contact you.</span></strong><br />
                                <br />
                                <strong><span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;">We have send you your online Connection detail to your Email and Phone. So please
                                check your Email and Phone.</span></strong>
                            </div>
                            <div class="clearfix">
                            </div>
                            <div style="float: right; margin-right: 20px;" id="Div2">
                                <button id="Button1" tabindex="55" onclick="return BackToPage();" style="text-decoration: none; cursor: pointer; margin-right: 10px;"
                                    class="submitbtn">
                                    Back</button>
                                <div align="center" style="float: right; margin-right: 10px; width: 174px; height: 34px;"
                                    class="submitbtn">
                                    <div style="padding-top: 8px;">
                                        <a style="color: white; text-decoration: none; font-size: 15px" id="ancManual" target="_blank"
                                            href='javascript:void(0);'>Print</a>
                                    </div>
                                    <%--  <a class="submitbtn" id="ancManual" target='_blank' href='javascript:void(0);'>Apply
                                Manual</a>--%>
                                </div>
                            </div>
                            <div class="clearfix">
                            </div>
                            <div class="clearfix">
                            </div>
                            <div style="margin: 10; display: none;">
                                <p style="margin-left: 10px; font-family: Arial,Verdana,Sans-Serif; font-size: 12px; color: Green; font-style: normal;">
                                    <b>Do not press Back or Refresh button</b> when user are required to upload<br />
                                    their photograph and Documents. And preferred extensions for uploading files are
                                .gif, .jpg, .jpeg, .png only.
                                </p>
                            </div>
                            <div id="dvPrintForm" style="width: 95%; padding-top: 10px; display: none; margin-left: 100px; margin: 40px;">
                                <div style="float: right;">
                                    <input type="button" id="btnPrintForm" name="" style="float: right; margin-right: 20px;"
                                        value="Print Detail" class="uploadbutton" />
                                </div>
                                <div style="float: left;" id="GotoLogin">
                                    <a href="javascript:void(0);" id="lnkLoginForm" onclick="return BackToPage();" class="Apply"
                                        style="padding-top: 10px; text-decoration: none;">Go to Traking page</a>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div style="clear: both; margin-top: 20px;">
                            </div>
                            <!-- Instructions for Applicants -->
                        </div>
                    </div>
                </div>
                <input type="hidden" value="0" id="hdnApplicationNumber" />
                <input type="hidden" value="" id="hdVid" runat="server" clientidmode="Static" />
                <input type="hidden" value="" id="hdnUserType" runat="server" clientidmode="Static" />
                <input type="hidden" value="0" id="hdnRegistrationNumber" />
                <input type="hidden" value="0" id="hdnCircle" />
                <input type="hidden" value="0" id="hdnApplicationID" />
                <input type="hidden" value="0" id="hdnTotalFeeAmont" />
                <input type="hidden" value="0" id="hdnMobileNumber" />
                <input id="hdnDemand" type="hidden" value="0" />
            </div>
            <!-- Get Popup File Details -->

            <div aria-hidden="false" aria-labelledby="myModalLabel" role="dialog" tabindex="-1"
                class="modal fade in" style="width: 500px; left: 69%; top: 20%; bottom: 10%; height: 263px; display: none;"
                id="dvConfirmBox">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="btn btn-xs btn-danger pull-right" data-dismiss="modal"
                                aria-hidden="true">
                                X</button>
                            <h2 style="color: White; font-size: 18px;" class="modal-title centerTest" id="H1">Energy Efficient Pump Cost Payment Detail </h2>
                        </div>
                        <div style="height: 250px; overflow-y: auto; margin-top: 0px;" class="modal-body"
                            id="dvpaymnet">
                            <table style="width: 100%; float: left; text-align: left;">
                                <tbody>
                                    <tr>
                                        <td>
                                            <div class="centerTest">
                                                <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Fee is : <span style="font-weight: bold; margin-left: 5px">Rs.</span><span id="spnTotalAppFee"
                                                    style="font-weight: bold;"> </span></span>
                                            </div>
                                            <br />

                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 5px;"></td>
                                    </tr>
                                    <tr>
                                        <td colspan="2">

                                            <div class="centerTest">
                                                <div id="dvOnlinePayment" class="submitbtn" style="width: 21%; float: left; margin-left: 80px; height: 25px;">
                                                    <div style="padding-top: 2px; height: 21px">
                                                        <a onclick="window.open('testpay.aspx?Circle='+document.getElementById('hdnCircle').value+'&Demand=EnergyEfficentChargesOffline&name='+document.getElementById('hdnRegistrationNumber').value,'_self')"
                                                            style="color: white; text-decoration: none; font-size: 16px;" href="javascript: void(0)">Pay Now</a>
                                                    </div>
                                                </div>
                                                <div id="dvBackToHome" class="submitbtn" style="width: 29%; float: left; margin-left: 80px; height: 25px;">
                                                    <div style="padding-top: 2px; height: 21px">
                                                        <a id="aBackToHome" style="color: white; text-decoration: none; font-size: 16px;"
                                                            title="click here to go home page." href="login.aspx">Back To Home</a>
                                                    </div>
                                                </div>
                                            </div>
                                        </td>
                                    </tr>

                                </tbody>
                            </table>
                            <div style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;"
                                id="dvFinalSaveLoading">
                                <div style="margin: 154px 0 0 -400px">
                                    <img src="bootstrap/img/activity.gif" id="img4">
                                    <strong>saving....</strong>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
    </form>
    <script type="text/javascript">
        var elems = Array.prototype.slice.call(document.querySelectorAll('.js-switch'));

        elems.forEach(function (html) {
            var switchery = new Switchery(html);
        });
    </script>
    <!-- Upload Document Part -->
    <!-- Show Document Detail -->
    <div id="dvHiddenArea">
        <input id="hdnCircleID" type="hidden" value="000" />
        <input type="hidden" id="ApplicationID" />
    </div>
    <!-- End Apply Form Send when user apply for new connection -->
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script defer="defer" src="Scripts/jquery-1.8.3.min.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
    <script defer="defer" src="Scripts/Dashboard/OfflineApApplication.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery-ui-1.10.3.custom.min.js"></script>
    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery.ui.touch-punch.min.js"></script>
    <%--  <script type="text/javascript" src="https://services.digitallocker.gov.in/requester/api/1/dl.js"  id="dlshare" data-app-id="SHA-256" data-app-hash="YOUR_APP_HASH" time-stamp="30"
        data-upload-url="UploadReceipt.ashx"></script>--%>
    <%--    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />--%>
    <style>
        .ui-datepicker {
            display: none;
            padding: 0.2em 0.2em 0;
            width: 24em;
        }
    </style>
    <script type="text/javascript">
        var SiteUrl = 'http://112.196.3.247/CirculaNon Pollutingind.pdf';
        $(document).ready(function () {


            window.location.hash = "no-back-button";
            window.location.hash = "Again-No-back-button"; //again because google chrome don't insert first hash into history
            window.onhashchange = function () { window.location.hash = "no-back-button"; }


            var d = new Date();
            var currentMonth = 12;
            var currentDate = 31;
            var currentYear = 2018;

            $('a.liveURL').attr('href', '' + SiteUrl + '');



            $(".datepicker").datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth - 1, currentDate) });









        });

    </script>
</body>
</html>
