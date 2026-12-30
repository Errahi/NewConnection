<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CancelCSC.aspx.cs" Inherits="ResponseUrl" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html" />
    <title>UHBVN APPLICATION & AGREEMENT FORM IN RESPECT OF H.T. INDUSTRIAL</title>
    <meta name="author" content="Jake Rocheleau" />
    <%--<link rel="stylesheet" type="text/css" href="bootstrap/css/bootstrap.min.css" />--%>
    <style type="text/css">
        .datatable
        {
            width: 99%;
        }
        .submitbtn
        {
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
        
        .submitbtnNew
        {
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
        
        .modal.fade.in
        {
            top: 5%;
        }
        
        .modal.fade
        {
            top: -25%;
            transition: opacity 0.3s linear 0s, top 0.3s ease-out 0s;
        }
        
        .fade.in
        {
            opacity: 1;
        }
        
        .modal
        {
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
        
        .fade
        {
            opacity: 0;
            transition: opacity 0.15s linear 0s;
        }
        
        .modal-header
        {
            background: #006dcc none repeat scroll 0 0;
            border-bottom: 3px solid #000000;
            padding: 9px 15px;
        }
        
        .btn:first-child
        {
        }
        
        button.btn, input.btn[type="submit"]
        {
            left: 0;
            top: 0;
        }
        
        .pull-right
        {
            float: right;
        }
        
        .btn-danger
        {
            background-color: #da4f49;
            background-image: linear-gradient(to bottom, #ee5f5b, #bd362f);
            background-repeat: repeat-x;
            border-color: #bd362f #bd362f #802420;
            color: #fff;
            text-shadow: 0 -1px 0 rgba(0, 0, 0, 0.25);
        }
        
        .btn
        {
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
        
        .modal-body
        {
            max-height: 400px;
            overflow-y: auto;
            padding: 15px;
            position: relative;
        }
        
        label
        {
            display: block;
            margin-bottom: 5px;
            padding-top: 10px;
        }
    </style>
    <link href="css/NewConStyle.css" rel="Stylesheet" type="text/css" />
    <link href="css/CalendarControl.css" rel="stylesheet" type="text/css" />
    <link href="css/wss.css" rel="stylesheet" type="text/css" />
    <link href="../css/bootstrap.css" rel="stylesheet" />
    <link href="../css/PaymentResponse/paymentResponse.css" rel="stylesheet" />
</head>
<body>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 0px;">
            <img id="img1" src="bootstrap/img/processing.gif" />
            <strong>loading....</strong>
        </div>
    </div>
    <div id="dvSaveloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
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
                <div style="width: 45%; float: left;">
                    <img src="bootstrap/img/uhbvn_small.png">
                    <h2 style="float: right; margin-right: 68px;">
                        Uttar Haryana Bijli Vitran Nigam
                    </h2>
                </div>
                <div style="width: 50%; float: right;">
                    <img src="bootstrap/img/dhbvn_small.png">
                    <h2 style="float: right; margin-right: 84px;">
                        Dakshin Haryana Bijli Vitran Nigam
                    </h2>
                </div>
            </div>
        </div>
        <div class="clear">
        </div>
        <div class="wrapper" style="height: 270px;">
            
            <div id="Div1" style="width: 100%; margin: 46px 10px 10px;">
                <div>
                    <h4 style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">
                        You have not applied successfully.Please try again after some time.</h4>
                    <br />
                   
                </div>
                <div class="clearfix">
                </div>
                <div align="center" style="width: 20%; text-align: center; float: right; margin-right: 40px;
                    margin-top: 20px;" class="submitbtn">
                    <div style="padding-top: 13px;">
                        <a href="/OnlineApplyNewConCSC.aspx" style="color: white; text-decoration: none;
                            font-size: 14px;">Go To Back </a>
                    </div>
                </div>
                <%--<div style="float: right; margin-right: 20px;" id="Div3">
                        <a href="/Admin/Login.aspx"><input type="button" class="btn btn-success" value="Go To Home" /></div></a>--%>
                <%-- <button id="Button2" tabindex="55" onclick="return BackToPage();" style="text-decoration: none;
                                cursor: pointer;" class="submitbtn">
                                Back</button>--%>
            </div>
        </div>
        <%--  <div>
            <div class="body_div" style="margin-top:7%">
                <div class="grid">
                    <label class="fll_1"><strong>Name :</strong></label>
                    <asp:Label ID="StudentName" runat="server" Text="Label" class="fll_1"></asp:Label>
                    <div class="clr_1"></div>
                </div>
                <div class="grid">
                    <label class="fll_1"><strong>Transaction Date :</strong></label>
                    <asp:Label class="fll_1" ID="Label1" runat="server" Text="Label"></asp:Label>
                    <div class="clr_1"></div>
                </div>
                <div class="grid">
                    <label class="fll_1"><strong>Transaction Refrence No : </strong></label>
                    <asp:Label class="fll_1" ID="TxtReferenceNO" runat="server" Text="Label"></asp:Label>
                    <div class="clr_1"></div>
                </div>
                <div class="grid">
                    <label class="fll_1"><strong>Amount : </strong></label>
                    <asp:Label ID="TxtAmount" class="fll_1" runat="server" Text="Label"></asp:Label>
                    <div class="clr_1"></div>
                </div>
                <div class="grid">
                    <label class="fll_1"><strong>Status :</strong> </label>
                    <asp:Label ID="lblStatus" class="fll_1" runat="server" Text="Label"></asp:Label>
                    <div class="clr_1"></div>
                </div>
                <div class="grid">
                    <label class="fll_1"><strong>Message :</strong> </label>
                    <asp:Label ID="lblMessage" class="fll_1" runat="server" Text="Label"></asp:Label>
                    <div class="clr_1"></div>

                </div>
                <div>
                    <a href="/Admin/Login.aspx"><input type="button" class="btn btn-success" value="Go To Home" /></div></a>
            </div>
        </div>--%>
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
                    <tr id="dvEdit" style="float: left; display: none;">
                        <td style="width: 250px">
                        </td>
                        <td style="text-align: center; width: 25%;">
                            <button id="lnkFinalSave" class="submitbtn" style="padding-top: 10px; width: 100%;">
                                Yes Submit</button>
                        </td>
                        <td style="text-align: center; width: 33%">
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
                        <h4 style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">
                            You have applied successfully.</h4>
                        <br />
                        <strong><span style="display: none; font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">
                            Your Registration Number is :</span> &nbsp;&nbsp;&nbsp;&nbsp;<span id="spnRegistrationNumber"
                                style="display: none; font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;"></span></strong><br />
                        <strong><span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">
                            E-Form Number is : </span>&nbsp;&nbsp;&nbsp;&nbsp;<span id="spnApplicationNumber1"
                                style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;" runat="server"></span></strong><br />
                        <strong><span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">
                            Application form will be sent to the S/Division for processing and S/Division will
                            contact you.</span></strong><br />
                        <br />
                        <strong><span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;">
                            We have send you your online Connection detail to your Email and Phone. So please
                            check your Email and Phone.</span></strong>
                    </div>
                    <div class="clearfix">
                    </div>
                    <div style="float: right; margin-right: 20px;" id="Div2">
                        <button id="Button1" tabindex="55" onclick="return BackToPage();" style="text-decoration: none;
                            cursor: pointer;" class="submitbtn">
                            Back</button>
                    </div>
                </div>
                <div class="clearfix">
                </div>
                <div class="clearfix">
                </div>
                <div style="margin: 10; display: none;">
                    <p style="margin-left: 10px; font-family: Arial,Verdana,Sans-Serif; font-size: 12px;
                        color: Green; font-style: normal;">
                        <b>Do not press Back or Refresh button</b> when user are required to upload<br />
                        their photograph and Documents. And preferred extensions for uploading files are
                        .gif, .jpg, .jpeg, .png only.
                    </p>
                </div>
                <div id="dvPrintForm" style="width: 95%; padding-top: 10px; display: none; margin-left: 100px;
                    margin: 40px;">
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
    <input type="hidden" value="0" id="hdnRegistrationNumber" />
    <input type="hidden" value="0" id="hdnApplicationID" />
    </div>
    <!-- Get Popup File Details -->
    <div id="dvFindArea" style="display: none; width: 700px;" class="modal fade" tabindex="-1"
        role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button aria-hidden="true" data-dismiss="modal" class="btn btn-xs btn-danger pull-right"
                        type="button">
                        X
                    </button>
                    <h4 id="myModalLabel" class="modal-title" style="color: White; font-size: 18px;">
                        Find Your Area</h4>
                </div>
                <div id="tblFileDetail" class="modal-body" style="margin-top: 10px; height: 300px;
                    overflow-y: auto;">
                    <table style="width: 100%; float: left; text-align: left;">
                        <tr>
                            <td style="width: 30%;">
                                <label>
                                    Select District</label>
                            </td>
                            <td>
                                <select id="ddlAreaCircle" style="width: 80%;" onchange="return BindDivisionByCircleID();">
                                    <option value="0">--- Select some option ---</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <label>
                                    Select City</label>
                            </td>
                            <td>
                                <select style="width: 80%;" id="ddlAreaSubDivision" onchange="return SearchArea();">
                                    <option value="0">--- Select some option ---</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <label>
                                    Select Area/Colony &nbsp;<span style="color: Red;">*</span></label>
                            </td>
                            <td>
                                <select style="width: 80%;" id="ddlAera" onchange="return FillAreaDetail();">
                                    <option value="0">--- Select some option ---</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <button id="btnOk" type="button" tabindex="18" class="submitbtnNew">
                                    OK</button>
                            </td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>
    </div>
    <div id="dvConfirmBox" style="display: none; margin-top: 100px;" class="modal fade"
        tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button aria-hidden="true" data-dismiss="modal" class="btn btn-xs btn-danger pull-right"
                        type="button">
                        X</button>
                    <h2 id="H1" class="modal-title" style="color: White; font-size: 18px;">
                        Final Save</h2>
                </div>
                <div id="Div4" class="modal-body" style="margin-top: 10px; height: 200px; overflow-y: auto;">
                    <table style="width: 100%; float: left; text-align: left;">
                        <tr>
                            <td>
                                <h2 style="font-size: 20px; font-family: Arial,Verdana,Sans-Serif; margin-left: 60px;">
                                    Your application fee is :- <span id="spnApplicationFee">20</span></h2>
                                <br />
                                <h2 style="font-size: 18px; font-family: Arial,Verdana,Sans-Serif; margin-left: 60px;">
                                    Please Pay the application fees either online or Offline</h2>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                &nbsp;
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                &nbsp;
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                &nbsp;
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                &nbsp;
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <button id="btnManual" onclick="return FinalSave();" class="submitbtn" style="padding-top: 10px;
                                    width: 35%;">
                                    Manual at subdivission</button>
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <div align="center" style="width: 20%; text-align: center; float: right; margin-right: 100px;"
                                    class="submitbtn">
                                    <div style="padding-top: 13px;">
                                        <a href="javascript: void(0)" style="color: white; text-decoration: none; font-size: 16px;"
                                            onclick="window.open('http://econnection.dhbvn.org.in/testpay.aspx?name='+document.getElementById('hdnRegistrationNumber').value)">
                                            Online Payment </a>
                                    </div>
                                </div>
                                <%--<button id="btnOnline" onclick="return FinalSave();" class="submitbtn" style="padding-top: 10px;
                                    width: 30%;">
                                    Online Payment</button>--%>
                            </td>
                        </tr>
                    </table>
                    <div id="dvFinalSaveLoading" style="display: none; height: 100%; position: fixed;
                        width: 100%; z-index: 1000;">
                        <div style="margin: 154px 0 0 -400px">
                            <img id="img4" src="bootstrap/img/activity.gif" />
                            <strong>saving....</strong>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <%-- <div class="col-4 switch">
                <label>Supply Meter & Metering Equipment[ Yes/No] </label>
                <center style="position: relative; margin-bottom: 8px;"><input type="checkbox" class="js-switch"/></center>
            </div>--%>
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
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
    <script defer="defer" src="Scripts/Dashboard/AppyNew.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <%--  <script type="text/javascript" src="https://services.digitallocker.gov.in/requester/api/1/dl.js"  id="dlshare" data-app-id="SHA-256" data-app-hash="YOUR_APP_HASH" time-stamp="30"
        data-upload-url="UploadReceipt.ashx"></script>--%>
    <%--    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />--%>
    <style>
        .ui-datepicker
        {
            display: none;
            padding: 0.2em 0.2em 0;
            width: 24em;
        }
    </style>
    <script type="text/javascript">
        var SiteUrl = 'http://econnection.dhbvn.org.in/CirculaNon Pollutingind.pdf';
        $(document).ready(function () {

            $("#lnkFinalSave").click(function () {
                var fee = Number($("#txtConnectionLoad").val());
                var ApplicationFeeAmount = 0;
                if (fee > 2) {
                    ApplicationFeeAmount = fee * 20;
                }
                else {
                    ApplicationFeeAmount = 20
                }
                ApplicationFeeAmount = ApplicationFeeAmount + " Rs."
                $("#spnApplicationFee").html(ApplicationFeeAmount);
                $("#dvConfirmBox").modal('show');

            });


            window.location.hash = "no-back-button";
            window.location.hash = "Again-No-back-button"; //again because google chrome don't insert first hash into history
            window.onhashchange = function () { window.location.hash = "no-back-button"; }

            var d = new Date();
            var strDate = d.getDate() + "/" + (d.getMonth() + 1) + "/" + d.getFullYear();
            $('#txtDate').val(strDate);
            $('a.liveURL').attr('href', '' + SiteUrl + '');



            $(".datepicker").datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true });


            //            $("#ddlTypeOfConnection").change(function () {
            //                if ($("#ddlTypeOfConnection option:selected").val() == "1") {
            //                    $("#dvFromdate").show();
            //                    $("#dvTodate").show();
            //                    $("#dvFromdate").val('');
            //                    $("#dvTodate").val('');

            //                }
            //                else {
            //                    $("#dvFromdate").hide();
            //                    $("#dvTodate").hide();
            //                    $("#dvFromdate").val('');
            //                    $("#dvTodate").val('');
            //                }
            //            });

        });

        $("#ddlProfession").change(function () {
            if ($("#ddlProfession option:selected").val() == 'Individual') {
                $("#inpDesigntName").attr("disabled", "disabled");
            }
            else {
                $("#inpDesigntName").removeAttr("disabled", "disabled");
            }
        });

        $("#ddlCategoryOfConnection").change(function () {
            if ($("#ddlCategoryOfConnection option:selected").val() == 'DS' || $("#ddlCategoryOfConnection option:selected").val() == 'AP') {
                $("#txtConnLoadKWKVA").attr("disabled", "disabled");
            }
            else {
                $("#txtConnLoadKWKVA").removeAttr("disabled", "disabled");
            }
        });



        $('#seeInstruction').click(function () {
            $('#dvDocuments').slideToggle("Fast");
        });

        // Show List Of Polluting Industries
        $('#lnklistDetail').click(function () {
            $('#dvPollutingList').modal('show');
        });

        // Show Terms And Conditions
        $('#lnkTermConditions').click(function () {
            var FullAddress = 'House :' + $('#txtFullAddress').val() + ', Street:' + $('#txtStreetName').val() + ', Colony:' + $('#txtColony').val() + ', City:' + $('#txtCity').val() + ', Pin Code:' + $('#txtPinCode').val() + '';
            $('#spnConsumerName').html($('#inpApplicantName').val());
            $('#spnFatherName').html($('#inpFathersName').val());
            $('#spnAddress').html(FullAddress);
            $('#dvTermAndConditions').modal('show');
        });
    </script>
    <%--<form id="form1" runat="server" method="post">

        
    </form>--%>

      
</body>
</html>
