<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdvanceSearch.aspx.cs" Inherits="AdvanceSearch" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Search Consumer Detail -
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
    <!--[if lte IE 8]>
		  <link rel="stylesheet" href="themes/css/ace-ie.min.css" />
		<![endif]-->
    <!--inline styles if any-->
    <style type="text/css">
        .all-things
        {
            background: linear-gradient(to bottom, #727A86 0%, #505864 100%) repeat scroll 0 0 rgba(0, 0, 0, 0);
            border-bottom: 2px solid #CCCCCC;
            color: #FFFFFF;
            font-size: 16px;
            padding: 6px 10px;
        }
        .span_pageing ul
        {
            margin: 0;
            padding: 0;
        }
        .span_pageing ul li
        {
            display: inline;
            list-style: none outside none;
            margin: 0;
            padding: 0;
        }
        .span_pageing ul li a
        {
            border: 1px solid #EFEFEF;
            color: #FFFFFF;
            font-size: 12px;
            margin-right: 2px;
            padding: 2px 5px;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img id="imgLoader" src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
    </div>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand">
                    <%--<img alt="" style="height: 50px; width: 50px; margin-right: 5px;" src="bootstrap/img/HVPNLOGO.jpg">--%>
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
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
                            <%--<li id="ReceiveUnit"><a class="reports" href="FederReading.aspx"><i class="icon-tint">
                            </i>Receive Unit </a></li>
                            <li id="RIBTarget"><a class="reports" href="RibTarget.aspx"><i class="icon-book"></i>
                                RIB Target</a></li>
                            <li id="LedgerMaster"><a class="reports" href="Ledger.aspx"><i class="icon-shopping-cart">
                            </i>Ledger</a></li>
                            <li id="FeederMaster"><a class="reports" href="Feeder.aspx"><i class=" icon-user">
                            </i>Feeder</a></li>
                            <li id="divider" class="divider"></li>
                            <li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>--%>
                        </ul>
                    </li>
                </ul>
                <!--/.w8-nav-->
            </div>
            <!--/.container-fluid-->
        </div>
        <!--/.navbar-inner-->
    </div>
    <div class="container-fluid" id="main-container">
        <a id="menu-toggler" href="javascript:void(0);"><span></span></a>
        <div id="sidebar">
            <ul class="nav nav-list">
                <li class="active"><a id="lnkDashBoard" href="DashBoard.aspx"><i class="icon-dashboard">
                </i><span>Dashboard</span> </a></li>
                <li class="tooltip-info" data-toggle="tooltip" title="Select circle like Ambala, Karnal etc."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Circle</span> <b class="arrow icon-angle-down"></b>
                    </a>
                    <div style="margin: 7px 0 0 0;">
                        <select id="ddlCircle" style="width: 162px;">
                            <option value="0">Any</option>
                        </select>
                    </div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Select Sub-Division like All , L11 etc. Sub-Division is based on Circle."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Sub Division</span> <b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;">
                        <select id="ddlSubDivision" style="width: 162px;">
                            <option value="0">Any</option>
                        </select>
                    </div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Enter load like FromLoad : 0.50 and ToLoad : 1112.0"
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Load Range</span> <b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;">
                        <span>From:</span>
                        <input id="inpConnLoadFrom" tabindex="1" type="text" maxlength="9" class="nav-search-input two-digits decimalnumbersOnly" />
                        <span>To:</span>
                        <input id="inpConnLoadTo" tabindex="2" type="text" maxlength="9" class="nav-search-input two-digits decimalnumbersOnly" /></div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Enter Unit Range like FromUnit : 0 and ToUnit : 149080"
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Units Range</span> <b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;">
                        <span>From:</span>
                        <input id="inpUnitFrom" tabindex="3" type="text" maxlength="9" class="nav-search-input numbersOnly" />
                        <span>To:</span>
                        <input id="inpUnitTo" tabindex="4" type="text" maxlength="9" class="nav-search-input numbersOnly" /></div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Enter Amount Range like From : 0 and To : 6385224"
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Amount Range</span> <b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;">
                        <span>From:</span>
                        <input id="inpAmtFrom" tabindex="5" type="text" maxlength="9" class="nav-search-input numbersOnly" />
                        <span>To:</span>
                        <input id="inpAmtTo" tabindex="6" type="text" maxlength="9" class="nav-search-input numbersOnly" /></div>
                </li>
                <%-- <li id="ribTarget" class="tooltip-info" data-toggle="tooltip" title="Enter RIB Target From :10  and To: 20 "
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>RIB Target In (%)</span> <b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;">
                        <div id="dvRIBTarget">
                            <span>From:</span>
                            <asp:TextBox ID="txtRIBTargetFrom" runat="server" MaxLength="3" class="nav-search-input numbersOnly"></asp:TextBox>
                            <span>To:</span>
                            <asp:TextBox ID="txtRIBTargetTo" runat="server" MaxLength="3" class="nav-search-input numbersOnly"></asp:TextBox>
                        </div>
                    </div>
                </li>
                <li id="atncLoss" class="tooltip-info" data-toggle="tooltip" title="Enter AT&C Loss From :10  and To: 20 "
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>At&c Loss In (%) </span><b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;">
                        <div id="dvAntcLoss">
                            <span>From:</span>
                            <asp:TextBox ID="txtAntcLossFrom" runat="server" MaxLength="3" class="nav-search-input numbersOnly"></asp:TextBox>
                            <span>To:</span>
                            <asp:TextBox ID="txtAntcLossTo" runat="server" MaxLength="3" class="nav-search-input numbersOnly"></asp:TextBox>
                        </div>
                    </div>
                </li>--%>
              <%--  <li class="tooltip-info" data-toggle="tooltip" title="Select type of category like DS, NDS, AP, LT, WW/SL, HT."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Category</span> <b class="arrow icon-angle-down"></b>
                    </a>
                    <div style="margin: 7px 0 0 0;">
                        <select id="ddlCategory" tabindex="7" style="width: 162px;">
                            <option value="0">Any</option>
                            <option value="1">DS</option>
                            <option value="2">NDS</option>
                            <option value="3">AP</option>
                            <option value="4">LT</option>
                            <option value="5">WW/SL</option>
                            <option value="6">HT</option>
                        </select>
                    </div>
                </li>--%>
                <li class="tooltip-info" data-toggle="tooltip" title="Select tariff. Tariff is based on category."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Tariff</span> <b class="arrow icon-angle-down"></b>
                    </a>
                    <div style="margin: 7px 0 0 0;">
                        <select id="ddlTariff" style="width: 162px;">
                            <option value="0">Any</option>
                        </select>
                    </div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Select meter status like Burnt, Defective etc. Enter month for the selected meter status to get the matched record."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Meter Status</span> <b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;">
                        <select id="ddlMeterStatus" style="width: 162px;">
                            <option value="A">Any</option>
                            <option value="O">OK</option>
                            <option value="L">Locked</option>
                            <option value="N">No Reading</option>
                            <option value="D">Defective</option>
                            <option value="B">Burnt</option>
                            <option value="T">Seal Broken</option>
                            <option value="G">Glass Broken</option>
                            <option value="S">NOT Site</option>
                            <option value="M">M & T Steal Broken</option>
                        </select>
                        <br />
                        <label id='lblMeterValue' style="display: none;">
                            Enter Month</label>
                        <input id="inpMeterValue" type="text" class="nav-search-input numbersOnly" maxlength="2"
                            style="width: 150px; margin-top: 7px; display: none;" />
                    </div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Select Feeder" onmouseover="showToolTip(this);">
                    <a href="javascript:void(0);" class="dropdown-toggle"><i class="icon-th"></i><span>Feeder</span>
                        <b class="arrow icon-angle-down"></b></a>
                    <div style="margin: 7px 0 0 0;">
                        <select id="ddlFeeder" style="width: 162px;">
                        </select>
                    </div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Select group like 101, 102 etc."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Goup</span> <b class="arrow icon-angle-down"></b>
                    </a>
                    <div style="margin: 7px 0 0 0;">
                        <select id="ddlGroup" style="width: 162px;">
                            <option value="0">Any</option>
                            <option value="101">101</option>
                            <option value="102">102</option>
                            <option value="103">103</option>
                            <option value="104">104</option>
                        </select>
                    </div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Select cycle like 1 or 2 or 3 etc."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Cycle</span> <b class="arrow icon-angle-down"></b>
                    </a>
                    <div style="margin: 7px 0 0 0;">
                        <select id="ddlCycle" style="width: 162px;">
                            <option value="0">Any</option>
                            <option value="1">1</option>
                            <option value="2">2</option>
                            <option value="3">3</option>
                            <option value="4">4</option>
                            <option value="5">5</option>
                            <option value="6">6</option>
                            <option value="7">7</option>
                            <option value="8">8</option>
                            <option value="9">9</option>
                            <option value="10">10</option>
                            <option value="11">11</option>
                            <option value="12">12</option>
                        </select>
                    </div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Select Defaulter and enter defaulting amount like 0 or 100 etc."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Defaulting Amount</span> <b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;" class="">
                        <label>
                            <input id="chkIsDefaulter" type="checkbox" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Is Defaulter</label>
                        <br />
                        <input id="inpIsDefaulter" type="text" maxlength="15" class="nav-search-input numbersOnly"
                            style="width: 150px; margin-top: 7px; display: none;" /></div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Select Is New Connection in order to get new connection."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Is NewConnection</span> <b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;" class="">
                        <label for="inpIsNewConnchk">
                            <input id="inpIsNewConnchk" type="checkbox" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Is New
                            Connection</label>
                    </div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Select Is MCO and enter month like 1 to 12."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Is MCO</span> <b class="arrow icon-angle-down"></b>
                    </a>
                    <div style="margin: 7px 0 0 0;" class="">
                        <label for="inpISMCOchk">
                            <input id="inpISMCOchk" type="checkbox" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Is MCO</label>
                        <br />
                        <label id='lblISMCOMonth' style="display: none;">
                            Enter Month</label>
                        <input id="inpISMCO" type="text" class="nav-search-input numbersOnly" maxlength="2"
                            onblur="return CheckMonth(this);" style="width: 150px; margin-top: 7px; display: none;" /></div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Select Is PDCO and enter month like 1 to 12."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Is PDCO</span> <b class="arrow icon-angle-down"></b>
                    </a>
                    <div style="margin: 7px 0 0 0;" class="">
                        <label for="inpIsPDCOchk">
                            <input id="inpIsPDCOchk" type="checkbox" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Is PDCO</label>
                        <br />
                        <label id='lblIsPDCOMonth' style="display: none;">
                            Enter Month</label>
                        <input id="inpIsPDCO" type="text" maxlength="2" class="nav-search-input numbersOnly"
                            onblur="return CheckMonth(this);" style="width: 150px; margin-top: 7px; display: none;" /></div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Enter Meter Phase like 1 or 2 etc upto 7"
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Phase</span> <b class="arrow icon-angle-down"></b>
                    </a>
                    <div style="margin: 7px 0 0 0;" class="">
                        <input id="inpPhase" type="text" maxlength="1" class="nav-search-input numbersOnly"
                            style="width: 150px;" /></div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Enter Meter Rent code like 1 or 2 or 3 etc."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Meter Rent Code</span> <b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;" class="">
                        <input id="inpMeterRentCode" type="text" maxlength="1" class="nav-search-input numbersOnly"
                            style="width: 150px;" /></div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Enter MDI reading like CurrentReading: 0 to 1012252, PreviousReading: 0 to 1000548, MDI Reading: 0 to 88."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>MDI</span> <b class="arrow icon-angle-down"></b>
                    </a>
                    <div style="margin: 7px 0 0 0;" class="">
                        <span>Current Reading</span>
                        <input id="inpCurrReading" type="text" class="nav-search-input numbersOnly" style="width: 150px;" /><br />
                        <span>Previous Reading </span>
                        <input id="inpPreReading" type="text" class="nav-search-input numbersOnly" style="width: 150px;" /><br />
                        <span>MDI Reading </span>
                        <input id="inpMDIReading" type="text" class="nav-search-input numbersOnly" style="width: 150px;" />
                    </div>
                </li>
                <li class="tooltip-info" data-toggle="tooltip" title="Enter personal detals like Name: SARWAN SINGH , Mobile: 9845625648, Address: BHIM SAIN 259-A KUMH, Reckey: A11SS151601K."
                    onmouseover="showToolTip(this);"><a href="javascript:void(0);" class="dropdown-toggle">
                        <i class="icon-th"></i><span>Personal Details</span> <b class="arrow icon-angle-down">
                        </b></a>
                    <div style="margin: 7px 0 0 0;" class="personal">
                        <%-- <span>Email ID:</span>
                        <input id="inpEmail" type="text" class="nav-search-input-1" /><br />--%>
                        <span>Name:</span>
                        <input id="inpName" type="text" class="nav-search-input-1 Alphabets getRecord" /><br />
                        <span>Mobile:</span>
                        <input id="inpMobile" type="text" maxlength="11" class="nav-search-input-1 numbersOnly getRecord" /><br />
                        <span>Address:</span>
                        <textarea id="txtAddress" class="nav-search-input-1 getRecord" style="height: 70px !important;"></textarea>
                        <br />
                        <span>Rec Key</span>
                        <input id="inpRecKey" type="text" class="nav-search-input-1 alphanumeric getRecord" /></div>
                </li>
                <li></li>
            </ul>
            <!--/.nav-list-->
        </div>
        <div id="main-content" class="clearfix">
            <div id="breadcrumbs">
                <%--<ul class="breadcrumb pull-left">
                    <li><i class="icon-home"></i><a id="lnkhome" href="Dashboard.aspx">Home</a> <span
                        class="divider"><i class="icon-angle-right"></i></span></li>
                    <li class="active">Dashboard</li>
                    <li class="active"></li>
                </ul>--%>
                <!--.breadcrumb-->
            </div>
            <div id="page-content" class="clearfix">
                <!----------------------- content area ---------------------->
                <div id="dvFilter" style="margini-top: 5px; height: 0px;">
                    <span id="thingsAttr" class="category_name fr" style="display: none; visibility: hidden;
                        float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                    <span id="filteCategory" class="category_name fr" style="display: none; float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                    <span id="filterCircle" class="category_name fr" style="display: none; float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                    <span id="filterSubDivision" class="category_name fr" style="display: none; float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                    <span id="filterTariff" class="category_name fr" style="display: none; float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                    <span id="filterIsDefaulter" class="category_name fr" style="display: none; float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                    <span id="filterMeterStatus" class="category_name fr" style="display: none; float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                    <span id="fitlerIsNewConn" class="category_name fr" style="display: none; float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                    <span id="filterIsMCO" class="category_name fr" style="display: none; float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                    <span id="filterIsPDCO" class="category_name fr" style="display: none; float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                    <span id="filterFeederCode" class="category_name fr" style="display: none; float: left;">
                        <label>
                            Category Name</label>
                        &nbsp;&nbsp;<strong><a onclick="return CloseFilter(this);" href="javascript:void(0);">×</a></strong></span>
                </div>
                <!---------------  Heading ------------------------------------------->
                <div style="text-align: center; margin-top: 50px;" class="alert-block alert-Msg">
                    <span id="lblTile">Search Consumer Detail</span>
                </div>
                <div style="height: 40px; margin-top: 10px; margin-bottom: 10px">
                    <div>
                        <button id="btnSearchDetail" onclick="return SearchRecordByParameter(2);" type="button"
                            style="display: none;" value="2" class="btn btn-small btn-info no-radius pull-right">
                            Search Detail</button>
                        <button id="btnSearch" style="margin-right: 5px;" onclick="return SearchRecordByParameter(1);"
                            type="button" value="1" class="btn btn-small btn-info no-radius pull-right">
                            Search Summary</button>
                        <button id="btnExport" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius pull-right"
                            style="margin-right: 10px;" type="button">
                            <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                        </button>
                    </div>
                </div>
                <div id="dvSearchLoading" style="display: none; margin-top: 100px; margin-left: 150px;
                    position: fixed;">
                    <img id="img1" style="margin-left: 350px;" src="bootstrap/img/Excloading.png" />
                    <strong>loading....</strong>
                </div>
                <!--------------------   Search Bar ----------------------------------->
                <div class="all-things fl">
                    <span class="pull-left">Results: <span style="color: #efefef;" id="Results">0-0 of 0</span></span>
                    <span class="pull-right">Pages:
                        <div class="span_pageing pull-right">
                            <ul id="paging">
                                <li><a href="javascript:void(0);" id="Prev">&lt;&lt;-Prev</a></li>
                                <span id="PageNumbers">
                                    <li><a href="javascript:void(0);">1</a></li></span>
                                <li><a href="javascript:void(0);" id="Next">Next-&gt;&gt;</a></li>
                            </ul>
                        </div>
                    </span>
                    <div class="clearfix">
                    </div>
                </div>
                <div id="dvContentArea" style="height: 1600px; margin-top: 20px; overflow-y: auto;">
                </div>
                <!----------------------- content area ---------------------->
            </div>
        </div>
        <!---------SHow Bill Details----------------------------------->
        <div id="divBillDetails" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h3 id="H4">
                    <span style="color: #fff;">Bill Details</span><span id="spanMessage" class="pull-right white">Loading
                        will take some time to show billing detail.</span>
                </h3>
            </div>
            <div id="dvBillingLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 102px; position: absolute; z-index: 50px;">
                <img id="img4" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
                <strong>Loading....</strong>
            </div>
            <div class="modal-body" style="height: 305px;">
                <div class="widget-toolbar no-border">
                    <ul id="NavigationBar" class="nav nav-tabs">
                        <li class="active"><a id="lnkBillingDetail" onclick="return ShowConsumerDetailByTab(this);"
                            href="#Billing-Tab" data-toggle="tab">Billing Detail</a> </li>
                        <li class="" style="display: none;"><a id="lnkAmountDetail" onclick="return ShowConsumerDetailByTab(this);"
                            href="#Amount-tab" data-toggle="tab">Amount Detail</a> </li>
                    </ul>
                </div>
                <div id="dvConsumerBillGraphDetail" style="margin-top: 10px;">
                    <div id="dvBillAnaylysisDetail">
                        <iframe id="IfrmBillAnlysis" height="430px" width="717px" style="margin-left: 105px;
                            border: none;"></iframe>
                    </div>
                    <div id="dvHeaderDetail">
                    </div>
                    <div style="margin-top: 50px;">
                        <iframe id="frame" height="500px" width="717px" style="margin-left: 105px; border: none;">
                        </iframe>
                    </div>
                </div>
                <div id="dvOtherDetail" style="margin-top: 30px; display: none;">
                    <div id="dvAmountPaid">
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <a href="javascript:void(0);" class="btn" data-dismiss="modal">Close</a>
            </div>
        </div>
        <!--/#main-content-->
        <div id="dvHiddenValues">
            <!-- Hidden Area -->
            <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnUserCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnCompCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnCycle" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnCircle" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnSubDivision" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnCategory" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnTariff" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnSearchType" ClientIDMode="Static" runat="server" Value="0" />
            <input type="hidden" id="hdnRecKey" value="0" />
        </div>
        <a id="dlink" style="display: none;"></a>
    </div>
    <!--/.fluid-container#main-container-->
    <a href="javascript:void(0);" id="btn-scroll-up" class="btn btn-small btn-inverse"><i
        class="icon-double-angle-up icon-only bigger-110"></i></a>
    <!--basic scripts-->
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script defer="defer" src="themes/js/w8-elements.min.js"></script>
    <script defer="defer" src="themes/js/w8.min.js"></script>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <link href="bootstrap/css/table.css" rel="stylesheet" type="text/css" />
    <!-- Bind Dashboard Data -->
    <script src="Scripts/Dashboard/AdvanceSearch.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            //var pagelocation = window.location.href.split('/')[4];
            if ($('#hdnType').val() == "2") {
                $('#lnkDashBoard').attr('href', 'MDDashboard.aspx');
            }
            else if (($('#hdnType').val() == "4" || $('#hdnType').val() == "5") && $('#hdnCompCode').val() != "102") {
                $('#lnkDashBoard').attr('href', 'SCDashboard.aspx');
            }
            else if ($('#hdnType').val() == "4" && $('#hdnCompCode').val() == "102") {
                $('#lnkDashBoard').attr('href', 'VigilanceDashBoard.aspx');
            }
            //alert($('#hdnType').val());

            var lihtml = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlMD = '<li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li id="lblSubDivisionWiseReceiveUnit"><a class="reports" href="SubdivisionReceiveUnit.aspx"><i class=" icon-user"></i>SubDivision Wise Receive Unit</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlDivision = '<li id="FeederWiseRibTarget"><a class="reports" href="FeederWiseRibTarget.aspx"><i class="icon-hand-right"></i>Feeder Wise Rib Target Beta </a></li><li id="SubStationReading"><a class="reports" href="SubStationReading.aspx"><i class="icon-hand-right"></i>Sub-Station Reading</a></li><li id="ReceiveUnit"><a class="reports" href="FederReading.aspx"><i class="icon-tint"></i>Receive Unit </a></li><li id="FeederMaster"><a class="reports" href="Feeder.aspx"><i class=" icon-user"></i>Feeder</a></li><li id="RIBTarget"><a class="reports" href="RibTarget.aspx"><i class="icon-book"></i> RIB Target</a></li><li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li id="lblSubDivisionWiseReceiveUnit"><a class="reports" href="SubdivisionReceiveUnit.aspx"><i class=" icon-user"></i>SubDivision Wise Receive Unit</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            //var lihtmlSubDivision = '<li id="SubStationReading"><a class="reports" href="SubStationReading.aspx"><i class="icon-hand-right"></i>Sub-Station Reading</a></li><li id="LedgerMaster"><a class="reports" href="Ledger.aspx"><i class="icon-shopping-cart"></i>Ledger</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlSubDivision = '<li id="Feeder"><a class="reports" href="Feeder.aspx"><i class=" icon-user"> </i>Feeder</a></li><li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li><a onclick="ShowPasswordPopup();" href="javascript:void(0);"><i class="icon-lock"></i>Change Password </a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';

            // Remove Welcome Links Based on Roles
            if ($('#hdnType').val() == "3") {
                $('ul#user_menu').html(lihtmlSubDivision);
            }
            else if ($('#hdnType').val() == "2") {
                $('ul#user_menu').html(lihtmlMD);
            }
            // || $('#hdnType').val() == "5"
            else if ($('#hdnType').val() == "4" && $('#hdnCompCode').val() != "102") {
                $('ul#user_menu').html(lihtmlDivision);
            }
            else if ($('#hdnType').val() == "4" && $('#hdnCompCode').val() == "102") {
                $('ul#user_menu').html(lihtml);
            }
            else if ($('#hdnType').val() == "5") {
                $('ul#user_menu').html(lihtml);
            }
        });
        $('.sparkline').each(function () {
            var $box = $(this).closest('.infobox');
            var barColor = !$box.hasClass('infobox-dark') ? $box.css('color') : '#FFF';
            $(this).sparkline('html', { tagValuesAttribute: 'data-values', type: 'bar', barColor: barColor, chartRangeMin: $(this).data('min') || 0 });
        });
        function showToolTip() {
            // Do not remove this
        }
        function CaptionTooltip(data) {
        }
    </script>
    </form>
</body>
</html>
