<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HEPCConnectionDashBoard.aspx.cs"
    Inherits="HEPCConnectionDashBoard" %>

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
        .ellipses
        {
            overflow: hidden;
            text-overflow: initial;
            width: 300px;
            word-wrap: break-word;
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
    <asp:HiddenField id="dbType" runat="server" Value="dh" ClientIDMode="Static" />
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand" style="font-size:17px !important;"><a id="lnkHome" href="javascript:void(0);" class="white" style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
              <li>  <a class="success" id="a2" href='RptHEPCPerformanceReportNewConnection.aspx' >
                        HEPC Performance Reports</a></li>
                           <li><a class="success" id="a4" href='RptHEPCStageWiseNewConnection.aspx' >
                        HEPC Stage Wise Reports</a></li>

                <li><a class="success" id="APerformance" href='PerformanceReportNewConnection.aspx' style="display:none;">
                        Performance Report</a></li>
                    <li><a href="javascript:void(0);" class="success" id="OverallSummary" onclick="return ShowOverallSummary();" style="display:none;">
                        Overall Summary</a> </li>
                    <%--<li><a href="javascript:void(0);" class="success" id="SearchHTConnection" onclick="return ShowMISSearch();">
                        Search New-Connection</a> </li>--%>
                        <li><a href="javascript:void(0);" class="success" id="AAdminCancelConn" onclick="return ShowCancelSearch();" style="display:none;">
                        Check Cancel Connection</a> </li>
                    <li><a href="HTConnectionGraph.aspx" class="success" id="ancChart" style="display:none;" >Chart</a> </li>
                    <li><a class="success" id="ConnectionStatus" href="NewConnectionStatusRpt.aspx" style="display:none;">New-Connection
                        Report </a></li>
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
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCompCode" ClientIDMode="Static" runat="server" />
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
               <%-- <td class="bolder" colspan="2" style="padding-top:10px !important;">
                    From Date
                </td>
                <td class="bolder" colspan="2" style="padding-top:10px !important;">
                    To Date
                </td>
                <td>
                    <input type="button" class="btn btn-mini btn-success pull-right" id="btnClearFields"
                        value="Reset Filters" onclick="return ClearFields();" />
                </td>--%>
            </tr>
            <tr class="success">
                <td class="bolder" style="padding-top:10px !important;">
                    Circle
                </td>
                <td>
                    <asp:DropDownList ID="ddlCircleNew" ClientIDMode="Static" onchange="return BindDivisionByCircleIDNew();"
                        runat="server" class="btn-mini btn-info Circle" style="width: 150px;">
                    </asp:DropDownList>
                </td>
                <td class="bolder" style="padding-top:10px !important;">
                    Division
                </td>
                <td>
                    <asp:DropDownList ID="ddlDivisionNew" ClientIDMode="Static" onchange="return BindSubDivisionByDivisionIDNew();"
                        runat="server" class="btn-mini btn-info Division" style="width: 150px;">
                    </asp:DropDownList>
                </td>
                <td class="bolder" style="padding-top:10px !important;">
                    Sub-Division
                </td>
                <td>
                    <asp:DropDownList ID="ddlSubDivisionNew" ClientIDMode="Static" runat="server" class="btn-mini btn-info SubDivision"
                        style="width: 150px;">
                    </asp:DropDownList>
                </td>
                <td class="bolder" style="padding-top:10px !important;">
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
                        <option value="IHDL">Independent Hording or Decorative Light</option>
                        <option value="SL">Street Light</option>
                        <option value="PWW">Public Water Work</option>
                        <option value="LI">Lift Irrigation</option>
                        <option value="BDS">Bulk Supply Domestic</option>
                    </select>
                </td>
                </tr>
                <tr>
                <td class="bolder" style="padding-top:10px !important;">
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
                    </select>
                </td>
                <td class="bolder" style="padding-top:10px !important;">
                    From Date
                </td>
                <td>
                    <input type="text" id="txtConnFromDate" style="width: 150px;" placeholder="dd-mm-yyyy" readonly="readonly"
                        class="datepicker startdate nav-search-input-1" />
                </td>
                <td class="bolder" style="padding-top:10px !important;">
                    To Date
                </td>
                <td>
                    <input type="text" id="txtConnToDate" style="width: 150px;" placeholder="dd-mm-yyyy" readonly="readonly"
                        class="datepicker EndDate nav-search-input-1" />
                </td>
                <td>
                    <input type="button" class="btn btn-success pull-left" id="btnFilter" value="Filter Record"
                        onclick="return CheckValidation();" />
                </td>
                 <td>
                    <input type="button" class="btn btn-success pull-left" id="btnClearFields"
                        value="Reset Filters" onclick="return ClearFields();" />
                </td>
            </tr>
        </table>
    </div>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img id="imgLoader" src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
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
                </tbody>
            </table>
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
                <div class="widget-body">
                <div onclick="HTConnection(this);" type="0" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="Span4" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span  style="width: 79%; float: left;">
                                    Total Application Received </span>
                                <%--  <a id="A1" style="text-decoration:none;color:Black;" data-toggle="tooltip"  type="1" href="javascript:void(0);">New Applications for completeness</a>--%>
                                <span id="spanTotalConnections" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                        <%--<div id="LastNewMeter" class="badge badge-success">
                            </div>--%>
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
                        <%--<div id="LastNewMeter" class="badge badge-success">
                            </div>--%>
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
                        <%--<div id="LastPDCOOrder" class="badge badge-success">
                                %</div>--%>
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
                        <%--<div id="LastMCOOrder" class="badge badge-success">
                                %</div>--%>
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
                                        float: right;">4</span>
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
                    <%-- <div type="8" onclick="return HTConnection(this);" class="infobox infobox-red" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="bottom" title="Number of defaulter including first time PDCO. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-user"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="NoofDefaulterCOunt" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    <span style="width: 79%; float: left;">Execution of field work </span><span id="spanFENigamVerified" style="width: 20%; float: right;">0</span>
                                </div>
                            </div>

                        </div>--%>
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
                    <div type="1" class="infobox infobox-green" data-toggle="tooltip"
                        data-placement="top">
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
                                <span type="6"  style="width: 79%; float: left;">
                                    Over Due Pending Application</span><span id="spnapplicationoverdue" style="width: 20%;
                                        float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div type="2"  class="infobox infobox-pink"
                        data-toggle="tooltip" data-placement="top">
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
                    <div type="3"  class="infobox infobox-red"
                        onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="3" onclick="return MISConnectionDetails(3);" style="width: 79%; float: left;">
                                    Detail of Payment made by the consumers</span><span id="spnLoadSanctioned" style="width: 20%;
                                        float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div type="4"  class="infobox infobox-red"
                        onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="4" onclick="return MISConnectionDetailsOnline(3);" style="width: 79%;
                                    float: left;">Detail of Payment made by the consumers Online </span><span id="spnLoadSanctioned1"
                                        style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div type="5" class="infobox infobox-red"
                        onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="5" onclick="return MISConnectionDetailsOffline(3);" style="width: 79%;
                                    float: left;">Detail of Payment made by the consumers Offline</span><span id="spnLoadSanctioned2"
                                        style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <%--<div class="widget-main no-padding">
                            <div style="border: 3px dotted; margin: 10px 0px 10px 0px;">
                                <table id="tblFilterRecord" class="table table-bordered table-condensed">
                                    
                                    <tr>
                                        <td colspan="7">
                                            <table id="tblExceptionList" class="table table-bordered table-condensed table-striped table-design">
                                                <thead>
                                                    <tr>
                                                        <th>
                                                            <i class="icon-caret-right blue"></i>Total Applications 
                                                        </th>
                                                        <th>
                                                            <i class="icon-caret-right blue"></i>No.
                                                        </th>

                                                    </tr>
                                                </thead>
                                                <tbody id="tblMISReportDetail">
                                                    <tr class="success">

                                                        <td>
                                                            <a id="lnkConnectionReleased" href="javascript:void(0);" type="1" class="HTDetail"
                                                                onclick="return MISConnectionDetails(1);">Nos. of connections released </a>
                                                        </td>
                                                        <td>
                                                            <b><span id="spnConnectionReleased" class="green">0</span></b>
                                                        </td>
                                                    </tr>

                                                    <tr class="success">

                                                        <td>
                                                            <a id="lnkapplicationCancelled" href="javascript:void(0);" type="1" class="HTDetail"
                                                                onclick="return MISConnectionDetails(2);">Nos. of applications cancelled  </a>
                                                        </td>
                                                        <td>
                                                            <b><span id="spnapplicationCancelled" class="green">0</span></b>
                                                        </td>
                                                    </tr>
                                                    <tr class="danger">

                                                        <td>
                                                            <a id="lnkLoadSanctioned" href="javascript:void(0);" type="3" class="HTDetail" onclick="return MISConnectionDetails(3);">Detail of Payment made by the consumers </a>
                                                        </td>
                                                        <td>
                                                            <b><span id="spnLoadSanctioned" class="green">0</span></b>
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>--%>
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
                <i class="icon-edit"></i><span id="spnHTDescription" style="color: #fff;">HT Connection
                    Description</span>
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

    <div id="dvMISCancelSearch" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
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
            <div id="dvMISCancelConnection" style=" margin-bottom: 10px;width:1112px !important;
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
                        <input type="text" id="txtCFromDate"  placeholder="dd-mm-yyyy" readonly="readonly"
                        class="datepicker startdate nav-search-input-1" />
                    </td>
                    <td class="bolder">
                        <span> To Date :</span>
                    </td>
                    <td>
                        <input type="text" id="txtCToDate" placeholder="dd-mm-yyyy" readonly="readonly"
                        class="datepicker startdate nav-search-input-1" />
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
<div id="dvChangePassword" class="modal hide fade in" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="false" style="display: none;width:805px;left:57%">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h3 id="H4">
                    <i class="icon-list"></i><span style="color: #fff;">Change Password</span>
                </h3>
            </div>
            <div class="modal-body">
                <center>
                    <i class="alert-Msg"></i><span class="red">Fields marked with asterik (*) sign are compulsory.</span></center>
                <table id="tblChangePassword" class="table table-bordered table-condensed table-hover">
                    <tbody><tr>
                        <td>
                            Enter Current Password
                        </td>
                        <td>
                            <input type="password" id="inpCurrentPwd" class="input-large form-control" maxlength="30" placeholder="enter current password" onkeypress="return CheckField(this);" style='height:26px'><span class="red">*</span>
                        </td>
                        <td colspan="2">
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Enter New Password
                        </td>
                        <td>
                            <input type="password" id="inpNewPwd" class="input-large form-control" maxlength="10" placeholder="enter new password" onkeypress="return CheckField(this);" style='height:26px'><span class="red">*</span>
                        </td>
                        <td>
                            Confirm New Password
                        </td>
                        <td>
                            <input type="password" id="inpConfirmPwd" class="input-large form-control" maxlength="10" placeholder="confirm new password" onkeypress="return CheckField(this);" style='height:26px'><span class="red">*</span>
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
                            <button id="btnUpdatePassword" type="button" onclick="return UpdatePassword();" class="btn btn-small btn-success no-radius pull-right" style="margin-right: 10px;">
                                <i class="icon-share-alt"></i><span class="hidden-phone">Update Password</span>
                            </button>
                        </td>
                    </tr>
                </tbody></table>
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
    <script src="Scripts/Dashboard/HEPCConnectionDashboard.js" type="text/javascript"></script>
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
                BindMISDetailAndException();
            }
        }



        $(document).ready(function () {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            var lihtml = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            var lihtmlMD = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            var lihtmlDivision = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            var lihtmlSubDivision = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            $('ul#user_menu').html(lihtmlSubDivision);
            $('#lnkHome').prop('href', 'HEPCConnectionDashBoard.aspx');
            $('#btnSearchConnection').hide();
            // Remove Welcome Links Based on Roles
            
            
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
