<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ReportPending.aspx.cs" Inherits="ReportPending" EnableEventValidation="false"%>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <title>Pending Applications- DHBVN</title>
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
    <%-- <link rel="stylesheet" href="themes/css/w8-skins.min.css" />--%>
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
   
        .user_menuNew:after {
            left: 20px;
            right: auto;
        }

        .user_menuNew li {
            border-bottom: 1px solid;
            padding-top: 2px;
            padding-bottom: 2px;
        }
        #pnk{width:100%; height:550px;text-wrap:nowrap;}
    </style>

</head>
<body style="font-family: 'Ubuntu', sans-serif !important;">
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="600">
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
                    <small class="brand"><a id="lnkHome" href="ConnectionDashboard.aspx" class="white" runat="server"
                        style="text-decoration: none;">
                        <%=Logo%>
                        <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                    <!--/.brand-->
                    <ul class="nav ace-nav pull-right">
                        <li><a href="ConnectionDashBoard.aspx">Dashboard</a></li>
                        <li class=" user-profile"><a data-toggle="dropdown" href="javascript:void(0);" class="user-menu dropdown-toggle">
                            <span id="">Performance Report</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" style="right: auto;">
                                <li id="li_Performance" style="display: none;"><a class="success" id="APerformance" href='PerformanceReportNewConnection.aspx'>Performance Report</a></li>
                                <li><a href="RptHEPCPerformanceReportNewConnection.aspx" class="success" id="ancRptScoreHEPC">HEPC Performance Report</a></li>
                                <li><a href="RptSaralStatus.aspx" class="success" id="ancRptSARALScore">Saral Score </a></li>
                                <li style="display: none;"><a href="RptPerformanceScoreNewConnection.aspx" class="success" id="ancRptScore">Performance Score Report</a></li>
                                <li id="li_ACRReport" runat="server"><a href="PendingconnectionCategoryandAgewise.aspx">Category & Age Wise Pendency <span id="Span10" runat="server"></span></a></li>
                                <li><a href="RptCategoryWisePendingConnection.aspx">Category Wise Pending Connection</a></li>
                                <li><a href="RptAgeWiseNewConnection.aspx" class="success" id="ancRptAgeWise">Age Wise Pendency Report</a></li>
                                <li><a href="RptStageWiseNewConnection.aspx" class="success" id="ancRptStageWise">Stage Wise Pendency Report</a></li>
                                <li id="li_PendingConnMonthWise"><a id="RptCategoryWiseReport" href="PendingconnectionMonthwise.aspx">Month Wise Pendency Report<span id="Span12" runat="server"> </span></a></li>
                                <li><a href="RptReleasedLoad.aspx" class="success" id="ancRptReleasedLoad">Released Load Report</a></li>
                                <li><a id="RptRTS" href="RptrtsStatus.aspx">RTS Report<span id="Span14" runat="server"></span></a></li>
                            </ul>
                        </li>
                        <li class=" user-profile"><a data-toggle="dropdown" href="javascript:void(0);"
                            class="user-menu dropdown-toggle">

                            <span id="">Payment Report</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" style="right: auto;">
                                <li><a href="RptOnlinePaymentNewConnection.aspx" class="success" id="a1">Online Payment Report</a></li>
                                <li id="DayWisePayment"><a id="a3" href="RptOnlinePaymentDayWise.aspx" class="success" runat="server" clientidmode="Static">Day Wise consolidate Payment</a></li>
                            </ul>
                        </li>
                        <li class=" user-profile"><a data-toggle="dropdown" href="javascript:void(0);" class="user-menu dropdown-toggle">
                            <span id="">Detail Report</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" style="right: auto;">
                                <li id="li_ApplicationDetailReport" runat="server"><a class="success" id="" href='RptTotalApplicationDetailNewConnection.aspx'>Application Wise</a></li>
                                <li id="ApplicationWisePaymentDetail"><a href="RptApplicationWiseOnlinePayment.aspx" class="success" runat="server" id="ApplicationWisePaymentDetailA" clientidmode="Static">Payment Report</a></li>
                                <li id="li_HEPCReport"><a href="RptTotalApplicationDetailWithRtsTimeline.aspx">RTS Detail Report<span id="Span3"></span></a></li>
                            </ul>
                        </li>
                        <li id="li2" runat="server"><a href="RptOnlinePaymentPDCOConsumers.aspx">PDCO Consumers Payment <span id="Span13" runat="server"></span></a></li>

                        <li style='display: none;'><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px; text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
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
        <div>
        </div>

        <div id="dvHiddenValues">
            <!-- Hidden Area -->
            <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnZoneCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="dbType" runat="server" Value="dh" ClientIDMode="Static" />
            <asp:HiddenField ID="hdnUserName" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hndSessionCode" ClientIDMode="Static" runat="server" />
            <!-- End Hidden Area -->
        </div>
        <!--/.page-header-->
        <div class="row-fluid">
            <div id="dvWholeDetail" style="padding: 10px 20px 0px 20px;">
                <table id="Table1" class="table table-bordered table-condensed">
                    <tr class="success">
                        <td colspan="12">
                            <h1 style="text-align: center;">Circle wise abstract of Pending PHED application</h1>
                        </td>
                    </tr>
                    <tr class="success">


                        <td class="bolder">From:
                        </td>
                        <td>
                            <asp:TextBox ID="txtFromDate" runat="server" 
                                CssClass="datepicker startdate nav-search-input-1"></asp:TextBox>
                        </td>
                        <td class="bolder">To:
                        </td>
                        <td>
                            <asp:TextBox ID="txtToDate" runat="server" 
                                CssClass="datepicker startdate nav-search-input-1"></asp:TextBox>
                            <asp:Button ID="btnSearchSummary" runat="server" title="click here to show report." CssClass="btn btn-success btn-mini pull-right"
                                Text="Show Report" ClientIDMode="Static" OnClientClick="return CheckValidation();"
                                OnClick="btnsubmit_Click" />
                        </td>


                        <td>
                            <asp:Button ID="btnExport" runat="server" title="click here to export excel." CssClass="btn btn-success btn-mini pull-right"
                                Text="Export" ClientIDMode="Static" OnClientClick="return CheckValidation();"
                                OnClick="btnexportexcel_Click" />
                            <%--<asp:Button ID="btnExport1" runat="server" title="click here to export excel." CssClass="btn btn-success btn-mini pull-right"
                                Text="Export" ClientIDMode="Static" OnClientClick="return CheckValidation();"
                                OnClick="btnexportexcel2_Click"  Visible="false"/>--%>
                             
                            <%--input type="button" runat="server" class="btn btn-mini btn-success pull-right" id="btnFilter" value="Filter Record"
                        onclick="return CheckValidation();" onclick="return btnFilter_onclick()" />--%>
                            </td>
                        </tr>
                    </table>
            </div>

            <div style="padding: 10px 20px 0px 20px;">
                <center>
                    <asp:Panel ID="pnk" runat="server" ScrollBars="Auto">
                        <div class="row-fluid">
                            <%--<rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%"
                            ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt">
                        </rsweb:ReportViewer>--%>
                            <table>
                                <tbody>
                                    <tr>
                                        <td class="text-center" colspan="2">DAKSHIN HARYANA BIJLI VITRAN NIGAM LIMITED</td>
                                    </tr>
                                    <tr>
                                        <td class="text-center" colspan="2">Circle wise abstract of Pending PHED application</td>
                                    </tr>
                                    <tr class="text-center">
                                        <td style="text-align: right; padding-right: 20px;">From Date:
                                        <asp:Label ID="lblFromDate" runat="server" Style="color: white;"></asp:Label></td>

                                        <td style="text-align: left; padding-left: 20px;">To Date: 
                                        <asp:Label ID="lblToDate" runat="server" Style="color: white;"></asp:Label></td>

                                    </tr>
                                    <%-- <tr class="text-center">
                                    <td colspan="2" style="text-align:center;">Category: All</td>
                                    
                                </tr>--%>
                                    <tr>
                                        <td colspan="2" style="padding: 0px;">
                                            <div id="tbl1" runat="server">
                                                <table>
                                                    <thead class="text-center">
                                                        <tr>
                                                            <th>Sr. No</th>
                                                            <th>Circle Name</th>
                                                            <th>No. of Pending applications as on
                            <asp:Label ID="pendinfromdate" runat="server"></asp:Label></th>
                                                            <th>No. of Applications received from
                            <asp:Label ID="lblAppFromDate1" runat="server"></asp:Label>
                                                                to
                            <asp:Label ID="lblAppToDate2" runat="server"></asp:Label></th>
                                                            <th>Total Received Applications</th>
                                                            <th>No. of applications released from
                            <asp:Label ID="lblApprelFromDate1" runat="server"></asp:Label>
                                                                to
                            <asp:Label ID="lblApprelToDate1" runat="server"></asp:Label></th>
                                                            <th>Pending Within 30 Days</th>
                                                            <th>Pending Outside 30 Days</th>
                                                            <th>Total Pending Applications</th>
                                                            <th>Pending  for Initial Payment</th>
                                                            <th>Rejected Application</th>
                                                            <th>Rejected Connection Due to Non Payment </th>
                                                            <th>Rejected Connection With Other Reason</th>




                                                        </tr>
                                                    </thead>
                                                    <tbody style="text-align:center;">
                                                        <asp:Literal ID="ltrrptPending" runat="server"></asp:Literal>
                                                        <tr>
                                                            <td style="border-right: none;"><strong style="margin: 20px;">Total</strong></td>
                                                            <td style="border-left: none;"></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton1" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton1_Click"></asp:LinkButton></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton2" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton2_Click"></asp:LinkButton></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton3" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton3_Click"></asp:LinkButton></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton4" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton4_Click"></asp:LinkButton></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton5" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton5_Click"></asp:LinkButton></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton6" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton6_Click"></asp:LinkButton></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton7" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton7_Click"></asp:LinkButton></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton8" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton8_Click"></asp:LinkButton></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton9" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton9_Click"></asp:LinkButton></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton10" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton10_Click"></asp:LinkButton></td>
                                                            <td>
                                                                <asp:LinkButton ID="lnkButton11" runat="server" Text="" Style="font-family: Arial; font-size: 10pt; font-weight: 700; font-style: normal; text-decoration: none; color: #000;" OnClick="lnkButton11_Click"></asp:LinkButton></td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>

                                             <div id="tbl2" runat="server" visible="false">
                                            <table>
                                                <thead>
                                                    <tr>
                                                        <th style="border: 1px solid;">Sr. No.</th>
                                                        <th style="border: 1px solid; padding: 1px 49px;">Circle Name</th>
                                                        <th style="border: 1px solid;">Subdivision Name</th>
                                                        <th style="border: 1px solid;">E-Form No.</th>
                                                        <%--<th style="border: 1px solid;">HEPC CAF PIN</th>--%>
                                                         <th style="border: 1px solid;">Name</th>
                                                        <th style="border: 1px solid;">Address</th>
                                                        <th style="border: 1px solid;">Mobile No.</th>
                                                        <%-- <th style="border: 1px solid;">Aadhar Card No.</th>--%>
                                                        <th style="border: 1px solid;">Load(From)</th>
                                                        <%--<th style="border: 1px solid;">Load(To)</th>
                        <th style="border: 1px solid;">BHP</th>--%>
                                                        <th style="border: 1px solid;">Category</th>
                                                        <%--<th style="border: 1px solid;">Existing AccountNo</th>--%>
                                                        <th style="border: 1px solid;">Application Type</th>
                                                        <th style="border: 1px solid;">State Govt Dept Code</th>
                                                        <th style="border: 1px solid;">Type Of Connection</th>
                                                        <%--<th style="border: 1px solid;">Location Type</th>--%>
                                                        <th style="border: 1px solid;">Submission Date</th>
                                                        <th style="border: 1px solid;">Initial Payment Date</th>
                                                        <%--<th style="border: 1px solid;">Application Acceptance Date</th>--%>
                                                        <th style="border: 1px solid;">Sanction Load Date</th>
                                                        <th style="border: 1px solid;">Issue of demand notice</th>
                                                        <th style="border: 1px solid;">Compliance of  DN date</th>
                                                        <th style="border: 1px solid;">SCO Issue Date</th>
                                                        <th style="border: 1px solid;">Release Date</th>


                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <asp:Literal ID="ltrDetailReport" runat="server"></asp:Literal>

                                                </tbody>
                                            </table>
                                        </div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </asp:Panel>
                </center>
            </div>
            <style>
                th, td {
                    border: 1px solid;
                }

                table {
                    width: 100%;
                    border: 1px solid;
                    border-collapse: collapse;
                }

                .text-center {
                    text-align: center;
                    background: #0000ff;
                    color: #fff;
                }

                #tbsurya tr td {
                    text-align: center;
                    white-space: nowrap;
                }

                #tbsurya th {
                    text-align: center;
                    padding: 4px;
                    white-space: nowrap;
                }
            </style>
        </div>
        <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
        <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
        <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
        <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
        <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
        <script type="text/javascript" src="https://www.google.com/jsapi"></script>

        <script type="text/javascript">
            $(document).ready(function () {
                var date = new Date();
                var currentMonth = date.getMonth();
                var currentDate = date.getDate();
                var currentYear = date.getFullYear();
                $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            });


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

                if ($("#txtFromDate").val().trim() == '') {
                    alert('Please select start date.');
                    $('#txtFromDate').focus();
                }

                else if ($("#txtToDate").val().trim() == '') {
                    alert('Please select end date.');
                    $('#txtToDate').focus();
                }

                else if ($("#txtFromDate").val().trim() != '' && $("#txtToDate").val().trim() != '') {
                    status = true;
                }

                return status;
            }
        </script>
    </form>
</body>
</html>
