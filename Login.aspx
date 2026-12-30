<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>
<%@ Register Assembly="MSCaptcha" Namespace="MSCaptcha" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Login for Dakshin Haryana Bijli Vitran Nigam</title>
    <meta name="description" content="This is page-header (.page-header &gt; h1)" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" type="text/css" href="css/demo.css" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />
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
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.minHT.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
   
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

         .charges_border {
             border-top: 1px solid #ddd;
         }
     </style>
    <style type="text/css">
        .btnlogin {
            width: 150px;
            cursor: pointer;
            background: rgb(61, 157, 179);
            padding: 8px 5px;
            font-family: 'BebasNeueRegular', 'Arial Narrow',Arial,sans-serif;
            color: #fff;
            font-size: 24px;
            border: 1px solid rgb(28, 108, 122);
            margin-bottom: 10px;
            text-shadow: 0 1px 1px rgba(0, 0, 0, 0.5);
            -webkit-border-radius: 3px;
            -moz-border-radius: 3px;
            border-radius: 3px;
            -webkit-box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            -moz-box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            -webkit-transition: all 0.2s linear;
            -moz-transition: all 0.2s linear;
            -o-transition: all 0.2s linear;
            transition: all 0.2s linear;
        }

        .abt_text {
            position: relative;
            top: 0px;
            width: 45%;
            height: 55%;
            padding: 0px 0% 50px 0%;
            margin: 0 0 2px 0;
            background: #dff0d8;
            -webkit-box-shadow: 0pt 2px 5px rgba(105, 108, 109, 0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            -moz-box-shadow: 0pt 2px 5px rgba(105, 108, 109, 0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            box-shadow: 0pt 2px 5px rgba(105, 108, 109, 0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            -webkit-box-shadow: 5px;
            -moz-border-radius: 5px;
            border-radius: 5px;
        }

        .abt_textFull {
            position: relative;
            top: 0px;
            width: 100%;
            height: 55%;
            padding: 0px 0% 60px 0%;
            margin: 0 0 35px 0;
            background: #dff0d8;
            -webkit-box-shadow: 0pt 2px 5px rgba(105, 108, 109, 0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            -moz-box-shadow: 0pt 2px 5px rgba(105, 108, 109, 0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            box-shadow: 0pt 2px 5px rgba(105, 108, 109, 0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            -webkit-box-shadow: 5px;
            -moz-border-radius: 5px;
            border-radius: 5px;
        }

        .Apply {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-color: #1798C4 #1798C4 #1487AD !important;
            color: #333333;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            border-radius: 6px 6px 6px 6px !important;
            font-size: 16px !important;
            line-height: normal !important;
            padding: 9px 14px !important;
        }

            .Apply:focus, .Apply:hover {
                color: #005580 !important;
            }
    </style>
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
            position: absolute;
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
            position: fixed;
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

        #message-box {
            background: none repeat scroll 0 0 #0094DE;
            font-family: Tahoma;
            border: 1px solid #066A75;
            border-radius: 4px;
            color: #FFFFFF;
            font-size: 13px;
            height: auto;
            padding: 7px;
            position: fixed;
            right: 12%;
            top: 0;
            width: 946px;
            z-index: 1000;
        }
    </style>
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
    <script type="text/javascript">
        function show() {
            ShowDialog(false);

            $(document).ready(function () {
                // Show Notification Message
                //$('#message-box').show();

                $("#btnClose").click(function (e) {
                    HideDialog();
                    e.preventDefault();
                });
                $("#btnCloseOK").click(function (e) {
                    HideDialog();
                    e.preventDefault();
                });

                $("#btnok").click(function (e) {
                    HideDialog();
                    e.preventDefault();
                });


            });


            function ShowDialog(modal) {
                $("#overlay").show();
                $("#dialog").fadeIn(0);

                if (modal) {
                    $("#overlay").unbind("click");
                }
                else {
                    $("#overlay").click(function (e) {
                        HideDialog();
                    });
                }
            }

            function HideDialog() {
                $("#overlay").hide();
                $("#dialog").fadeOut(300);

            }


        }
    </script>
</head>
<body style="font-family: 'Ubuntu', sans-serif !important;">
    <form id="form1" runat="server">
    <asp:HiddenField ID="hdType" runat="server" ClientIDMode="Static" Value="dh" />
    
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand">
                    <img src="images/logodhvbn.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                    Nigam </small>
                <!--/.brand-->
               <%-- <ul class="nav ace-nav pull-right">
                    <small class="brand">
                        <img src="bootstrap/img/dhbvn_small.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                        Nigam </small>
                </ul>--%>
                <!--/.w8-nav-->
            </div>
            <!--/.container-fluid-->
        </div>
        <!--/.navbar-inner-->
    </div>
    <div class="space-2">
    </div>
    <div class="container">
        <div id="container_demo">

            <%--<div style="text-align:center; width:100%;">
<div style="text-align:center;width:100%;height:20px;font-size: 130px;margin-top: 30px;margin-bottom: 30px;">
                 <a id="aAPConsumerLogin" target="_blank" style="/* text-align: center; */margin-left:70px;color:Red;font-size:25px;/* margin-top: 90px; *//* padding-top: 120px; *//* background: #438eb9; */padding: 13px 60px;/* color: white; */border: 1px dashed;" href="APConsumerLogin.aspx">Click here for track Energy Efficient Pump Applications</a> 

<span><img src="http://www.pngpix.com/wp-content/uploads/2016/11/PNGPIX-COM-New-Sticker-PNG-Transparent-Image.png" <="" span="" style="position: absolute;left: 0;width: 50px;right: 0;margin: auto;margin-left: 261px;margin-top: -13px;"></span>
</div>--%>

            <div class="heading-name" style="align-content:center">
            
      <a id="aAPConsumerLogin" target="_blank" href="APConsumerLogin.aspx">
      
       Click here for track Energy Efficient Pump Applications</a>
	   <a style="margin-left:280px; color:red"  target="_blank" href="Ch-365.pdf">
      
       <b>Revival of tubewell connections cancelled due to falling in notilied area.</b></a>
      
      
      
      </div>


            <div id="wrapper" class="wrapper_login" style="width:100% !important">
                <fieldset>
                    <legend style="text-align: center;"></legend>
                    <div style="float: left; padding: 3px 10px; height: 500px;" class="abt_text animate form login_1">
                        <h1 style="line-height: 18px !important;">
                            Information for Consumers<a target="_blank" style="color: #d14836 !important" href="ppt.pptx">
                                Download Presentation </a>
                        </h1>
                        <p style="text-align: center;">
                            <b>Please read carefully before online submission </b>
                        </p>
                        <%-- <h1 style="font-size: 12px !important; text-align: left !important;">--%>
                        <table id="tblFilterRecord" class="table table-bordered table-condensed">
                            <tr>
                                <td width="5%">
                                    1).
                                </td>
                                <td width="90%">
                                    <a target="_blank" style="color: #d14836 !important" href="Newconenctionrevisd.pdf">
                                        Application form </a>
                                </td>
                                <td width="5%" style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="Newconenctionrevisd.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    2).
                                </td>
                                <td>
                                    <a target="_blank" style="color: #d14836 !important" href="Documentsrequired.pdf"
                                        id="btnDocumentUpload">Documents required </a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="Documentsrequired.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>
                             <tr>
                                <td>
                                    3).
                                </td>
                                <td>
                                    <a target="_blank" style="color: #d14836 !important" href="Categoryboftariff.pdf"
                                        id="btnCategorySupply">Category of supply </a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="Categoryboftariff.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    4).
                                </td>
                                <td>
                                    <a target="_blank" style="color: #d14836 !important" href="Charges for New Connections.pdf" id="btnChargesRelaseConn">
                                        Charges required for release of connection</a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="Charges for New Connections.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>
                            <%--<tr>
                                <td>
                                    5).
                                </td>
                                <td>
                                    <a target="_blank" style="color: #d14836 !important" href="Online Payment facilities and online service charges.pdf"
                                        id="btnFeeCharges">Online Payment facilities and online service charges</a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="Online Payment facilities and online service charges.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>--%>
                            <tr>
                                <td>
                                    5).
                                </td>
                                <td>
                                    <a target="_blank" style="color: #d14836 !important" href="Timelines.pdf" id="btnTimeLines">
                                        Time Lines </a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="Timelines.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>   
                             <tr>
                                <td>
                                    6).
                                </td>
                                <td>
                                    <a target="_blank" style="color: #d14836 !important" href="LoadCalculation.pdf" id="btnCalculationLoads">
                                        Connected load calculations </a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="LoadCalculation.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>


                            <tr>
                                <td>
                                    7).
                                </td>
                                <td>
                                     <a target="_blank" style="color: #d14836 !important" href="HEPC-UHDH Integration.pptx" id="btnApplyHTLTConnection">
                                        How to apply for LT and HT connection </a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="HEPC-UHDH Integration.pptx">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>
                             <tr>
                                <td>
                                    8).
                                </td>
                                <td>
                                     <a target="_blank" style="color: #d14836 !important" href="Ch2224.pdf" id="abc">
                                        Advisory to Change Point Operator (CPO) for submission of information to National Online Database on Public Electric Vehicle Charging. </a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="Ch2224.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>
							<tr>
                                <td>
                                    9).
                                </td>
                                <td>
                                     <a target="_blank" style="color: #d14836 !important" href="Panchayat-and-Village-code.pdf" id="abc">
                                        Panchayat and Village code </a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="Panchayat-and-Village-code.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    10).
                                </td>
                                <td>
                                     <a target="_blank" style="color: #d14836 !important" href="Ch 02.pdf" id="abc">
                                        3-star-motor-pumsets</a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="Ch 02.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>
							<tr>
                                <td>
                                    11).
                                </td>
                                <td>
                                     <a target="_blank" style="color: #d14836 !important" href="refund-of-nonengery-payment.pdf" id="abc">
                                        Refund of non-engery Payment</a>
                                </td>
                                <td style="text-align: right;">
                                    <a target="_blank" style="color: #d14836 !important" href="refund-of-nonengery-payment.pdf">
                                        <img alt="download document" style="width: 32px; height: 14px !important;" src="images/pdf.png" />
                                    </a>
                                </td>
                            </tr>
							
                            




                      <%--       <tr>
    <td>
    </td>
    <td><p>
                            <b>Note : Please confirm your subdivision and category before form filling. </b>
                        </p></td>
    <td></td>
