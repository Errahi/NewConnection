<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default2.aspx.cs" Inherits="Admin_Default2" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Dashboard - UHBVN Haryana Bijli Vitran Nigam</title>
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
    <link rel="stylesheet" href="themes/css/w8.minHT.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
   <%-- <link rel="stylesheet" href="themes/css/w8-skins.min.css" />--%>
    <link href="bootstrap/css/table.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        /* jQuery lightBox plugin - Gallery style */
        #gallery
        {
            background-color: #444;
            padding: 10px;
            width: 520px;
        }
        
        #gallery ul
        {
            list-style: none;
        }
        .margin
        {
            margin-bottom: 0px;
        }
        
        #gallery ul li
        {
            display: inline;
        }
        
        #gallery ul img
        {
            border: 5px solid #3e3e3e;
            border-width: 5px 5px 20px;
        }
        
        #gallery ul a:hover img
        {
            border: 5px solid #fff;
            border-width: 5px 5px 20px;
            color: #fff;
        }
        
        #gallery ul a:hover
        {
            color: #fff;
        }
        
        /*               .equipmentinput{
line-height:0px;
margin-bottom:0px;
padding:0px;
}*/
        #divContainer input[type="text"]
        {
            line-height: 0px;
            margin-bottom: 0px;
            padding: 0px;
        }
        /*  #dvGenerateSCO input[type="text"]
        {
            line-height: 0px;
            margin-bottom: 0px;
            padding: 0px;
        }
        */
        .scrollup
        {
            background: url("images/icon_gototop.png") no-repeat scroll 0 0 transparent;
            bottom: 20px;
            display: none;
            height: 40px;
            position: fixed;
            right: 20px;
            text-indent: -9999px;
            width: 40px;
            border: 0px;
        }
        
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
        
        .LabelClass
        {
            font-family: Bookman Old Style;
            color: #000000;
            font-size: 16px;
            font-weight: normal;
        }
        /*  Toop tip color*/
        .tooltip-inner
        {
            background-color: #438EB9;
        }
        
        .datatable_holder_2
        {
            background-color: #f8f8f8;
            border: 1px solid #999999;
            clear: both;
            margin: 3px;
            padding: 5px;
            vertical-align: top;
        }
    </style>
</head>
<body style="font-family: 'Ubuntu', sans-serif !important;">
    <form id="form1" runat="server">
    
        <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand"><a id="lnkHome" href="javascript:void(0);" class="white" style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    <%--<li><a href="javascript:void(0);" class="success" id="OverallSummary" onclick="return ShowOverallSummary();">
                        Overall Summary</a> </li>
                    <li><a href="javascript:void(0);" class="success" id="SearchHTConnection" onclick="return ShowMISSearch();">
                        Search HT-Connection</a> </li>
                    <li><a href="javascript:void(0);" class="success" id="btnHTTrack" onclick="return ShowMISHTReport();">
                        HT-Connection Report </a></li>--%>
                    <li><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px;
                        text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
                    </li>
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
    <div class="span12 infobox-container">
        <div class="row-fluid">
            <div class="span12">
                <div class="widget-box">
                    <div class="widget-body">
                        <div class="widget-main">
                            <div class="span12">
                                <div style="width: 87%; float: left;">
                                    <table style="width: 100%;" class="table table-bordered table-striped table-condensed">
                                        
                                        
                                        <tr>
                                            <td colspan="7">
                                                <a target="_blank" href='#' id="UserPic" style='text-decoration: none; margin-right:4px;display: none;'>
                                                  View Download User Pic </a>&nbsp; &nbsp;
                                                <a target='_blank' href='#' id="IdentityProof" style='text-decoration :none; margin-right:4px;display: none;'>
                                                    View Download Identity Proof </a>&nbsp; &nbsp; <a target='_blank' href='#' id="OwnerShipProof"
                                                        style='text-decoration: none; margin-right: 4px;display: none;'>View Download Owner Ship</a>
                                                &nbsp; &nbsp;<a id="ancValidDoc1" style="display: none;" target="_blank" href='#'>Document1</a>
                                                &nbsp; &nbsp;<a id="ancValidDoc2" style="display: none;" target="_blank" href='#'>Document2</a>
                                                &nbsp; &nbsp;<a id="ancTO" style="display: none;" target="_blank" href='#'>Transfer
                                                    Order</a>
                                            </td>
                                        </tr>
                                       
                                        <tr>
                                            <td colspan="6">
                                               
                                             <a id="AcceptancePrint1"
                                                        target="_blank" href='javascript:void(0);' style="display: none;">Acknowledgement Report</a> &nbsp;
                                                &nbsp; <a id="ankSiteVisit1" target="_blank" href='javascript:void(0);' style="display: none;">Letter of Site
                                                    Inspection</a> &nbsp; &nbsp; <a href='javascript:void(0);' target="_blank" style="display: none;" id="ankCertificateSiteVerification1">
                                                        Certificate of Site Verification</a>&nbsp; &nbsp; <a target="_blank" id="ankAuthorisation1" style="display: none;"
                                                            href='javascript:void(0);'>Authorisation For Connection</a>&nbsp; &nbsp;
                                                <a target="_blank" id="ankDemandNotice1" href='javascript:void(0);' style="display: none;">Demand Notice</a>
                                                &nbsp; &nbsp;<a target="_blank" id="ankSelfExectionReport" href='javascript:void(0);' style="display: none;">Self
                                                    Execution Report</a> &nbsp; &nbsp;<a target="_blank" id="ankTestReport" href='javascript:void(0);' style="display: none;">Test
                                                        Report</a>&nbsp; &nbsp;<a target="_blank" id="ankSafetyEngineer" href='javascript:void(0);'
                                                            style="display: none;">Safety Engineer/ CEI Report</a>
                                                &nbsp; &nbsp; <a target="_blank" id="btnPrintServiceComplete1" style="display :none;"
                                                            href='javascript:void(0);'>SCO letter</a>&nbsp; &nbsp; <a target="_blank" id="btnConsumerConnectionRelease"
                                                                href='javascript:void(0);' style="display: none;">ReleaseConnectionCertificate</a>
                                            </td>
                                        </tr>
                                     
                                    </table>
                                </div>
                                
                            </div>
                        </div>
                    </div>
                </div>
               
                
            </div>
        </div>

    </div>

      

           <asp:HiddenField ID="hdnApplication" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="IsOldCustomer" ClientIDMode="Static" runat="server" />
    
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script defer="defer" src="Scripts/jquery-1.8.3.min.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery-ui-1.10.3.custom.min.js"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery.ui.touch-punch.min.js"></script>
    <!--w8 scripts-->
    <script defer="defer" type="text/javascript" src="themes/js/w8-elements.min.js"></script>
    <script defer="defer" type="text/javascript" src="themes/js/w8.min.js"></script>
    <script src="Scripts/Dashboard/DocumentView.js" type="text/javascript"></script>
    





    </form>
</body>
</html>