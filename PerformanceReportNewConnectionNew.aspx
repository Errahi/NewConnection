<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PerformanceReportNewConnectionNew.aspx.cs" EnableEventValidation="false" ValidateRequest="false" 
    Inherits="PerformanceReportNewConnectionNew" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>MIS HT-Connection -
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
        rect
        {
            width: 120px !important;
            height: 90px !important;
        }
        g
        {
            width: 120px !important;
            height: 90px !important;
        }
    </style>
     <style>        .user_menuNew:after {left: 20px !important;right:auto !important;}
        .user_menuNew li {border-bottom: 1px solid;padding-top: 2px;padding-bottom: 2px;}
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1800" ScriptMode="Release" >
    </asp:ScriptManager>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
    </div>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand"><a id="lnkHome" href="ConnectionDashboard.aspx" class="white"
                    runat="server" style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    <li><a href="ConnectionDashBoard.aspx">Dashboard</a></li>
                        <li class=" user-profile"><a data-toggle="dropdown" href="javascript:void(0);" class="user-menu dropdown-toggle">
                            <span id="">Performance Report</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" style="right:auto;">
                                <li id="li_Performance" style=""><a class="success" id="APerformance" href='PerformanceReportNewConnection.aspx'>Performance Report</a></li>
                                <li><a href="RptHEPCPerformanceReportNewConnection.aspx" class="success" id="ancRptScoreHEPC">HEPC Performance Report</a></li>
                                <li><a href="RptSaralStatus.aspx" class="success" id="ancRptSARALScore">Saral Score </a></li>
                                <li style="display:none;"><a href="RptPerformanceScoreNewConnection.aspx" class="success" id="ancRptScore">Performance Score Report</a></li>
                                <li id="li1" runat="server"><a href="PendingconnectionCategoryandAgewise.aspx" >Category & Age Wise Pendency <span id="Span10" runat="server"></span></a></li>
                                <li><a href="RptCategoryWisePendingConnection.aspx" >Category Wise Pending Connection</a></li>
                                <li><a href="RptAgeWiseNewConnection.aspx" class="success"  id="ancRptAgeWise">Age Wise Pendency Report</a></li>
                                <li><a href="RptStageWiseNewConnection.aspx" class="success" id="ancRptStageWise">Stage Wise Pendency Report</a></li>
                                <li  id="li_PendingConnMonthWise"><a id="RptCategoryWiseReport" href="PendingconnectionMonthwise.aspx" >Month Wise Pendency Report<span id="Span12" runat="server"> </span></a></li>
                                <li><a href="RptReleasedLoad.aspx" class="success"  id="ancRptReleasedLoad">Released Load Report</a></li>
                                <li ><a id="RptRTS" href="RptrtsStatus.aspx" >RTS Report<span id="Span14" runat="server"></span></a></li>
                            </ul>
                        </li>
                        <li class=" user-profile"><a data-toggle="dropdown" href="javascript:void(0);"
                            class="user-menu dropdown-toggle">
                            
                            <span id="">Payment Report</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" style="right:auto;">
                                <li><a href="RptOnlinePaymentNewConnection.aspx" class="success" id="a1">Online Payment Report</a></li>
                                <li id="DayWisePayment"><a id="a3" href="RptOnlinePaymentDayWise.aspx" class="success"  runat="server" clientidmode ="Static">Day Wise consolidate Payment</a></li>
                            </ul>
                        </li>
                        <li class=" user-profile"><a data-toggle="dropdown" href="javascript:void(0);" class="user-menu dropdown-toggle">
                            <span id="">Detail Report</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" style="right:auto;">
                                <li id="li_ApplicationDetailReport" runat="server"><a class="success" id="" href='RptTotalApplicationDetailNewConnection.aspx'>Application Wise</a></li>
                                <li id="ApplicationWisePaymentDetail"><a href="RptApplicationWiseOnlinePayment.aspx" class="success"  runat="server" id="ApplicationWisePaymentDetailA" clientidmode ="Static" > Payment Report</a></li>
                                <li id="li_HEPCReport"><a href="RptTotalApplicationDetailWithRtsTimeline.aspx">RTS Detail Report<span id="Span3"></span></a></li>
                            </ul>
                        </li>
                        <li id="li2" runat="server"><a href="RptOnlinePaymentPDCOConsumers.aspx">PDCO Consumers Payment <span id="Span13" runat="server"></span></a></li>
                    
                    <%--<li style="display: none;"><a href="ConnectionDashboard.aspx" class="success" id="A1"
                        runat="server">Back To New Connection</a> </li>

                    <li id="li_ACRReport" runat="server"><a 
                        href="PendingconnectionCategoryandAgewise.aspx" style="color: #FFF; font-size: 16px;
                       text-align: right;">Category & Age Wise Pendency Report<span id="Span3" runat="server">
                        </span></a></li>


                    <li  id="li_PendingConnMonthWise"><a id="RptCategoryWiseReport"
                        href="PendingconnectionMonthwise.aspx" style="color: #FFF; font-size: 16px; text-align: right;">
                        Category Wise Pendency Report<span id="Span5" runat="server"> </span></a></li>

                        <li><a href="RptAgeWiseNewConnection.aspx" class="success"  style="color: #FFF; font-size: 16px; text-align: right;" id="ancRptAgeWise">Age Wise
                        Pendency Report</a></li>
                       <li><a href="RptStageWiseNewConnection.aspx" class="success"  style="color: #FFF; font-size: 16px; text-align: right;" id="ancRptStageWise.aspx">
                        Stage Wise Pendency Report</a></li>
			
			            <li><a href="RptPerformanceScoreNewConnection.aspx" class="success"  style="color: #FFF; font-size: 16px; text-align: right;" id="ancRptScore.aspx">
                        Performace Score Report</a></li>

                        

                       <li><a href="RptReleasedLoad.aspx" class="success"  style="color: #FFF; font-size: 16px; text-align: right;" id="ancRptStageWise.aspx">
                        Released Load Report</a></li>

                    <li style="display: none;" id="li_RptCategoryWisePendingConnection"><a id="RptCategoryWisePendingConnection"
                        href="RptCategoryWisePendingConnection.aspx" style="color: #FFF; font-size: 16px;
                        text-align: right;">Category Wise Pending Connection<span id="Span6" runat="server">
                        </span></a></li>


                    <li ><a id="RptRTS" href="RptrtsStatus.aspx" style="color: #FFF; font-size: 16px;
                        text-align: right;">RTS Report<span id="Span7" runat="server">
                        </span></a></li>



                    <li style="display:none;" id="li_RptIndustrialConsumer"><a id="RptIndustrialConsumer" href="PerformanceReportNewConnectionIndustrial.aspx"
                        style="color: #FFF; font-size: 16px; text-align: right;">Industrial Consumers PR<span
                            id="Span1" runat="server"> </span></a></li>
                    <li style="display:none;" id="li_RptSaubhagyaConsumer"><a id="RptSaubhagyaConsumer" href="PerformanceReportNewConnectionSaubhgaya.aspx"
                        style="color: #FFF; font-size: 16px; text-align: right;">Saubhagya Consumers PR<span
                            id="Span2" runat="server"> </span></a></li>
                    <li style="display:none;" id="li_RptLoadLessThan20DSNDS"><a id="RptLoadLessThan20DSNDS" href="RptAgeWiseNewConnectionUpto20KW.aspx" style="color: #FFF;
                        font-size: 16px; text-align: right;">LoadLessThan20_DS_NDS<span id="Span4" runat="server">
                        </span></a></li>
                    <li style='display: none;'><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF;
                        font-size: 16px; text-align: right;">Last Login : <span id="spnLastLogin" runat="server">
                        </span></a></li>--%>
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
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="dbType" runat="server" Value="dh" ClientIDMode="Static" />
        <asp:HiddenField ID="hdnUserName" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnmonthfrom" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnYearfrom" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnmonthfrom1" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnYearfrom1" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>
    <!--/.page-header-->
    <div class="row-fluid">
        <div id="dvWholeDetail" style="padding: 10px 20px 0px 20px;">
            <table id="Table1" class="table table-bordered table-condensed">
                <tr class="success">
                    <td class="bolder">
                        Circle
                    </td>
                    <td>
                  <asp:DropDownList ID="ddlCircleNew" runat="server" ClientIDMode="Static" AutoPostBack="true"
                            class="btn-mini btn-info Circle" Style="width: 120px;" OnSelectedIndexChanged="ddlCircleNew_SelectedIndexChanged">
                        </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        Division
                    </td>
                    <td>
                         <asp:DropDownList ID="ddlDivisionNew" ClientIDMode="Static" AutoPostBack="true" runat="server"
                            class="btn-mini btn-info Division" Style="width: 120px;" OnSelectedIndexChanged="ddlDivisionNew_SelectedIndexChanged">
                                </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        Sub-Division
                    </td>
                    <td>
                               <asp:DropDownList ID="ddlSubDivisionNew" runat="server" class="btn-mini btn-info SubDivision"
                            Style="width: 120px;" OnSelectedIndexChanged="ddlSubDivisionNew_SelectedIndexChanged">
                        </asp:DropDownList>
                        </td>
                    <td class="bolder">
                        Application Type
                    </td>
                    <td class="bolder">
                        <asp:DropDownList ID="ddlNewConnReConn" ClientIDMode="Static" runat="server" class="btn-mini btn-info"
                            Style="width: 120px;">
                            <asp:ListItem Text="ALL" Value="0"></asp:ListItem>
                            <asp:ListItem Text="New connection" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Reconnection" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Extension of Load" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Reduction of Load" Value="4"></asp:ListItem>
                            <asp:ListItem Text="Change of Name" Value="5"></asp:ListItem>
                            <asp:ListItem Text="Extension of Load + Change of Name" Value="6"></asp:ListItem>
                            <asp:ListItem Text="NC + RC + EL + ELCN" Value="7"></asp:ListItem>
                            <asp:ListItem Text="ROL + Change of Name" Value="8"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        Category
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlCategory" ClientIDMode="Static" runat="server" class="btn-mini btn-info Division"
                            Style="width: 120px;">
                            <asp:ListItem Text="ALL" Value="ALL" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Domestic (DS)" Value="DS"></asp:ListItem>
                            <asp:ListItem Text="Non-Domestic (NDS)" Value="NDS"></asp:ListItem>
                            <asp:ListItem Text="Agriculture Pump (AP)" Value="AP"></asp:ListItem>
                            <asp:ListItem Text="HT Industry" Value="HT Industry"></asp:ListItem>
                            <asp:ListItem Text="LT Industry" Value="LT Industry"></asp:ListItem>
                            <asp:ListItem Text="Bulk Supply" Value="BS"></asp:ListItem>
                            <asp:ListItem Text="Railway Traction" Value="RT"></asp:ListItem>
                                    <asp:ListItem Text="DMRC" Value="DMRC"></asp:ListItem>
                            <asp:ListItem Text="Independent Hording or Decorative Light" Value="IHDL"></asp:ListItem>
                            <asp:ListItem Text="Street Light" Value="SL"></asp:ListItem>
                            <asp:ListItem Text="Public Water Work" Value="PWW"></asp:ListItem>
                            <asp:ListItem Text="Lift Irrigation" Value="LI"></asp:ListItem>
                            <asp:ListItem Text="Bulk Supply Domestic" Value="BDS"></asp:ListItem>
                             <asp:ListItem Text="Saubhagya" Value="Saubhagya"></asp:ListItem>
                            
                            <%--<asp:ListItem Text="INDUSTRIAL(HT + LT)" Value="INDUSTRIAL"></asp:ListItem>--%>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="bolder">
                        Type
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlType" ClientIDMode="Static" runat="server" class="btn-mini btn-info"
                            Style="width: 120px;">
                            <asp:ListItem Text="Circle Wise" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Division Wise" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Sub Divison Wise" Value="3"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        Category Filter
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlCatFilter" ClientIDMode="Static" runat="server" class="btn-mini btn-info"
                            Style="width: 120px;">
                            <asp:ListItem Text="With AP" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Without AP" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Without AP and Without HEPC" Value="3"></asp:ListItem>
                            <asp:ListItem Text="HEPC Only" Value="4"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        From:
                    </td>
                    <td>
                        <input type="text" id="txtConnFromDate" runat="server" placeholder="select month" readonly="readonly"
                            class="datepicker startdate nav-search-input-1" />
                    </td>
                    <td class="bolder">
                        To:
                    </td>
                    <td>
                        <input type="text" id="txtConnToDate" runat="server" placeholder="select month" readonly="readonly"
                            class="datepicker1 startdate nav-search-input-1" />
                    </td>
                    <td colspan="2">
                        <asp:Button ID="btnSearchSummary" runat="server" title="click here to show report."
                            CssClass="btn btn-success btn-mini " style="margin-right: 30px;margin-left: 15px;" Text="Show Report" ClientIDMode="Static"
                            OnClientClick="return CheckValidation();" OnClick="btnSearchSummary_Click" />
                        <asp:Button ID="btnExport" runat="server" Text="Export" CssClass="btn btn-success btn-mini " style="" OnClientClick="TableValue();" onclick="Button2_Click" />
                    </td>
                </tr>
                <tr>
                </tr>
            </table>
        </div>
        <div style="padding: 10px 20px 0px 20px;">
            <center>
                <asp:HiddenField ID="hfGridHtml" runat="server" />
                <asp:Panel ID="pnk" runat="server" ScrollBars="Auto" Width="1190px">
                    <div class="row-fluid">
                        <div id="tbl" >
                        <table  class="table table-striped table-bordered " border="1" style="border-collapse: collapse;border: 1px solid #ccc;">
                        <thead>
                            <tr><th colspan="17">PERFORMANCE REPORT</th></tr>
                            <tr><th colspan="17"><asp:Label ID="FromDateToDate" runat="server" Text=""></asp:Label></th></tr>
                            <tr><th colspan="17"><asp:Label ID="lblApplicationType" runat="server" Text=""></asp:Label></th></tr>
                            <tr><th style="padding-left: 30px; padding-right: 30px;">Office</th><th style="width:100px;">Pending application prev month</th>
                                <th  style="width:100px;">Received Connection</th><th  style="width:100px;">Rejected Connection Due to Non-Payment</th>
                            <th style="width:100px;">Rejected Connection Due  To Other Reason</th>
                            <th style="width:100px;">Total Rejected Connection</th>
                            <th style="width:100px;">Release Connection With in 7 Days</th>
                            <th style="width:100px;">Release Connection With in 15 Days</th>
                            <th style="width:100px;">Release Connection With in 30 Days</th>
                            <th style="width:100px;">Release Connecion After 30 Days</th><th style="width:100px;">Total Released</th><th style="width:100px;">Pending Application</th>
                                <th style="width:100px;">Over Due Pending Application</th>
                            <th style="width:100px;">Pending due to System Constraint</th><th style="width:100px;">Stage of Compliance Demand Notice</th>
                                <th style="width:100px;">Stage of Issue SCO</th>
                            <th style="width:100px;">Stage of Release of Connection</th>
                               </tr></thead>
                        <tbody>

                        <asp:PlaceHolder ID="DBDataPlaceHolder" runat="server"></asp:PlaceHolder>
                        </tbody>
                        <%--<tfoot><tr><th>Account No</th><th>Consumer Name</th><th>File Name</th><th>Entry Date</th><th>Action</th></tr></tfoot>--%>
                        </table>
                        <%--<rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%"
                            ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt">
                        </rsweb:ReportViewer>--%>
                            </div>
                    </div>
                </asp:Panel>
            </center>
        </div>
    </div>

    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://www.google.com/jsapi"></script>
    <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
       
    <%-- <script src="Scripts/Dashboard/NewConnectionStatusRpt.js" type="text/javascript"></script>--%>
         
        

    <script type="text/javascript">

        $(document).ready(function () {

            

            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            var date = new Date();
            var maxDate = new Date(date.getFullYear(), date.getMonth() + 1, -0);
               


                $(".datepicker").datepicker({ changeMonth: true,
                    changeYear: true,
                    showButtonPanel: true,
                    maxDate: maxDate,
                    dateFormat: 'M/yy', onClose: function (dateText, inst) {
                        var month = $("#ui-datepicker-div .ui-datepicker-month :selected").val();
                        var year = $("#ui-datepicker-div .ui-datepicker-year :selected").val();
                        $(this).datepicker('setDate', new Date(year, month, 1));
                        var month = parseInt($("#ui-datepicker-div .ui-datepicker-month :selected").val()) + 1;
                        if (month < 10) {
                            $("#hdnmonthfrom").val("0" + month);
                        }
                        else {
                            $("#hdnmonthfrom").val(month);
                        }


                        $("#hdnYearfrom").val(parseInt($("#ui-datepicker-div .ui-datepicker-year :selected").val()));




                    }
            });
            $(".datepicker1").datepicker({ changeMonth: true,
                    changeYear: true,
                    showButtonPanel: true,
                    maxDate: maxDate,
                    dateFormat: 'M/yy', onClose: function (dateText, inst) {
                        var month = $("#ui-datepicker-div .ui-datepicker-month :selected").val();
                        var year = $("#ui-datepicker-div .ui-datepicker-year :selected").val();
                        $(this).datepicker('setDate', new Date(year, month, 1));
                        var month = parseInt($("#ui-datepicker-div .ui-datepicker-month :selected").val()) + 1;
                        if (month < 10) {
                            $("#hdnmonthfrom1").val("0" + month);
                        }
                        else {
                            $("#hdnmonthfrom1").val(month);
                        }


                        $("#hdnYearfrom1").val(parseInt($("#ui-datepicker-div .ui-datepicker-year :selected").val()));




                    }
                });
             $('.datepicker1').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            var lihtml = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            var lihtmlMD = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            var lihtmlDivision = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            var lihtmlSubDivision = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            // Remove Welcome Links Based on Roles
            if ($('#hdnType').val() == "3") {
                $('ul#user_menu').html(lihtmlSubDivision);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#btnSearchConnection').hide();
            }
            else if ($('#hdnType').val() == "2" || $('#hdnType').val() == "25" || $('#hdnType').val() == "15") {
                $('ul#user_menu').html(lihtmlMD);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }
            else if ($('#hdnType').val() == "4") {
                $('ul#user_menu').html(lihtml);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }
            else if ($('#hdnType').val() == "20") {
                $('ul#user_menu').html(lihtml);


                $('#lnkHome').prop('href', 'HEPCConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }

            //hdnCompCode.Value = Session["CmpCode"].ToString();
            else if ($('#hdnType').val() == "5") {
                $('ul#user_menu').html(lihtmlDivision);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }

            

        });

        function TableValue() {
            $("[id*=hfGridHtml]").val($("#tbl").html());
        }
        function validate_date(txtDate) {
            var currVal = txtDate;
            if (currVal == '')
                return false;

            var rxDatePattern = /^(\d{1,2})(\/|-)(\d{1,2})(\/|-)(\d{4})$/; //Declare Regex
            var dtArray = currVal.match(rxDatePattern); // is format OK?

            if (dtArray == null)
                return false;

            //Checks for mm/dd/yyyy format.
            dtMonth = dtArray[3];
            dtDay = dtArray[1];
            dtYear = dtArray[5];

            if (dtMonth < 1 || dtMonth > 12)
                return false;
            else if ((dtDay < 1 || dtDay > 31 || dtArray[1].length != 2))
                return false;
            else if ((dtMonth == 4 || dtMonth == 6 || dtMonth == 9 || dtMonth == 11) && dtDay == 31)
                return false;
            else if (dtMonth == 2) {
                var isleap = (dtYear % 4 == 0 && (dtYear % 100 != 0 || dtYear % 400 == 0));
                if (dtDay > 29 || (dtDay == 29 && !isleap))
                    return false;
            }
            return true;
        }

        function CheckValidation() {
            var status = false;

            if ($("#txtConnFromDate").val().trim() == '') {
                alert('Please select start date.');
                $('#txtConnFromDate').focus();
            }

            else if ($("#txtConnToDate").val().trim() == '') {
                alert('Please select end date.');
                $('#txtConnToDate').focus();
            }

            else if ($("#txtConnFromDate").val().trim() != '' && $("#txtConnToDate").val().trim() != '') {
                status = true;
            }






            //            var StartDate = $('.startdate').val();
            //            var EndDate = $('.enddate').val();

            //            var splitstartdate = $('.startdate').val().split('/');
            //            var splitEnddate = $('.enddate').val().split('/');

            //            if ($('.startdate').val() == "" && $(".startdate").is(":visible")) {
            //                alert('Select From date first.');
            //                $('.startdate').focus();
            //            }
            //            else if ($('.enddate').val() == "" && $(".enddate").is(":visible")) {
            //                alert('Select To date first.');
            //                $('.enddate').focus();
            //            }

            //            else if (StartDate != "" && validate_date(StartDate) == false) {
            //                alert('Please enter a valid start date.');
            //                $('.startdate').val('');
            //                $('.startdate').focus();
            //            }
            //            else if (EndDate != "" && validate_date(EndDate) == false) {
            //                alert('Please enter a valid end date.');
            //                $('.enddate').val('');
            //                $('.enddate').focus();
            //            }
            //            else if (parseInt(splitstartdate[0].toString()) > parseInt(splitEnddate[0].toString()) || parseInt(splitstartdate[1].toString()) > parseInt(splitEnddate[1].toString()) || parseInt(splitstartdate[2].toString()) > parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
            //                alert('From Date can not be greater then To Date.');
            //                $('.startdate').val('');
            //                $('.startdate').focus();
            //            }
            //            else if (parseInt(splitstartdate[2].toString()) < parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
            //                status = true;
            //                $('#dvloading').show();
            //            }
            //            else if (parseInt(splitstartdate[0].toString()) <= parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) <= parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
            //                status = true;
            //                $('#dvloading').show();
            //            }
            //            else {
            //                status = true;
            //                $('#dvloading').show();
            //            }
            return status;
        }
        function btnFilter_onclick() {

        }

    </script>
        <style>
        .ui-datepicker-calendar
        {
            display: none;
        }
    </style>
    </form>
</body>
</html>