</tr>--%>


<tr>
    <td>
    </td>
    <td><p>
                            <b style="color:red;">Mandatory*: Please pay charges with in 7 days from the date of apply otherwise application will be cancelled. </b>
                        </p></td>
    <td></td>
</tr>

                                <tr style="height:15px;">
    <td style="border:none;">
    </td>
    <td style="border:none;"></td>
    <td style="border:none;"></td>
</tr>


                            <tr>
                                <td></td>
                                <td>
                                    <p>
<span id="Span1" style="text-align: center;" runat="server">For Any Problem in New Connection Please Email at <b style="color:red"> dhcomplaints@dhbvn.org.in</b></span></p>
                                </td>
                                <td></td>
                            </tr>


                        </table>
                    </div>
                 <div style="padding: 3px 6px; height: 500px;" class="abt_text animate form Consumers">
    <h1 style="line-height: 18px !important;">
        Apply for New Connection
    </h1>
    <p class="login button" style="border: 0px solid #336699;text-align: center;">
        &nbsp;<input type="button" style="margin-right: 20px" id="btnApply" class="Apply" value="Apply" />
    </p>
    <p>
        <h1 style="line-height: 18px !important;margin-top:10px;">
            Consumer Log In And Other Services
        </h1>
        
     

        <a id="applyNDC" style="text-align: center; margin-left:10px; font-size:16px;color:#438EB9;font-weight:bold;" href="NPR/index.aspx">Apply for NDC/PDCO/Refund of Security</a><img width="45px" src="images/new.gif" /></br>
        </br>
          

        <a id="aApplicantTracking" style="text-align: center; margin-left:10px; font-size:16px;" href="ApplicantTracking.aspx">Click here for consumer login </a>
        </br></br>

         <a id="aPApplicantTracking" style="text-align: center; margin-left:10px; font-size:16px;" href="MIS_APConsumerCertification.aspx">Click here for MIS (Micro Irrigation System) Certificate</a>
        
        </br> </br>

       
       
      
      
    </p>

    <h1 style="line-height: 18px !important;margin-top:10px;">
        Track the status or Pay Charges Online
    </h1>
    <tr>
        <td style="float: left; width: 30%">
            <span>Enter E-Form Number</span>
        </td>
        <td style="float: right; width: 60%">
            <input type="text" style="width: 50%; height: 12px" placeholder="Enter Application Number : e.g-   P25817401" id="txtEFormNo" name="txtEFormNo">
        </td>
    </tr>
    <p class="login button" style="margin-bottom: 0px;">
        <input type="button" id="btnTrackConnection" class="Apply" style="margin-right: 180px; margin-bottom:0px !important; margin-top:0px !important; height: 15px !important;" value="Track" onclick="return CheckValidation();" />
    </p>
    <p>
    </p>
                    
        </br>
                         <a id="abc" style="text-align: center; margin-left:10px; font-size:16px;" href="DownloadFile/22_D_2024.pdf" target="_blank">Surcharge Waiver Scheme, 2024 for Domestic Consumers</a>
        </br>
        
