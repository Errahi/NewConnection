<%@ Page Language="C#" AutoEventWireup="true" CodeFile="viewFeedback.aspx.cs" EnableEventValidation="false" 
    Inherits="viewFeedback" %>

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
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <!--[if IE 7]>
		  <link rel="stylesheet" href="themes/font-awesome/css/font-awesome-ie7.min.css" />
		<![endif]-->
    <!--page specific plugin styles-->
    <link rel="stylesheet" href="themes/css/prettify.css" />
    <!--fonts-->
    
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    
    <style type="text/css">
        
        .highcharts-figure,
.highcharts-data-table table {
    min-width: 320px;
    max-width: 800px;
    margin: 1em auto;
}

.highcharts-data-table table {
    font-family: Verdana, sans-serif;
    border-collapse: collapse;
    border: 1px solid #ebebeb;
    margin: 10px auto;
    text-align: center;
    width: 100%;
    max-width: 500px;
}

.highcharts-data-table caption {
    padding: 1em 0;
    font-size: 1.2em;
    color: #555;
}

.highcharts-data-table th {
    font-weight: 600;
    padding: 0.5em;
}

.highcharts-data-table td,
.highcharts-data-table th,
.highcharts-data-table caption {
    padding: 0.5em;
}

.highcharts-data-table thead tr,
.highcharts-data-table tr:nth-child(even) {
    background: #f8f8f8;
}

.highcharts-data-table tr:hover {
    background: #f1f7ff;
}

input[type="number"] {
    min-width: 50px;
}

    </style>
     <style>        .user_menuNew:after {left: 20px !important;right:auto !important;}
        .user_menuNew li {border-bottom: 1px solid;padding-top: 2px;padding-bottom: 2px;}
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="600">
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
    
    <!--/.page-header-->
        <div class="Dashboard container">
    <div class="row" >
        <div class="col-md-6" style="margin-top: 20px;">
            
            <h1 style="margin-bottom:20px;">
        Consumer Feedback 
    </h1>
            <div class="infobox infobox-green " style="width:80%" >
                        <div class="infobox-icon" style="width:4%">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data" style="text-align:center;width:95%; font-size:16px;">
                            <div class="infobox-content" style="font-size: 20px;line-height: 0px;text-align: left;margin-left: 20px;margin-right: 20px;">
                                <span style="float: left;">Total Disposed Application </span>
                                    <asp:Label ID="lblTotalClosedApplication" runat="server" style=" float: right;" Text=""></asp:Label> 
                            </div>
                        </div>
                    </div>
            <div class="infobox infobox-green " style="width:80%" >
                        <div class="infobox-icon" style="width:4%">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data" style="text-align:center;width:95%; font-size:16px;">
                            <div class="infobox-content" style="font-size: 20px;line-height: 0px;text-align: left;margin-left: 20px;margin-right: 20px;">
                                <span style=" float: left;">Total Feedback </span>
                                    <asp:Label ID="lblTotalFeedback" runat="server" style=" float: right;" Text=""></asp:Label>
                            </div>
                        </div>
                    </div>
            <div class="infobox infobox-green " style="width:80%" >
                        <div class="infobox-icon" style="width:4%">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data" style="text-align:center;width:95%; font-size:16px;">
                            <div class="infobox-content" style="font-size: 20px;line-height: 0px;text-align: left;margin-left: 20px;margin-right: 20px;">
                                <span style=" float: left;">Excellent </span>
                                    <asp:Label ID="lblExcellent" runat="server" style=" float: right;" Text=""></asp:Label> 
                            </div>
                        </div>
                    </div>
            <div class="infobox infobox-green " style="width:80%" >
                        <div class="infobox-icon" style="width:4%">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data" style="text-align:center;width:95%; font-size:16px;">
                            <div class="infobox-content" style="font-size: 20px;line-height: 0px;text-align: left;margin-left: 20px;margin-right: 20px;">
                                <span style=" float: left;">Very Good </span>
                                    <asp:Label ID="lblVeryGood" runat="server" style=" float: right;" Text=""></asp:Label>
                            </div>
                        </div>
                    </div>
            <div class="infobox infobox-green " style="width:80%" >
                        <div class="infobox-icon" style="width:4%">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data" style="text-align:center;width:95%; font-size:16px;">
                            <div class="infobox-content" style="font-size: 20px;line-height: 0px;text-align: left;margin-left: 20px;margin-right: 20px;">
                                <span style=" float: left;">Good </span>
                                    <asp:Label ID="lblGood" runat="server" style=" float: right;" Text=""></asp:Label>
                            </div>
                        </div>
                    </div>
            <div class="infobox infobox-green " style="width:80%" >
                        <div class="infobox-icon" style="width:4%">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data" style="text-align:center;width:95%; font-size:16px;">
                            <div class="infobox-content" style="font-size: 20px;line-height: 0px;text-align: left;margin-left: 20px;margin-right: 20px;">
                                <span style=" float: left;">Average </span>
                                    <asp:Label ID="lblBad" runat="server" style=" float: right;" Text=""></asp:Label>
                            </div>
                        </div>
                    </div>
            <div class="infobox infobox-green " style="width:80%" >
                        <div class="infobox-icon" style="width:4%">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data" style="text-align:center;width:95%; font-size:16px;">
                            <div class="infobox-content" style="font-size: 20px;line-height: 0px;text-align: left;margin-left: 20px;margin-right: 20px;">
                                <span style=" float: left;">Unsatisfactory </span>
                                    <asp:Label ID="lblVeryBad" runat="server" style=" float: right;" Text=""></asp:Label>
                            </div>
                        </div>
                    </div>
        </div>
        <div class="col-md-6">
        
            <figure class="highcharts-figure">
    <div id="container"></div>
    
</figure>
            
        </div>
        
    </div>
            </div>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="https://code.highcharts.com/highcharts.js"></script>
<script src="https://code.highcharts.com/modules/exporting.js"></script>
<script src="https://code.highcharts.com/modules/export-data.js"></script>
<script src="https://code.highcharts.com/modules/accessibility.js"></script>
     <script> 
        
         $(document).ready(function(){
         $.ajax({
                type: "POST",
                url: "GetRecords.asmx/GetPiechartData",
                data: JSON.stringify({}),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: "true",
                cache: "false",
                success: function (result) {
                    // debugger;
                    var strData = eval('(' + result.d + ')');
                    var j = 1;
                    if (strData.length > 0) {

                        var ChartData = strData;
                        Highcharts.chart('container', {
                            chart: {
                                plotBackgroundColor: null,
                                plotBorderWidth: null,
                                plotShadow: false,
                                type: 'pie'
                            },
                            title: {
                                text: 'Consumer Feedback under New Connection Services'
                            },
                            tooltip: {
                                pointFormat: '{series.name}: <b>{point.percentage:.1f}%</b>'
                            },
                            accessibility: {
                                point: {
                                    valueSuffix: '%'
                                }
                            },
                            plotOptions: {
                                pie: {
                                    allowPointSelect: true,
                                    cursor: 'pointer',
                                    dataLabels: {
                                        enabled: true,
                                        format: '<b>{point.name}</b>: {point.percentage:.1f} %'
                                    }
                                }
                            },
                            series: [{
                                name: 'Brands',
                                colorByPoint: true,
                                data: ChartData
                            }]
                        });
                    }
                    else {

                        alert('No Record Found!!!');
                    }

                },
                error: function (xhr, status, error) {
                    alert(error);
                }
            });
            });
   </script>
    </form>
</body>
</html>
