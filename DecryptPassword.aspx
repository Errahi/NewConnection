<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DecryptPassword.aspx.cs" Inherits="DecryptPassword" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Dakshin Haryana Bijli Vitran Nigam</title>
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
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.minHT.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    <%--<script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="Scripts/jquery-1.4.3.min.js" type="text/javascript"></script>
    <script type="text/javascript" defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>--%>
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

         #wrapper input:not([type="checkbox"]) {
             /*width: 62%;
    margin-top: 4px;
    padding: 10px 5px 10px 10px;
    border: 1px solid rgb(178, 178, 178);
    -webkit-appearance: textfield;
    -webkit-box-sizing: content-box;
    -moz-box-sizing: content-box;
    box-sizing: content-box;
    -webkit-border-radius: 3px;
    -moz-border-radius: 3px;
    border-radius: 3px;
    -webkit-box-shadow: 0px 1px 4px 0px rgba(168, 168, 168, 0.6) inset;
    -moz-box-shadow: 0px 1px 4px 0px rgba(168, 168, 168, 0.6) inset;
    box-shadow: 0px 1px 4px 0px rgba(168, 168, 168, 0.6) inset;
    -webkit-transition: all 0.2s linear;
    -moz-transition: all 0.2s linear;
    -o-transition: all 0.2s linear;
    transition: all 0.2s linear;*/
         }

             #wrapper input:not([type="checkbox"]):active, #wrapper input:not([type="checkbox"]):focus {
                 /*border: 1px solid rgba(91, 90, 90, 0.7);
        background: rgba(238, 236, 240, 0.2);
        -webkit-box-shadow: 0px 1px 4px 0px rgba(168, 168, 168, 0.9) inset;
        -moz-box-shadow: 0px 1px 4px 0px rgba(168, 168, 168, 0.9) inset;
        box-shadow: 0px 1px 4px 0px rgba(168, 168, 168, 0.9) inset;*/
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
            padding: 5px 8px !important;
        }

            .Apply:focus, .Apply:hover {
                color: #005580 !important;
            }

        .feedback {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-color: #1798C4 #1798C4 #1487AD !important;
            color: #333333;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            border-radius: 6px 6px 6px 6px !important;
            font-size: 16px !important;
            line-height: none;
            padding: 5px 14px !important;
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
<body>
    <form id="form1" runat="server">
    <asp:HiddenField ID="hdType" runat="server" ClientIDMode="Static" Value="uh" />
    <div style="display: none;" id="message-box">
        <div class="fl" style="padding-right: 10px; width: 931px; float: left; text-align: justify;">
            <strong>Site Under Maintenance : </strong>
            <p>
                The application is down for HTConnection maintenance. We're currently updating HTConnection
                approval process. All SDO, XEN, SE are requested , please do not process any HT
                Connection. We will come back very shortly. Sorry for the inconvenience!
            </p>
        </div>
        <div class="fr">
            <a style="font-size: 18px; font-weight: bold; color: #000000; text-decoration: none;
                float: right;" href="javascript:void(0);" onclick="$('#message-box').fadeOut(500);">
                ×</a>
        </div>
    </div>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand">
                    <img src="bootstrap/img/dhbvn_small.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                    Nigam </small>
                <!--/.brand
                <ul class="nav ace-nav pull-right">
                    <small class="brand">
                        <img src="bootstrap/img/dhbvn_small.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                        Nigam </small>
                </ul>-->
            </div>
            <!--/.container-fluid-->
        </div>
        <!--/.navbar-inner-->
    </div>
    <div class="space-2">
    </div>
    <div class="container">
        <div id="container_demo">
            <div id="wrapper" class="wrapper_login" style="width:50% !important">
                <fieldset>
                    <legend style="text-align: center;"></legend>
                    <div style="float: left; padding: 3px 10px; margin-top: 10px; height: 240px;" class="abt_text animate form login_1">
                        <h1 style="line-height: 18px !important;">
                            Decrypt Password</h1>
                        <table width="95%" style="border: 0px solid #336699;">
                            <tr>
                                <td style="width:14%;">
                                    Username :
                                </td>
                                <td style="width:30%;">
                                    <input id="txtUser" name="username" runat="server" required="required" type="text"
                                        placeholder="myusername" />
                                </td>
                                <td style="width:14%;">
                                    Password :
                                </td>
                                <td style="width:30%;">
                                    <input id="txtPassword" runat="server" name="password" required="required" type="password"
                                        placeholder="eg. X8df!90EO" />
                                </td>
                            </tr>
                            <tr>
                                <td colspan="4">

                                    <p class="login button" style="margin-bottom: 0px;">
                                        <a id="btnDecrypt" class="Apply" href="javascript:void(0);" onclick="return DecryptPwd();" style="color: black !important; text-decoration: none !important;" title="click here to decrypt the password.">
                                        Decrypt Password </a>
                                    </p>
                                        
                                </td>
                            </tr>
                            <tr>
                                <td colspan="4"></td>
                            </tr>
                            <tr>
                            <td colspan="4" style="display:none;" id="td_Message">
                                     <span>Decrypted Password is : </span> <span style="margin-left:5px;"><asp:Label ID="lblMessage" ClientIDMode="Static" runat="server" style="color:black; font-size:16px; font-weight:bold;"></asp:Label></span>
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
    </form>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#ddlCategoryOfConnection').val(0);
            $('#txtloadamount').val('');
            $('#txtContractDemand').val('');

        });


        function DecryptPwd() {
            if ($("#txtPassword").val().trim() != "") {
                var Password = $("#txtPassword").val().trim();
                if (Password.length > 0) {
                    $.ajax({
                        type: "POST",
                        url: "DecryptPassword.aspx/DecryptHashPassword",
                        data: JSON.stringify({ Password: Password }),
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (result) {
                            var strData = eval('(' + result.d + ')');
                            if (strData.Decrypt.length > 0) {
                                $('#lblMessage').html(strData.Decrypt[0].Password);
                                $("#td_Message").show();
                                $("#txtPassword").val('');
                                $("#txtUser").val('');
                                
                            }
                            else {
                                $('#lblMessage').html('');
                                $("#td_Message").hide();
                            }
                        },
                        error: function (xhr) { }
                    });
                }
                else {
                    $('#lblMessage').html('');
                    $("#td_Message").hide();
                }
            }
        }

    </script>
</body>
</html>
