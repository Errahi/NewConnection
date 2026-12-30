<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ConsumerLogin.aspx.cs" Inherits="ConsumerLogin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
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
                        <img src="bootstrap/img/DHBVNLOGO.png" style="height:99px;" />
                        <span style="color:#FFFFFF;" class="white">Dakshin Haryana Bijli Vitran Nigam</span>
                    </h1>
                </div>
                <div style="clear:both;"></div>
            </div>
            </header>
        <section>				
                <div id="container_demo" >
                <div style=" width: 100%; margin: 0 auto;">
        <marquee direction="left" behavior="scroll">
<span style="color:#fff; font-size:18px; font-weight:bold;">Best View in Mozila Firefox,Google Chrome.</span>
</marquee>
    </div>
    <div id="wrapper">
        <div style="float:left;min-height:423px;"  id="login" class="animate form">
            <form  autocomplete="on">
            <h2 style="margin-bottom:10px; padding-bottom:18px;">
                HT Connection Consumer Login</h2>
                <p style="margin:0px 0px 8px 71px;"><a target="_blank" href="http://112.196.3.250/HTConnectionGuideLine.ppt">HT Connection  GuideLine</a> </p>
                <%--<p style="margin-top:5px;"><center> <a href="http://112.196.3.250/TrackHTConnection.aspx">Track HT Connection</a></center> </p>--%>
            <p>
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
            <p class="keeplogin">
                <input type="checkbox" name="loginkeeping" id="loginkeeping" value="loginkeeping" />
                <label for="loginkeeping">
                    Keep me logged in</label>
            </p>
            <p class="login button">
            &nbsp;<asp:Button ID="lnkLogin" class="btnlogin"
                    OnClick="lnkLogin_Click" Text="Login" runat="server"></asp:Button><br />

                    <a href="Login.aspx" id="lnkRedirecToLogin">Back to Login Page</a>
            </p>
            </form>
             
        </div>
        <div style="float:right; padding:18px 10px;min-height:416px;" class="abt_text animate form">
                         
                                <h2 >Vision</h2>
                                <p style="text-align:justify">
                                    The Haryana Bijli Vitran Nigam is committed to set new benchmarks
                                    in standards of corporate performance through the pursuit of opertional and financial
                                    excellence. It aspires to be the best distribution utilitiy in India by enhancing
                                    its technological leadership and consumer satisfaction.</p>
                                <div class="space-12">
                                </div>
                                <h2 >Mission</h2>
                                <p style="text-align:justify">
                                    The Haryana Bijli Vitran Nigam rededicates it to serve masses by extending reliable, quality, uninterrupted,
                                    safe and clean power to consumers at affordable tariff to boost agricultural, industrial
                                    and economic development in Haryana. The Haryana Bijli Vitran Nigam is determined to bring down line
                                    losses.</p>
                                <p style="color:Red;">
                                    For any kind of query please mail us at queryuhdh@gmail.com or call us: +91-172-2576337
                               </p>
                        </div>
    </div>
    </div>
    </section>
    </div>
    </form>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        $('#btnApply').click(function () {
            var location = 'ApplyForNewConnection.aspx';
            window.location = location;
        });
       
    </script>
</body>
</html>
