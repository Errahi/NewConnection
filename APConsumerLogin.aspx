<%@ Page Language="C#" AutoEventWireup="true" CodeFile="APConsumerLogin.aspx.cs" Inherits="APConsumerLogin" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>New Connection -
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
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Open+Sans:400,300" />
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

        .first-table {
            margin: auto !important;
            width: 60% !important;
        }

        .second-table {
            margin: auto !important;
            width: 100% !important;
        }

        .extradiv {
            padding: 0px !important;
        }

        .ambala-ui a {
            padding: 10px;
            line-height: 27px;
            width: 100%;
        }

        .ambala-list {
            background: #dff0d8;
        }

        .tr-head td {
            vertical-align: middle;
        }

        @media only screen and (max-width:767px) {
            .first-table, .second-table {
                width: 80% !important;
            }

            .extradiv {
                padding: 0px !important;
            }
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
                    <small class="brand"><a id="lnkHome" href="#" class="white"
                        style="text-decoration: none;">
                         <img src="bootstrap/img/dhbvn_small.png" alt="" />
                        <%=ApplicationName%>
                        Dakshin Haryana Bijli Vitran Nigam </a></small>
                    <!--/.brand-->
                    <ul class="nav ace-nav pull-right">
                        <%--<li><a href="Login.aspx" class="success" id="A1" title="click here to go home.">Back To New Connection</a>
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
            <div id="dvWholeDetail" style="padding: 1px 20px 0px 20px;">
                <table style="width:100%;">
                    <tr>
                        <td style="width:100%; height:380px; border:none;">

                            <table id="Table1" class="table table-condensed  ambala-ui" style="width:100%; font-family: 'Ubuntu', sans-serif !important;" >
                                <tbody>
                                    <tr>
                                        <td style="width:15%;border:none;"  rowspan="2" >
                                            
                                   
                                     <h5 style="text-align: center; font-family: 'Ubuntu', sans-serif !important; font-weight:bold; ">For Offline Application,Search Application Number For Payment</h5>
                                     <table style="width:100%">
                                         <tbody class="ambala-list">

                                    <tr>
                                        <td><a href="APOfflineConnection/Bhiwani.pdf" target="_blank" title="click here to download" download="Bhiwani">Bhiwani</a></td> </tr>
                                        <tr><td><a href="APOfflineConnection/Faridabad.pdf" target="_blank" title="click here to download" download="Faridabad">Faridabad</a></td></tr>
                                        <tr><td><a href="APOfflineConnection/Fatehabad.pdf" target="_blank" title="click here to download" download="Fatehabad">Fatehabad</a></td></tr>
                                        <tr><td><a href="APOfflineConnection/Gurugram-I.pdf" target="_blank" title="click here to download" download="Gurugram-I">Gurugram-I</a></td></tr>
                                        <tr><td><a href="APOfflineConnection/Gurugram-II.pdf" target="_blank" title="click here to download" download="Gurugram-II">Gurugram-II</a></td></tr>
                                        <tr><td><a href="APOfflineConnection/Hisar.pdf" target="_blank" title="click here to download" download="Hisar">Hisar</a></td></tr>
                                        <tr><td><a href="APOfflineConnection/Jind.pdf" target="_blank" title="click here to download" download="Jind">Jind</a></td></tr>
                                        <tr><td><a href="APOfflineConnection/Narnaul.pdf" target="_blank" title="click here to download" download="Narnaul">Narnaul</a></td></tr>
                                        <tr><td><a href="APOfflineConnection/Palwal.pdf" target="_blank" title="click here to download" download="Palwal">Palwal</a></td></tr>
                                        <tr><td><a href="APOfflineConnection/Rewari.pdf" target="_blank" title="click here to download" download="Rewari">Rewari</a></td></tr>
                                        <tr><td><a href="APOfflineConnection/Sirsa.pdf" target="_blank" title="click here to download" download="Sirsa">Sirsa</a></td></tr>
                               </tbody>
                                              </table>
                            </td>
                          
                                        <td style="width:80%; border:none; float:left;">
                                            <table  class="table table-condensed" style="font-family: 'Ubuntu', sans-serif !important;">
                                                <tbody>
                                                                            <tr class="success">
                            <td colspan="3">
                                <h2 style="text-align: center; font-family: 'Ubuntu', sans-serif !important;">Energy Efficient Pump Cost Deposit Module</h2>
                            </td>
                        </tr>
                        <tr class="success"><td colspan="3" style="height:20px; border:none !important;"></td></tr>
                        <tr>
                        </tr>
                        <tr class="success">
                            <td class="bolder" id="td_lblRegisterApplicationNo" style="width:35%">
                                <span style="font-size: 16px; font-weight: bold; padding-left: 40px; font-family: 'Ubuntu', sans-serif !important;"">Enter Application Number</span>
                            </td>
                            <td id="td_txtRegisterApplicationNo" style="width:30%">
                                <input type="text" runat="server" style="width: 60%;min-width: 100px; height: 15px; font-family: 'Ubuntu', sans-serif !important;" maxlength="15"
                                    class="inp_field" id="txtApplicationNumber" placeholder="e.g.- B11-817-401" clientidmode="Static" />
                            </td>
                            <td style="width:30%">
                                <input type="button" id="btnVerifyOTP" class="btn btn-success" title="click here to search application."
                                    style="font-size: 16px; font-weight: bold; line-height:20px !important; font-family: 'Ubuntu', sans-serif !important;" value="Submit"
                                    onclick="return SearchApplication();" />
                            </td>
                        </tr>
                        <tr class="success"><td colspan="3" style="height:10px; border:none !important;"></td></tr>
                       <%-- <tr class="success">
                            <td colspan="3" style="border:none !important;">
                                <a href="OfflineApApplication.aspx" style="font-weight: bold; font-size: 20px; margin-left:170px; font-family: 'Ubuntu', sans-serif !important;" title="click here for old AP applications">For Old AP Offline Applications Click here</a>
                            </td>
                        </tr>--%>
                         <tr class="success"><td colspan="3" style="height:10px; border:none !important;"></td></tr>

                        <tr class="success">
                            <td colspan="3" style="border:none !important;"><span style="font-size: 17px; margin-left:10px; font-family: 'Ubuntu', sans-serif !important;"> 1. Applications upto 31 Dec. 2018 are eligible.</span></td>
                        </tr>
                        <%--<tr class="success"><td colspan="3" style="height:5px; border:none !important;"></td></tr>--%>

                        <tr class="success">
                            <td colspan="3" style="border:none !important;"><span style="font-size: 17px; margin-left:10px; font-family: 'Ubuntu', sans-serif !important;">2. The applicant who deposits above cost will be issued demand notice for electrical work.</span></td>
                        </tr>
                        
                       
                         <tr class="success">
                            <td colspan="3" style="border:none !important;"><p><span style="font-size: 17px; margin-left:10px; font-family: 'Ubuntu', sans-serif !important;">3. For any issue please email on dhcomplaints@dhbvn.org.in.</span></p></td>
                        </tr>
                                                </tbody>
                                            </table>

                                        </td>                  
                                         </tr>

                                    <tr>
                                        <td style="width:80%; border:none; float:left;">
                                            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:20pt;font-family:Calibri,sans-serif;font-weight :bold;text-align:center" align="center">
   <b>Table of charges</b>
</p>
<table class="second-table" style="margin:auto;border-collapse:collapse" width="40%">
   <thead>
      <tr style="height:23.65pt;    background: #dff0d8; " class="tr-head">
         <td style="width:1px;border:solid windowtext 1.0pt;height:23.65pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">Sr. No.</span><span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black"></span>
            </p>
         </td>
         <td style="width:1px;border:solid windowtext 1.0pt;border-left:none;height:23.65pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">Motor rating (BHP)</span><span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black"></span>
            </p>
         </td>
         <td style="width:20px;border:solid windowtext 1.0pt;border-left:none;height:23.65pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">Farmers contribution to be deposited by the applicant</span>
            </p>
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">(in Rs)</span><span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black"></span>
            </p>
         </td>
      </tr>
   </thead>
   <tbody>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">1</span><span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black"></span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">3</span><span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black"></span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">17957.00</span><span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black"></span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">2</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">5</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">21865.00</span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">3</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">7.5</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">26618.00</span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">4</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">10</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">30361.00</span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">5</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">12.5</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">33671.00</span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">6</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">15</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">38909.00</span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">7</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">17.5</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">39011.00</span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">8</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">20</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">43891.00</span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">9</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">22.5</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">50491.00</span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">10</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">25</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">50491.00</span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">11</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">27.5</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">55309.00</span>
            </p>
         </td>
      </tr>
      <tr style="height:15.75pt">
         <td style="width:1px;border:solid windowtext 1.0pt;border-top:none;height:15.75pt">
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">12</span>
            </p>
         </td>
         <td style="width:1px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">30</span>
            </p>
         </td>
         <td style="width:20px;border-top:none;border-left:none;border-bottom:solid windowtext 1.0pt;border-right:solid windowtext 1.0pt;height:15.75pt" >
            <p style="margin:0cm 0cm 10pt;line-height:115%;font-size:11pt;font-family:Calibri,sans-serif;margin-bottom:0cm;margin-bottom:.0001pt;text-align:center;line-height:normal" align="center">
               <span style="font-size:12.0pt;font-family:&quot;Book Antiqua&quot;,&quot;serif&quot;;color:black">55309.00</span>
            </p>
         </td>
      </tr>
   </tbody>
</table>

                                        </td>


                                    </tr>

                                </tbody>
                            </table>
                        </td>
           </tr>
               
                    
                 
                    
                    
                    
                    
                    
                     </table>
            </div>
           
        </div>

        <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
        <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
        <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
        <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
       <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
        <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
        <%--    <script defer="defer" type="text/javascript" src="themes/js/jquery-ui-1.10.3.custom.min.js"></script>
           <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery.ui.touch-punch.min.js"></script> --%>
        <!--w8 scripts-->
        <%--    <script defer="defer" type="text/javascript" src="themes/js/w8-elements.min.js"></script>
    <script defer="defer" type="text/javascript" src="themes/js/w8.min.js"></script> --%>
	
        <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
        <script type="text/javascript" src="https://www.google.com/jsapi"></script>
        <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
        <script src="Scripts/aes.js" type="text/javascript"></script>
        <script src="Scripts/Dashboard/APApplicantTracking.js" type="text/javascript"></script>
        <script type="text/javascript">
            $(document).ready(function () {

                $('#txtApplicationNumber').on('keypress', function (event) {
                    var regex = new RegExp("^[\a-zA-Z0-9\-]+$");
                    var key = String.fromCharCode(!event.charCode ? event.which : event.charCode);
                    if (!regex.test(key)) {
                        event.preventDefault();
                        return false;
                    }
                });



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
