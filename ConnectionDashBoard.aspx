<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ConnectionDashBoard.aspx.cs"
    Inherits="ConnectionDashBoard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" /> 
    <title>MIS  -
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
    <link rel="stylesheet" href="themes/css/w8.minHT.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <%-- <link rel="stylesheet" href="themes/css/w8-skins.min.css" />--%>
    
    <style type="text/css">
        rect {
            width: 120px !important;
            height: 90px !important;
        }

        g {
            width: 120px !important;
            height: 90px !important;
        }

        .ellipses {
            overflow: hidden;
            text-overflow: initial;
            width: 300px;
            word-wrap: break-word;
        }

        .infobox > .infobox-data {
            font-weight: bold;
            font-size: 18px;
            text-align: left;
            line-height: 0px;
        }


        .infobox {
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

            .infobox > .infobox-icon > [class*="icon-"] {
                height: 26px !important;
                padding: 0px !important;
            }
    </style>
    

    <script type="text/javascript">
        //<![CDATA[</span />

        var clicked = false;
        function CheckBrowser() {
            if (clicked == false) {
                //Browser closed
            }
            else {
                //redirected 
                clicked = false;
            }
        }

        function bodyUnload() {

            if (clicked == false)//browser is closed
            {
                var request = GetRequest();

                request.open("POST", "LogOut.aspx", false);
                request.send();

            }
        }
        function GetRequest() {
            var xmlhttp;
            if (window.XMLHttpRequest) {// code for IE7+, Firefox, Chrome, Opera, Safari
                xmlhttp = new XMLHttpRequest();
            }
            else {// code for IE6, IE5
                xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
            }
            return xmlhttp;
        }
    </script>
    <style>       .user_menuNew:after {left: 20px !important;right:auto !important;}
        .user_menuNew li {border-bottom: 1px solid;padding-top: 2px;padding-bottom: 2px;}
    </style>
</head>
<body style="font-family: 'Ubuntu', sans-serif !important;">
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
                    <ul class="nav ace-nav pull-right" >
                        <li><a href="ConnectionDashBoardDH.aspx">Dashboard</a></li>
						
                        <!--<li id="DR" runat="server"><a href="DemandNoticeRollbackWithRemarks.aspx" class="success">Demand Rollback</a></li>
						 -->
						<!-- <li class="user-profile" id="li_Update_Payment" runat="server"><a data-toggle="dropdown" href="javascript:void(0);" class="user-menu dropdown-toggle">
                            <span>Admin Panel</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" style="right:auto;">
							    <li><a class="success" href='DemandNoticeRollbackWithRemarks.aspx'>Demand Rollback</a></li>
                                <li><a class="success" href='demand_payment_update_bulk.aspx'>Demand Payment Update</a></li>
                                <li><a class="success" href="applications_current_status.aspx">Bulk Applications Current Status</a></li>
								<li><a class="success" href="gencsv.aspx">Generate CSV</a></li>
                           </ul>
                       </li>-->
					    <!--pd-->
                        <li class="user-profile" id="li_Update_Payment1" runat="server"><a data-toggle="dropdown" href="javascript:void(0);" class="user-menu dropdown-toggle">
                            <span>Demand Payment Update</span><i class="icon-caret-down"></i></a>
                            <ul class="dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" >
                                <li><a href="ConnectionDashBoardDH.aspx">Dashboard</a></li>
                                <li><a class="success" href="Revised_Cancelled_Application.aspx">Rollback  Application</a> </li>
                                <li><a class="success" href='demand_payment_update_bulk.aspx'>Bulk Demand Payment Update</a></li>
                                <li><a class="success" href="applications_current_status.aspx">Bulk Applications Current Status</a></li>
								<li><a class="success" href="demand_payment_receipt_update_bulk.aspx">Bulk Manually Payment Update </a></li>
                                <li><a class="success" href="Transfer_Subdivision.aspx">Application Transfer </a></li>
                                <li><a class="success" href="change_customer_form_data.aspx">Change Customer Form Data</a></li>
                                <li><a class="success" href="ROL_EOL_BHP_Change.aspx">BHP Change</a></li>
                                <li><a class="success" href="RptApplicationPendingAt.aspx">Application PendingAt</a></li>

                                <li><a class="success" href="feedback_report_rate_wise.aspx">Feedback Report Rate Wise</a></li>
                                <li><a class="success" href="Bulk_Demand_RollBack.aspx">Bulk Demand RollBack </a></li>
                                <li><a class="success" href="Rpt_Transfer_Sub_Division.aspx">Application Transfers Report</a></li>
                                <li><a class="success" href="Rpt_Bulk_Rollback_Demand_Notice.aspx">Demand Notice RollBack Report</a></li>
                                <li><a class="success" href="Rpt_Bulk_Payment_Demand.aspx">Bulk Manually Payment Report</a></li>
                                <li><a class="success" href="Rpt_RevisedApplicationRollBack.aspx">Revised Application  Report</a></li>
                                <li><a class="success" href="Rpt_BHP_EOLROL.aspx">BHP Change Mis Report</a></li>
                                <li><a class="success" href="RevisedCancelledApplication.aspx">Revised Application</a></li>



                           </ul>
                       </li>
                        <!--pd-->
					   
                        <li class=" user-profile"><a data-toggle="dropdown" href="javascript:void(0);" class="user-menu dropdown-toggle">
                            <span id="">Performance Report</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" >
                                <li id="li_Performance" style="display: none;"><a class="success" id="APerformance" href='PerformanceReportNewConnection.aspx'>Performance Report</a></li>
                                <li><a href="RptHEPCPerformanceReportNewConnection.aspx" class="success" id="ancRptScoreHEPC">HEPC Performance Report</a></li>
                                <li><a href="RptSaralStatus.aspx" class="success" id="ancRptSARALScore">Saral Score </a></li>
                                <li id="li_Sc" runat="server"  ><a href="RptPerformanceScoreNewConnection.aspx" class="success" id="ancRptScore">Performance Score Report</a></li>
                                <li id="li_ACRReport" runat="server"><a href="PendingconnectionCategoryandAgewise.aspx" >Category & Age Wise Pendency <span id="Span10" runat="server"></span></a></li>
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
                                 <li id="li_OfflinePay" runat="server"><a href="RptAppWiseOfflinePaymentwithRemarks.aspx" class="success" id="a2">Offline Payment Report</a></li>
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
						 <li id="liNDC" runat="server">
                          
                              <a href="NPRApplications.aspx">NPR Applications <span id="Span18" runat="server"></span></a>
                        </li>
						  <li id="LiRos" runat="server">
                          
                              <a href="ROSApplications.aspx">Refund Of Security Applications <span id="Span16" runat="server"></span></a>
                        </li>
						
<li id="li_ITax1" runat="server" ><a href="ITConDetails.aspx" style="color: #FFF; 
                        text-align: right;">Report Under Section 194Q<span id="Span15" runat="server">
                        </span></a></li>
                        <%--<li><a class="success" id="a3" href='PerformanceReportNewConnection.aspx?Type=DSS'
                            style="display: none;">DSS Performance Report </a></li>
                        <li id="li_SaralScore" ><a class="success" id="a6" href='RptSaralStatus.aspx'>Saral Score</a>
                        </li>--%>

                        <li id="li_PDCOC" runat="server" style=""><a href="RptListofPDCOConsumers.aspx" style="color: #FFF; 
                        text-align: right;">Surcharge Waiver Scheme<span id="Span6" runat="server">
                        </span></a></li>

                        <li id="li_ITax" runat="server" style="display: none;"><a href="ITConDetails.aspx" style="color: #FFF; 
                        text-align: right;">Report Under Section 194Q<span id="Span4" runat="server">
                        </span></a></li>


                        <li id="li_HERCdetails" runat="server" style="display: none;"><a href="hercapplicationdetails.aspx" style="color: #FFF; 
                        text-align: right;">HERC Application Details<span id="Span5" runat="server">
                        </span></a></li>


                        <%--<li id="li_ACR" style="display: none;"><a class="success" id="a66" href='PerformanceReportNewConnectionWithLoadType.aspx'>ACR Report</a>
                        </li>
                        <li id="RptRTS" style="display: none;"><a class="success" id="a669" href='RptTotalApplicationDetailWithRtsTimeline.aspx'>RTS Report</a>
                        </li>

                         

                        <li id="li_SearchApplication" style="display: none;"><a class="success" id="" href='SearchApplication.aspx'>Search Application</a>
                        </li>
                        <li id="li_FinalApproved" style="display: none;"><a class="success" id="a5" href='RptRefundChargesForAdmin.aspx'>Payment Refund Report</a>
                        </li>
                        <li id="li_EnergyEfficentBHPWise" style="display: none;"><a class="success" id="a15" href="RptEnergyEfficentBHPPayment.aspx">BHP Wise Payment</a>
                        </li>
                        <li id="li_APOffline" style="display: none;"><a class="success" id="a16" href="RptAPOfflineConnection.aspx">AP Offline Applications</a>
                        </li>--%>
                        <%--<li style="display: none;" id="liPaymentRedund"><a href="PaymentRefund.aspx" class="success"
                            id="aRefundPayment">Refund Payment</a></li>--%>
                        <li><a class="success" id="aTransferSubdivision" href='TransferSubdivison.aspx' style="display: none;">Sub-Divison Transfer Module</a></li>
                        
                        <li id="li_ApplicationDetailReportCom" runat="server"><a class="success" id="" href='RptTotalApplicationDetailNewConnectioncom.aspx'>Application Detail Report</a>
                        </li>
                        <%--<li id="li_Total" ><a class="success" id="ATotal" href='RptTotalApplicationDetailNewConnection.aspx'>
                        Total Application Report</a></li>--%>
                        
                        <li style="display: none;"><a id="RptHEPCPerformance" href="RptHEPCPerformanceReportNewConnection.aspx">HEPC Performance Report<span id="Span9"
                            runat="server"> </span></a></li>
                        <li id="li_PerformanceCGM" style="display: none;"><a class="success" id="A7" href='PerformanceReportNewConnectionForCGM.aspx'>Performance Report</a></li>
                        <li style="display: none;"><a href="javascript:void(0);" class="success" id="OverallSummary"
                            onclick="return ShowOverallSummary();">Overall Summary</a> </li>
                        <li><a href="RevisedCancelledApplication.aspx" class="success" id="aRevisedApplication"
                            style="display: none;">Application Revival Module</a></li>
                        <li style="display: none;"><a href="HTConnectionGraph.aspx" class="success" id="ancChart">Chart</a></li>
                        <li style="display: none;"><a class="success" id="ConnectionStatus" href="NewConnectionStatusRpt.aspx">New-Connection Report </a></li>
                        
                        <li style="display: none;"><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px; text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a></li>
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
            <asp:HiddenField ID="hdnDBConID" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hndSessionCode" ClientIDMode="Static" runat="server" />
            <!-- End Hidden Area -->
        </div>
        <div class="hr hr32 hr-dotted">
        </div>
        <div style="border: 3px dotted; margin: 10px 0px 10px 0px;">
            <!-------------------------------- Filters --------------------------------------->
            <table id="Table1" class="table table-bordered table-condensed">
                <tr>
                    <td colspan="9"></td>

                </tr>
                <tr class="success">
                    <td class="bolder" style="padding-top: 10px !important;">Circle
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlCircleNew" ClientIDMode="Static" onchange="return BindDivisionByCircleIDNew();"
                            runat="server" class="btn-mini btn-info Circle" Style="width: 150px;">
                        </asp:DropDownList>
                    </td>
                    <td class="bolder" style="padding-top: 10px !important;">Division
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlDivisionNew" ClientIDMode="Static" onchange="return BindSubDivisionByDivisionIDNew();"
                            runat="server" class="btn-mini btn-info Division" Style="width: 150px;">
                        </asp:DropDownList>
                    </td>
                    <td class="bolder" style="padding-top: 10px !important;">SubDivision
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlSubDivisionNew" ClientIDMode="Static" runat="server" class="btn-mini btn-info SubDivision"
                            Style="width: 150px;">
                        </asp:DropDownList>
                    </td>
                    <td class="bolder" style="padding-top: 10px !important;">Category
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
                            <option value="Saubhagya">Saubhagya</option>
                            <option value="ECS">Electric Charging Station</option>
                        </select>
                    </td>
                    <td>
                        <%-- <input type="button" class="btn btn-success pull-right" style="font-weight: bold;
                        width: 120px;" id="btnClearFields" value="Reset Filters" onclick="return ClearFields();" />--%>
                    </td>
                </tr>
                <tr class="success">
                    <td class="bolder" style="padding-top: 10px !important;">Agency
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
                    <td class="bolder" style="padding-top: 10px !important;">Type of Supply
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
                    <td class="bolder" style="padding-top: 10px !important;">From Date
                    </td>
                    <td>
                        <input type="text" id="txtConnFromDate" placeholder="dd-mm-yyyy" readonly="readonly"
                            class="datepicker startdate nav-search-input-1" style="width: 150px;" />
                    </td>
                    <td class="bolder" style="padding-top: 10px !important;">To Date
                    </td>
                    <td>
                        <input type="text" id="txtConnToDate" placeholder="dd-mm-yyyy" readonly="readonly"
                            class="datepicker EndDate nav-search-input-1" style="width: 150px;" />
                    </td>
                    <td>
                        <input type="button" class="btn btn-success pull-right" style="font-weight: bold; width: 120px;"
                            id="btnFilter" value="Filter Record" onclick="return CheckValidation();" />
                    </td>
                </tr>
                <%--            <tr>
                <td colspan="9">
                    <table cellpadding="2" cellspacing="2" style="margin-left: 30px; border-width: 2px;">
                        <tr>
                            <td style="margin-left: 2px; border: 1px solid black;">
                                <b><span type="1" class="btn-mini btn-info" onclick="return MISConnectionDetails(1);"
                                    style="width: 97%; float: left; font-size: 18px; cursor: pointer;">Nos. of connections
                                    released </span></b>
                            </td>
                            <td style="margin-left: 2px; border: 1px solid black;">
                                <b><span type="6" class="btn-mini btn-info" onclick="return MISConnectionDetails(6);"
                                    style="width: 97%; float: left; font-size: 18px; cursor: pointer;">Over Due Pending
                                    Application</span></b>
                            </td>
                            <td style="margin-left: 2px; border: 1px solid black;">
                                <b><span type="2" class="btn-mini btn-info" onclick="return MISConnectionDetails(2);"
                                    style="width: 97%; float: left; font-size: 18px; cursor: pointer;">Nos. of applications
                                    cancelled</span></b>
                            </td>
                            <td style="margin-left: 2px; border: 1px solid black;">
                                <b><span type="5" class="btn-mini btn-info" onclick="return MISConnectionDetails(5);"
                                    style="width: 97%; float: left; font-size: 18px; cursor: pointer;">Cancelled Paid
                                    Applications</span></b>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>--%>
            </table>
        </div>
        <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;">
            <div style="margin: 175px 0 0 705px;">
                <img id="imgLoader" src="bootstrap/img/processing.gif" />
                <strong>loading....</strong>
            </div>
        </div>
        <div class="row-fluid">
            <%-- <h1 style="text-align: center;">
            New Connection Module</h1>--%>
            <div>
                <table style="width: 100%;">
                    <tbody>
                        <tr>
                            <td style="width: 70%;">
                                <h1 style="text-align: center; font-weight: bold; font-family: 'Ubuntu', sans-serif !important;">New Connection Module</h1>
                            </td>
                            <td style="width: 15%; display: none;">
                                <a href="HTConnectionGraph.aspx" class="btn-mini btn-info Circle" style="float: right; margin-right: 30px; font-size: 16px; font-weight: bold; text-decoration: none;">Show Dashboard</a>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="9" id="td_SearchApplicationForProcessing" style="">
                                <table style="width: 100%;">
                                    <tbody>
                                        <tr>
                                            <td style="width: 10%;"></td>
                                            <td style="width: 14%;">
                                                <h3 style="text-align: center; font-size: 18px; font-family: 'Ubuntu', sans-serif !important; font-weight: bold;">Process Application</h3>
                                            </td>
                                            <td style="width: 15%;">
                                                <input type="text" id="txtApplicationNumber" style="height: 20px; margin-top: 15px; width: 80%"
                                                    title="Enter Application Number..." placeholder="Enter Application Number...">
                                            </td>
                                            <td style="width: 8%;">
                                                <a class="btn-mini btn-info Circle" style="margin-right: 20px; font-size: 18px; font-weight: bold; text-decoration: none; cursor: pointer;"
                                                    onclick="return SearchApplication();" title="click here to search application">Search</a>
                                            </td>
                                            <td style="width: 10%;"></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <%--<div class="span6 infobox-container">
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
                    <div  type="0" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="Span4" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span style="width: 79%; float: left;">Total Application Received </span>
                                <span id="spanTotalConnections" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div onclick="HTConnection(this);" type="100" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="HEPCCount" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="100"  style="width: 79%; float: left;">
                                    Total Applications from HEPC</span>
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
                                <span type="102" style="width: 79%; float: left;">
                                    Total Pending Application </span>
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
                                <span type="103" style="width: 79%; float: left;">
                                    Total Pending AP Application </span>
                                <span id="spanPendingAP" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div onclick="HTConnection(this);" type="106" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="Span11" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="106"  style="width: 79%; float: left;">
                                    Unresolved Observation By Consumer </span>
                                <span id="spnReviveObservationSendToConsumer" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>


                </div>
            </div>
        </div>--%>
            <div class="span3 infobox-container">
            </div>
            <div class="span7 infobox-container">
                <div class="widget-box">
                    <div class="widget-headerComplete">
                        <h4>
                            <i class="icon-unlock orange"></i><span style="font-weight: bold; font-family: 'Ubuntu', sans-serif !important;">Applications - Under Process</span>
                        </h4>
                        <div class="widget-toolbar">
                            <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                            </a>
                        </div>
                    </div>
					 <!-- for ROC mohit -->
                     <div type="1102" id="div1102" runat="server" visible="false" class="infobox infobox-green" onclick="return HTConnection(this);" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="20" style="width: 79%; float: left;">Applications For Rejections</span><span id="spnRefferForDeletion"
                                    style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <!-- for ROC end -->
                    <div type="20" class="infobox infobox-green" onclick="return HTConnection(this);" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-list"></i>
                        </div>
                        <div class="infobox-data">
                            <div class="infobox-content">
                                <span type="20" style="width: 79%; float: left;">Payment Pending Applications</span><span id="spnPendingConnectionAtConsumerlevel"
                                    style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                     <div onclick="HTConnection(this);" type="1" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="MeterCount_saral" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="1" style="width: 79%; float: left;">Saral Mapping </span>
                                <%--  <a id="A1" style="text-decoration:none;color:Black;" data-toggle="tooltip"  type="1" href="javascript:void(0);">New Applications for completeness</a>--%>
                                <span id="spanPendingConnections_saral" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div onclick="HTConnection(this);" type="1101" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="MeterCount" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="1101" style="width: 79%; float: left;">New Applications for completeness </span>
                                <%--  <a id="A1" style="text-decoration:none;color:Black;" data-toggle="tooltip"  type="1" href="javascript:void(0);">New Applications for completeness</a>--%>
                                <span id="spanPendingConnections" style="width: 20%; float: right;">0</span>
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
                                <span type="101" style="width: 79%; float: left;">Observation Send to Consumer </span><span id="spanOberservationSend" style="width: 20%; float: right;">0</span>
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
                                <span type="105" style="width: 79%; float: left;">Observation Resolved By Consumers </span><span id="spnObservationResolved" style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                    </div>
                    <div onclick="HTConnection(this);" type="106" class="infobox infobox-green" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-dashboard infobox-small"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="Span11" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="106" style="width: 79%; float: left;">Unresolved Observation By Consumer </span>
                                <span id="spnReviveObservationSendToConsumer" style="width: 20%; float: right;">0</span>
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
                                <span type="2" style="width: 79%; float: left;">Site verification </span><span id="spanSiteVisit" style="width: 20%; float: right;">0</span>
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
                                <span type="3" style="width: 79%; float: left;">Sanction of load & Estimate</span><span id="spanLoadSanctioned" style="width: 20%; float: right;">0</span>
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
                                <span type="4" style="width: 79%; float: left;">Issue of Demand Notice </span><span id="spanIssueDemandNotice" style="width: 20%; float: right;">0</span>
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
                    <div type="6" onclick="return HTConnection(this);" class="infobox infobox-red" onmouseover="CaptionTooltip(this);"
                        style="display: none;">
                        <div class="infobox-icon">
                            <i class="icon-user"></i>
                        </div>
                        <div class="infobox-data">
                            <span id="DisConnectedDefaulter" class="infobox-data-number"></span>
                            <div class="infobox-content">
                                <span type="6" style="width: 79%; float: left;">CEI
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

                     <div type="107" onclick="return HTConnection(this);" class="infobox infobox-red" onmouseover="CaptionTooltip(this);">
                        <div class="infobox-icon">
                            <i class="icon-user"></i>
                        </div>
                       <div class="infobox-data">
                            <div class="infobox-content">
                                <span style="width: 79%; float: left;">Application Outside RTS Timeline </span><span id="spanRTSConnect"
                                    style="width: 20%; float: right;">0</span>
                            </div>
                        </div>
                     </div>

                </div>
            </div>
            <div class="span3 infobox-container">
            </div>
            <%--  <div class="vspw8">
        </div>--%>
            <asp:Label Style="text-align: center" ID="Label1" runat="server" Text="Label" Font-Bold="True"
                Visible="false" Width="98%" Font-Overline="False" BorderStyle="Groove"></asp:Label>
        </div>


        <!-- Welcome Box -->

        <div aria-hidden="false" aria-labelledby="myModalLabel" role="dialog" tabindex="-1"
            class="modal fade in" style="width: 650px; left: 69%; top: 20%; bottom: 10%; height: 200px; display: none;"
            id="dvConfirmBox1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="btn btn-xs btn-danger pull-right" data-dismiss="modal"
                            aria-hidden="true">
                            X</button>
                        <h2 style="color: White; font-size: 18px;" class="modal-title" id="H1"></h2>
                    </div>
                    <div style="height: 200px; overflow-y: auto; margin-top: 0px; width: 600px;" class="modal-body"
                        id="dvpaymnet">
                        <h4 class="modal-title" style="color: red; text-align: center; font-size: 20px;">कृपया ध्यान दें / Kind Attention</h4>
                    </div>
                    <div class="modal-body" style="font-size: 16px;">
                        <p style="text-align: center!important; color: green !important"></p>
                        <br />

                        <table style="width: 100%; float: left; text-align: left;">
                            <tbody>
                                <th style="color: Red; text-align: center; font-size: x-large">Kind Attention
                        
                                </th>
                                <tr>
                                    <td style="font-size: larger">1. For any technical queries please call on 9812000505
                                    </td>
                                </tr>
                                <tr>
                                    <td style="font-size: larger"></td>
                                </tr>




                            </tbody>
                        </table>
                        <div style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;"
                            id="dvFinalSaveLoading">
                            <div style="margin: 154px 0 0 -400px">
                                <img src="bootstrap/img/activity.gif" id="img4">
                                <strong>saving....</strong>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>


        <div id="dvConfirmBox" class="modal fade in" role="dialog" style="display: none;" aria-hidden="false">
            <div class="modal-dialog">

                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal">×</button>
                        <h4 class="modal-title" style="color: red; text-align: center; font-size: 20px;">कृपया ध्यान दें / Kind Attention</h4>
                    </div>
                    <div class="modal-body" style="font-size: 16px;">
                        <table border="1" width="100%" cellpadding="5">
                            <tr>
                                <th width="30%">Payment Type </th>
                                <th>Procedure</th>
                            </tr>
                            <tr>
                                <td>Debit Card / Credit Card /  Net Banking </td>
                                <td>Automatically refund by System after 3 days of application cancellation</td>
                                <tr>
                                    <td>CSC / Neft – RTGS </td>
                                    <td>Refund to be processed by field office.</td>
                                </tr>
                            </tr>
                            <tr>
                                <td>Double or Multiple Payment </td>
                                <td>Refund to be processed by field office after ascertaining the remittance from the Finance wing as per existing Nigam instructions</td>

                            </tr>
                        </table>

                        <p style="text-align: left!important; color: black !important">
                            <ul>
                                <li>Additional and Demand notice payment automatically refund by system activated from 18 Dec 2019.</li>
                            </ul>
                        </p>


                        <p style="text-align: left!important; color: black !important">
                            <ul>
                                <li>The information wrt refund processed by the field  may be supplied to O/o SE / IT for uploading same against the application on the New Connection Portal.</li>
                            </ul>
                        </p>
                         <%--pd--%>
                        <p style="font-weight:200;">This is regarding the extension of load of AP connections which are applied for the load below 10 BHP.</p>
                        <p>In this regard, the request for extension of Load may be send to SE/IT after verifying the followings:-</p>
                        <p style="text-align: left!important;">
                            
                            <ul>
                                <li style="color: red !important;">Field office may verify that the applicant is eligible for extension of load as per sales circular D-36/2023.</li>
                                <li style="color: red !important;">Field office may verify that applicant has deposited the initial payment against the final load as per Nigam instructions.</li>
                            </ul>
                        </p>
                        <%--pd--%>
						
						  <p style="text-align: left!important;">Temp. Flood Connection Payment- Go to Payment Pending Applications-- Select Application--Click on Submit.. Payment for this application has been submitted automatically & same as submit for Demand Notice Payment at Compliance of Demand Notice
                            
                        </p>
						
						<%--pd--%>
                        <p style="text-align: left!important;">VDS Scheme:- If there is no demand notice Payment then please issue zero demand notice for null payment. We will update zero demand notice from the head office.
                           
                        </p>
                        <%--pd--%>
                     	
						 <p style="text-align: left!important; color: black !important">
					    	It is advised that Consent Money (Rs. 30000/-) for AP applications should be received under other payment option.
						</p>
                        <p style="text-align: left!important; color: black !important">
						If you have any query and complaint regarding New Connection Portal, Please contact to Mr. Kuldeep (JSE) on mobile number 7988583961 or Email at onlineportalsupport@dhbvn.org.in.
						</p>
						 <p style="text-align: left!important; color: black !important">
						If you have any query and complaint regarding non energy Payment & Refund, Please contact to Mr. Ugershain Kaswan (JSE) on mobile number 9992049200 or Email at onlinepaymentsupport@dhbvn.org.in.
						</p>
						
                        <br />
                        <%-- <p style="text-align: center!important; color: green !important">For any technical queries please call on 9812000505.</p>
                        <br />
                        <p style="text-align: center!important; color: black !important">Please click here to check <a href="Refund module user manual.pdf" target="_blank" style="color: Blue; text-decoration: underline;">Refund Process User Manual</a></p>
                        <br />
                        <p style="text-align: center!important; color: black !important">Please click here to check <a href="PPT for payment reports.pdf" target="_blank" style="color: Blue; margin-left: 2px; text-decoration: underline;">How to use payment reports on DHBVN portal ?</a></p>
                        <br />
                        <p style="text-align: center!important; color: black !important">Please click here to check <span style="margin-left: 0px;"><a href="Applications Detail Report.pdf" target="_blank" style="color: Blue; margin-left: 2px; text-decoration: underline;">How to use application detail report ?</a></span></p>--%>
                    </div>

                </div>
            </div>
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
                        <td colspan="2"></td>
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
                                <th>Sr.NO
                                </th>
                                <th>E-Form No.
                                </th>
                                <th>Name
                                </th>
                                <th>Father Name
                                </th>
                                <th>Phone Number
                                </th>
                                <th>Permanent Address
                                </th>
                                <th>Load
                                </th>
                                <th>Conn.Type
                                </th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr class='success'>
                                <td>1
                                </td>
                                <td>
                                    <a href="ConnectionDashBoardDetail.aspx">A11-09-101</a>
                                </td>
                                <td>Anuj Agnihothri
                                </td>
                                <td>Test
                                </td>
                                <td>90412345678
                                </td>
                                <td>Test Address
                                </td>
                                <td>20 KW
                                </td>
                                <td>LT
                                </td>
                                <td>21/10/2015
                                </td>
                            </tr>
                            <tr class='danger'>
                                <td>2
                                </td>
                                <td>
                                    <a href="ConnectionDashBoardDetail.aspx">A13 09-102</a>
                                </td>
                                <td>R Thakur
                                </td>
                                <td>Test
                                </td>
                                <td>90412345678
                                </td>
                                <td>Test Address
                                </td>
                                <td>20 KW
                                </td>
                                <td>LT
                                </td>
                                <td>21/10/2015
                                </td>
                            </tr>
                            <tr class='success'>
                                <td>3
                                </td>
                                <td>
                                    <a href="ConnectionDashBoardDetail.aspx">A15-09-101</a>
                                </td>
                                <td>Ankur Sharma
                                </td>
                                <td>Test
                                </td>
                                <td>90412345678
                                </td>
                                <td>Test Address
                                </td>
                                <td>20 KW
                                </td>
                                <td>LT
                                </td>
                                <td>21/10/2015
                                </td>
                            </tr>
                            <tr class='danger'>
                                <td>4
                                </td>
                                <td>A11-09-104
                                </td>
                                <td>Test name2
                                </td>
                                <td>Test
                                </td>
                                <td>90412345678
                                </td>
                                <td>Test Address
                                </td>
                                <td>20 KW
                                </td>
                                <td>LT
                                </td>
                                <td>21/10/2015
                                </td>
                            </tr>
                            <tr class='success'>
                                <td>5
                                </td>
                                <td>
                                    <a href="ConnectionDashBoardDetail.aspx">L11-09-101</a>
                                </td>
                                <td>Test Agnihothri
                                </td>
                                <td>Test
                                </td>
                                <td>90412345678
                                </td>
                                <td>Test Address
                                </td>
                                <td>20 KW
                                </td>
                                <td>LT
                                </td>
                                <td>21/10/2015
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
                        style="vertical-align: top; float: right; margin-right: 50px; display: none;"
                        type="button">
                        <span>Download txt file for refund payment</span>
                    </button>
                    <button id="demandpayment" onclick="return gettxtfiledemand();" class="btn btn-small btn-success no-radius"
                        style="vertical-align: top; float: right; margin-right: 50px; display: none;"
                        type="button">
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
                <div id="dvMISCancelConnection" style="margin-bottom: 10px; width: 1112px !important; margin-top: 50px; position: absolute;">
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
                <div id="dvHTSearchLoader" style="display: none; margin-left: 110px; margin-bottom: 10px; margin-top: 4px; position: absolute;">
                    <img style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
                    <strong>loading....</strong>
                </div>
                <table id="tblSearchConneciton" class="table table-bordered table-condensed">
                    <tr class="success">
                        <td class="bolder">Select From Date :
                        </td>
                        <td>
                            <input type="text" id="txtFromDate" readonly="readonly" class="datepicker nav-search-input-1"
                                placeholder="DD-MM-YYYY" />
                        </td>
                        <td class="bolder">Select To Date :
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
                <div id="dvASLoader" style="display: none; margin-left: 110px; margin-bottom: 10px; margin-top: 4px; position: absolute;">
                    <img style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
                    <strong>loading....</strong>
                </div>
                <table id="tblFilter" class="table table-bordered table-condensed">
                    <tr class="success">
                        <td class="bolder">Circle :
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlCircle" ClientIDMode="Static" onchange="return BindDivisionByCircleID();"
                                runat="server" class="btn-info Circle" Style="width: 120px;">
                            </asp:DropDownList>
                        </td>
                        <td class="bolder">Division :
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlDivision" ClientIDMode="Static" onchange="return BindSubDivisionByDivisionID();"
                                runat="server" class="btn-info Division" Style="width: 120px;">
                            </asp:DropDownList>
                        </td>
                        <td class="bolder">Sub-Division :
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlSubDivision" ClientIDMode="Static" runat="server" class="btn-info SubDivision"
                                Style="width: 120px;">
                            </asp:DropDownList>
                        </td>
                        <td class="bolder">Category :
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
                        <td class="bolder">Votlage :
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
                        <td class="bolder">From Load :
                        </td>
                        <td>
                            <input type="text" id="txtFromLoad" class="nav-search-input-1" placeholder="enter load" />
                        </td>
                        <td class="bolder">To Load :
                        </td>
                        <td>
                            <input type="text" id="txtToLoad" class="nav-search-input-1" placeholder="enter load" />
                        </td>
                        <td colspan="2"></td>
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
            aria-labelledby="myModalLabel" aria-hidden="false" style="display: none; width: 805px; left: 57%">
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
                            <td>Enter Current Password
                            </td>
                            <td>
                                <input type="password" id="inpCurrentPwd" class="input-large form-control" maxlength="30"
                                    placeholder="enter current password" onblur="return EncryptOldPwd(this);" style='height: 26px' /><span
                                        class="red">*</span>
                            </td>
                            <td colspan="2"></td>
                        </tr>
                        <tr>
                            <td>Enter New Password
                            </td>
                            <td>
                                <input type="password" id="inpNewPwd" class="input-large form-control" maxlength="10"
                                    placeholder="enter new password" onblur="return EncryptNewPwd(this);" style='height: 26px' /><span
                                        class="red">*</span>
                            </td>
                            <td>Confirm New Password
                            </td>
                            <td>
                                <input type="password" id="inpConfirmPwd" class="input-large form-control" maxlength="10"
                                    placeholder="confirm new password" onblur="return EncryptConfirmPwd(this);" style='height: 26px' /><span
                                        class="red">*</span>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <label class="red" style="display: none;" id="lblErrorMessage">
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
		
		 <div id="dvloginhistory" class="modal hide fade in" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="false" style="display: none; width: 805px; left: 57%">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h3 id="H4">
                    <i class="icon-list"></i><span style="color: #fff;">Login History</span>
                </h3>
            </div>
            <div class="modal-body">
                <center>
				<asp:GridView runat="server" ID="GridView1"  AutoGenerateColumns="false"
HeaderStyle-BackColor="#7779AF" HeaderStyle-ForeColor="White" DataKeyNames="IP">
<Columns>

<asp:BoundField DataField="UserName" HeaderText="UserName" />
<asp:BoundField DataField="Discription" HeaderText="Discription" />
<asp:BoundField DataField="LoginDate" HeaderText="LoginDate" />
<asp:BoundField DataField="IP" HeaderText="IP" />
<asp:TemplateField>
<ItemTemplate>
<a href ='<%#"https://ipinfo.io/"+DataBinder.Eval(Container.DataItem,"IP") %>' Target="_blank">Geo Location</a>
</ItemTemplate>
</asp:TemplateField>
</Columns>
</asp:GridView>
 
               </center>
               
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
        <script src="Scripts/Dashboard/ConnectionDashboard.js?v=123" type="text/javascript"></script>
        <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
        <script type="text/javascript" src="https://www.google.com/jsapi"></script>
        <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
        <script src="Scripts/aes.js"></script>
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
                $("#txtConnFromDate").datepicker().datepicker("setDate", new Date());
                $("#txtConnToDate").datepicker().datepicker("setDate", new Date());
                //            $('#txtConnFromDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
                //            $('#txtConnToDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });


                //            $("#txtConnFromDate").datepicker().datepicker("setDate", new Date());

                //            $("#txtConnToDate").datepicker().datepicker("setDate", new Date());

                if ($('#hdnType').val() == "3" || $('#hdnType').val() == "5") {
                    $("#liPaymentRedund").show();
                }
                else {
                    $("#liPaymentRedund").hide();
                }

                if (parseInt($("#hdnCircleCode").val()) < 111 && ($('#hdnType').val() == "3" || $('#hdnType').val() == "5" || $('#hdnType').val() == "2")) {
                    $("#li_RefundChargesNewConnection").show();
                }
                else {
                    $("#li_RefundChargesNewConnection").hide();
                }


                //if ($('#hdnType').val() == "3" || $('#hdnType').val() == "5" || $('#hdnType').val() == "2" || $('#hdnType').val() == "15") {
                //    $("#li_Total").show();
                //}
                //else {
                //    $("#li_Total").hide();
                //}

                if ($('#hdnType').val() == "15") {

                    $("#li_PerformanceCGM").show();
                    $("#li_Performance").hide();
                }

                else {

                    $("#li_Performance").show();
                    $("#li_PerformanceCGM").hide();
                }



                if ($('#hdnType').val() == "2") {
                    $("#td_downloadrefundfile").show();
                }

                else {
                    $("#td_downloadrefundfile").hide();
                }



                var lihtml = "<li><a onclick='ShowhistoryPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Login History </a></li><li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
                var lihtmlMD = "<li><a onclick='ShowhistoryPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Login History </a></li><li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
                var lihtmlDivision = "<li><a onclick='ShowhistoryPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Login History </a></li><li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
                var lihtmlSubDivision = "<li><a onclick='ShowhistoryPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Login History </a></li><li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";

                // Remove Welcome Links Based on Roles
                if ($('#hdnType').val() == "3") {
                    $('ul#user_menu').html(lihtmlSubDivision);
                    $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                    $('#btnSearchConnection').hide();
                }
                else if ($('#hdnType').val() == "2" || $('#hdnType').val() == "15" || $('#hdnType').val() == "25" || $('#hdnType').val() == "26" || $('#hdnType').val() == "26") {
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

            //Show Tooltip
            function CaptionTooltip(data) {
                $(data).tooltip('show');
            }

            function UpdatePassword() {
                if ($('#inpCurrentPwd').val() == "") {
                    $('#lblErrorMessage').html('Please enter current passowrd.');
                    $('#lblErrorMessage').show();
                    $('#inpCurrentPwd').focus();
                }
                else if ($('#inpNewPwd').val() == "") {
                    $('#inpNewPwd').focus();
                    $('#lblErrorMessage').html('Please enter new passowrd.');
                    $('#lblErrorMessage').show();
                }
                else if ($('#inpNewPwd').val().length < 6) {
                    $('#inpNewPwd').val('');
                    $('#inpNewPwd').focus();
                    $('#lblErrorMessage').html('New password must be atleast 6 characters containg with alphanumeric and one special character.');
                    $('#lblErrorMessage').show();
                }
                else if ($('#inpConfirmPwd').val() == "") {
                    $('#inpConfirmPwd').focus();
                    $('#lblErrorMessage').html('Please enter confirm passowrd.');
                    $('#lblErrorMessage').show();
                }
                else if ($('#inpConfirmPwd').val().length < 6) {
                    $('#inpConfirmPwd').val('');
                    $('#inpConfirmPwd').focus();
                    $('#lblErrorMessage').html('Confirm password must be atleast 6 characters containg with alphanumeric and one special character.');
                    $('#lblErrorMessage').show();
                }
                else if ($('#inpConfirmPwd').val() != $('#inpNewPwd').val()) {
                    $('#inpConfirmPwd').val('');
                    $('#inpConfirmPwd').focus();
                    $('#lblErrorMessage').html('Confirm password did not match with new password. Re-Enter confirm password');
                    $('#lblErrorMessage').show();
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
                                $('#lblErrorMessage').html('Current password entered did not match in our record. Please try again');
                                $('#lblErrorMessage').show();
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


            function EncryptOldPwd(data) {
                if ($(data).val() != "") {
                    var Password = $(data).val();
                    $('#lblErrorMessage').hide();
                    $('#lblErrorMessage').html('');
                    if (Password.length > 0) {
                        $.ajax({
                            type: 'Post',
                            url: 'ConnectionDashboard.aspx/hashpassword',
                            contentType: "application/json;",
                            dataType: "json",
                            data: JSON.stringify({ Password: Password }),
                            asyn: false,
                            success: function (result) {
                                var strData = result.d;
                                $("#inpCurrentPwd").val(strData);

                            }
                        });
                    }
                }
            }


            function EncryptNewPwd(data) {
                var strNewPwd = $(data).val();
                var regx = /^(?=.*[A-Za-z])(?=.*\d)(?=.*[$@$!%*#?&_])[A-Za-z\d$@$!%*#?&_]{6,}$/;
                if ($(data).val() != "") {
                    if (!strNewPwd.match(regx)) {
                        $('#lblErrorMessage').html('New password must be atleast 6 characters containg with alphanumeric and one special character');
                        $('#lblErrorMessage').show();
                        $('#inpNewPwd').val('');
                        $('#inpNewPwd').focus();
                    }
                    else {
                        var Password = $(data).val();
                        $('#lblErrorMessage').hide();
                        $('#lblErrorMessage').html('');
                        if (Password.length > 0) {
                            $.ajax({
                                type: 'Post',
                                url: 'ConnectionDashboard.aspx/hashpassword',
                                contentType: "application/json;",
                                dataType: "json",
                                data: JSON.stringify({ Password: Password }),
                                asyn: false,
                                success: function (result) {
                                    var strData = result.d;
                                    $("#inpNewPwd").val(strData);
                                }
                            });
                        }
                    }

                }

            }


            function EncryptConfirmPwd(data) {
                if ($(data).val() != "") {
                    var strConfirmPwd = $(data).val();
                    var regx = /^(?=.*[A-Za-z])(?=.*\d)(?=.*[$@$!%*#?&_])[A-Za-z\d$@$!%*#?&_]{6,}$/;
                    if (!strConfirmPwd.match(regx)) {
                        $('#lblErrorMessage').html('Confirm password must be atleast 6 characters containg with alphanumeric and one special character');
                        $('#lblErrorMessage').show();
                        $('#inpConfirmPwd').val('');
                        $('#inpConfirmPwd').focus();
                    }

                    else {
                        var Password = $(data).val();
                        $('#lblErrorMessage').hide();
                        $('#lblErrorMessage').html('');
                        if (Password.length > 0) {
                            $.ajax({
                                type: 'Post',
                                url: 'ConnectionDashboard.aspx/hashpassword',
                                contentType: "application/json;",
                                dataType: "json",
                                data: JSON.stringify({ Password: Password }),
                                asyn: false,
                                success: function (result) {
                                    var strData = result.d;
                                    $("#inpConfirmPwd").val(strData);
                                }
                            });
                        }
                    }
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
			
			function ShowhistoryPopup() {
            $('#dvloginhistory').modal('show');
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
