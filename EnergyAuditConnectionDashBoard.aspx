<%@ Page Language="C#" AutoEventWireup="true" CodeFile="EnergyAuditConnectionDashBoard.aspx.cs"
    Inherits="ConnectionDashBoard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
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
    <link rel="stylesheet" href="themes/css/w8.minHT.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    <script type="text/javascript">
        (function (i, s, o, g, r, a, m) {
            i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
                (i[r].q = i[r].q || []).push(arguments)
            }, i[r].l = 1 * new Date(); a = s.createElement(o),
 m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
        })(window, document, 'script', '//www.google-analytics.com/analytics.js', 'ga');

        ga('create', 'UA-5596104-18', '112.196.3.247');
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
        .ellipses
        {
            overflow: hidden;
            text-overflow: initial;
            width: 300px;
            word-wrap: break-word;
        }
        
        .infobox > .infobox-data
        {
            font-weight: bold;
            font-size: 18px;
            text-align: left;
            line-height: 0px;
        }
        
        
        .infobox
        {
            display: inline-block;
            cursor: pointer;
            width: 98%;
            height: 30px;
            color: #555;
            background-color: #FFF;
            box-shadow: 0px 3px 3px 0px #999;
            border-radius: 0;
            margin: 0 0 10px 10px;
            padding: 0px 0px 0px 0px !important;
            border: 0px dashed;
            border-top-color: currentcolor;
            border-right-color: currentcolor;
            border-bottom-color: currentcolor;
            border-left-color: currentcolor;
            border-color: #d8d8d8 !important;
            vertical-align: middle;
            text-align: left;
            position: relative;
        }
        .infobox > .infobox-icon > [class*="icon-"]
        {
            height: 26px !important;
            padding: 0px !important;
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
</head>
<body>
    <form id="form1" runat="server">
    <asp:HiddenField ID="dbType" runat="server" Value="dh" ClientIDMode="Static" />
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand" style="font-size: 17px !important;"><a id="lnkHome" href="javascript:void(0);"
                    class="white" style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                   <%-- <li><a class="success" id="aTransferSubdivision" href='TransferSubdivison.aspx' style="display: none;">
                        Transfer Sub-Divison</a></li>--%>
                    <li><a class="success" id="APerformance" href='PerformanceReportNewConnection.aspx'>
                        Performance Report</a></li>
                      <li><a class="success" id="A1_PendingConnectionMonthWise" href='PendingconnectionMonthwise.aspx'>
                        Pending Connection Month Wise</a></li>
                        
                    <li style="display: none;"><a href="javascript:void(0);" class="success" id="OverallSummary"
                        onclick="return ShowOverallSummary();">Overall Summary</a> </li>
                    <%--<li><a href="javascript:void(0);" class="success" id="SearchHTConnection" onclick="return ShowMISSearch();">
                        Search New-Connection</a> </li>--%>
                    <%-- <li><a href="javascript:void(0);" class="success" id="AAdminCancelConn" onclick="return ShowCancelSearch();" style="display:none;">
                        Check Cancel Connection</a> </li>--%>
                   <%-- <li><a href="RevisedCancelledApplication.aspx" class="success" id="aRevisedApplication"
                        style="display: none;">Revised Application</a></li>--%>
                   <%-- <li style="display: none;"><a href="HTConnectionGraph.aspx" class="success" id="ancChart">
                        Chart</a></li>--%>
                  <%--  <li style="display: none;"><a class="success" id="ConnectionStatus" href="NewConnectionStatusRpt.aspx">
                        New-Connection Report </a></li>--%>
                    <li><a href="RptAgeWiseNewConnection.aspx" class="success" id="ancRptAgeWise">Age Wise
                        Pendency Report</a></li>
                    <li><a href="RptStageWiseNewConnection.aspx" class="success" id="ancRptStageWise.aspx">
                        Stage Wise Pendency Report</a></li>
                    <li><a href="RptOnlinePaymentNewConnection.aspx" class="success" id="a1">Online Payment
                        Report</a></li>
                    <li style="display: none;"><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF;
                        font-size: 16px; text-align: right;">Last Login : <span id="spnLastLogin" runat="server">
                        </span></a></li>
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
        <asp:HiddenField ID="hdnCompCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnAreaType" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>
    <div class="hr hr32 hr-dotted">
    </div>
    <div style="border: 3px dotted; margin: 10px 0px 10px 0px;">
        <!-------------------------------- Filters --------------------------------------->
        <table id="Table1" class="table table-bordered table-condensed">
            <tr>
                <td colspan="9">
                </td>
                <%--  <td class="bolder" colspan="1">
                    From Date
                </td>
                <td class="bolder" colspan="1">
                    To Date
                </td>--%>
                <%-- <td>
                    <input type="button" class="btn btn-mini btn-success pull-right" id="btnClearFields"
                        value="Reset Filters" onclick="return ClearFields();" />
                </td>--%>
            </tr>
            <tr class="success">
                <td class="bolder" style="padding-top: 10px !important;">
                    Circle
                </td>
                <td>
                    <asp:DropDownList ID="ddlCircleNew" ClientIDMode="Static" onchange="return BindDivisionByCircleIDNew();"
                        runat="server" class="btn-mini btn-info Circle" Style="width: 150px;">
                    </asp:DropDownList>
                </td>
                <td class="bolder" style="padding-top: 10px !important;">
                    Division
                </td>
                <td>
                    <asp:DropDownList ID="ddlDivisionNew" ClientIDMode="Static" onchange="return BindSubDivisionByDivisionIDNew();"
                        runat="server" class="btn-mini btn-info Division" Style="width: 150px;">
                    </asp:DropDownList>
                </td>
                <td class="bolder" style="padding-top: 10px !important;">
                    SubDivision
                </td>
                <td>
                    <asp:DropDownList ID="ddlSubDivisionNew" ClientIDMode="Static" runat="server" class="btn-mini btn-info SubDivision"
                        Style="width: 150px;">
                    </asp:DropDownList>
                </td>
                <td class="bolder" style="padding-top: 10px !important;">
                    Category
                </td>
                <td>
                    <select id="ddlCategory" class="btn-mini btn-info" style="width: 150px;">
                        <option value="0">ALL</option>
                        <option value="DS">Domestic (DS)</option>
                        <option value="NDS">Non-Domestic (NDS)</option>
                        <option value="AP">Agriculture Pump (AP)</option>
                        <option value="HT Industry">HT Industry</option>
                        <option value="LT Industry">LT Industry</option>
                        <option value="BS">Bulk Supply</option>
                        <option value="RT">Railway Traction</option>
                       <option value="DMRC">DMRC</option>
                        <option value="IHDL">Independent Hording or Decorative Light</option>
                        <option value="SL">Street Light</option>
                        <option value="PWW">Public Water Work</option>
                        <option value="LI">Lift Irrigation</option>
                        <option value="BDS">Bulk Supply Domestic</option>
                    </select>
                </td>
                <td>
                    <input type="button" class="btn btn-success pull-right" style="font-weight: bold;
                        width: 120px;" id="btnClearFields" value="Reset Filters" onclick="return ClearFields();" />
                </td>
            </tr>
            <tr class="success">
                <td class="bolder" style="padding-top: 10px !important;">
                    Agency
                </td>
                <td>
                    <select id="ddlAgency" class="btn-mini btn-info" style="width: 150px;">
                        <option value="0">ALL</option>
                        <option value="1">UH/DH</option>
                        <option value="2">HEPC</option>
                        <option value="3">CSC</option>
                        <option value="4">SARAL</option>
                    </select>
                </td>
                <td class="bolder" style="padding-top: 10px !important;">
                    Type of Supply
                </td>
                <td>
                    <select id="ddlSupplyType" class="btn-mini btn-info" style="width: 150px;">
                        <option value="0">ALL</option>
                        <option value="1">New Connection</option>
                        <option value="2">Reconnection</option>
                        <option value="3">Extension of Load</option>
                        <option value="4">Reduction of Load</option>
                        <option value="5">Change of Name</option>
                        <option value="6">Extention + Change of Name</option>
                    </select>
                </td>
                <td class="bolder" style="padding-top: 10px !important;">
                    From Date
                </td>
                <td>
                    <input type="text" id="txtConnFromDate" placeholder="dd-mm-yyyy" readonly="readonly"
                        class="datepicker startdate nav-search-input-1" style="width: 150px;" />
                </td>
                <td class="bolder" style="padding-top: 10px !important;">
                    To Date
                </td>
                <td>
                    <input type="text" id="txtConnToDate" placeholder="dd-mm-yyyy" readonly="readonly"
                        class="datepicker EndDate nav-search-input-1" style="width: 150px;" />
                </td>
                <td>
                    <input type="button" class="btn btn-success pull-right" style="font-weight: bold;
                        width: 120px;" id="btnFilter" value="Filter Record" onclick="return CheckValidation();" />
                </td>
            </tr>
         <%--   <tr style="display:none;">
                <td colspan="9">
                    <table cellpadding="2" cellspacing="2" style="margin-left:30px; border-width: 2px;">
                        <tr>
                            <td style="margin-left:2px; border: 1px solid black;">
                                <b><span type="1" class="btn-mini btn-info" onclick="return MISConnectionDetails(1);"
                                    style="width: 97%; float: left; font-size: 18px; cursor:pointer;">Nos. of connections released
                                </span></b>
                                 <span id="spnconnectionreleased" style="width: 20%; float: right;">0</span>
                            </td>
                            <td style="margin-left:2px; border: 1px solid black;">
                                <b><span type="6" class="btn-mini btn-info" onclick="return MISConnectionDetails(6);" style="width: 97%; float: left; font-size: 18px; cursor:pointer;">Over Due Pending Application</span></b>
                                <span id="spnapplicationoverdue" style="width: 20%; float: right;">0</span>
                            </td>
                            <td style="margin-left:2px; border: 1px solid black;">
                                <b><span type="2" class="btn-mini btn-info" onclick="return MISConnectionDetails(2);" style="width: 97%; float: left; font-size: 18px; cursor:pointer;">
                                    Nos. of applications cancelled</span></b>
                                    <span id="spnapplicationCancelled" style="width: 20%; float: right;">0</span>
                            </td>
                            <td style="margin-left:2px; border: 1px solid black;">
                             <b><span type="5" class="btn-mini btn-info" onclick="return MISConnectionDetails(5);" style="width: 97%; float: left; font-size: 18px; cursor:pointer;">
                                    Cancelled Paid Applications</span></b>
                                    <span id="spnRefundCases" style="width: 20%; float: right;">0</span>
                            </td>
                            <td style="margin-left:2px; border: 1px solid black;">
                             <b><span type="3" class="btn-mini btn-info" onclick="return MISConnectionDetails(3);" style="width: 97%; float: left; font-size: 18px; cursor:pointer;">
                                    Nos. of Total Payments (Offline + Online) </span></b>
                                    <span id="spnLoadSanctioned" style="width: 20%; float: right;">0</span>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>--%>
          <%--  <tr style="display:none;">
            <td colspan="9">
            <table cellpadding="2px" cellspacing="2px" style="margin-left:30px; border: 1px solid black; border-width: 2px;" >
            <tr>
             <td style="margin-left:2px; border: 1px solid black;">
                             <b><span type="3"  class="btn-mini btn-info" onclick="return MISConnectionDetailsOnline(3);" style="width: 97%;
                                    float: left; font-size: 18px; cursor:pointer;">Nos. of Initial Payment - online </span></b>
                                    <span id="spnInitalPaymentOnline" style="width: 20%; float: left;">0</span>
                            </td>
            <td style="margin-left:2px; border: 1px solid black;">
            <b><span type="4" class="btn-mini btn-info" onclick="return MISConnectionDetailsOnline(4);" style="width: 97%;
                                    float: left; font-size: 18px; cursor:pointer;">Nos. of Demand Notice Payment - online </span></b>
                                    <span id="spnDemandNoticePaymentOnline" style="width: 20%; float: right;">0</span>
            </td>
            <td style="margin-left:2px; border: 1px solid black;">
            <b>
            <span type="3" class="btn-mini btn-info" onclick="return MISConnectionDetailsOffline(3);" style="width: 97%;
                                    float: left; font-size: 18px; cursor:pointer;">Nos. of Initial Payment - offline</span>
                                    <span id="spnInitalPaymentOffline" style="width: 20%; float: right;">0</span>
            </b>
            </td>
            <td style="margin-left:2px; border: 1px solid black;">
            <b><span type="4" class="btn-mini btn-info" onclick="return MISConnectionDetailsOffline(4);" style="width: 97%;
                                    float: left; font-size: 18px; cursor:pointer;">Nos. of Demand Notice Payment - offline</span></b>
                                    <span id="spnDemandNoticePaymentOffline" style="width: 20%; float: right;">0</span>
            </td>
            <td style="margin-left:2px; border: 1px solid black;">
            <b><span type="7" class="btn-mini btn-info" onclick="return MISConnectionDetailsOnline(7);" style="width: 97%;
                                    float: left; font-size: 18px; cursor:pointer;">Nos. of Other Payments - online</span></b>
                                    <span id="spnOtherPaymentOnline" style="width: 20%; float: right;">0</span>
            </td>
            </tr>
            </table>
            </td>
            </tr>--%>
        </table>
    </div>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img id="imgLoader" src="bootstrap/img/processing.gif" style="display:none;" />
            <strong style="display:none;">loading....</strong></div>
    </div>
    <div class="row-fluid">
        <%-- <h1 style="text-align: center;">
            New Connection Module</h1>--%>
        <div>
             <table width="100%">
                <tbody>
                    <tr>
                        <td style="width: 95%; float: right;">
                            <h1 style="text-align: center;">
                                New Connection Module</h1>
                        </td>
                        <td style="width: 15%; display:none;">
                            <a href="HTConnectionGraph.aspx" class="btn-mini btn-info Circle" style="float: right;
                                margin-right: 30px; font-size: 16px; font-weight: bold; text-decoration: none;">
                                Show Dashboard</a>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="9" id="td_SearchApplicationForProcessing" style="display:none;">
                            <table width="100%">
                                <tr>
                                    <td style="width: 60%;">
                                    </td>
                                    <td style="width:14%;">
                                        <h3 style="text-align: center;">
                                            Process Application</h3>
                                    </td>
                                    <td style="width:15%;">
                                        <input type="text" id="txtApplicationNumber" style="height:20px; margin-top:15px; width:80%" title="Enter Application Number..."
                                            placeholder="Enter Application Number..." />
                                    </td>
                                    <td style="width:8%;">
                                        <a class="btn-mini btn-info Circle" style="margin-right: 20px; font-size: 18px; font-weight: bold; text-decoration: none; cursor:pointer;" onclick="return SearchApplication();" title="click here to search application">
                                            Submit</a>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div class="span6 infobox-container" style="display:none;">
            <div class="widget-box">
                <div class="widget-headerComplete">
                    <h4>
                        <i class="icon-unlock orange"></i>Total Applications
                    </h4>
                    <div class="widget-toolbar">
                        <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                        </a>
                    </div>
                </div>
                <div class="widget-body">
                    <div onclick="HTConnection(this);" type="0" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="Span4" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span style="width: 79%; float: left;">Total Application Received </span>
                                <%--  <a id="A1" style="text-decoration:none;color:Black;" data-toggle="tooltip"  type="1" href="javascript:void(0);">New Applications for completeness</a>--%>
                                <span id="spanTotalConnections" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                        <%--<div id="LastNewMeter" class="badge badge-success">
                            </div>--%>
                    </div>
                    <div onclick="HTConnection(this);" type="100" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="HEPCCount" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="100" onclick="return HTConnection(this);" style="width: 79%; float: left;">
                                    Total Applications from HEPC</span>
                                <%--  <a id="A1" style="text-decoration:none;color:Black;" data-toggle="tooltip"  type="1" href="javascript:void(0);">New Applications for completeness</a>--%>
                                <span id="spanHEPC" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div onclick="HTConnection(this);" type="102" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="Span5" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="102" onclick="return HTConnection(this);" style="width: 79%; float: left;">
                                    Total Pending Application </span>
                                <%--  <a id="A1" style="text-decoration:none;color:Black;" data-toggle="tooltip"  type="1" href="javascript:void(0);">New Applications for completeness</a>--%>
                                <span id="spanTotalPendingConnection" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div onclick="HTConnection(this);" type="103" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="Span6" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="103" onclick="return HTConnection(this);" style="width: 79%; float: left;">
                                    Total Pending AP Application </span>
                                <%--  <a id="A1" style="text-decoration:none;color:Black;" data-toggle="tooltip"  type="1" href="javascript:void(0);">New Applications for completeness</a>--%>
                                <span id="spanPendingAP" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div type="7" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="20" onclick="return HTConnection(this);" style="width: 79%; float: left;">
                                    Payment Pending Applications</span><span id="spnPendingConnectionAtConsumerlevel"
                                        style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div onclick="HTConnection(this);" type="101" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="Span7" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="101" onclick="return HTConnection(this);" style="width: 79%; float: left;">
                                    Observation Send to Consumer </span>
                                <%--  <a id="A1" style="text-decoration:none;color:Black;" data-toggle="tooltip"  type="1" href="javascript:void(0);">New Applications for completeness</a>--%>
                                <span id="spanOberservationSend" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div onclick="HTConnection(this);" type="105" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="Span8" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="105" onclick="return HTConnection(this);" style="width: 79%; float: left;">
                                    Observation Resolved By Consumers </span><span id="spnObservationResolved" style="width: 20%;
                                        float: right;">0</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="span6 infobox-container">
            <div class="widget-box">
                <div class="widget-headerComplete">
                    <h4>
                        <i class="icon-unlock orange"></i>Pending Applications
                    </h4>
                    <div class="widget-toolbar">
                        <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                        </a>
                    </div>
                </div>
                <div onclick="HTConnection(this);" type="1" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                    <div class="infobox-icon">
                        <i class="icon-dashboard infobox-small"></i>
                    </div>
                    <div class="infobox-data">
                        <span id="MeterCount" class="infobox-data-number"></span>
                        <div class="infobox-content">
                            <span type="1" onclick="return HTConnection(this);" style="width: 79%; float: left;">
                                New Applications for completeness </span>
                            <%--  <a id="A1" style="text-decoration:none;color:Black;" data-toggle="tooltip"  type="1" href="javascript:void(0);">New Applications for completeness</a>--%>
                            <span id="spanPendingConnections" style="width: 20%; float: right;">0</span>
                        </div>
                    </div>
                </div>
                <div type="2" onclick="return HTConnection(this);" class="infobox infobox-pink" onmouseover="CaptionTooltip(this);">
                    <div class="infobox-icon">
                        <i class="icon-list-alt"></i>
                    </div>
                    <div class="infobox-data">
                        <span id="PDCOOrder" class="infobox-data-number"></span>
                        <div class="infobox-content">
                            <span type="2" onclick="return HTConnection(this);" style="width: 79%; float: left;">
                                Site verification </span><span id="spanSiteVisit" style="width: 20%; float: right;">
                                    0</span>
                        </div>
                    </div>
                </div>
                <div type="3" onclick="return HTConnection(this);" class="infobox infobox-red" onmouseover="CaptionTooltip(this);">
                    <div class="infobox-icon">
                        <i class="icon-list"></i>
                    </div>
                    <div class="infobox-data">
                        <span id="MCOCount" class="infobox-data-number"></span>
                        <div class="infobox-content">
                            <span type="3" onclick="return HTConnection(this);" style="width: 79%; float: left;">
                                Sanction of load & Estimate</span><span id="spanLoadSanctioned" style="width: 20%;
                                    float: right;">0</span>
                        </div>
                    </div>
                </div>
                <div type="4" onclick="return HTConnection(this);" class="infobox infobox-red" onmouseover="CaptionTooltip(this);">
                    <%--data-toggle="tooltip" data-placement="bottom" title="It shows the number of connected defaulter. Click here to see details."--%>
                    <div class="infobox-icon">
                        <i class="icon-user"></i>
                    </div>
                    <div class="infobox-data">
                        <span id="ConnectedDefaulter" class="infobox-data-number"></span>
                        <div class="infobox-content">
                            <span type="4" onclick="return HTConnection(this);" style="width: 79%; float: left;">
                                Issue of Demand Notice </span><span id="spanIssueDemandNotice" style="width: 20%;
                                    float: right;">0</span>
                        </div>
                    </div>
                </div>
                <div type="5" onclick="return HTConnection(this);" class="infobox infobox-orange2"
                    onmouseover="CaptionTooltip(this);">
                    <div class="infobox-icon">
                        <i class="icon-briefcase"></i>
                    </div>
                    <div class="infobox-data">
                        <span id="ConnectedDefaultingAmt" class="infobox-data-number"></span>
                        <div class="infobox-content">
                            <span style="width: 79%; float: left;">Compliance of Demand Notice & Test Report</span><span
                                id="spanDNCompVerification" style="width: 20%; float: right;">0</span>
                        </div>
                    </div>
                </div>
                <div type="6" onclick="return HTConnection(this);" class="infobox infobox-red" onmouseover="CaptionTooltip(this);">
                    <div class="infobox-icon">
                        <i class="icon-user"></i>
                    </div>
                    <div class="infobox-data">
                        <span id="DisConnectedDefaulter" class="infobox-data-number"></span>
                        <div class="infobox-content">
                            <span type="6" onclick="return HTConnection(6);" style="width: 79%; float: left;">CEI
                                inspection</span><span id="spanCEIVerified" style="width: 20%; float: right;">0</span>
                        </div>
                    </div>
                </div>
                <div type="7" onclick="return HTConnection(this);" class="infobox infobox-orange2"
                    onmouseover="CaptionTooltip(this);">
                    <div class="infobox-icon">
                        <i class="icon-briefcase"></i>
                    </div>
                    <div class="infobox-data">
                        <span id="DisConnectedDefaulterAmt" class="infobox-data-number"></span>
                        <div class="infobox-content">
                            <span style="width: 79%; float: left;">Issue of Service connection order</span><span
                                id="spnSCOGenerate" style="width: 20%; float: right;">0</span>
                        </div>
                    </div>
                </div>
                <div type="9" onclick="return HTConnection(this);" class="infobox infobox-red" onmouseover="CaptionTooltip(this);">
                    <div class="infobox-icon">
                        <i class="icon-user"></i>
                    </div>
                    <div class="infobox-data">
                        <div class="infobox-content">
                            <span style="width: 79%; float: left;">Release of connection </span><span id="spanReleaseConnect"
                                style="width: 20%; float: right;">0</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
          <div class="span6 infobox-container">
            <div class="widget-box">
                <div class="widget-headerComplete">
                    <h4>
                        <i class="icon-unlock orange"></i>Time Line For New-Connections
                    </h4>
                    <div class="widget-toolbar">
                        <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                        </a>
                    </div>
                </div>
                <div class="widget-body">
                    <div type="1" class="infobox infobox-green" data-toggle="tooltip" data-placement="top">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="1" onclick="return MISConnectionDetails(1);" style="width: 79%; float: left;">
                                    Nos. of connections released </span><span id="spnConnectionReleased" style="width: 20%;
                                        float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div type="6" onclick="return MISConnectionDetails(6);" class="infobox infobox-pink"
                        data-toggle="tooltip" data-placement="top">
                        <div class="infobox-icon">
                            <i class="icon-list-alt"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="6" style="width: 79%; float: left;">Over Due Pending Application</span><span
                                    id="spnapplicationoverdue" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div type="2" class="infobox infobox-pink" data-toggle="tooltip" data-placement="top">
                        <div class="infobox-icon">
                            <i class="icon-list-alt"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="2" onclick="return MISConnectionDetails(2);" style="width: 79%; float: left;">
                                    Nos. of applications cancelled</span><span id="spnapplicationCancelled" style="width: 20%;
                                        float: right;">0</span>
                            </div>
                        </div>
                    </div>

                    <div type="5" class="infobox infobox-pink" data-toggle="tooltip" data-placement="top">
                        <div class="infobox-icon">
                            <i class="icon-list-alt"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="5" onclick="return MISConnectionDetails(5);" style="width: 79%; float: left;">
                                    Nos. of Payment Refund Cases</span><span id="spnRefundCases" style="width: 20%;
                                        float: right;">0</span>
                            </div>
                        </div>
                    </div>

                    <div type="3" class="infobox infobox-red" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="3" onclick="return MISConnectionDetails(3);" style="width: 79%; float: left;">
                                    Nos. of Total Payments (Offline + Online) </span><span id="spnTotalPayment" style="width: 20%;
                                        float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div type="3" class="infobox infobox-red" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="3" onclick="return MISConnectionDetailsOnline(3);" style="width: 79%;
                                    float: left;">Nos. of Initial Payment - online </span><span id="spnInitalPaymentOnline"
                                        style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div type="8" class="infobox infobox-red" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="4" onclick="return MISConnectionDetailsOnline(4);" style="width: 79%;
                                    float: left;">Nos. of Demand Notice Payment - online </span><span id="spnDemandNoticePaymentOnline"
                                        style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div type="9" class="infobox infobox-red" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="3" onclick="return MISConnectionDetailsOffline(3);" style="width: 79%;
                                    float: left;">Nos. of Initial Payment - offline</span><span id="spnInitalPaymentOffline"
                                        style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div type="5" class="infobox infobox-red" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="4" onclick="return MISConnectionDetailsOffline(4);" style="width: 79%;
                                    float: left;">Nos. of Demand Notice Payment - offline</span><span id="spnDemandNoticePaymentOffline"
                                        style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="vspw8">
        </div>
        <asp:Label Style="text-align: center" ID="Label1" runat="server" Text="Label" Font-Bold="True"
            Visible="false" Width="98%" Font-Overline="False" BorderStyle="Groove"></asp:Label>
    </div>
    <!-- Show Document Detail -->
    <!-- Update Existing Connection By E-Form Number -->
    <div id="dvUpdateForm" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h3 id="H4">
                <i class="icon-list"></i><span style="color: #fff;">Update Existing Connection</span>
            </h3>
        </div>
        <div class="modal-body">
            <center>
                <i class="alert-Msg"></i><span class="red">Fields marked with asterik (*) sign are compulsory.</span></center>
            <table id="tblChangePassword" class="table table-bordered table-condensed table-hover">
                <tr>
                    <td>
                        <b>Enter E-Form Number</b>
                    </td>
                    <td>
                        <input type="text" id="txtEFormNumber" class="EFormNumber input-medium nav-search-input-1"
                            maxlength="10" placeholder="enter E-Form number" style="width: 180px;" /><span class="red">*</span>
                    </td>
                    <td colspan="2">
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <label class="red" style="display: none;" id="lblMessage">
                        </label>
                        <label id="updloader" style="display: none;">
                            loading &nbsp;
                            <img alt="" src="bootstrap/img/ajax-loader.gif" /></label>
                    </td>
                    <td colspan="2">
                        <button id="btnUpdate" type="button" onclick="return UpdateApplicationForm();" class="btn btn-small btn-success no-radius pull-right alphanumeric"
                            style="margin-right: 10px;">
                            <i class="icon-share-alt"></i><span class="hidden-phone">Update Detail</span>
                        </button>
                    </td>
                </tr>
            </table>
        </div>
        <div class="modal-footer">
            <a href="javascript:void(0);" class="btn" data-dismiss="modal">Close</a>
        </div>
    </div>
    <!-- HT Connection Exception Detail -->
    <div id="dvHTExceptionDescription" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4>
                <i class="icon-edit"></i><span id="spnHTConnection" style="color: #fff;">HT Connection
                    Exception</span>
                <button id="btnExport" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                    style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                    <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                </button>
            </h4>
        </div>
        <div class="modal-body" style="height: 380px;">
            <div id="dvHTExceptionDetails">
                <table id='tblHTDescription' style="word-wrap: break-all;" class='table table-bordered table-condensed table-hover table-design'>
                    <thead>
                        <tr class='red'>
                            <th>
                                Sr.NO
                            </th>
                            <th>
                                E-Form No.
                            </th>
                            <th>
                                Name
                            </th>
                            <th>
                                Father Name
                            </th>
                            <th>
                                Phone Number
                            </th>
                            <th>
                                Permanent Address
                            </th>
                            <th>
                                Load
                            </th>
                            <th>
                                Conn.Type
                            </th>
                            <th>
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr class='success'>
                            <td>
                                1
                            </td>
                            <td>
                                <a href="ConnectionDashBoardDetail.aspx">A11-09-101</a>
                            </td>
                            <td>
                                Anuj Agnihothri
                            </td>
                            <td>
                                Test
                            </td>
                            <td>
                                90412345678
                            </td>
                            <td>
                                Test Address
                            </td>
                            <td>
                                20 KW
                            </td>
                            <td>
                                LT
                            </td>
                            <td>
                                21/10/2015
                            </td>
                        </tr>
                        <tr class='danger'>
                            <td>
                                2
                            </td>
                            <td>
                                <a href="ConnectionDashBoardDetail.aspx">A13 09-102</a>
                            </td>
                            <td>
                                R Thakur
                            </td>
                            <td>
                                Test
                            </td>
                            <td>
                                90412345678
                            </td>
                            <td>
                                Test Address
                            </td>
                            <td>
                                20 KW
                            </td>
                            <td>
                                LT
                            </td>
                            <td>
                                21/10/2015
                            </td>
                        </tr>
                        <tr class='success'>
                            <td>
                                3
                            </td>
                            <td>
                                <a href="ConnectionDashBoardDetail.aspx">A15-09-101</a>
                            </td>
                            <td>
                                Ankur Sharma
                            </td>
                            <td>
                                Test
                            </td>
                            <td>
                                90412345678
                            </td>
                            <td>
                                Test Address
                            </td>
                            <td>
                                20 KW
                            </td>
                            <td>
                                LT
                            </td>
                            <td>
                                21/10/2015
                            </td>
                        </tr>
                        <tr class='danger'>
                            <td>
                                4
                            </td>
                            <td>
                                A11-09-104
                            </td>
                            <td>
                                Test name2
                            </td>
                            <td>
                                Test
                            </td>
                            <td>
                                90412345678
                            </td>
                            <td>
                                Test Address
                            </td>
                            <td>
                                20 KW
                            </td>
                            <td>
                                LT
                            </td>
                            <td>
                                21/10/2015
                            </td>
                        </tr>
                        <tr class='success'>
                            <td>
                                5
                            </td>
                            <td>
                                <a href="ConnectionDashBoardDetail.aspx">L11-09-101</a>
                            </td>
                            <td>
                                Test Agnihothri
                            </td>
                            <td>
                                Test
                            </td>
                            <td>
                                90412345678
                            </td>
                            <td>
                                Test Address
                            </td>
                            <td>
                                20 KW
                            </td>
                            <td>
                                LT
                            </td>
                            <td>
                                21/10/2015
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <!-- HT Connection Description Detail -->
    <div id="dvHTDescription" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4>
            <input type='hidden' id='hdapplicationno' />
                <i class="icon-edit"></i><span id="spnHTDescription" style="color: #fff;">HT Connection
                    Description</span>
                    <button id="intialpayment" onclick="return gettxtfile();" class="btn btn-small btn-success no-radius"
                    style="vertical-align: top; float: right; margin-right: 50px;display:none;" type="button">
                    <span>Download txt file for refund payment</span>
                </button>
                <button id="demandpayment" onclick="return gettxtfiledemand();" class="btn btn-small btn-success no-radius"
                    style="vertical-align: top; float: right; margin-right: 50px;display:none;" type="button">
                    <span>Download txt file for demand notice payment</span>
                </button>
                <button onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                    style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                    <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                </button>
            </h4>
        </div>
        <div class="modal-body" style="height: 380px;">
            <div id="dvHTDescriptionDetail">
            </div>
        </div>
    </div>
    <div id="dvMISCancelSearch" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4>
                <i class="icon-edit"></i><span id="Span3" style="color: #fff;">Cancel Connection</span>
                <button onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                    style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                    <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                </button>
            </h4>
        </div>
        <div class="modal-body" style="height: 380px;">
            <div id="dvMISCancelConnection" style="margin-bottom: 10px; width: 1112px !important;
                margin-top: 50px; position: absolute;">
                <img style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
                <strong>loading....</strong>
            </div>
            <table id="Table2" class="table table-bordered table-condensed">
                <tr class="success">
                    <td class="bolder">
                        <span>Circle :</span>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlCircleNewC" ClientIDMode="Static" onchange="return BindDivisionByCircleIDNewC();"
                            runat="server" class="btn-mini btn-info Circle" Style="width: 120px;">
                        </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        <span>Division :</span>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlDivisionNewC" ClientIDMode="Static" onchange="return BindSubDivisionByDivisionIDNewC();"
                            runat="server" class="btn-mini btn-info Division" Style="width: 120px;">
                        </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        <span>Sub-Division :</span>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlSubDivisionNewC" ClientIDMode="Static" runat="server" class="btn-mini btn-info SubDivision"
                            Style="width: 120px;">
                        </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        <span>From Date :</span>
                    </td>
                    <td>
                        <input type="text" id="txtCFromDate" placeholder="dd-mm-yyyy" readonly="readonly"
                            class="datepicker startdate nav-search-input-1" />
                    </td>
                    <td class="bolder">
                        <span>To Date :</span>
                    </td>
                    <td>
                        <input type="text" id="txtCToDate" placeholder="dd-mm-yyyy" readonly="readonly" class="datepicker startdate nav-search-input-1" />
                    </td>
                    <td>
                        <input type="button" class="btn btn-small btn-success" id="Button1" value="Search"
                            onclick="return SearchCancelConnection();" />
                    </td>
                </tr>
                <tr class="success">
                    <td colspan="11">
                        <label id="lblCSearchMessage" class="red" style="display: none;">
                        </label>
                    </td>
                </tr>
            </table>
            <div id="Div3">
            </div>
        </div>
    </div>
    <!-- MIS HT Connection Advance Search -->
    <div id="dvMISAdvanceSearch" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4>
                <i class="icon-edit"></i><span id="Span1" style="color: #fff;">Search New Connection</span>
                <button onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                    style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                    <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                </button>
            </h4>
        </div>
        <div class="modal-body" style="height: 380px;">
            <div id="dvHTSearchLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 4px; position: absolute;">
                <img style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
                <strong>loading....</strong>
            </div>
            <table id="tblSearchConneciton" class="table table-bordered table-condensed">
                <tr class="success">
                    <td class="bolder">
                        Select From Date :
                    </td>
                    <td>
                        <input type="text" id="txtFromDate" readonly="readonly" class="datepicker nav-search-input-1"
                            placeholder="DD-MM-YYYY" />
                    </td>
                    <td class="bolder">
                        Select To Date :
                    </td>
                    <td>
                        <input type="text" id="txtToDate" readonly="readonly" class="datepicker nav-search-input-1"
                            placeholder="DD-MM-YYYY" />
                    </td>
                    <td>
                        <input type="button" class="btn btn-small btn-success" id="btnSearch" value="Search"
                            onclick="return SearchMisConnection();" />
                    </td>
                </tr>
                <tr class="success">
                    <td colspan="5">
                        <label id="lblSearchMessage" class="red" style="display: none;">
                        </label>
                    </td>
                </tr>
            </table>
            <div id="dvMISSearchConnection">
            </div>
        </div>
    </div>
    <!-- Advance Search For MD And SE -->
    <div id="dvAdvanceSearch" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h4>
                <i class="icon-edit"></i><span id="Span2" style="color: #fff;">Advance Search For HT-Connection</span>
                <button onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                    style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                    <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                </button>
            </h4>
        </div>
        <div class="modal-body" style="height: 380px;">
            <div id="dvASLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 4px; position: absolute;">
                <img style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
                <strong>loading....</strong>
            </div>
            <table id="tblFilter" class="table table-bordered table-condensed">
                <tr class="success">
                    <td class="bolder">
                        Circle :
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlCircle" ClientIDMode="Static" onchange="return BindDivisionByCircleID();"
                            runat="server" class="btn-info Circle" Style="width: 120px;">
                        </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        Division :
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlDivision" ClientIDMode="Static" onchange="return BindSubDivisionByDivisionID();"
                            runat="server" class="btn-info Division" Style="width: 120px;">
                        </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        Sub-Division :
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlSubDivision" ClientIDMode="Static" runat="server" class="btn-info SubDivision"
                            Style="width: 120px;">
                        </asp:DropDownList>
                    </td>
                    <td class="bolder">
                        Category :
                    </td>
                    <td>
                        <select id="ddlCategoryOfConnection" class="btn-info" style="width: 120px;">
                            <option value="0">ALL</option>
                            <option value="DS">Domestic (DS)</option>
                            <option value="NDS">Non-Domestic (NDS)</option>
                            <option value="AP">Agriculture Pump (AP)</option>
                            <option value="HT Industry">HT Industry</option>
                            <option value="LT Industry">LT Industry</option>
                            <option value="BS">Bulk Supply</option>
                            <option value="RT">Railway Traction</option>
                              <option value="DMRC">DMRC</option>
                            <option value="IHDL">Independent Hording or Decorative Light</option>
                            <option value="SL">Street Light</option>
                            <option value="PWW">Public Water Wrok</option>
                        </select>
                    </td>
                </tr>
                <tr class="success">
                    <td class="bolder">
                        Votlage :
                    </td>
                    <td>
                        <select id="ddlVoltage" class="btn-info" style="width: 150px;">
                            <option value="0">ALL</option>
                            <option value="440">440 V</option>
                            <option value="132">132 KV</option>
                            <option value="66">66 KV</option>
                            <option value="33">33 KV</option>
                            <option value="11">11 KV</option>
                        </select>
                    </td>
                    <td class="bolder">
                        From Load :
                    </td>
                    <td>
                        <input type="text" id="txtFromLoad" class="nav-search-input-1" placeholder="enter load" />
                    </td>
                    <td class="bolder">
                        To Load :
                    </td>
                    <td>
                        <input type="text" id="txtToLoad" class="nav-search-input-1" placeholder="enter load" />
                    </td>
                    <td colspan="2">
                    </td>
                </tr>
                <tr class="success">
                    <td colspan="8">
                        <input type="button" class="btn btn-small btn-success pull-right" id="btnAdvanceSearch"
                            value="Search" onclick="return SearchConnection();" />
                    </td>
                </tr>
                <tr class="success">
                    <td colspan="8">
                        <label id="lblAlertMessage" class="red" style="display: none;">
                        </label>
                    </td>
                </tr>
            </table>
            <div id="dvConnectionDetail">
            </div>
        </div>
    </div>
    <div id="dvChangePassword" class="modal hide fade in" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="false" style="display: none; width: 805px;
        left: 57%">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                aria-hidden="true">
                ×</button>
            <h3 id="H4">
                <i class="icon-list"></i><span style="color: #fff;">Change Password</span>
            </h3>
        </div>
        <div class="modal-body">
            <center>
                <i class="alert-Msg"></i><span class="red">Fields marked with asterik (*) sign are compulsory.</span></center>
            <table id="tblChangePassword" class="table table-bordered table-condensed table-hover">
                <tbody>
                    <tr>
                        <td>
                            Enter Current Password
                        </td>
                        <td>
                            <input type="password" id="inpCurrentPwd" class="input-large form-control" maxlength="30"
                                placeholder="enter current password" onkeypress="return CheckField(this);" style='height: 26px'><span
                                    class="red">*</span>
                        </td>
                        <td colspan="2">
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Enter New Password
                        </td>
                        <td>
                            <input type="password" id="inpNewPwd" class="input-large form-control" maxlength="10"
                                placeholder="enter new password" onkeypress="return CheckField(this);" style='height: 26px'><span
                                    class="red">*</span>
                        </td>
                        <td>
                            Confirm New Password
                        </td>
                        <td>
                            <input type="password" id="inpConfirmPwd" class="input-large form-control" maxlength="10"
                                placeholder="confirm new password" onkeypress="return CheckField(this);" style='height: 26px'><span
                                    class="red">*</span>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <label class="red" style="display: none;" id="lblMessage">
                            </label>
                            <label id="updloader" style="display: none;">
                                Updating &nbsp;
                                <img alt="" src="bootstrap/img/ajax-loader.gif"></label>
                        </td>
                        <td colspan="2">
                            <button id="btnUpdatePassword" type="button" onclick="return UpdatePassword();" class="btn btn-small btn-success no-radius pull-right"
                                style="margin-right: 10px;">
                                <i class="icon-share-alt"></i><span class="hidden-phone">Update Password</span>
                            </button>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div class="modal-footer">
            <a href="javascript:void(0);" class="btn" data-dismiss="modal">Close</a>
        </div>
    </div>
    <a id="dlink" style="display: none;"></a>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/Dashboard/EnergyAuditConnectionDashboard.js" type="text/javascript"></script>
    <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://www.google.com/jsapi"></script>
    <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
    <script type="text/javascript">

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
            if ($(".startdate").is(":visible") && $(".EndDate").is(":visible")) {
                var StartDate = $('.startdate').val();
                var EndDate = $('.EndDate').val();

                var splitstartdate = $('.startdate').val().split('-');
                var splitEnddate = $('.EndDate').val().split('-');

                if ($('.startdate').val() == "") {
                    alert('Select From date first.');
                    $('.startdate').focus();
                }
                else if ($('.EndDate').val() == "") {
                    alert('Select To date first.');
                    $('.EndDate').focus();
                }
                else if (StartDate != "" && validate_date(StartDate) == false) {
                    alert('Please enter a valid start date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
                else if (EndDate != "" && validate_date(EndDate) == false) {
                    alert('Please enter a valid end date.');
                    $('.EndDate').val('');
                    $('.EndDate').focus();
                }
                else if (parseInt(splitstartdate[2].toString()) > parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
                    alert('Please enter a small date to End Date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
                else if (parseInt(splitstartdate[1].toString()) > parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {

                    alert('Please enter a small date to End Date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
                else if (parseInt(splitstartdate[0].toString()) > parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) == parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
                    alert('Please enter a small date to End Date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
                else if (parseInt(splitstartdate[2].toString()) < parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                    status = true;
                    BindMISDetailAndException();
                }
                else if (parseInt(splitstartdate[0].toString()) <= parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) <= parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                    status = true;
                    BindMISDetailAndException();
                }
                else {
                    status = true;
                    BindMISDetailAndException();
                }
                return status;
            }
            else {
                status = true;
                //BindMISDetailAndException();
            }
        }



        $(document).ready(function () {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            $("#txtConnFromDate").datepicker().datepicker("setDate", new Date());
            $("#txtConnToDate").datepicker().datepicker("setDate", new Date());

            //            $("#txtConnFromDate").datepicker().datepicker("setDate", new Date());

            //            $("#txtConnToDate").datepicker().datepicker("setDate", new Date());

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
            else if ($('#hdnType').val() == "2" || $('#hdnType').val() == "15") {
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

        //Show Tooltip
        function CaptionTooltip(data) {
            $(data).tooltip('show');
        }
        function UpdatePassword() {
            if ($('#inpCurrentPwd').val() == "") {
                $('#lblMessage').html('Please enter current passowrd.');
                $('#lblMessage').show();
                $('#inpCurrentPwd').focus();
            }
            else if ($('#inpNewPwd').val() == "") {
                $('#inpNewPwd').focus();
                $('#lblMessage').html('Please enter new passowrd.');
                $('#lblMessage').show();
            }
            else if ($('#inpNewPwd').val().length <= 2) {
                $('#inpNewPwd').val('');
                $('#inpNewPwd').focus();
                $('#lblMessage').html('New password must be greater then 2 character.');
                $('#lblMessage').show();
            }
            else if ($('#inpConfirmPwd').val() == "") {
                $('#inpConfirmPwd').focus();
                $('#lblMessage').html('Please enter confirm passowrd.');
                $('#lblMessage').show();
            }
            else if ($('#inpConfirmPwd').val().length <= 2) {
                $('#inpConfirmPwd').val('');
                $('#inpConfirmPwd').focus();
                $('#lblMessage').html('Confirm password must be greater then 2 character.');
                $('#lblMessage').show();
            }
            else if ($('#inpConfirmPwd').val() != $('#inpNewPwd').val()) {
                $('#inpConfirmPwd').val('');
                $('#inpConfirmPwd').focus();
                $('#lblMessage').html('Confirm password did not match with new password. Re-Enter confirm password');
                $('#lblMessage').show();
            }
            else {
                $('#lblMessage').hide();
                var CurrentPassword = $('#inpCurrentPwd').val();
                var NewPassword = $('#inpNewPwd').val();
                $('#updloader').show();
                $.ajax({
                    type: "POST",
                    url: "CommonService.asmx/UpdateUserPassword",
                    data: JSON.stringify({ CurrentPassword: CurrentPassword, NewPassword: NewPassword }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (result) {
                        html = '';
                        var strData = eval('(' + result.d + ')');
                        if (strData == 1) {
                            $('#updloader').hide();
                            alert('Password updated successfully.');
                            $('#inpCurrentPwd').val('');
                            $('#inpNewPwd').val('');
                            $('#inpConfirmPwd').val('');
                            $('#dvChangePassword').modal('hide');
                        }
                        else if (strData == 2) {
                            $('#updloader').hide();
                            $('#inpCurrentPwd').val('');
                            $('#inpCurrentPwd').focus();
                            $('#lblMessage').html('Current password entered did not match in our record. Please try again');
                            $('#lblMessage').show();
                        }
                        else {
                            $('#updloader').hide();
                            alert('Server not connected try again later.');
                            $('#dvChangePassword').modal('hide');
                        }

                    },
                    error: function (xhr) {
                        if (xhr.status != 200) {
                            $('#updloader').hide();
                            alert('Server not connected try again later.');
                            $('#dvChangePassword').modal('hide');
                        }
                    }
                });
            }
        }
        function CheckField(data) {
            if ($(data).val() != "") {
                $('#lblMessage').hide();
                $('#lblMessage').html('');

            }
        }
        function ShowPasswordPopup() {
            $('#inpCurrentPwd').val('');
            $('#inpNewPwd').val('');
            $('#inpConfirmPwd').val('');
            $('#dvChangePassword').modal('show');
        }
        function ApplyNewConnection() {
            var CircleCode = $('#hdnCircleCode').val();
            var SubDivisionCode = $('#hdnSubDivisionCode').val();
            if (CircleCode != "" && SubDivisionCode != "") {
                var RedirectToPage = 'OnLineNewConnection.aspx?CCode=' + CircleCode + '&&SDCode=' + SubDivisionCode + '';
                window.location.href = RedirectToPage;
            }
        }

        function UpdateConnection() {
            var RedirectToPage = 'UpdateExistingConnection.aspx';
            window.location.href = RedirectToPage;
            //$('#dvUpdateForm').modal('show');
        }

        // AlphaNumeric
        $('.EFormNumber').keyup(function () {
            var initVal = $(this).val();
            outputVal = initVal.replace(/[^0-9a-zA-Z .\-\s]/, "");
            if (initVal != outputVal) {
                $(this).val(outputVal);
            }
        });

        function ShowMISHTReport() {
            window.location = "MISHTTracking.aspx";
        }
        function ShowOverallSummary() {
            window.location = "CompleteConsumerTracking.aspx";
        }

    </script>
    </form>
</body>
</html>