</div>
                    <div style="float: left; padding: 3px 10px; margin-top: 10px; height: 275px;" class="abt_text animate form login_1">
                        <h1 style="line-height: 18px !important;">
                            Employee Log In</h1>
                        <table width="95%" style="border: 0px solid #336699;">
    <tr>
                                <td style="width:14%;">
                                    Username :
                                </td>
                                <td style="width:30%;">
                                    <input id="txtUser" name="username" runat="server" autocomplete="off" required="required" type="text"
                                        placeholder="myusername" />
                                </td>
                                <td style="width:14%;">
                                    Password :
                                </td>
                                <td style="width:30%;">
                                    <input id="txtPassword" runat="server" name="password" autocomplete="off" onblur="return DecryptPwd(this);" title="Password is case sensitive" required="required" type="password"
                                        placeholder="eg. X8df!90EO" />
                                </td>
                            </tr>
                            <tr>
                                <td colspan="4">
                                <asp:Panel ID="pnlCaptcha" runat="server" Visible="true">
                                        <div style="width: 40%; float: left; margin-top: 3px;">
                                            <cc1:CaptchaControl ID="Captcha1" runat="server" CaptchaBackgroundNoise="Low" CaptchaLength="4"
                                                CaptchaHeight="40" CaptchaWidth="123" CaptchaLineNoise="None" CaptchaMinTimeout="2"
                                                CaptchaMaxTimeout="240" FontColor="#529E00" />
                                        </div>
                                        <div style="width: 55%; float: right;">
                                            <asp:TextBox ID="txtCaptcha" runat="server" autocomplete="off" Style="width: 85%;" Maxlength="10"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" style="color:Red;" ErrorMessage="Please enter text image."
                                                ControlToValidate="txtCaptcha"></asp:RequiredFieldValidator>
                                        </div>
                                        <div>
                                            <p style="width: 68%; float: left;">
                                                <asp:Label ID="lblaccess" runat="server" ForeColor="Gray" Style="font-size: small;"></asp:Label><asp:Label
                                                    ID="lblFinalError" runat="server" ForeColor="Gray" Style="font-size: small;"></asp:Label>
                                            </p>
                                           
                                        </div>
                                    </asp:Panel>

                                    <p class="login button" style="margin-bottom: 0px;">
                                        <asp:Button ID="lnkLogin" class="Apply" OnClick="lnkLogin_Click" Text="Login" runat="server">
                                        </asp:Button>
                                        &nbsp;&nbsp&nbsp;&nbsp;
                                        <a target="_blank" style="color: #d14836 !important" href="https://econnection.dhbvn.org.in/resetpassword.aspx" id="A34">
                                        Reset Password </a> 
                                    </p>
                                       <p style="text-align:left;">   <a target="_blank" style="color: #d14836 !important" href="PublicView.aspx?t=dh" id="A3">
                                        Real time status of application DHBVN </a>
                                        <br />
                                       <a target="_blank" style="color: #d14836 !important" href="https://misweb.dhbvn.org.in/monitoring/apconnectiontracking.aspx" id="A34">
                                        Monitoring AP Connection DHBVN </a> 
                    <br />
                    </p>
                                </td>
                            </tr>
                        </table>
                    </div>
                    
                    <div class="abt_text animate form Consumers" style="padding: 3px 6px; margin-top: 10px;
                        height: 275px;">
                        <table>
                            <tr>
                                <td colspan="4">
                                    <h2 style="line-height: 18px !important; font-size: 20px !important; text-align: center !important;">
                                        <a id="A1" style="color: rgb(6, 106, 117) !important; text-decoration: none !important;">
                                            Calculate Your charges </a>
                                    </h2>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 10px;">
                                    <span class="right"><span>Category:</span><span class="red">*</span> </span>
                                </td>
                                <td style="width: 100px; padding-left: 10px;" valign="bottom">
                                    <span class="left">
                                        <select tabindex="3" class="select_field" style="height: 25px; width: 175px !important;
                                            font-size: 12px;" id="ddlCategoryOfConnection">
                                            <option value="0">--- Select ---</option>
                                            <option value="1">Domestic (DS)</option>
                                            <option value="2">Non-Domestic (NDS)</option>
                                            <option value="3">Agriculture Pump (AP)</option>
                                            <option value="4">HT Industry</option>
                                            <option value="5">LT Industry</option>
                                            <option value="6">Bulk Supply</option>
                                            <option value="7">Railway Traction</option>
                                            <option value="8">Independent Hording or Decorative Light</option>
                                            <option value="9">Street Light</option>
                                            <option value="10">Public Water Wrok</option>
                                            <option value="11">Lift Irrigation</option>
                                            <option value="12">Bulk Supply(Domestic)</option>
                                        </select>
                                    </span>
                                </td>
                                <td style="width: 79px; padding-left: 23px;">
                                    <span class="right"><span>Enter load:</span><span class="red">*</span> </span>
                                </td>
                                <td style="width: 100px;">
                                    <span class="left">
                                        <input type="text" name="txtloadamount" class="decimalnumbersOnly one-digits"
                                            tabindex="18" maxlength="6" id="txtloadamount" style="text-align: left; font-size: 13px;
                                            width: 100px; padding: 6px; margin-left: 10px" size="20" />
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 10px;">
                                    <span class="right"><span>Meter Equipment:</span><span class="red">*</span> </span>
                                </td>
                                <td valign="bottom" style="width: 100px; padding-left: 10px;">
                                    <span class="left">
                                        <select id="ddlMeterEquipment" style="height: 25px; width: 175px !important; font-size: 12px;"
                                            class="select_field" tabindex="3">
                                            <%-- <option value="-1">--- Select ---</option>--%>
                                            <option value="0">Department</option>
                                            <option value="1">Consumer</option>
                                        </select>
                                    </span>
                                </td>
                                <td style="width: 79px; padding-left: 23px;">
                                    <span class="right"><span>Contract Demand:</span><span class="red">*</span> </span>
                                </td>
                                <td style="width: 100px;">
                                    <span class="left">
                                        <input type="text" name="txtContractDemand" onkeypress="return validatealphanumeric(event);"
                                            tabindex="18" maxlength="4" id="txtContractDemand" style="text-align: left; font-size: 13px;
                                            width: 100px; padding: 6px; margin-left: 10px" class="inp_field" size="20" disabled="disabled" />
                                    </span>
                                </td>
                            </tr>
                            <tr id="tr_APSCharges" style="display: none;">
                                <td colspan="2">
                                    <span class="right"><span style="font-weight: bold; font-size: 14px">Application Processing
                                        Charges:</span> </span>
                                </td>
                                <td colspan="2">
                                    <span class="left" style="margin-left: 20px;"><span id="txtappprocessingcharges"
                                        style="font-weight: bold; font-size: 14px">20</span><span style="font-weight: bold;
                                            margin-left: 2px">Rs.</span> </span>
                                </td>
                            </tr>
                            <%-- <tr style="height: 20px">
                                <td colspan="2">
                                </td>
                                <td colspan="2">
                                </td>
                            </tr>--%>
                            <tr id="tr_DNCharges" style="display: none;">
                                <td colspan="2">
                                    <span class="right"><span style="font-weight: bold; font-size: 14px">Demand Notice Charges:</span></span>
                                </td>
                                <td>
                                    <span class="left" style="margin-left: 20px;"><span id="txtDemandNoticeCharges" style="font-weight: bold;
                                        font-size: 14px;"></span><span style="font-weight: bold; margin-left: 2px"></span><span style="font-weight: bold;
                                            margin-left: 2px">Rs.</span>
                                    </span>
                                </td>
                                <td style="padding-left: 30px;">
                                <a id="btnChargesDetail" href="javascript:void(0);" onclick="return ShowChargesDetail();" style="color: #d14836 !important" title="Click here to see the detail.">
                                        View Detail </a>
                                    <%--<button title="Click here to see the detail." id="btnChargesDetail" onclick="return ShowChargesDetail();"
                                        style="border: 0px; background: none; color: #d14836 !important">
                                        View Detail</button>--%>
                                </td>
                            </tr>

                            <tr id="tr_warning" style="height: 30px; display:none;">
                                <td colspan="4">
                                <span style="color:red" id="spnMessage"></span>
                                </td>
                            </tr>

                            <tr id="tr_Note" style="height: 110px;">
                                <td colspan="4">
                                <span style="color:red">* The charges are calculated without augmentation. </span>
                                </td>
                            </tr>
                        </table>
                    </div>
                </fieldset>
            </div>
        </div>
    </div>
   
    <div id="overlay" class="web_dialog_overlay">
    </div>
    <div id="dialog" class="web_dialog" style="width: 280px;">
        <table style="width: 100%; height: 80px; border: 0px;" cellpadding="3" cellspacing="0">
            <tr>
                <td class="web_dialog_title">
                    Login
                </td>
                <td class="web_dialog_title align_right">
                    <a href="javascript:void(0);" id="btnClose" style="cursor: pointer;">Close</a>
                </td>
            </tr>
            <tr>
                <td>
                    &nbsp;
                </td>
                <td>
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center;">
                    <asp:Label ID="lblMessage" runat="server" CssClass="LBLMessage"></asp:Label>
                </td>
            </tr>
            <tr>
                <td>
                    &nbsp;
                </td>
                <td>
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td>
                    &nbsp;
                </td>
                <td>
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td>
                    &nbsp;
                </td>
                <td>
                    &nbsp;
                </td>
            </tr>
            <tr style="margin-top: 50px;">
                <td colspan="2" style="text-align: center;">
                    <input id="btnCloseOK" type="button" value="Ok" />
                </td>
            </tr>
        </table>
    </div>
    <div id="dvConfirmBox" style="width: 500px; left: 69%; top: 20%; bottom: 10%; height: 300px; display:none;"
        class="modal fade in" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="false">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button aria-hidden="true" data-dismiss="modal" class="btn btn-xs btn-danger pull-right"
                        type="button">
                        X</button>
                    <h2 id="H1" class="modal-title" style="color: White; font-size: 18px; margin:0px;">
                        Charges Detail</h2>
                </div>
                <div id="Div4" class="modal-body" style="margin-top: 0px; overflow-y: hidden; height: 200px;">
                    <table style="width: 100%; float: left; text-align: left;" id="tblChargesDetail" class="table-bordered">
                        <tbody>
                         <tr>
                                <td style="width:350px;" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        Application Processing Fee  </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnApplicationProcessingFee" style="font-weight: bold"></span>
                                </td>
                            </tr>
                            <tr>
                                <td style="width:350px" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        Advance Consumption deposit charges </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnACDCharges" style="font-weight: bold"></span>
                                </td>
                            </tr>
                            <tr>
                                <td style="width:350px" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        Meter Security/Meter cost  </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnMeterSecurityCharges" style="font-weight: bold"></span>
                                </td>
                            </tr>
                            <tr>
                                <td style="width:350px" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        Meter Installation Charges  </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnMeterInstallationCharges" style="font-weight: bold"></span>
                                </td>
                            </tr>
                            <tr>
                                <td style="width:350px" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        Meter Cup Board Charges  </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnMeterCupBoardCharges" style="font-weight: bold"></span>
                                </td>
                            </tr>

                                  <tr>
                                <td style="width:350px" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        LT-CT [Setof4] Charges  </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnLTCTSetofFourCharges" style="font-weight: bold"></span>
                                </td>
                            </tr>

                            <tr>
                                <td style="width:350px" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        Meter Testing Charges </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnMeterTestingCharges" style="font-weight: bold"></span>
                                </td>
                            </tr>

                                   <tr>
                                <td style="width:350px" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        LT-CT Testing Charges </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnLTCTTestingCharges" style="font-weight: bold"></span>
                                </td>
                            </tr>


                            <tr>
                                <td style="width:350px" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        Fixed Service Connection Charges  </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnFixedConnectionCharges" style="font-weight: bold"></span>
                                </td>
                            </tr>
                           <%-- <tr>
                                <td style="width:350px" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        Charges for the inspection of installation by CEI  </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnCEICharges" style="font-weight: bold"></span>
                                </td>
                            </tr>--%>

                             <tr>
                                <td style="width:350px" class="charges_border">
                                    <span style="font-size: 15px; font-family: "Trebuchet MS","Myriad Pro",Arial,sans-serif; margin-left: 10px;">
                                        Total </span>
                                </td>
                                <td class="charges_border" style="text-align:right">
                                    <span id="spnTotalChargesAmt" style="font-weight: bold"></span>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    </form>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
    <script defer="defer" src="Scripts/Dashboard/AppyNew.js?v=1.23" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
     <script src="Scripts/aes.js" type="text/javascript"></script>
    <script type="text/javascript">
        function preventBack() { window.history.forward(); }
        setTimeout("preventBack()", 1);
        window.onunload = function () { null };
        /*Script For Pop Up Start*/

        /*Script for Pop Up End*/
    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#ddlCategoryOfConnection').val(0);
            $('#txtloadamount').val('');
            $('#txtContractDemand').val('');
        });

        $("#ddlCategoryOfConnection").change(function () {
            var Category = $('#ddlCategoryOfConnection option:selected').val();
            var Load = $('#txtloadamount').val().trim();
            Load = Math.ceil(Load);

            var MeterEquipment = $('#ddlMeterEquipment option:selected').val();
            var ContractDemand = $('#txtContractDemand').val().trim() == "" ? "0" : $('#txtContractDemand').val().trim();


            if ($('#ddlCategoryOfConnection').val() == "0") {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Please select category.');
                $('#ddlCategoryOfConnection').focus();
                $("#tr_Note").css('height', '110px');
            }

            else if ($('#txtloadamount').val().trim() == '') {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Please enter load. Load should be numeric value.');
                $('#txtloadamount').focus();
                $("#tr_Note").css('height', '110px');

            }
            else if ($('#txtloadamount').val().trim() == '0') {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Load should be greater than 0.');
                $('#txtloadamount').focus();
                $("#tr_Note").css('height', '110px');
            }

            else if ($('#ddlCategoryOfConnection').val() == "4" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) <= 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load greater than 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else if ($('#ddlCategoryOfConnection').val() == "12" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) < 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load greater than or equal to 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else if ($('#ddlCategoryOfConnection').val() == "5" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) > 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load less than 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else {
                CalculateCharges(Category, Load, MeterEquipment, ContractDemand);
            }
        })

        $("#txtloadamount").keyup(function () {
            var Category = $('#ddlCategoryOfConnection option:selected').val();
            var Load = $('#txtloadamount').val().trim();
            Load = Math.ceil(Load);

            var MeterEquipment = $('#ddlMeterEquipment option:selected').val();
            var ContractDemand = $('#txtContractDemand').val().trim() == "" ? "0" : $('#txtContractDemand').val().trim();

            if ($('#ddlCategoryOfConnection').val() == "0") {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Please select category.');
                $('#ddlCategoryOfConnection').focus();
                $("#tr_Note").css('height', '110px');
            }

            else if ($('#txtloadamount').val().trim() == '') {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Please enter load. Load should be numeric value.');
                $('#txtloadamount').focus();
                $("#tr_Note").css('height', '110px');
            }
            else if ($('#txtloadamount').val().trim() == '0') {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Load should be greater than 0.');
                $('#txtloadamount').focus();
                $("#tr_Note").css('height', '110px');
            }

            else if ($('#ddlCategoryOfConnection').val() == "4" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) <= 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load greater than 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else if ($('#ddlCategoryOfConnection').val() == "12" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) < 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load greater than or equal to 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else if ($('#ddlCategoryOfConnection').val() == "5" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) > 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load less than 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else {
                CalculateCharges(Category, Load, MeterEquipment, ContractDemand);
            }
        });



        function CalculateCharges(Category, Load, MeterEquipment, ContractDemand) {
            $("#tr_warning").hide();
            $.ajax({
                type: "POST",
                url: "GetRecords.asmx/CalculateLoadCharges",
                data: JSON.stringify({ Category: Category, Load: Load, MeterEquipment: MeterEquipment, ContractDemand: ContractDemand }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (result) {
                    var strData = eval('(' + result.d + ')')
                    if (strData.CalculateCharges.length > 0) {
                        $('#txtappprocessingcharges').html(strData.CalculateCharges[0].ApplicationProcessingCharges);
                        $('#txtDemandNoticeCharges').html(strData.CalculateCharges[0].TotalCharge);
                        $('#spnApplicationProcessingFee').html(strData.CalculateCharges[0].ApplicationProcessingCharges);
                        $('#spnACDCharges').html(strData.CalculateCharges[0].CategoryWiseCharges);
                        $('#spnMeterSecurityCharges').html(strData.CalculateCharges[0].MeterSecurityCharges);
                        $('#spnMeterInstallationCharges').html(strData.CalculateCharges[0].MeterInstallationCharges);
                        $('#spnMeterCupBoardCharges').html(strData.CalculateCharges[0].MeterCupBoardCharges);
                        $('#spnMeterTestingCharges').html(strData.CalculateCharges[0].MeterTestingCharges);
                        $('#spnFixedConnectionCharges').html(strData.CalculateCharges[0].ServiceConnectionCharges);
                        $('#spnLTCTSetofFourCharges').html(strData.CalculateCharges[0].LTCTSetof4);
                        $('#spnLTCTTestingCharges').html(strData.CalculateCharges[0].LTCTTesting);
                        //                        $('#spnCEICharges').html(strData.CalculateCharges[0].CEICharges);
                        var TotalChargesAmt = Number(strData.CalculateCharges[0].ApplicationProcessingCharges) + Number(strData.CalculateCharges[0].CategoryWiseCharges) + Number(strData.CalculateCharges[0].MeterSecurityCharges) + Number(strData.CalculateCharges[0].MeterInstallationCharges) + Number(strData.CalculateCharges[0].MeterCupBoardCharges) + Number(strData.CalculateCharges[0].MeterTestingCharges) + Number(strData.CalculateCharges[0].ServiceConnectionCharges) + Number(strData.CalculateCharges[0].LTCTSetof4) + Number(strData.CalculateCharges[0].LTCTTesting);
                        $("#spnTotalChargesAmt").html(Math.round(TotalChargesAmt));
                        $("#tr_APSCharges").show();
                        $("#tr_DNCharges").show();
                        $("#tr_Note").css('height', '30px')
                        //                            $('#ddlCategoryOfConnection').val(0);
                        //                            $('#txtloadamount').val('');
                    }
                },
                error: function (xhr) {
                    if (xhr.status != "200") {
                        $('#dvFinalSaveLoading').hide();
                        alert('An technical error occured at this time. Please contact department.' + xhr.responseText);
                    }
                }
            });
        }





        $('#ddlCategoryOfConnection').change(function () {
            if ($(this).val() == '4') {
                $('#txtContractDemand').removeAttr('disabled');
            }
            else
                $('#txtContractDemand').prop('disabled', 'disabled');
        });

        $('#btnApply').click(function () {
            var location = 'OnlineApplyNewCon.aspx';
            window.location = location;
        });


        function CheckValidation() {
            if ($('#txtEFormNo').val().trim() == "") {
                alert('Please enter E-Form number.');
                $('#txtEFormNo').focus();
            }
            else {
                var OriginalID = $('#txtEFormNo').val().trim();
                var key = CryptoJS.enc.Utf8.parse('8080808080808080');
                var iv = CryptoJS.enc.Utf8.parse('8080808080808080');
                var QueryStringAppNo = 'Type=1&ApplicationNo=' + OriginalID + '&t=dh';
                var encryptedApplicationNumber = CryptoJS.AES.encrypt(CryptoJS.enc.Utf8.parse(QueryStringAppNo), key,
                    {
                        keySize: 128 / 8,
                        iv: iv,
                        mode: CryptoJS.mode.CBC,
                        padding: CryptoJS.pad.Pkcs7
                    });
                window.location.href = 'GeneralConsumerTracking.aspx?' + encryptedApplicationNumber;
            }
        }


        function DecryptPwd(data) {
            if ($(data).val() != "") {
                var Password = $(data).val();
                if (Password.length > 0) {
                    $.ajax({
                        type: 'Post',
                        url: 'Login.aspx/DecryptHashPassword',
                        contentType: "application/json;",
                        dataType: "json",
                        data: JSON.stringify({ Password: Password }),
                        asyn: false,
                        success: function (result) {
                            var strData = result.d;
                            $('[id$=txtPassword]').val(strData);
                        }
                    });
                }
            }
        }




        function validatealphanumeric(key) {
            var keycode = (key.which) ? key.which : key.keyCode
            //var phn = document.getElementById('txtChar');
            //comparing pressed keycodes
            //alert(keycode)
            if (keycode == 9) {
                return true;
            }
            if (!(keycode == 8) && (keycode < 48 || keycode > 57) || (keycode < 97 && keycode > 122)) {
                return false;
            }
            else {

                return true;
            }
        }

        $("#ddlMeterEquipment").change(function () {
            var Category = $('#ddlCategoryOfConnection option:selected').val();
            var Load = $('#txtloadamount').val().trim();
            Load = Math.ceil(Load);
            var MeterEquipment = $('#ddlMeterEquipment option:selected').val();
            var ContractDemand = $('#txtContractDemand').val().trim() == "" ? "0" : $('#txtContractDemand').val().trim();

            if ($('#ddlCategoryOfConnection').val() == "0") {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Please select category.');
                $('#ddlCategoryOfConnection').focus();
                $("#tr_Note").css('height', '110px');
            }


            else if ($('#txtloadamount').val().trim() == '') {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Please enter load. Load should be numeric value.');
                $('#txtloadamount').focus();
                $("#tr_Note").css('height', '110px');

            }
            else if ($('#txtloadamount').val().trim() == '0') {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Load should be greater than 0.');
                $('#txtloadamount').focus();
                $("#tr_Note").css('height', '110px');
            }

            else if ($('#ddlCategoryOfConnection').val() == "4" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) <= 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load greater than 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else if ($('#ddlCategoryOfConnection').val() == "12" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) < 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load greater than or equal to 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else if ($('#ddlCategoryOfConnection').val() == "5" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) > 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load less than 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else {
                CalculateCharges(Category, Load, MeterEquipment, ContractDemand);
            }
        });


        $("#txtContractDemand").keyup(function () {
            var Category = $('#ddlCategoryOfConnection option:selected').val();
            var Load = $('#txtloadamount').val().trim();

            Load = Math.ceil(Load);

            var MeterEquipment = $('#ddlMeterEquipment option:selected').val();
            var ContractDemand = $('#txtContractDemand').val().trim() == "" ? "0" : $('#txtContractDemand').val().trim();

            if ($('#ddlCategoryOfConnection').val() == "0") {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Please select category.');
                $('#ddlCategoryOfConnection').focus();
                $("#tr_Note").css('height', '110px');
            }

            else if ($('#txtloadamount').val().trim() == '') {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                alert('Please enter load. Load should be numeric value.');
                $('#txtloadamount').focus();
                $("#tr_Note").css('height', '110px');
            }
            else if ($('#txtloadamount').val().trim() == '0') {
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                //alert('Load should be greater than 0.');
                $('#txtloadamount').focus();
                $("#tr_Note").css('height', '110px');
            }

            else if ($('#ddlCategoryOfConnection').val() == "4" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) <= 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load greater than 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else if ($('#ddlCategoryOfConnection').val() == "5" && $('#txtloadamount').val().trim() != '' && $('#txtloadamount').val().trim() != '0' && Number(Load) > 50) {
                $("#spnMessage").html('');
                $("#tr_APSCharges").hide();
                $("#tr_DNCharges").hide();
                $("#tr_warning").show();
                $("#spnMessage").html('Please enter load less than 50.');
                $("#tr_Note").css('height', '40px');
                $('#txtloadamount').focus();
            }

            else {
                CalculateCharges(Category, Load, MeterEquipment, ContractDemand);
            }

        });

        function ShowChargesDetail() {
            //$("#tblChargesDetail tr:odd").css("background-color", "#bbbbff");
            $("#dvConfirmBox").modal('show');
            //$("#dvConfirmBox").show();
        }
    </script>
</body>
</html>
    