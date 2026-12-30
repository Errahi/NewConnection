<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="DashBoard.aspx.cs" Inherits="DashBoard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script>
        (function (i, s, o, g, r, a, m) {
            i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
                (i[r].q = i[r].q || []).push(arguments)
            }, i[r].l = 1 * new Date(); a = s.createElement(o), m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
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
    </style>
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnUserCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleId" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionId" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionId" ClientIDMode="Static" runat="server" />
        <input type="hidden" id="hdnPopUpShowHide" value="0" />
        <input type="hidden" id="hdnRecKey" value="0" />
        <!-- End Hidden Area -->
    </div>
    <div class="row-fluid">
        <!--PAGE CONTENT BEGINS HERE-->
        <div class="btn-group-justified">
            <div class="btn btn-group success">
                <button id="btnData" type="button" onclick="UpdateDataDateWiseDetail(7)" class="btn btn-mini btn-danger no-radius"
                    onmouseover="CaptionTooltip(this);" data-toggle="tooltip" data-placement="top"
                    title="It shows the detail of uploaded data.">
                    Updated Data
                </button>
                <button id="btnShowDetail" type="button" class="btn btn-mini btn-danger no-radius" onmouseover="CaptionTooltip(this);"
                    data-toggle="tooltip" data-placement="bottom" title="It shows the detail of number of Consumer/New Connection/PDCO in hierarchical structure.">
                    Consumer Chart
                </button>
                <a id="lnkDefaulterList" onclick="return DefaulterListDetail();" class="btn btn-mini btn-danger no-radius"
                    style="text-decoration: none; cursor: pointer;">Defaulter List</a>
                <a id="lnkDefaulterSummary" onclick="return DefaulterSummaryDetail();" class="btn btn-mini btn-danger no-radius"
                    style="text-decoration: none; cursor: pointer;">Defaulter Summary</a> &nbsp;&nbsp; 
                <a id="lnkDefaulterMonthWise" onclick="return MonthWiseDefaulterListDetail();" class="btn btn-mini btn-danger no-radius"
                    style="text-decoration: none; cursor: pointer;">Age Wise Defaulter</a> &nbsp;&nbsp;
                <a id="lnkUnitBilled" href="ShowReport.aspx?RType=MWBU" class="btn btn-mini btn-danger no-radius"
                    style="text-decoration: none; cursor: pointer;">Unit Billed</a>
                <a id="lnkGroupWiseUnitBilled" href="ShowReport.aspx?RType=GPWUB" class="btn btn-mini btn-danger no-radius"
                    style="text-decoration: none; cursor: pointer;">Group Wise Unit Billed</a>
                <a id="lnkMeterWiseDetail" onclick="return NewMeterWiseDetail();" class="btn btn-mini btn-danger no-radius"
                    style="text-decoration: none; cursor: pointer;">Meter Wise Detail</a>
                <button id="btnConsumerSummary" type="button" onclick="return ConsumerNumberSummary();" class="btn btn-mini btn-danger no-radius"
                    style="text-decoration: none; cursor: pointer;">
                    Consumer Summary</button>
                <button id="btnMMCSummary" type="button" onclick="return MMCSummary();" class="btn btn-mini btn-danger no-radius"
                    style="text-decoration: none; cursor: pointer;">
                    MMC Summary</button>
                <a id="btnHighConsumption"  onclick="HighCOnsumtionDateWiseDetail()" class="btn btn-mini btn-danger pull-left no-radius"
                    style="text-decoration: none; cursor: pointer; margin-left: 48px;">High Consumption</a>
            </div>
        </div>
    </div>
    <div class="space-6">
    </div>
    <!--/.page-header-->
    <div class="row-fluid">
        <!--PAGE CONTENT BEGINS HERE-->
        <div style="" class="alert alert-block alert-success filterData">
            <div class="row-fluid">
                <div class="">
                    <div class="span1">
                        <!-------------------------Circle DropDown ---------------------------------->
                        <label style="display: none;" id="lblddlCircle" class="inline visible-circle">
                            <span style="color: #585858;" class="lbl">Circle: </span>
                        </label>
                    </div>
                    <div class="span2">
                        <asp:DropDownList ID="ddlCircle" ClientIDMode="Static" Style="width: 120px; margin: 0 !important;"
                            runat="server">
                        </asp:DropDownList>
                    </div>
                    <div class="span1">
                        <!------------------------Division DropDown List----------------------------------->
                        <label style="display: none;" id="lblddlDivision" class="inline visible-circle">
                            <span style="color: #585858;" class="lbl">Division: </span>
                        </label>
                    </div>
                    <div class="span2">
                        <asp:DropDownList ID="ddlDivision" ClientIDMode="Static" Style="width: 110px; margin: 0 !important;"
                            runat="server">
                        </asp:DropDownList>
                    </div>
                    <div class="span2">
                        <!------------------------------Sub Division DropDown List-------------------------------------->
                        <label id="lblddlSubDivision" class="inline visible-circle">
                            <span style="color: #585858;" class="lbl">Sub Division: </span>
                        </label>
                    </div>
                    <div class=" span2">
                        <asp:DropDownList ID="ddlSubDivision" ClientIDMode="Static" Style="width: 150px; margin: 0 !important;"
                            runat="server">
                        </asp:DropDownList>
                        <!------------------------------Cycle DropDown List-------------------------------------->
                    </div>
                    <%-- <div class="span2">
                        <asp:DropDownList ID="ddlViewType" ClientIDMode="Static" Style="width: 125px;
                            margin-left: 25px !important;" runat="server">
                            <asp:ListItem Text="Ledger Wise" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Feeder Wise" Value="2"></asp:ListItem>
                        </asp:DropDownList>
                    </div>--%>
                </div>
            </div>
            <div class="space-6">
            </div>
            <div class="row-fluid">
                <div class="">
                    <div class="span1">
                        <label id="LabelCycle" class="inline visible-circle">
                            <span style="color: #585858;" class="lbl">Cycle: </span>
                        </label>
                    </div>
                    <div class="span2">
                        <asp:DropDownList ID="ddlCycle" ClientIDMode="Static" Style="width: 120px; margin: 0 !important;"
                            runat="server">
                            <asp:ListItem Text="Current Cycle" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Previous Cycle" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Last Previous Cycle" Value="3"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <!------------------------------Category DropDown List-------------------------------------->
                    <div class="span1">
                        <label id="Label2" class="inline visible-circle">
                            <span style="color: #585858;" class="lbl">Category: </span>
                        </label>
                    </div>
                    <div class="span2">
                        <asp:DropDownList ID="ddlCategoryMain" AutoPostBack="true" ClientIDMode="Static"
                            Style="width: 112px; margin: 0 !important;" runat="server" OnSelectedIndexChanged="ddlCategoryMain_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>
                    <!------------------------------Group DropDown List-------------------------------------->
                    <div class="span2">
                        <label id="Label1" class="inline visible-circle">
                            <span style="color: #585858;" class="lbl">Group: </span>
                        </label>
                    </div>
                    <div class="span2">
                        <asp:DropDownList ID="ddlGroupMain" ClientIDMode="Static" Style="width: 110px; margin: 0 !important;"
                            runat="server">
                        </asp:DropDownList>
                    </div>
                    <div class="">
                        <!------------------------------------------------------------------------>
                        <asp:Button ID="btn" ClientIDMode="Static" class="btn btn-small btn-danger no-radius icon-share-alt pull-right"
                            Text="View" runat="server" OnClick="btn_Click" />
                        <%-- <a id="btnView" onclick="BindSubDivision()" class="btn btn-small btn-danger no-radius">
                            <i class="icon-share-alt"></i>View</a> &nbsp;--%>
                        <input type="hidden" clientidmode="Static" runat="server" id="hdnSearchType" value="0" />
                        <input type="hidden" clientidmode="Static" runat="server" id="hdnStartDate" />
                        <input type="hidden" clientidmode="Static" runat="server" id="hdnLastdate" />
                    </div>
                </div>
            </div>
        </div>
        <div class="space-6">
        </div>
        <div class="row-fluid">
            <div class="span7 infobox-container">
                <div class="widget-box" style="height: 100%">
                    <div class="widget-header">
                        <h4>
                            <i class="icon-signal "></i>Summary || <a style='margin-left: 10px; cursor: pointer;'
                                onclick="MCOPDCODateWiseDetail(7)" onmouseover="CaptionTooltip(this);" data-toggle="tooltip"
                                data-placement="top" title="Showing consumers detail whose meter had been replaced with in specified MCO dates.">MCO DateWise</a> || <a style='margin-left: 10px; cursor: pointer;' onclick="MCOPDCODateWiseDetail(8)"
                                    onmouseover="CaptionTooltip(this);" data-toggle="tooltip" data-placement="top"
                                    title="Showing consumers detail whose meter had been replaced with in specified PDCO dates.">PDCO DateWise</a>|| <a href="LedgerSummerReport.aspx" style='margin-left: 5px; cursor: pointer;'
                                        onmouseover="CaptionTooltip(this);" data-toggle="tooltip" data-placement="top"
                                        title="Showing the date wise ledger report in a differnt manner.">Mini Ledger</a>
                        </h4>
                        <div class="widget-toolbar">
                            <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                            </a>
                        </div>
                        <div class="widget-toolbar no-border">
                        </div>
                    </div>
                    <div class="widget-body" style="margin-top: 20px; margin-bottom: 20px;">
                        <div onclick="SHowDetail(1)" class="infobox infobox-green" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="top" title="New connections in current cycle + All connections excluding PDCO. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-dashboard"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="MeterCount" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    New/Total Conn.
                                </div>
                            </div>
                            <%--<div id="LastNewMeter" class="badge badge-success">
                            </div>--%>
                        </div>
                        <%-- <div onclick="SHowDetail(2)" class="infobox infobox-blue" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="top" title="Net SOP / Bill Units excluding AP unmetered. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-comments-alt"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="AdvicesCount" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    Average Unit Cost</div>
                            </div>
                            <div id="LastAverage" class="badge badge-success">
                                % <i class="icon-arrow-up"></i>
                            </div>
                        </div>--%>
                        <div onclick="SHowDetail(3)" class="infobox infobox-pink" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="top" title="Total number of PDCO. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-list-alt"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="PDCOOrder" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    PDCO Effect
                                </div>
                            </div>
                            <%--<div id="LastPDCOOrder" class="badge badge-success">
                                %</div>--%>
                        </div>
                        <div onclick="SHowDetail(4)" class="infobox infobox-red" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="bottom" title="It shows the meter changed for the current billing cycle data.">
                            <div class="infobox-icon">
                                <i class="icon-list"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="MCOCount" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    MCO Effect
                                </div>
                            </div>
                            <%--<div id="LastMCOOrder" class="badge badge-success">
                                %</div>--%>
                        </div>
                        <div onclick="SHowDetail(19)" class="infobox infobox-red" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="bottom" title="It shows the number of connected defaulter. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-user"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="ConnectedDefaulter" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    Conn. Defaulter
                                </div>
                            </div>
                        </div>
                        <div onclick="SHowDetail(20)" class="infobox infobox-orange2" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="bottom" title="It shows the connected defaulter amount in lakh. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-briefcase"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="ConnectedDefaultingAmt" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    Conn. Deft. Amt
                                </div>
                            </div>
                        </div>
                        <div onclick="SHowDetail(21)" class="infobox infobox-red" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="bottom" title="It shows the number of disconnected defaulter. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-user"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="DisConnectedDefaulter" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    DisConn. Defaulter
                                </div>
                            </div>
                        </div>
                        <div onclick="SHowDetail(22)" class="infobox infobox-orange2" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="bottom" title="It shows the dis-connected defaulter amount in lakh. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-briefcase"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="DisConnectedDefaulterAmt" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    DisConn.Deft. Amt
                                </div>
                            </div>
                        </div>
                        <div onclick="SHowDetail(6)" class="infobox infobox-red" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="bottom" title="Number of defaulter including first time PDCO. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-user"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="NoofDefaulterCOunt" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    Total Defaulters
                                </div>
                            </div>
                        </div>
                        <div onclick="SHowDetail(5)" class="infobox infobox-orange2" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="bottom" title="Total defaulting amount including first time PDCO. Defaulters Amount= ArrearSOP + ArrearFSA + ArrearSurCharge + ArrearMCT. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-briefcase"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="DefaulterAmount" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    Total Deft. Amount
                                </div>
                            </div>
                            <%--<div id="LastDefaulterAmt" class="badge badge-success">
                                % <i class="icon-arrow-up"></i>
                            </div>--%>
                        </div>
                        <div onclick="SHowDetail(23)" class="infobox infobox-red" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="bottom" title="It shows the number of RAPDRP defaulter. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-user"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="RAPDRPDefaulter" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    RAPDRP Deft.
                                </div>
                            </div>
                        </div>
                        <div onclick="SHowDetail(24)" class="infobox infobox-orange2" onmouseover="CaptionTooltip(this);"
                            data-toggle="tooltip" data-placement="bottom" title="It shows the RAPDRP defaulter amount in lakh. Click here to see details.">
                            <div class="infobox-icon">
                                <i class="icon-briefcase"></i>
                            </div>
                            <div class="infobox-data">
                                <span id="RAPDRPDefAmount" class="infobox-data-number"></span>
                                <div class="infobox-content">
                                    RAPDRP Deft. Amt
                                </div>
                            </div>
                        </div>
                        <div class="infobox infobox-red" onmouseover="CaptionTooltip(this);" data-toggle="tooltip"
                            data-placement="bottom" title="">
                        </div>
                    </div>
                </div>
                <div class="spw8-6">
                </div>
            </div>
            <div class="vspw8">
            </div>
            <div class="span5">
                <div class="widget-box" style="height: 100%;">
                    <div class="widget-header" onmouseover="CaptionTooltip(this);" data-toggle="tooltip"
                        data-placement="top" title="Showing the list of consumers as per meter status with their last reading date.">
                        <h5>
                            <i class="icon-signal"></i>Meter Wise Detail <span id="lblNoOfConsumer" style="font-weight: bold; font-size: 12px;"
                                runat="server"></span>
                        </h5>
                        <div class="widget-toolbar">
                            <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                            </a>
                        </div>
                        <div class="widget-toolbar no-border">
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="widget-main" style="padding: 0px 0px 0 0px;">
                            <div style="float: left">
                                <a id="A1" onclick="return MeterWiseDetail();" style="text-decoration: none; cursor: pointer; margin-right: 30px;">Meter Wise Detail</a>
                            </div>
                            <div>
                                <a id="lnkGetMeterStatusReport" class="pull-right" onclick="return MeterDetailBYCategory();"
                                    style="text-decoration: none; cursor: pointer; margin-right: 30px;" onmouseover="CaptionTooltip(this);"
                                    data-toggle="tooltip" data-placement="top" title="Showing all the meter status summary.">Meter Status Report</a>
                            </div>
                            <div style="clear: both;">
                            </div>
                            <div style="width: 100%; height: 100%" id="piechart-placeholder">
                            </div>
                        </div>
                    </div>
                    <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
                </div>
                <!--/widget-box-->
            </div>
        </div>
        <!--/row-->
        <div class="hr hr32 hr-dotted">
        </div>
        <div class="row-fluid">
            <div class="span7">
                <div class="widget-box" style="height: 100%;">
                    <div class="widget-header">
                        <h4>
                            <i class="icon-signal"></i>Cycle Wise Defaulter Comparision
                        </h4>
                        <div class="widget-toolbar">
                            <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                            </a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="widget-main padding-4">
                            <div id="sales-charts">
                            </div>
                        </div>
                        <!--/widget-main-->
                    </div>
                    <!--/widget-body-->
                </div>
                <!--/widget-box-->
            </div>
            <div class="span5">
                <div class="widget-box">
                    <div class="widget-header">
                        <h4>
                            <i class="icon-star orange"></i>Exception List&nbsp;||&nbsp;<a id="loadWiseExcepList"
                                href="javascript:void(0);">Load Wise Except. List</a>||&nbsp;<a onclick="return ExceptionListDetail();"
                                    id="linkExceptionListDetail" href="javascript:void(0);">Except. Detail</a>
                        </h4>
                        <div class="widget-toolbar">
                            <a href="javascript:void(0);" data-action="collapse"><i class="icon-chevron-up"></i>
                            </a>
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="widget-main no-padding">
                            <table id="tblExceptionList" class="table table-bordered table-condensed table-striped">
                                <thead>
                                    <tr>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Category
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Count
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Category
                                        </th>
                                        <th>
                                            <i class="icon-caret-right blue"></i>Count
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr class="warning">
                                        <td>
                                            <a href="javascript:void(0);" id="1" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Premises Locked for>1 Year where meter status = N and Previousreading date _ current date>365 .">Premises Locked for>1 Year</a>
                                        </td>
                                        <td>
                                            <small><s class="red"></s></small><b title="1" id="PremissesYear" class="green">0</b>
                                        </td>
                                        <td>
                                            <a href="javascript:void(0);" id="2" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="N Locked where meter status = N or L.">N Locked </a>
                                        </td>
                                        <td>
                                            <b title="2" id="RepeatedMCO" class="green">N.A</b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a href="javascript:void(0);" id="3" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Defective Meter>6 Months where Meter status=D and dateofdefect-currentdate>6 months.">Defective Meter>6 Months</a>
                                        </td>
                                        <td>
                                            <small><s class="red"></s></small><b title="3" id="DefectiveMeterMonth" class="green">0</b>
                                        </td>
                                        <td>
                                            <a href="javascript:void(0);" id="4" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="PDCO>1 Year whose connection disconnected greater then one year.">PDCO>1 Year</a>
                                        </td>
                                        <td>
                                            <small><s class="red"></s></small><b title="4" id="LastYearPDCO" class="green">N.A</b>
                                        </td>
                                    </tr>
                                    <tr class="warning">
                                        <td>
                                            <a href="javascript:void(0);" id="5" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Consumer who had less consumption than previous 6 bills average.">Low Average Consumption</a>
                                        </td>
                                        <td>
                                            <b title="5" id="LowAverageCon" class="green">N.A</b>
                                        </td>
                                        <td>
                                            <a href="javascript:void(0);" id="6" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Consumers billed on average based on advice posted.">Advice Average</a>
                                        </td>
                                        <td>
                                            <b title="6" id="ExpAdviceAverage" class="green">N.A</b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a href="javascript:void(0);" id="7" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Consumers havinbg bill units=0.">Nill Consumption</a>
                                        </td>
                                        <td>
                                            <b title="7" id="NillConsumption" class="green">N.A</b>
                                        </td>
                                        <td>
                                            <a href="javascript:void(0);" id="8" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Consumer billed on MMC basis.">MMC</a>
                                        </td>
                                        <td>
                                            <b title="8" id="ExpMMC" class="green">N.A</b>
                                        </td>
                                    </tr>
                                    <tr class="warning">
                                        <td>
                                            <a href="javascript:void(0);" id="9" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Consumers having -10% +10% consumption from their last bill.">Similar Consumption</a>
                                        </td>
                                        <td>
                                            <b title="9" id="EqualAverageCon" class="green">N.A</b>
                                        </td>
                                        <td>
                                            <a href="javascript:void(0);" id="10" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Consumers billed on their load basis.">Load Basis</a>
                                        </td>
                                        <td>
                                            <b title="10" id="ExpLoadBasis" class="green">N.A</b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a href="javascript:void(0);" id="11" class="lbladdAcc exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Showing consumer account without Address.">Acc without Address </a>
                                        </td>
                                        <td>
                                            <b title="11" id="AddressWithoutAccount" class="green">N.A</b>
                                        </td>
                                        <td>
                                            <a href="javascript:void(0);" id="17" class="lbladdAcc exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Feeder Code Not Match in Master Feeder.">Feeder Code Not Match</a>
                                        </td>
                                        <td>
                                            <b title="17" id="FeederNotMatch" class="green">N.A</b>
                                        </td>
                                        <%-- <td>
                                            <a href="javascript:void(0);" id="12" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Showing consumer account withpout Feeder.">
                                                Acc without Feeder </a>
                                        </td>
                                        <td>
                                            <b title="12" id="FeederWithoutAccount" class="green">N.A</b>
                                        </td>--%>
                                    </tr>
                                    <tr class="warning">
                                        <td>
                                            <a href="javascript:void(0);" id="13" class="lbladdAcc exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Consumers who has paid but had not paid full amount.">Partial Payment</a>
                                        </td>
                                        <td>
                                            <b title="13" id="PartialPayment" class="green">N.A</b>
                                        </td>
                                        <td>
                                            <a href="javascript:void(0);" id="14" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Assumption of reading errros.">Data Entry Errors Assumptions</a>
                                        </td>
                                        <td>
                                            <b title="14" id="DataEntryErrors" class="green">N.A</b>
                                        </td>
                                    </tr>
                                    <tr class="danger">
                                        <td>
                                            <a href="javascript:void(0);" id="15" class="lbladdAcc exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Consumer having Net Amount is in negative.">Negative Billed</a>
                                        </td>
                                        <td>
                                            <b title="15" id="NegativeBilled" class="green">N.A</b>
                                        </td>
                                        <td>
                                            <a href="javascript:void(0);" id="16" class="lblcat exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Consumer having duplicate account number.">Duplicate Acc. No</a>
                                        </td>
                                        <td>
                                            <b title="16" id="DuplicateAccountNo" class="green">N.A</b>
                                        </td>
                                    </tr>
                                    <%--<tr class="warning">
                                        <td>
                                            <a href="javascript:void(0);" id="17" class="lbladdAcc exception" onmouseover="CaptionTooltip(this);"
                                                data-toggle="tooltip" data-placement="bottom" title="Feeder Code Not Match in Master Feeder.">
                                                Feeder Code Not Match</a>
                                        </td>
                                        <td>
                                            <b title="17" id="FeederNotMatch" class="green">N.A</b>
                                        </td>
                                        <td>
                                        </td>
                                        <td>
                                        </td>
                                    </tr>--%>
                                </tbody>
                            </table>
                        </div>
                        <!--/widget-main-->
                    </div>
                    <!--/widget-body-->
                </div>
            </div>
        </div>
        <div class="hr hr32 hr-dotted">
        </div>
        <div class="row-fluid">
            <div class="span7">
                <div class="widget-box" id="recent-box">
                    <div class="widget-header">
                        <h4 onmouseover="CaptionTooltip(this);" data-toggle="tooltip" data-placement="bottom"
                            title="Showing the defaulters Category Wise.">
                            <i class="icon-rss orange"></i>Defaulter List
                        </h4>
                        <div class="widget-toolbar no-border">
                            <a style="width: 30px;" onclick="SettingPopup()" class="btn btn-mini btn-warning"
                                onmouseover="CaptionTooltip(this);" data-toggle="tooltip" data-placement="bottom"
                                title="Click for various defaulting setting."><i class="icon-cog"></i></a>
                        </div>
                        <div class="widget-toolbar no-border">
                            <ul class="nav nav-tabs" id="recent-tab">
                                <li><a data-toggle="tab" onclick="BindDefaulterList(1)" href="#task-tab">DS</a>
                                </li>
                                <li><a data-toggle="tab" onclick="BindDefaulterList(2)" href="#NDStask-tab">NDS</a>
                                </li>
                                <li><a data-toggle="tab" onclick="BindDefaulterList(3)" href="#member-tab">AP</a>
                                </li>
                                <li><a data-toggle="tab" onclick="BindDefaulterList(4)" href="#comment-tab">LT</a>
                                </li>
                                <li><a data-toggle="tab" onclick="BindDefaulterList(5)" href="#comment-tab">WW/SL</a>
                                </li>
                            </ul>
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="widget-main padding-4">
                            <div class="tab-content padding-8">
                                <div id="task-tab" class="tab-pane active">
                                    <table style="display: none;" id="sortablelist" class="table table-bordered table-condensed table-hover">
                                        <thead>
                                            <tr>
                                                <th width="18%">
                                                    <i class="icon-caret-right blue"></i>Account No.
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Name
                                                </th>
                                                <th width="35%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Address
                                                </th>
                                                <th width="19%">
                                                    <i class="icon-caret-right blue"></i>Bill Amount
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Paid Date
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="DefaulterDt">
                                        </tbody>
                                    </table>
                                    <%--  <div class="hr hr-double hr8">
                                    </div>--%>
                                </div>
                                <div id="NDStask-tab" class="tab-pane active">
                                    <table style="display: none;" id="DefaulterListNDS" class="table table-bordered table-condensed table-hover">
                                        <thead>
                                            <tr>
                                                <th width="18%">
                                                    <i class="icon-caret-right blue"></i>Account No.
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Name
                                                </th>
                                                <th width="35%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Address
                                                </th>
                                                <th width="19%">
                                                    <i class="icon-caret-right blue"></i>Bill Amount
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Paid Date
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="DefaulterDtNDS">
                                        </tbody>
                                    </table>
                                    <%--  <div class="hr hr-double hr8">
                                    </div>--%>
                                </div>
                                <div id="member-tab" class="tab-pane">
                                    <table class="table table-bordered table-condensed table-hover">
                                        <thead>
                                            <tr>
                                                <th width="18%">
                                                    <i class="icon-caret-right blue"></i>Account No.
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Name
                                                </th>
                                                <th width="35%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Address
                                                </th>
                                                <th width="19%">
                                                    <i class="icon-caret-right blue"></i>Bill Amount
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Paid Date
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="DefaulterDtAP">
                                        </tbody>
                                    </table>
                                    <%-- <div class="hr hr-double hr8">
                                    </div>--%>
                                </div>
                                <!--member-tab-->
                                <div id="comment-tab" class="tab-pane">
                                    <table class="table table-bordered table-condensed table-hover">
                                        <thead>
                                            <tr>
                                                <th width="26%">
                                                    <i class="icon-caret-right blue"></i>Account No.
                                                </th>
                                                <th width="19%">
                                                    <i class="icon-caret-right blue"></i>Name
                                                </th>
                                                <th width="30%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Address
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Bill Amount
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Paid Date
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="DefaulterDtLT">
                                        </tbody>
                                    </table>
                                    <%--  <div class="hr hr-double hr8">
                                    </div>--%>
                                </div>
                                <div id="WWSLtask-tab" class="tab-pane">
                                    <table id="tblDefaulterDtSL" class="table table-bordered table-condensed table-hover">
                                        <thead>
                                            <tr>
                                                <th width="26%">
                                                    <i class="icon-caret-right blue"></i>Account No.
                                                </th>
                                                <th width="19%">
                                                    <i class="icon-caret-right blue"></i>Name
                                                </th>
                                                <th width="30%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Address
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Bill Amount
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Paid Date
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="DefaulterDtSL">
                                        </tbody>
                                    </table>
                                    <%--  <div class="hr hr-double hr8">
                                    </div>--%>
                                </div>
                                <%-- <div class="hr hr-double hr8">
                                </div>--%>
                            </div>
                        </div>
                        <!--/widget-main-->
                    </div>
                    <!--/widget-body-->
                </div>
                <!--/widget-box-->
            </div>
            <!--/span-->
            <div class="span5">
                <div class="widget-box">
                    <div class="widget-header" style="display: block;">
                        <h4>
                            <i class="icon-comment blue"></i>Work Assigned &nbsp; || <a href="javascript:void(0);"
                                id="lnkAssignWork">Assign</a>
                        </h4>
                    </div>
                    <div class="widget-body dialogs" style="height: 288px;">
                        <div class="widget-main no-padding">
                            <div class="">
                                <div class="itemdiv dialogdiv">
                                    <div id="dvLiveLoader" style="display: none; margin-left: -184px; margin-bottom: 10px; margin-top: 91px; position: absolute;">
                                        <img id="img3" style="margin-left: 350px;" src="bootstrap/img/Dashloader.gif" />
                                        <strong>loading....</strong>
                                    </div>
                                    <div id="workAssignedDetail" class="body" style="background-color: #DFF0D8; margin-left: 0px; !important">
                                        <!-- Work Assigned Detail -->
                                    </div>
                                </div>
                            </div>
                            <%--  <div class="form-actions input-append">
                                 <button type="button" class="btn btn-small btn-info no-radius" onclick="return GetAllNotificationDetail(5);">
                                    <i class="icon-share-alt"></i><span class="hidden-phone">See All Notifications</span>
                                </button>
                            </div>--%>
                        </div>
                        <!--/widget-main-->
                    </div>
                    <!--/widget-body-->
                </div>
                <!--/widget-box-->
                <!--/span-->
            </div>
            <!--/row-->
            <!--PAGE CONTENT ENDS HERE-->
        </div>
        <!--Main Icon Summary CLick Details-->
        <div id="myModal" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4 id="myModalLabel" class="smaller white" style="text-align: left;">
                    <i class="icon-edit"></i><span style="color: #fff;"></span>
                </h4>
            </div>
            <div class="modal-body" style="height: 380px;">
                <table style="width: 100%" class="table table-bordered table-condensed">
                    <tr>
                        <td>Select Category
                        </td>
                        <td>
                            <select onchange="SHowDetail(0);" style="width: 150px;" id="ddlCat">
                                <option value="0">Select All Category</option>
                                <option value="1">DS</option>
                                <option value="2">NDS</option>
                                <option value="3">AP</option>
                                <option value="4">LT</option>
                                <option value="5">WW/SL</option>
                                <option value="6">HT</option>
                            </select>
                            <input type="hidden" id="hdnRoleType" value="0" />
                        </td>
                        <td>From Month
                        </td>
                        <td>
                            <input style="width: 50px !important" maxlength="2" class="nav-search-input Month"
                                type="text" id="inpFromMonth" />
                        </td>
                        <td>To Month
                        </td>
                        <td>
                            <input style="width: 50px !important" maxlength="2" class="nav-search-input Month"
                                type="text" id="inpToMonth" />
                        </td>
                        <td colspan="2"></td>
                    </tr>
                    <tr>
                        <td>From Load
                        </td>
                        <td>
                            <input style="width: 50px !important" maxlength="9" class="nav-search-input one-digits decimalnumbersOnly"
                                type="text" id="inpFromLoad" />
                        </td>
                        <td>To Load
                        </td>
                        <td>
                            <input style="width: 50px !important" maxlength="9" class="nav-search-input one-digits decimalnumbersOnly"
                                type="text" id="inpToLoad" />
                        </td>
                        <td>From Unit
                        </td>
                        <td>
                            <input style="width: 50px !important" maxlength="9" class="nav-search-input NumbersOnly"
                                type="text" id="txtFromUnit" />
                        </td>
                        <td>To Unit
                        </td>
                        <td>
                            <input style="width: 50px !important" maxlength="9" class="nav-search-input NumbersOnly"
                                type="text" id="txtToUnit" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="6"></td>
                        <td>
                            <button id="btnViewDetail" onclick="SHowDetail(0);" class="btn btn-small btn-danger no-radius"
                                type="button">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View</span>
                            </button>
                        </td>
                        <td>
                            <button id="btnExport" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                                type="button">
                                <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                            </button>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="10">
                            <div id="dvModalLoading" style="display: none; margin-top: 5px; margin-left: 94px;">
                                <img id="img1" style="margin-left: 350px;" src="bootstrap/img/Excloading.png" />
                                <strong>loading....</strong>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="10" id="tblModalDetail">
                            <%--<table id="tblNewMerterDt" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr.
                                        </th>
                                        <th>
                                            Rec Key.
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Address
                                        </th>
                                        <th>
                                            Load
                                        </th>
                                        <th>
                                            Bill Unit
                                        </th>
                                        <th>
                                            Total
                                        </th>
                                        <th>
                                            Date of Con
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbbodyNewMeter">
                                </tbody>
                            </table>
                            <table id="tblAverageUnit" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr.
                                        </th>
                                        <th>
                                            Category
                                        </th>
                                        <th>
                                            Curr.SOP
                                        </th>
                                        <th>
                                            Current FSA
                                        </th>
                                        <th>
                                            Bill Unit
                                        </th>
                                        <th>
                                            Average(SOP+FSA/BillUnit)
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tblAverage">
                                </tbody>
                            </table>
                            <table id="tblPDCODt" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr.
                                        </th>
                                        <th>
                                            Rec. Key
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Address
                                        </th>
                                        <th>
                                            Conn
                                        </th>
                                        <th>
                                            Bill Unit
                                        </th>
                                        <th>
                                            Total
                                        </th>
                                        <th>
                                            Date of PDCO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbodyPDCODt">
                                </tbody>
                            </table>
                            <table id="tblMCOdt" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr.
                                        </th>
                                        <th>
                                            Rec.Key
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Address
                                        </th>
                                        <th>
                                            Load
                                        </th>
                                        <th>
                                            MCO Units
                                        </th>
                                        <th>
                                            Total
                                        </th>
                                        <th>
                                            Date of MCO
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbodyMCO">
                                </tbody>
                            </table>
                            <table id="tblDefaulter" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr. No.
                                        </th>
                                        <th>
                                            Category
                                        </th>
                                        <th>
                                            Current Amount
                                        </th>
                                        <th>
                                            Previous Amount
                                        </th>
                                        <th>
                                            Current Defaulter
                                        </th>
                                        <th>
                                            Previous Defaulter
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbodyDefaulter">
                                </tbody>
                            </table>
                            <table id="tblNumberOfDefaulter" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr. No.
                                        </th>
                                        <th>
                                            Category
                                        </th>
                                        <th>
                                            Current Amount
                                        </th>
                                        <th>
                                            Previous Amount
                                        </th>
                                        <th>
                                            Current Defaulter
                                        </th>
                                        <th>
                                            Previous Defaulter
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbodyNoOfDefaulter">
                                </tbody>
                            </table>
                            <table id="tblDefectMeter" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr. No.
                                        </th>
                                        <th>
                                            Rec. Key
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Address
                                        </th>
                                        <th>
                                            Load
                                        </th>
                                        <th>
                                            Units
                                        </th>
                                        <th>
                                            Total
                                        </th>
                                        <th>
                                            Last Reading
                                        </th>
                                        <th>
                                            Date of Effect
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbDefectMet">
                                </tbody>
                            </table>
                            <table id="tblBurntMeter" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr. No.
                                        </th>
                                        <th>
                                            Rec.Key.
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Address
                                        </th>
                                        <th>
                                            Load
                                        </th>
                                        <th>
                                            Units
                                        </th>
                                        <th>
                                            Total
                                        </th>
                                        <th>
                                            Last Reading
                                        </th>
                                        <th>
                                            Date of Effect
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbBurntMeter">
                                </tbody>
                            </table>
                            <table id="tblGlassBroken" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr. No.
                                        </th>
                                        <th>
                                            Rec. Key
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Address
                                        </th>
                                        <th>
                                            Load
                                        </th>
                                        <th>
                                            Units
                                        </th>
                                        <th>
                                            Total
                                        </th>
                                        <th>
                                            Last Reading
                                        </th>
                                        <th>
                                            Date of Effect
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbGlassBrok">
                                </tbody>
                            </table>
                            <table id="tblPermissedLock" class="table table-bordered table-condensed table-hover">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr. No.
                                        </th>
                                        <th>
                                            Rec.Key
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Address
                                        </th>
                                        <th>
                                            Load
                                        </th>
                                        <th>
                                            Units
                                        </th>
                                        <th>
                                            Total
                                        </th>
                                        <th>
                                            Last Reading
                                        </th>
                                        <th>
                                            Date of Effect
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbPermissedLoack">
                                </tbody>
                            </table>--%>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <!--Main Icon Summary CLick Details-->
        <div id="DefaulterWiseDetailGraph" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h3 id="H2">
                    <span style="color: #fff;"></span>
                </h3>
            </div>
            <div class="modal-body">
                <table style="width: 100%">
                    <tr>
                        <td>Select Category
                        </td>
                        <td>
                            <select style="width: 130px;" id="ddldefaulterCat">
                                <option value="0">Select All Category</option>
                                <option value="1">DS</option>
                                <option value="2">NDS</option>
                                <option value="3">AP</option>
                                <option value="4">LT</option>
                                <option value="5">WW/SL</option>
                                <option value="6">HT</option>
                            </select>
                            <input type="hidden" id="Hidden1" value="0" />
                        </td>
                        <td>From Month
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="txtDefaulterFromM" />
                        </td>
                        <td>To Month
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="txtDefaulterToM" />
                        </td>
                        <td>From Load
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="txtDefaulterFromL" maxlength="9"
                                class="nav-search-input two-digits decimalnumbersOnly" />
                        </td>
                        <td>To Load
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="txtDefaulterToL" maxlength="9"
                                class="nav-search-input two-digits decimalnumbersOnly" />
                        </td>
                        <td align="right">
                            <button id="Button1" onclick="SHowDetail(0);" class="btn btn-small btn-danger no-radius"
                                type="button">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View</span>
                            </button>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="11" id="Td1">
                            <table class="table table-bordered table-striped" id="Table2">
                                <thead>
                                    <tr>
                                        <th class="CircleName">Div
                                        </th>
                                        <th class="DivName">Sub Div
                                        </th>
                                        <th>Rec.Key
                                        </th>
                                        <th>Name
                                        </th>
                                        <th>Address
                                        </th>
                                        <th>Conn.
                                        </th>
                                        <th>Net Total
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="Tbody2">
                                </tbody>
                            </table>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <!--Defaulter Wise Setting Poup Details-->
        <div id="SettingPopup" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h3 id="H1">
                    <span style="color: #fff;">Set Defaulter Filter</span>
                </h3>
            </div>
            <div class="modal-body">
                <table class="table table-bordered table-striped">
                    <tbody>
                        <tr>
                            <td>From Load
                            </td>
                            <td>
                                <input style="width: 80px;" tabindex="1" maxlength="9" class="nav-search-input two-digits decimalnumbersOnly"
                                    id="txtFromLoad" type="text" />
                            </td>
                            <td>To Load
                            </td>
                            <td>
                                <input style="width: 80px;" tabindex="2" maxlength="9" class="nav-search-input two-digits decimalnumbersOnly"
                                    id="txtToLoad" type="text" />
                            </td>
                            <td>From Amount
                            </td>
                            <td>
                                <input style="width: 80px;" tabindex="3" class="NumbersOnly" id="txtFromAmount" type="text" />
                            </td>
                            <td>To Amount
                            </td>
                            <td>
                                <input style="width: 80px;" tabindex="4" class="NumbersOnly" id="txtToAmount" type="text" />
                            </td>
                        </tr>
                        <tr>
                            <td>From Unit
                            </td>
                            <td>
                                <input style="width: 80px;" tabindex="5" class="NumbersOnly" id="txtFromUnitD" type="text" />
                            </td>
                            <td>To Unit
                            </td>
                            <td>
                                <input style="width: 80px;" tabindex="6" class="NumbersOnly" id="txtToUnitD" type="text" />
                            </td>
                            <td>Rural
                            </td>
                            <td>
                                <select style="width: 100px;" tabindex="7" id="ddlUrban">
                                    <option value="0">All</option>
                                    <option value="1">Rural</option>
                                    <option value="2">Urban</option>
                                </select>
                            </td>
                            <td>PDCO
                            </td>
                            <td>
                                <select style="width: 100px;" tabindex="8" id="ddlPDCO">
                                    <option value="0">All</option>
                                    <option value="1">PDCO</option>
                                    <option value="2">Connected</option>
                                </select>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <div class="modal-footer">
                <a href="javascript:void(0);" data-dismiss="modal" onclick="BindDefaulterList(1);"
                    class="btn btn-success">Save Setting</a> <a href="javascript:void(0);" class="btn"
                        data-dismiss="modal">Close</a>
            </div>
        </div>
        <!-- Popup to see Category wise Defaulter Details -->
        <div id="dvGraphDetail" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i>Category wise Defaulter List &nbsp; :&nbsp;<span id="spanTitle"></span>&nbsp;&nbsp;&nbsp;&nbsp;<b>Cycle
                    </b>:&nbsp;<span id="spanCycle"></span>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <table style="width: 100%">
                    <tr>
                        <td>From Month
                        </td>
                        <td>
                            <input style="width: 50px !important" maxlength="2" type="text" id="txtFromMCatDefaulter"
                                class="nav-search-input" />
                        </td>
                        <td>To Month
                        </td>
                        <td>
                            <input style="width: 50px !important" maxlength="2" type="text" id="txtToMCatDefaulter"
                                class="nav-search-input" />
                        </td>
                        <td>From Load
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" maxlength="9" class="nav-search-input two-digits decimalnumbersOnly"
                                id="txtFromLCatDefaulter" />
                        </td>
                        <td>To Load
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" maxlength="9" class="nav-search-input two-digits decimalnumbersOnly"
                                id="txtFromTCatDefaulter" />
                        </td>
                        <td align="right">
                            <button id="Button2" onclick="GetCategoriesWiseDefaulterList();" class="btn btn-small btn-danger no-radius"
                                type="button">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View</span>
                            </button>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="11">
                            <div id="dvCategoryWiseDefaulterLoading" style="display: none; margin-top: 5px; margin-left: 94px;">
                                <img id="img2" style="margin-left: 350px;" src="bootstrap/img/Excloading.png" />
                                <strong>loading....</strong>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="11" id="Td2">
                            <h4 style="text-align: center;" class="smaller lighter green">
                                <i class="icon-list alert-success"></i><span style="color: Green">Category wise Defaulter
                                    List Detail</span>
                            </h4>
                            <table class="table table-bordered table-condensed table-hover" id="tblDefaulterCategoryWise">
                                <thead>
                                    <tr>
                                        <%--<th class="CircleName">
                                            Div
                                        </th>
                                        <th class="DivName">
                                            Sub Div
                                        </th>--%>
                                        <th>Account Number
                                        </th>
                                        <th>Name
                                        </th>
                                        <th>Address
                                        </th>
                                        <th>Conn.
                                        </th>
                                        <th>Net Total
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbbodyDefaulter">
                                </tbody>
                            </table>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <!-- Popup to see exception list -->
        <div id="dvExceptionList" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4>
                    <i class="icon-edit"></i><span style="color: #fff;">Exception List</span>&nbsp;&nbsp;<span
                        style="color: #fff;">:</span><span style="color: #fff; margin-left: 20px;" id="headingText"></span>
                </h4>
            </div>
            <div class="modal-body">
                <div id="dvException" class="tab-pane active">
                    <div id="dvBodyDetail">
                        <table style="width: 100%">
                            <tr>
                                <td>Category
                                </td>
                                <td>
                                    <select onchange="GetExceptionList();" style="width: 150px;" id="ddlException">
                                        <option value="0">Select All Category</option>
                                        <option value="1">DS</option>
                                        <option value="2">NDS</option>
                                        <option value="3">AP</option>
                                        <option value="4">LT</option>
                                        <option value="5">WW/SL</option>
                                        <option value="6">HT</option>
                                    </select>
                                    <input type="hidden" id="Hidden2" value="0" />
                                </td>
                                <td>Load
                                </td>
                                <td>
                                    <input style="width: 50px !important" type="text" id="_fromLoad" maxlength="9" class="nav-search-input two-digits decimalnumbersOnly"
                                        value="0" />
                                </td>
                                <td>-
                                </td>
                                <td>
                                    <input style="width: 50px !important" type="text" id="_toLoad" maxlength="9" class="nav-search-input two-digits decimalnumbersOnly"
                                        value="0" />
                                </td>
                                <td>Units
                                </td>
                                <td>
                                    <input style="width: 50px !important" type="text" id="_fromBillUnit" class="nav-search-input numbersOnly"
                                        value="0" />
                                </td>
                                <td>-
                                </td>
                                <td>
                                    <input style="width: 50px !important" type="text" id="_toBillUnit" class="nav-search-input numbersOnly"
                                        value="0" />
                                </td>
                                <td align="right">
                                    <button id="btnException" onclick="GetExceptionList();" class="btn btn-small btn-danger no-radius"
                                        type="button">
                                        <i class="icon-share-alt"></i><span class="hidden-phone">View</span>
                                    </button>
                                </td>
                                <td align="right">
                                    <button id="btnPrint" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                                        type="button">
                                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                                    </button>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="12">
                                    <div id="dvExcloading" style="display: none; margin-top: 5px; margin-left: 94px;">
                                        <img id="imgLoader" style="margin-left: 350px;" src="bootstrap/img/Excloading.png" />
                                        <strong>loading....</strong>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="12" id="tdDetail">
                                    <table id="tblException" class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th>Sr. No.
                                                </th>
                                                <th class="CircleName">Div
                                                </th>
                                                <th class="DivName">Sub Div
                                                </th>
                                                <th>Rec.Key
                                                </th>
                                                <th>Name
                                                </th>
                                                <th>Conn.
                                                </th>
                                                <th>Net Total
                                                </th>
                                                <th>Bill Unit
                                                </th>
                                                <th>Address
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="tblBodyExceptionList">
                                        </tbody>
                                    </table>
                                    <table id="tblfeederNotmatch" class="table table-bordered table-striped" style="display: none;">
                                        <thead>
                                            <tr>
                                                <th>Sr. No.
                                                </th>
                                                <th>Rec.Key
                                                </th>
                                                <th>Name
                                                </th>
                                                <th>Conn.
                                                </th>
                                                <th>Acc NO
                                                </th>
                                                <th>Feeder Code
                                                </th>
                                                <th>Address
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="tblExceptionFedderCodenomatch">
                                        </tbody>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        <!-- Meter Wise Detail -->
        <div id="dvMeterWiseDetail" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i>Meter Wise Detail
                </h4>
            </div>
            <div class="modal-body">
                <table style="width: 100%">
                    <tr>
                        <td>From Month
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="Text1" />
                        </td>
                        <td>To Month
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="Text2" />
                        </td>
                        <td>From Load
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="Text3" maxlength="9" class="nav-search-input two-digits decimalnumbersOnly" />
                        </td>
                        <td>To Load
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="Text4" maxlength="9" class="nav-search-input two-digits decimalnumbersOnly" />
                        </td>
                        <td align="right">
                            <button id="Button3" onclick="SHowDetail(0);" class="btn btn-small btn-danger no-radius"
                                type="button">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View</span>
                            </button>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="11" id="tblMeterWiseDetail">
                            <%--<table class="table table-bordered table-striped" id="Table3">
                                <thead>
                                    <tr>
                                        <th class="CircleName">
                                            Div
                                        </th>
                                        <th class="DivName">
                                            Sub Div
                                        </th>
                                        <th>
                                            Acc No.
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Address
                                        </th>
                                        <th>
                                            Conn.
                                        </th>
                                        <th>
                                            Net Total
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="Tbody3">
                                </tbody>
                            </table>--%>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <!-- Show Detail -->
        <div id="dvShowDetail" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i>Expand to see detail
                </h4>
            </div>
            <div class="modal-body" id="dvAppendChart">
                <iframe id="frmHierarchyDetail" height="400px" width="900px" style="border: none;"></iframe>
            </div>
        </div>
        <!-- Load Wise Exception List -->
        <div id="LoadExceptionList" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4>
                    <i class="icon-edit"></i><span style="color: #fff;">Load Wise Exception List
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <table id="tblLoadWiseExceptionList" class="table table-bordered table-striped" style="width: 100%">
                    <tr>
                        <td>
                            <b>Load</b>
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="txtLoad" maxlength="9" class="nav-search-input one-digits decimalnumbersOnly" />
                        </td>
                        <td>
                            <b>Percentage (%)</b>
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="txtPercentage" maxlength="4"
                                class="nav-search-input numbersOnly" />
                        </td>
                        <td colspan="2"></td>
                        <td>
                            <b>Category</b>
                        </td>
                        <td>
                            <select style="width: 150px;" id="ddlLoadCategory">
                                <option value="1">DS</option>
                                <option value="2">NDS</option>
                                <option value="3">AP</option>
                                <option value="4">LT</option>
                                <option value="5">WW/SL</option>
                                <option value="6">HT</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="8" style="text-align: center">
                            <h3>OR</h3>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>Previous Month Cons. From (%) > </b>
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="txtPreMonthConsGreater" maxlength="4"
                                class="nav-search-input NegativeNumbersOnly" />
                        </td>
                        <td>
                            <b>Previous Month Cons. To (%) < </b>
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="txtPreMonthConsLess" maxlength="4"
                                class="nav-search-input NegativeNumbersOnly" />
                        </td>
                        <td>
                            <b>Previous Year Cons.From (%) ></b>
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="txtPrevYearConsGreater" maxlength="4"
                                class="nav-search-input NegativeNumbersOnly" />
                        </td>
                        <td>
                            <b>Previous Year Cons.To (%) <</b>
                        </td>
                        <td>
                            <input style="width: 50px !important" type="text" id="txtPrevYearConsLess" maxlength="4"
                                class="nav-search-input NegativeNumbersOnly" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3"></td>
                        <td colspan="3"></td>
                        <td align="right">
                            <button id="btnLoadWiseExceptionList" onclick="ViewLoadWiseExceptionList();" class="btn btn-small btn-danger no-radius"
                                type="button">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View</span>
                            </button>
                        </td>
                        <td align="right">
                            <button id="btnExceptionlistLoadWise" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                                type="button">
                                <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                            </button>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="8">
                            <div id="loadingLWEList" class="" style="display: none; margin-top: 20px; position: relative;">
                                <img id="imgLoading" style="margin-left: 440px;" src="bootstrap/img/loading.png" />
                                <strong>loading....</strong>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="8">
                            <h4 style="text-align: center;" class="smaller lighter green">
                                <i class="icon-list alert-success"></i><span style="color: Green">Load Wise Exception
                                    List Detail</span></h4>
                        </td>
                    </tr>
                </table>
                <div id="tdLoadWiseExceptionList" style="margin-top: 5px;">
                </div>
            </div>
        </div>
        <!-- Popup to see MCO, PDCO list -->
        <div id="dvMCOPDCODetail" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4>
                    <i class="icon-edit"></i><span id="spnHeadingMCOPDCO" style="color: #fff;">MCO Detail</span><span
                        style="color: #fff; margin-left: 20px;" id="Span1"></span>
                    <button id="btnExportDetail" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <table id="tblFilterDetail" class="table table-bordered table-condensed table-hover"
                    style="width: 100%">
                    <tr class="success">
                        <td>
                            <b id='dateFrom'>From Date</b>
                        </td>
                        <td>
                            <input type="text" id="inpFromMCOPDCODate" style="width: 120px !important;" maxlength="10"
                                class="nav-search-input input-large datepicker" />
                        </td>
                        <td>
                            <b id="dateTo">To Date</b>
                        </td>
                        <td>
                            <input type="text" id="inpToMCOPDCODate" style="width: 120px !important;" maxlength="10"
                                class="nav-search-input input-large datepicker" />
                        </td>
                        <td>
                            <button id="btnMCOPDCO" onclick="var valFunc1 = CheckValidation(); if(valFunc1 == true) {ViewMCOPDCODateWiseList();return true;} else{return false;}"
                                class="btn btn-small btn-danger no-radius" type="button" style="float: right;">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View</span>
                            </button>
                        </td>
                    </tr>
                </table>
                <div id="dvMCOPDCOlaoder" class="" style="display: none; margin-top: 20px; position: relative;">
                    <img id="img6" style="margin-left: 440px;" src="bootstrap/img/loading.png" />
                    <strong>loading....</strong>
                </div>
                <div id="dvGetMCOPDCODetail">
                </div>
            </div>
        </div>
        <!-- Popup to Meter Status Detail list list -->
        <div id="dvMeterStatusDetail" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    X</button>
                <h4>
                    <i class="icon-edit"></i><span id="Span7" style="color: #fff;">Meter Status Detail</span><span
                        style="color: #fff; margin-left: 20px;" id="Span8"></span>
                    <button id="btnExportTT" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <table id="Table3" class="table table-bordered table-condensed table-hover" style="width: 100%">
                    <tr class="success">
                        <td>Circle
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlMeterCircle" runat="server" ClientIDMode="Static">
                            </asp:DropDownList>
                        </td>
                        <td>Sub Division
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlMeterSubDivision" runat="server" ClientIDMode="Static">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <b id='B1'>Meter Status</b>
                        </td>
                        <td>
                            <select id="ddlMeterStatus" name="select[]" multiple>
                            </select>
                        </td>
                    </tr>
                    <tr class="danger">
                        <td>
                            <b id="B2">Area Type</b>
                        </td>
                        <td>
                            <select id="ddlAreaType">
                                <option value='0'>ALL</option>
                                <option value='U'>Urban</option>
                                <option value='R'>Rural</option>
                            </select>
                        </td>
                        <td>
                            <b id="B3">Tariff</b>
                        </td>
                        <td>
                            <select id="ddlTariff">
                                <option value="0">-- Select --</option>
                            </select>
                        </td>
                        <td>Meter Phase
                        </td>
                        <td>
                            <select id="ddlMeterPhase">
                                <option value="0">ALL</option>
                                <option value="1">1</option>
                                <option value="2">2</option>
                                <option value="3">3</option>
                                <option value="4">4</option>
                                <option value="5">5</option>
                                <option value="6">6</option>
                            </select>
                        </td>
                    </tr>
                    <tr class="success">
                        <td>
                            <b>Load From</b>
                        </td>
                        <td>
                            <input type="text" id="inpLoadFrom" class="nav-search-input-1 one-digits decimalnumbersOnly" />
                        </td>
                        <td>
                            <b>Load To</b>
                        </td>
                        <td>
                            <input type="text" id="inpLoadTo" class="nav-search-input-1 one-digits decimalnumbersOnly" />
                        </td>
                        <td>Def. Month >=
                        </td>
                        <td>
                            <input type="text" id="inpDefectedMonth" class="nav-search-input-1 numbersOnly" maxlength="3" />
                        </td>
                    </tr>
                    <tr class="danger">
                        <td colspan="6">
                            <button id="btnExportToExcel" onclick="BindDivExport();" class="btn btn-small btn-danger no-radius"
                                type="button" style="float: right;">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View Detail</span>
                            </button>
                        </td>
                    </tr>
                </table>
                <div id="dvmeterstatusloader" class="" style="display: none; margin-top: 20px; position: relative;">
                    <img id="img9" style="margin-left: 440px;" src="bootstrap/img/loading.png" />
                    <strong>loading....</strong>
                </div>
                <div id="dvMeterStatusList">
                </div>
                <div style="margin-top: 50px;">
                    <iframe id="iframeexportdataToExcel" height="500px" width="717px" style="margin-left: 105px; border: none;"></iframe>
                </div>
            </div>
        </div>
        <!--Meter Status Report End -->
        <!-- Popup to Defaulter List Detail -->
        <div id="divDefaulterListDetail" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    X</button>
                <h4>
                    <i class="icon-edit"></i><span id="Span9" style="color: #fff;">Defaulter List Detail</span><span
                        style="color: #fff; margin-left: 20px;" id="Span10"></span>
                    <button id="Button6" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <table id="tblDefalterListDetail" class="table table-bordered table-condensed table-hover"
                    style="width: 100%">
                    <tr class="success">
                        <td>
                            <asp:DropDownList ID="ddldefautlerListCircle" CssClass="input-medium" runat="server"
                                ClientIDMode="Static">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlDefaulterListSubDiv" runat="server" ClientIDMode="Static"
                                CssClass="input-small">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <select id="ddlURType" class="input-small">
                                <option value='0'>ALL Area Type</option>
                                <option value='2'>Urban</option>
                                <option value='1'>Rural</option>
                            </select>
                        </td>
                        <td>
                            <select id="ddlDefaulterListTariff" class="input-small">
                                <option value="0">-- View Tariff Wise --</option>
                            </select>
                        </td>
                        <td>Def. Amt.>=
                        </td>
                        <td>
                            <input type="text" id="inpDefaulterAmount" class="nav-search-input-1 numbersOnly"
                                maxlength="20" />
                        </td>
                        <td>Def. Month >=
                        </td>
                        <td>
                            <input type="text" id="inpDefaulterMonth" class="nav-search-input-1 numbersOnly"
                                maxlength="3" />
                        </td>
                        <td colspan="4"></td>
                    </tr>
                    <tr class="success">
                        <td colspan="12">
                            <button id="btnDefaulterListDetail" onclick="GetDefaulterListDetail();" class="btn btn-small btn-danger no-radius"
                                type="button" style="float: right;">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View Detail</span>
                            </button>
                        </td>
                    </tr>
                </table>
                <div id="dlloader" class="" style="display: none; margin-top: 20px; position: relative;">
                    <img id="img11" style="margin-left: 440px;" src="bootstrap/img/loading.png" />
                    <strong>loading....</strong>
                </div>
                <div id="dvShowDefulaterListDetail">
                </div>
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
            <div id="dvBillingLoader" style="display: none; margin-left: 110px; margin-bottom: 10px; margin-top: 130px; position: absolute; z-index: 50px;">
                <img id="img4" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
                <strong>Loading....</strong>
            </div>
            <div class="modal-body" style="height: 450px;">
                <div class="widget-toolbar no-border">
                    <ul id="Target-tab" class="nav nav-tabs">
                        <li class="active"><a id="lnkBillingDetail" onclick="return ShowConsumerDetailByTab(this);"
                            href="#Billing-Tab" data-toggle="tab">Billing Detail</a> </li>
                        <li class="" style="display: none;"><a id="lnkAmountDetail" onclick="return ShowConsumerDetailByTab(this);"
                            href="#Amount-tab" data-toggle="tab">Amount Detail</a> </li>
                    </ul>
                </div>
                <div id="dvConsumerBillGraphDetail" style="margin-top: 10px;">
                    <div id="dvBillAnaylysisDetail">
                        <iframe id="IfrmBillAnlysis" height="430px" width="717px" style="margin-left: 105px; border: none;"></iframe>
                    </div>
                    <div id="dvHeaderDetail">
                    </div>
                    <div style="margin-top: 50px;">
                        <iframe id="frame" height="500px" width="717px" style="margin-left: 105px; border: none;"></iframe>
                    </div>
                </div>
                <div id="dvOtherDetail" style="margin-top: 30px; display: none;">
                    <div id="dvAmountPaid">
                    </div>
                </div>
            </div>
            <%-- <div class="modal-footer">
                <a href="javascript:void(0);" class="btn" data-dismiss="modal">Close</a>
            </div>--%>
        </div>
        <!-- Meter Detail Start -->
        <div id="MeterReport" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4 id="H3" class="smaller white" style="text-align: left;">
                    <i class="icon-edit"></i><span id="meterheader" style="color: #fff;"></span>
                </h4>
                <div class='pull-left' style='margin-left: 800px; margin-top: -35px;'>
                    <button id="Button4" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </div>
            </div>
            <div class="modal-body" style="height: 420px;">
                <div id="dvMeterStatusReport">
                </div>
            </div>
        </div>
        <div id="dvMeterStatusReportDetail" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4 id="H6" class="smaller white" style="text-align: left;">
                    <i class="icon-edit"></i><span id="spnMeterDetailHeader" style="color: #fff;"></span>
                </h4>
                <div class='pull-left' style='margin-left: 800px; margin-top: -35px;'>
                    <button id="Button5" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </div>
            </div>
            <div class="modal-body" style="height: 420px;">
                <div id="dvMtrDetailLoader" style="display: none; margin-left: 100px; margin-top: 50px; margin-bottom: 10px; margin-top: -6px;">
                    <img id="img5" style="margin-left: 350px;" src="bootstrap/img/processing.gif" />
                    <strong>loading....</strong>
                </div>
                <div id="dvMeterDetail">
                </div>
            </div>
        </div>
        <!-- Meter Detail End -->
        <!-- Popup to see exception list -->
        <div id="dvExcptListDetail" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4>
                    <i class="icon-edit"></i><span style="color: #fff;">Exception List Detail</span><span
                        style="color: #fff; margin-left: 20px;" id="Span4"></span>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <div id="dvExceptionListDetail">
                </div>
            </div>
        </div>
        <!-- Popup to see Latest Issue Date Wise Data list -->
        <div id="dvGetLatestDatapopup" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4>
                    <i class="icon-edit"></i><span id="Span2" style="color: #fff;">Showing Data Detail</span><span
                        style="color: #fff; margin-left: 20px;" id="Span3"></span>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <div id="divLastUpdateDataDetail">
                </div>
            </div>
        </div>
        <!-- Defaulter Summary Report -->
        <div id="dvDefaulterSummary" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4 id="H5" class="smaller white" style="text-align: left;">
                    <i class="icon-edit"></i><span id="Span5" style="color: #fff;">Defaulter Summary</span>
                </h4>
                <div class='pull-left' style='margin-left: 800px; margin-top: -35px;'>
                    <button id="btnDefaulterSummaryReport" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </div>
            </div>
            <div class="modal-body" style="height: 420px;">
                <div id="dvDefaulterSummaryDetail">
                </div>
            </div>
        </div>
        <!-- Popup to Defaulter List Detail -->
        <div id="divMonthWiseDefaulterListDetail" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    X</button>
                <h4>
                    <i class="icon-edit"></i><span id="Span6" style="color: #fff;">Month Wise Defaulter
                        List Detail</span><span style="color: #fff; margin-left: 20px;" id="Span11"></span>
                    <button id="btnExportDef" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <table id="tblMontWiseDefalterListDetail" class="table table-bordered table-condensed table-hover"
                    style="width: 100%">
                    <tr class="success">
                        <td>
                            <asp:DropDownList ID="ddlMonthWisedefautlerListCircle" CssClass="input-medium" runat="server"
                                ClientIDMode="Static">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlMonthWiseDefaulterListSubDiv" runat="server" ClientIDMode="Static"
                                CssClass="input-small">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <select id="ddlMonthWiseAreaDef" class="input-small">
                                <option value='A'>ALL Area Type</option>
                                <option value='U'>Urban</option>
                                <option value='R'>Rural</option>
                            </select>
                        </td>
                        <td>
                            <select id="ddlMonthWiseDefaulterListTariff" class="input-small">
                                <option value="0">-- View Tariff Wise --</option>
                            </select>
                        </td>
                        <td>
                            <input type="checkbox" id="ViewTariffWise" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span>View
                                Tariff Wise</span>
                        </td>
                        <%--  <td>
                            Def. Amt.>=
                        </td>
                        <td>
                            <input type="text" id="Text5" class="nav-search-input-1 numbersOnly" maxlength="20" />
                        </td>
                        <td>
                            Def. Month >=
                        </td>
                        <td>
                            <input type="text" id="Text6" class="nav-search-input-1 numbersOnly" maxlength="3" />
                        </td>
                        <td colspan="4">
                        </td>--%>
                        <td>
                            <input type="checkbox" id="chkWithRAPDRP" onchange="return WithRAPDRP(this);" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span
                                id="spnRAPDRP">Without RAPDRP </span>
                            <button id="btnMonthWiseDefaulter" onclick="GetMonthWiseDefaulterListDetail();" class="btn btn-small btn-danger no-radius"
                                type="button" style="float: right;">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View Detail</span>
                            </button>
                        </td>
                    </tr>
                </table>
                <div id="ddlMonthWIseDefLoder" class="" style="display: none; margin-top: 20px; position: relative;">
                    <img id="img7" style="margin-left: 440px;" src="bootstrap/img/loading.png" />
                    <strong>loading....</strong>
                </div>
                <div id="dvMonthWiseShowDefulaterListDetail">
                </div>
            </div>
        </div>
        <!--Popup To Meter Wise Detail-->
        <div id="divPopupMeterWiseDetail" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    X</button>
                <h4>
                    <i class="icon-edit"></i><span id="Span12" style="color: #fff;">Meter Wise Summary</span><span
                        style="color: #fff; margin-left: 20px;" id="Span13"></span>
                    <button id="Button7" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <table id="tblMeterWiseDetailSummary" class="table table-bordered table-condensed table-hover"
                    style="width: 100%">
                    <tr class="success">
                        <td>
                            <asp:DropDownList ID="ddlCircleMeter" CssClass="input-medium" runat="server" ClientIDMode="Static">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlSubdivisionMeter" runat="server" ClientIDMode="Static" CssClass="input-small">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <input type="checkbox" id="chkdsurban" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span> DS Urban
                                > 5 and WithOut AP</span>
                        </td>
                        <td>
                            <select id="ddlAreaTypeMeter" class="input-small">
                                <option value='0'>ALL Area Type</option>
                                <option value='U'>Urban</option>
                                <option value='R'>Rural</option>
                            </select>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlCategoryForMeter" runat="server" ClientIDMode="Static" Width="120px">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <input type="text" id="txtConnload" style="width: 40px;" class="nav-search-input-1 numbersOnly" />
                        </td>
                        <td>
                            <button id="btnMeterwiseDetail" onclick="GetMeterWiseDetailSummary();" class="btn btn-small btn-danger no-radius"
                                type="button" style="float: right;">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View Detail</span>
                            </button>
                        </td>
                    </tr>
                </table>
                <div id="divMeterLoading" class="" style="display: none; margin-top: 20px; position: relative;">
                    <img id="img8" style="margin-left: 440px;" src="bootstrap/img/loading.png" />
                    <strong>loading....</strong>
                </div>
                <div id="divMeterWiseDetail">
                </div>
            </div>
        </div>
        <!--Popup To New Meter Wise Detail (D,B,G)-->
        <div id="DivNewPopupMeterWiseDetail" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    X</button>
                <h4>
                    <i class="icon-edit"></i><span id="Span14" style="color: #fff;">Meter Wise Summary</span><span
                        style="color: #fff; margin-left: 20px;" id="Span15"></span>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <button id="btnMWSummaryExport" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius pull-right"
                    style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                    <span>Export</span>
                </button>
                <br />
                <br />
                <div class="row-fluid">
                    <div class="alert alert-block alert-success filterData">
                        <div class="row-fluid">
                            <div class="span2">
                                <label class="inline visible-circle">
                                    <span class="lalbl">Load Wise :</span>
                                </label>
                            </div>
                            <div class="span3">
                                <label class="inline visible-circle">
                                    <select id="ddlLoadWise" class="input-medium" data-placement="top" data-toggle="tooltip"
                                        onmouseover="CaptionTooltip(this);" data-original-title="Select Load.">
                                        <option value='0'>--ALL Load Wise--</option>
                                        <option value='1'>----Less Then and Equal To 5KW------</option>
                                        <option value='2'>---Greater Then and Equal To 5KW----</option>
                                    </select>
                                </label>
                            </div>
                            <div class="span2">
                                <label class="inline visible-circle">
                                    <span class="lalbl">Meter Status :</span>
                                </label>
                            </div>
                            <div class="span3">
                                <label class="inline visible-circle">
                                    <select id="ddlStatus" class="input-medium" data-placement="top" data-toggle="tooltip"
                                        onmouseover="CaptionTooltip(this);" data-original-title="Select Meter Status.">
                                        <option value='A'>ALL Status</option>
                                        <option value='D,B,G'>--Defective(D,B,G)--</option>
                                        <option value='D,B'>--Defective(D,B)--</option>
                                        <option value='D'>--Defective(D)--</option>
                                        <option value='G'>--Glass Broken(G)--</option>
                                        <option value='B'>--Meter Burnt(B)--</option>
                                        <option value='L'>--Lock(L)--</option>
                                        <option value='N'>--No Reading(N)--</option>
                                        <option value='S'>--Not In Site(S)--</option>
                                        <option value='T'>--T-Code(T)--</option>
                                        <option value='I'>--I-Code(I)--</option>
                                        <option value='R'>--Round(R)--</option>
                                        <option value='C'>--C-Code(C)--</option>
                                    </select>
                                </label>
                            </div>
                            <div class="span2">
                                <label class="inline visible-circle">
                                    <span class="lalbl">Area Type :</span>
                                </label>
                            </div>
                            <div class="span2">
                                <label class="inline visible-circle">
                                    <select id="ddlAreaTypeMWS" class="input-small" data-placement="top" data-toggle="tooltip"
                                        onmouseover="CaptionTooltip(this);" data-original-title="Select Area Type.">
                                        <option value='A'>ALL</option>
                                        <option value='R'>Rural </option>
                                        <option value='U'>Urban </option>
                                    </select>
                                </label>
                            </div>
                        </div>
                        <div class="row-fluid">
                            <div class="span2">
                                <label class="inline visible-circle">
                                    <span class="lbl">AP/WithoutAP</span>
                                </label>
                            </div>
                            <div class="span2">
                                <label class="inline visible-circle">
                                    <select id="ddlAPWAPType" class="input-small" data-placement="top" data-toggle="tooltip"
                                        onmouseover="CaptionTooltip(this);" data-original-title="Select with/without AP Type.">
                                        <option value='0'>With AP </option>
                                        <option value='1'>Without AP </option>
                                    </select>
                                </label>
                            </div>
                            <button id="btnNewMeterWiseDetailSummary" onclick="GetNewMeterWiseDetailSummary();"
                                class="btn btn-small btn-danger no-radius" type="button" style="float: right;">
                                <span>View Detail</span>
                            </button>
                        </div>
                    </div>
                </div>
                <div id="divNewMeterLoading" class="" style="display: none; margin-top: 20px; position: relative;">
                    <img id="img10" style="margin-left: 440px;" src="bootstrap/img/loading.png" />
                    <strong>loading....</strong>
                </div>
                <div id="divNewMeterWiseDetail">
                </div>
            </div>
        </div>
        <!--Popup To Consumer Number Summary-->
        <div id="dvConsumerNumberSummary" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    X</button>
                <h4>
                    <i class="icon-edit"></i><span id="Span16" style="color: #fff;">Consumer Number Summary</span>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <button id="btnCNSExport" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius pull-right"
                    type="button">
                    <i class="icon-share-alt"></i><span>Export</span>
                </button>
                <br />
                <br />
                <div class="row-fluid">
                    <div class="alert alert-block alert-success filterData">
                        <div class="span1">
                            <label class="inline visible-circle">
                                <span class="lalbl">Load Wise :</span>
                            </label>
                        </div>
                        <div class="span3">
                            <label class="inline visible-circle">
                                <select id="ddlCNSLoadWise" class="input-medium" data-placement="top" data-toggle="tooltip"
                                    onmouseover="CaptionTooltip(this);" data-original-title="select Load.">
                                    <option value='0'>ALL Load Wise </option>
                                    <option value='1'>----Less Then and Equal To 5KW------</option>
                                    <option value='2'>---Greater Then and Equal To 5KW----</option>
                                </select>
                            </label>
                        </div>
                        <div class="span1">
                            <label class="inline visible-circle">
                                <span class="lalbl">Area Type :</span>
                            </label>
                        </div>
                        <div class="span3">
                            <label class="inline visible-circle">
                                <select id="ddlCNSAreaType" class="input-medium" data-placement="top" data-toggle="tooltip"
                                    onmouseover="CaptionTooltip(this);" data-original-title="select Area Type.">
                                    <option value='A'>ALL</option>
                                    <option value='R'>Rural </option>
                                    <option value='U'>Urban </option>
                                </select>
                            </label>
                        </div>
                        <div class="span2">
                            <label class="inline visible-circle">
                                <span class="lbl">AP/WithoutAP</span>
                            </label>
                        </div>
                        <div class="span2">
                            <label class="inline visible-circle">
                                <select id="ddlCSAPWAP" class="input-small" data-placement="top" data-toggle="tooltip"
                                    onmouseover="CaptionTooltip(this);" data-original-title="Select with/without AP Type.">
                                    <option value='0'>With AP </option>
                                    <option value='1'>Without AP </option>
                                </select>
                            </label>
                        </div>
                        <button id="btnCNSDetail" type="button" onclick="GetConsumerDetailSummary();" class="btn btn-mini btn-danger no-radius">
                            <i class="icon-share-alt"></i><span>View Detail</span>
                        </button>
                    </div>
                </div>
                <center>
                    <div id="dvCnsloading" style="display: none;">
                        <img id="img17" src="bootstrap/img/loading.png" />
                        <strong>loading....</strong>
                    </div>
                </center>
                <div id="dvConsumerNumberDetail">
                </div>
            </div>
        </div>
        <!--Popup To MMC Summary-->
        <div id="dvMMCSummary" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    X</button>
                <h4>
                    <i class="icon-edit"></i><span id="Span20" style="color: #fff;">MMC Summary</span>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <button id="btnExportMMCS" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius pull-right"
                    type="button">
                    <i class="icon-share-alt"></i><span>Export</span>
                </button>
                <br />
                <br />
                <div class="row-fluid">
                    <div class="alert alert-block alert-success filterData">
                        <div class="span2">
                            <label class="inline visible-circle">
                                <span class="lalbl">Load Wise :</span>
                            </label>
                        </div>
                        <div class="span3">
                            <label class="inline visible-circle">
                                <select id="ddlMMCLoadWise" class="input-medium" data-placement="top" data-toggle="tooltip"
                                    onmouseover="CaptionTooltip(this);" data-original-title="select Load.">
                                    <option value='0'>ALL Load Wise </option>
                                    <option value='1'>----Less Then and Equal To 5KW------</option>
                                    <option value='2'>---Greater Then and Equal To 5KW----</option>
                                </select>
                            </label>
                        </div>
                        <div class="span2">
                            <label class="inline visible-circle">
                                <span class="lalbl">Area Type :</span>
                            </label>
                        </div>
                        <div class="span3">
                            <label class="inline visible-circle">
                                <select id="ddlMMCRUType" class="input-medium" data-placement="top" data-toggle="tooltip"
                                    onmouseover="CaptionTooltip(this);" data-original-title="select Area Type.">
                                    <option value='A'>ALL</option>
                                    <option value='R'>Rural </option>
                                    <option value='U'>Urban </option>
                                </select>
                            </label>
                        </div>
                        <button id="btnMMCDetailSummary" type="button" onclick="GetMMCDetailSummary();" class="btn btn-mini btn-danger no-radius">
                            <i class="icon-share-alt"></i><span>View Detail</span>
                        </button>
                    </div>
                </div>
                <center>
                    <div id="dvMMCLoading" style="display: none;">
                        <img id="img18" src="bootstrap/img/loading.png" />
                        <strong>loading....</strong>
                    </div>
                </center>
                <div id="dvMMCDetailSummary">
                </div>
            </div>
        </div>

        <!-- Popup to see High Bill Units Consumption list -->
        <div id="dvHighConsumptionDetail" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4>
                    <i class="icon-edit"></i><span  style="color: #fff;">Higher Consumption Detail</span>
                    <button id="btnExportDetails" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                        style="vertical-align: top; float: right; margin-right: 50px;" type="button">
                        <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                    </button>
                </h4>
            </div>
            <div class="modal-body" style="height: 350px;">
                <table id="tblHighConsumtionFilterDetail" class="table table-bordered table-condensed table-hover"
                    style="width: 100%">
                    <tr class="success">
                        <td>
                            <b id='highBillUnitsdateFrom'>From Date</b>
                        </td>
                        <td>
                            <input type="text" id="inpFromhighBillUnitsDate" style="width: 120px !important;" maxlength="10"
                                class="nav-search-input input-large datepicker" />
                        </td>
                        <td>
                            <b id="highBillUnitsdateTo">To Date</b>
                        </td>
                        <td>
                            <input type="text" id="inpTohighBillUnitsDate" style="width: 120px !important;" maxlength="10"
                                class="nav-search-input input-large datepicker" />
                        </td>
                        <%--<td>
                            <b id="highBillUnitsCategory">To Date</b>
                        </td>
                        <td>
                            <select id="ddlHigherBillUnitsCateory" style="width: 120px !important;"
                                class="input-medium">
                            </select>
                        </td>--%>
                        <td>
                            <button id="btnhighBillUnits" onclick="var valFunc1 = CheckValidation(); if(valFunc1 == true) {ViewdvGethighBillUnitsDetail();return true;} else{return false;}"
                                class="btn btn-small btn-danger no-radius" type="button" style="float: right;">
                                <i class="icon-share-alt"></i><span class="hidden-phone">View</span>
                            </button>
                        </td>
                    </tr>
                </table>
                <div id="dvhighBillUnitslaoder" class="" style="display: none; margin-top: 20px; position: relative;">
                    <img id="imgHighC" style="margin-left: 440px;" src="bootstrap/img/loading.png" />
                    <strong>loading....</strong>
                </div>
                <div id="dvGethighBillUnitsDetail">
                </div>
            </div>
        </div>
        <!-- Popup to Meter Status Detail list list -->

    </div>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/DashBoardBind.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
    <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://www.google.com/jsapi"></script>
    <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $.fn.modal.Constructor.prototype.enforceFocus = function () { };
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();

            $('#inpFromMCOPDCODate').datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            $('#inpToMCOPDCODate').datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            GetAssignedWorkLiveData();
            $(".Month").blur(function () {
                if ($(this).val() > 12) {
                    $(this).focus();
                    $(this).val('');
                    alert("Enter right month between 1 to 12.");
                    return false;
                }

            });
        });

        // Show Tool tip
        function CaptionTooltip(data) {
            $(data).tooltip('show');
        }

        function ToggleSlow(data) {
            $(data).next().toggle('fast');
        }

        setInterval(function () {
            //call $.ajax here
            GetAssignedWorkLiveData();
        }, 6000000); //300000-- 30 sec ,600000- 60 sec,6000000 --10 min



        // Get Live Data Ajax Request 

        function GetAssignedWorkLiveData() {
            $('#dvLiveLoader').show();
            $.ajax({
                type: "POST",
                url: "CommonService.asmx/GetAssignedWorkLiveData",
                data: JSON.stringify({}),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (result) {
                    htmlData = '';
                    var strData = eval('(' + result.d + ')');
                    if (strData.WorkAssignedLiveData.length > 0) {
                        for (var i = 0; i < strData.WorkAssignedLiveData.length; i++) {
                            htmlData += '<div class="detail">';
                            htmlData += '<div class="time  pull-right"><span class="green">WorkStatus</span>&nbsp; : <span id="spanworkStatus" class="green">' + strData.WorkAssignedLiveData[i].WorkStatus + '</span></div>'
                            htmlData += '<div class="name"><strong><span>Name</span></strong>&nbsp; : <a style="text-decoration:none;" href="javascript:void(0);">' + strData.WorkAssignedLiveData[i].fsCircleName + '</a></div>'
                            htmlData += '<div class="text"><span class="green">Task Completed</span>&nbsp; <b>: </b><span id="spntaskComp">' + strData.WorkAssignedLiveData[i].CompleteStatus + ' %</span>&nbsp; <span class="green">Due Date</span>&nbsp; <b>: </b><span id="spanLastDate">' + strData.WorkAssignedLiveData[i].DueDate + '</div>';
                            htmlData += '<div class="tools"><a title="See Detail" style="text-decoration:none;" href="javascript:void(0);" class="btn btn-minier btn-info"><i class="icon-only icon-share-alt"></i></a></div>';
                            htmlData += '<div class="text"><span class="green">Summary</span>&nbsp; <b>: </b><span id="taskDetail">' + strData.WorkAssignedLiveData[i].TaskDetail + '&nbsp; <strong><a class="seeTaskDetail" taskid="' + strData.WorkAssignedLiveData[i].ID + '" style="text-decoration:none;" href="javascript:void(0);" onclick="return SeeWorkDetail(this)">...Read more</a></strong><label style="display:none;" id="lblTaskDetail">' + strData.WorkAssignedLiveData[i].TaskDetailFull + '</label></span><input type="hidden" class="taskID" id="hdnTaskID" value=' + strData.WorkAssignedLiveData[i].ID + '></div>';
                            htmlData += '</div><hr/>';
                        }

                        $('#workAssignedDetail').html(htmlData);
                        $('#dvLiveLoader').hide();
                    }
                    else {
                        htmlData = "<span style='margin-left:140px;'><strong>No Work Assigned.</strong></span>";
                        $('#workAssignedDetail').html(htmlData);
                        $('#dvLiveLoader').hide();
                    }

                },
                error: function (xhr) {
                    if (xhr.status != 200) {
                        window.location = "http://112.196.3.250/Login.aspx";
                    }
                }
            });
        }
    </script>
    <script type="text/javascript">

        // Load the Visualization API and the piechart package.
        google.load('visualization', '1.0', { 'packages': ['corechart'] });

        // Set a callback to run when the Google Visualization API is loaded.
        google.setOnLoadCallback(drawChart);

        function drawChart(myData) {
            // Create the data table.
            var data = new google.visualization.DataTable();
            data.addColumn('string', 'MeterDetail');
            data.addColumn('number', 'Name');
            data.addRows([<%=ConsumptionDetailGraph %>]);
            var options = {
                'title': 'Meter Wise Detail',
                'width': '100%',
                'height': '270',
                'sliceVisibilityThreshold': '0',
                'is3D': true,
                'fontSize': 12,
                'legend.position': 'right',
                'chartArea': { 'left': 15, 'top': 15, 'right': 0, 'bottom': 0, 'height': '100%', 'width': '100%' },
                'pieSliceText': 'value',
                'tooltipText': 'value'
            };

            // Instantiate and draw our chart, passing in some options.
            var chart = new google.visualization.PieChart(document.getElementById('piechart-placeholder'));
            chart.draw(data, options);

            // Add our selection handler.
            var chart = new google.visualization.PieChart(document.getElementById('piechart-placeholder'));
            function selectHandler() {
                var selectedItem = chart.getSelection()[0];

                if (selectedItem) {
                    var Name = data.getValue(selectedItem.row, 0);
                    Name = Name.replace(/\d+/g, '').replace("(.%)", "");
                    //GetCircleWiseDefaulterByCircleName(Name);
                    if (Name == 'Locked') {
                        SHowDetail(10);
                    }
                    else if (Name == 'Defect Meter') {
                        SHowDetail(7);
                    }
                    else if (Name == "Meter Burnt") {
                        SHowDetail(8);
                    }
                    else if (Name == "Glass Broken") {
                        SHowDetail(9);
                    }
                        //               else if(Name=="Locked"){
                        //                SHowDetail(11);
                        //               }
                    else if (Name == "Not In Site") {
                        SHowDetail(12);
                    }
                    else if (Name == "T & M") {
                        SHowDetail(13);
                    }
                    else if (Name == "No Reading") {
                        SHowDetail(14);
                    }
                    else if (Name == "I-Code") {
                        SHowDetail(15);
                    }
                    else if (Name == "R-Code") {
                        SHowDetail(16);
                    }
                    else if (Name == "C-Code") {
                        SHowDetail(17);
                    }
                    else if (Name == "Other") {
                        SHowDetail(18);
                    }

                    //$('#dvMeterWiseDetail').modal('show');
                    //alert('The user selected ' + topping);
                }
            }

            google.visualization.events.addListener(chart, 'select', selectHandler);
            chart.draw(data, options);
        }
    </script>
    <script type="text/javascript">
        google.load("visualization", "1", { packages: ["corechart"] });
        google.setOnLoadCallback(drawChart);

        // Load the Visualization API and the Defaulter List  package.

        function drawChart(myData) {
            // Create the data table.
            var data = new google.visualization.DataTable();
            data.addColumn('string', 'Category');
            data.addColumn('number', 'Last');
            data.addColumn('number', 'Current');
            data.addRows([ <%=strData %>]);

            var options = {
                title: '2013 Cycle Wise Defaulter Comparision',
                hAxis: { title: 'Category', titleTextStyle: { color: 'green' }, count: -1, format: '$#' },
                vAxis: { title: 'Number of Defaulter', titleTextStyle: { color: 'red' } },
                height: '100%',
                hwith: '90%',
                chartArea: { height: '55%' }
            };

            var chart = new google.visualization.ColumnChart(document.getElementById('sales-charts'));
            chart.draw(data, options);
            // Add our selection handler.
            var chart = new google.visualization.ColumnChart(document.getElementById('sales-charts'));
            function selectHandler() {
                var selectedItem = chart.getSelection()[0];

                if (selectedItem) {
                    var CircleName = data.getValue(selectedItem.row, 0);
                    var col = chart.getSelection()[0]['column']
                    var Status = data.getColumnLabel(col);
                    GetCircleWiseDefaulterByCircleName(CircleName, Status);
                    //alert('The user selected ' + topping);
                }
            }

            google.visualization.events.addListener(chart, 'select', selectHandler);
            chart.draw(data, options);
        }

        function GetCircleWiseDefaulterByCircleName(Type, data) {
            $('#dvloading').show();
            var CycleData = '';
            if (data.toString() == "Last") {
                CycleData = 0;
            }
            else if (data.toString() == "Current") {
                CycleData = 1;
            }
            $('#spanTitle').html(Type);
            $('#spanCycle').html(data);
            var _CatType = '';
            var roleType = $('#hdnType').val();
            if (Type.toString() == "DS") {
                _CatType = 1;
            }
            if (Type.toString() == "NDS") {
                _CatType = 2;
            }
            else if (Type.toString() == "AP") {
                _CatType = 3;
            }
            else if (Type.toString() == "LT") {
                _CatType = 4;
            }
            else if (Type.toString() == "WW/SL") {
                _CatType = 5;
            }
            else if (Type.toString() == "HT") {
                _CatType = 6;
            }

            if ($('#txtFromLCatDefaulter').val() == '')
                FromLoad = 0;
            else
                FromLoad = $('#txtFromLCatDefaulter').val();

            if ($('#txtFromTCatDefaulter').val() == '')
                ToLoad = 100000
            else
                ToLoad = $('#txtFromTCatDefaulter').val();

            if ($('#txtFromMCatDefaulter').val() == '')
                FromMonth = 0;
            else
                FromMonth = $('#txtFromMCatDefaulter').val();

            if ($('#txtToMCatDefaulter').val() == '')
                ToMonth = 0;
            else
                ToMonth = $('#txtToMCatDefaulter').val();

            $('#txtFromMCatDefaulter').val('');
            $('#txtToMCatDefaulter').val('');
            $('#txtFromLCatDefaulter').val('');
            $('#txtFromTCatDefaulter').val('');
            $.ajax({
                type: "POST",
                url: "CommonService.asmx/GetDefaulterMainData",
                data: JSON.stringify({ CircleCode: $("#ddlCircle").val(), DivCode: $("#ddlDivision").val(), SubDiv: $("#ddlSubDivision").val(), CatType: _CatType, RoleType: roleType, FromMonth: FromMonth, Tomonth: ToMonth, FromLoad: FromLoad, ToLoad: ToLoad, CycleData: $("#ddlCycle option:selected").val(), CurrentStatus: CycleData }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (result) {
                    htmlData = '';
                    var strData = eval('(' + result.d + ')');
                    if (strData.Detail.length > 0) {
                        var htmlData = '';
                        var color = 'danger';
                        for (var i = 0; i < strData.Detail.length; i++) {
                            if (i % 2 === 0) {
                                /* we are even */
                                color = 'success';
                            }
                            else {
                                /* we are odd */
                                color = 'danger';
                            }
                            htmlData = htmlData + "<tr class='" + color + "'>";
                            if (strData.Detail[0].RoleType.toString() == 4) {
                                htmlData = htmlData + "<td>" + strData.Detail[i].fsDivName + "</td><td>" + strData.Detail[i].fsSubDivName + "</td>";
                            }
                            else if (strData.Detail[0].RoleType.toString() == 5) {
                                $('.DivName').hide();
                                htmlData = htmlData + "<td>" + strData.Detail[i].fsSubDivName + "</td>";
                            }
                            else if (strData.Detail[0].RoleType.toString() == 3) {
                                $('.CircleName').hide();
                                $('.DivName').hide();
                            }
                            htmlData += "<td>" + strData.Detail[i].AccountNo + "</td><td><a style='cursor:pointer;' title='" + strData.Detail[i].fsRecKey + "' onclick='BindBillDetail(this);'>" + strData.Detail[i].Name + "</a></td><td>" + strData.Detail[i].Address + "</td><td>" + strData.Detail[i].ConnectionLoad + "</td><td>" + strData.Detail[i].NetTotal + "</td></tr>";
                        }
                        $('#tbbodyDefaulter').html(htmlData);
                        $('#dvGraphDetail').modal('show');
                        $('#dvloading').hide();
                        htmlData = '';
                    }
                    else {
                        htmlData = '<div style="margin-top:5px;margin-left:100px;">No Data Found</div>';
                        $('#tbbodyDefaulter').html(htmlData);
                        $('#dvGraphDetail').modal('show');
                        $('#dvloading').hide();
                        htmlData = '';
                    }
                },
                error: function (xhr) { }
            });
        }
    </script>
</asp:Content>
