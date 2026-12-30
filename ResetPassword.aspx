<%@ Page Language="C#" AutoEventWireup="true" CodeFile="resetpassword.aspx.cs" Inherits="resetpassword" %>
<%@ Register Assembly="MSCaptcha" Namespace="MSCaptcha" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Reset Password for Haryana Bijli Vitran Nigam</title>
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
   <%-- <link rel="stylesheet" href="themes/css/w8-skins.min.css" />--%>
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
                    <img src="bootstrap/img/dhbvn_small.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                    Nigam </small>
                <!--/.brand-->
             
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

            <div style="text-align:center; width:100%;">

            <div id="wrapper" class="wrapper_login" style="width:100% !important">
                <fieldset>
                    <legend style="text-align: center;"></legend>
                  
                 
                    <div style="float: left; padding: 3px 10px; margin-top: 20px;margin-left:260px; " class="abt_text animate form login_1">
                        <h1 style="line-height: 18px !important;">
                            Reset Password</h1>
                                 <div class="login-panel panel panel-default">
                      
                   
                         <div class="panel-body">
                            <fieldset>

                                <%--Mobile Panel start--%>

                               <asp:Panel ID="MobilePanel" runat="server">
                               <div class="form-group" >
                                    <asp:TextBox ID="txtMobile"  class="form-control" runat="server" MaxLength="10" Placeholder="Enter Mobile Number" style="height: 22px;margin-top:20px;"></asp:TextBox><br />
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ForeColor="Red" runat="server" Display="Dynamic" ErrorMessage="Enter Mobile Number" ControlToValidate="txtMobile"></asp:RequiredFieldValidator>                                       
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ForeColor="Red" runat="server" Display="Dynamic" ErrorMessage="Enter Mobile Number" ControlToValidate="txtMobile" ValidationExpression="\d{10}"></asp:RegularExpressionValidator>
                                </div>

                                 <div class="form-group" style="padding-top: 0px;">
                                 <asp:Button ID="userCheck" OnClick="CheckUser_click" class="btn btn-lg btn-primary btn-block"  runat="server" TabIndex="4" Text=" Submit"  />
                                </div>
                                   <div class="form-group" style="float:right">
                                        <a href="Login.aspx" class="btn "  >Back</a>
                                    </div>
                                    <div class="form-group" style="padding-top:10px;margin-top:10px;">
                                        <asp:Label ID="lblUserName" runat="server"></asp:Label>
                                   </div>
                          </asp:Panel>

                                <%--Mobile Panel closed--%>

                                <%--OTP Panel start--%>

                            <asp:Panel ID="OTPPanel" runat="server">
                                <div class="form-group">
                                    <asp:TextBox ID="txtOTP" TabIndex="2" class="form-control" runat="server" Placeholder="OTP" style="width: 50%; height: 22px;margin-top:10px;"></asp:TextBox>
                                 
                                </div>

                                <div class="form-group" style="padding-top: 10px;">
                                <asp:Button ID="btnOTP" class="btn btn-lg btn-success btn-block" TabIndex="4" Text="Confirm OTP" runat="server"     ValidationGroup="Login" OnClick="VerifyOTP_click"></asp:Button><br/>
                                    
                                 </div>
                                 <div class="form-group" style="float:right">
                                        <a href="resetpassword.aspx" class="btn"  >Back</a>
                                    </div>
                                 
                                   <div class="form-group" style="padding-top:10px;margin-top:10px;">
                                        <asp:Label ID="lblOTP" runat="server"></asp:Label>
                                </div>

                            </asp:Panel>   
                            
                                 <%--OTP Panel End--%>

                                 <%--Reset Password Panel start--%>

                                <asp:Panel ID="ResetPasswordPanel" runat="server">
                                    <div class="form-group" style="margin-top:20px;">
                                       <%-- <label for="username" class="uname" data-icon="u">
                                         New Password
                                       </label>--%>
                                         <asp:TextBox ID="txtNewPass"  TextMode="Password" TabIndex="2" autocomplete="off"  onblur="return DecryptPwd(this);" title="Password is case sensitive" required="required" class="form-control" runat="server" Placeholder="Please enter new password" style="width: 50%; height: 22px;margin-top:10px;" ></asp:TextBox><br />
                                         <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtNewPass" ForeColor="Red" 
                                        Display="Dynamic" ErrorMessage="New password is Required" ></asp:RequiredFieldValidator>
                                    </div>

                                      <div class="form-group" style="margin-top:20px;">
                                        
                                         <asp:TextBox ID="txtConfirmPass"  TextMode="Password" TabIndex="2" onblur="return DecryptPwdConf(this);" title="Password is case sensitive" required="required" class="form-control" runat="server" Placeholder="Please enter confirm new password" style="width: 50%; height: 22px;margin-top:10px;"></asp:TextBox><br />
                                           <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtConfirmPass" ForeColor="Red"  Display="Dynamic" ErrorMessage="Confirm password is Required" ></asp:RequiredFieldValidator>
                                         
                                    </div>
                                    <div class="form-group" style="padding-top: 10px;">
                                 <asp:Button ID="Password" OnClick="passwordReset_click" class="btn btn-lg btn-primary btn-block"  runat="server" TabIndex="4" Text="Reset Password"  />

                                </div>
                                   <div class="form-group" style="float:right">
                                        <a href="Login.aspx" class="btn "  >Back</a>
                                    </div>

                                    <div class="form-group" style="padding-top:10px;margin-top:10px;">
                                        <asp:Label ID="lblResetPass" runat="server"></asp:Label>
                                   </div>

                                </asp:Panel>

                                 <%--Reset Password Panel end--%>


                                  <asp:Panel ID="FinalPanel" runat="server">
                                    <div class="form-group" style="margin-top:30px; font-size:20px; ">
                                        <asp:Label ID="lblSuccess" runat="server"></asp:Label>
                                    </div>
                                    <div class="form-group" style="float:right">
                                        <a href="Login.aspx" class="btn btn-primary" style="display:inline-block;margin-right:10px;padding:10px 30px;margin-top:20px;" >Login</a>
                                    </div>
                                 </asp:Panel>
                              
                            </fieldset>

                             
                        </div>
                    </div>
                    </div>
                    
                  
                </fieldset>
            </div>
      
          </div>
    </div>
  </div>


    </form>

    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
    <script defer="defer" src="Scripts/Dashboard/AppyNew.js" type="text/javascript"></script>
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
     
      
        
        function DecryptPwd(data) {
            if ($(data).val() != "") {
                var Password = $(data).val();
                if (Password.length > 0) {
                    $.ajax({
                        type: 'Post',
                        url: 'resetpassword.aspx/DecryptHashPassword',
                        contentType: "application/json;",
                        dataType: "json",
                        data: JSON.stringify({ Password: Password }),
                        asyn: false,
                        success: function (result) {
                            var strData = result.d;
                            $('[id$=txtNewPass]').val(strData);
                            //$('[id$=txtConfirmPass]').val(strData);
                        }
                    });
                }
            }
        }
           function DecryptPwdConf(data) {
            if ($(data).val() != "") {
                var Password = $(data).val();
                if (Password.length > 0) {
                    $.ajax({
                        type: 'Post',
                        url: 'resetpassword.aspx/DecryptHashPassword',
                        contentType: "application/json;",
                        dataType: "json",
                        data: JSON.stringify({ Password: Password }),
                        asyn: false,
                        success: function (result) {
                            var strData = result.d;
                           
                            $('[id$=txtConfirmPass]').val(strData);
                        }
                    });
                }
            }
        }




       
    </script>
</body>
</html>
