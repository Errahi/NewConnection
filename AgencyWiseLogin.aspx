<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AgencyWiseLogin.aspx.cs" Inherits="Login" %>

<%@ Register Assembly="MSCaptcha" Namespace="MSCaptcha" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Login for Haryana Bijli Vitran Nigam</title>
    <meta name="description" content="This is page-header (.page-header &gt; h1)" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" type="text/css" href="css/demo.css" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <link rel="stylesheet" type="text/css" href="css/animate-custom.css" />
    <style type="text/css">
        body
        {
            font-family: Cambria, Palatino, "Palatino Linotype" , "Palatino LT STD" , Georgia, serif;
            background: #fff url(../bootstrap/img/main-bg-2.png) repeat top left;
            font-weight: 400;
            font-size: 15px;
            color: #1d3c41;
            overflow-y: scroll;
        }
        .btnlogin
        {
            width: 150px;
            cursor: pointer;
            background: rgb(61, 157, 179);
            padding: 8px 5px;
            font-family: 'BebasNeueRegular' , 'Arial Narrow' ,Arial,sans-serif;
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
        
        .abt_text
        {
            position: relative;
            top: 0px;
            width: 45%;
            height: 55%;
            padding: 0px 0% 60px 0%;
            margin: 0 0 35px 0;
            background: rgb(247, 247, 247);
            -webkit-box-shadow: 0pt 2px 5px rgba(105, 108, 109,  0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            -moz-box-shadow: 0pt 2px 5px rgba(105, 108, 109,  0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            box-shadow: 0pt 2px 5px rgba(105, 108, 109,  0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            -webkit-box-shadow: 5px;
            -moz-border-radius: 5px;
            border-radius: 5px;
        }
        .Apply
        {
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
    </style>
    <style type="text/css">
        /*For Popup Message box Start*/
        
        .web_dialog_overlay
        {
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
        .web_dialog
        {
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
        .web_dialog_title
        {
            border-bottom: solid 2px #336699;
            background-color: #336699;
            padding: 4px;
            color: White;
            font-weight: bold;
        }
        .web_dialog_title a
        {
            color: White;
            text-decoration: none;
        }
        .align_right
        {
            text-align: right;
        }
        
        
        
        /*Pop Up End*/
        
        
        
        .LabelClass
        {
            font-family: Bookman Old Style;
            color: #000000;
            font-size: 16px;
            font-weight: normal;
        }
    </style>
    <script src="Scripts/jquery-1.4.3.min.js" type="text/javascript"></script>
    <script type="text/javascript">


        function preventBack() { window.history.forward(); }
        setTimeout("preventBack()", 1);
        window.onunload = function () { null };
        /*Script For Pop Up Start*/

        function show() {

            ShowDialog(false);
            e.preventDefault();
        }

        $(document).ready(function () {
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


        /*Script for Pop Up End*/


       
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div class="container">
            <header>
               <div class="row-fluid">
                <div id="dvUHBVN" style=" float:left; width:520px;">
                    <h1>
                        <img src="bootstrap/img/UHBVNLOGO.png" style="height:99px;" />
                        <span class="white">Uttar Haryana Bijli Vitran Nigam</span>
                    </h1>
                </div>
                 <div style="float:left;">
                    <h1>
                        <img src="bootstrap/img/DHBVNLOGO.jpg" style="height:99px;" />
                        <span style="color:#4A60AB;" class="white">Dakshin Haryana Bijli Vitran Nigam</span>
                    </h1>
                </div>
                <div style="clear:both;"></div>
            </div>
            </header>
        <section>				
                <div id="container_demo" >
    <div id="wrapper">
        <div style="float:left;"  id="login" class="animate form">
            <form  autocomplete="on">
            <h1 style="margin-bottom:10px; padding-bottom:18px;">
                Log in</h1>                
            <p >
                <label for="username" class="uname" data-icon="u">
                    Your email or username
                </label>
                <input id="txtUser" name="username" runat="server" required="required" type="text"
                    placeholder="myusername" />
            </p>
            <p>
                <label for="password" class="youpasswd" data-icon="p">
                    Your password
                </label>
                <input id="txtPassword" runat="server" name="password" required="required" type="password"
                    placeholder="eg. X8df!90EO" />
            </p>
            <asp:Panel ID="pnlCaptcha" runat="server" Visible="false" >
            <div>
                <cc1:CaptchaControl ID="Captcha1" runat="server" CaptchaBackgroundNoise="Low" CaptchaLength="6" CaptchaHeight="50" CaptchaWidth="250" CaptchaLineNoise="None" CaptchaMinTimeout="5" CaptchaMaxTimeout="240" FontColor = "#529E00" />
                </div>
                <div>
                
                <asp:TextBox ID="txtCaptcha" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*Required" ControlToValidate = "txtCaptcha"></asp:RequiredFieldValidator>
                </div>
            </asp:Panel>



            <p class="keeplogin">
                <input type="checkbox" name="loginkeeping" id="loginkeeping" value="loginkeeping" />
                <label for="loginkeeping">
                    Keep me logged in</label>
            </p>
            <p>
            <asp:Label ID="lblaccess" runat="server" ForeColor="Gray" style="font-size:small;" ></asp:Label><asp:Label ID="lblFinalError" runat="server" ForeColor="Gray" style="font-size:small;" ></asp:Label>
            </p>
                <p style="height:10px;font-size:12px;">
                <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
            </p>
            <p class="login button" >

            
                <asp:Button ID="lnkLogin" class="Apply" OnClick="lnkLogin_Click" Text="Login" runat="server"></asp:Button>   
            </p>
        
            </form>
             
        </div>
        <div style="float:right; padding:18px 10px;" class="abt_text animate form">
                         
                                <h2 >Vision</h2>
                                <p style="text-align:justify">
                                    The Haryana Bijli Vitran Nigam is committed to set new benchmarks
                                    in standards of corporate performance through the pursuit of Operational and financial
                                    excellence. It aspires to be the best distribution utility in India by enhancing
                                    its technological leadership and consumer satisfaction.</p>
                                <div class="space-12">
                                </div>
                                <h2 >Mission</h2>
                                <p style="text-align:justify">
                                    The Haryana Bijli Vitran Nigam rededicates it to serve masses by extending reliable, quality, uninterrupted,
                                    safe and clean power to consumers at affordable tariff to boost agricultural, industrial
                                    and economic development in Haryana. The Haryana Bijli Vitran Nigam is determined to bring down line
                                    losses.</p>
                            
                        </div>
    </div>
    </div>
    </section>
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
    <div style="position: fixed; bottom: 5%; width: 100%; margin: 0 auto;">
        <marquee direction="left" behavior="scroll">
<span style="color:#fff; font-size:18px; font-weight:bold;">Best View in Mozila Firefox,Google Chrome.</span>
</marquee>
    </div>
    </form>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        $('#btnApply').click(function () {
            var location = 'ApplyFormInstructions.aspx';
            window.location = location;
        });
        $('#lnkHTConsumerLogin').click(function () {
            window.location = "ConsumerLogin.aspx";
        });
    </script>
</body>
</html>
