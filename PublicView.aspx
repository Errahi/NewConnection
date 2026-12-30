<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PublicView.aspx.cs" Inherits="PublicView" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>MIS HT-Connection -
        <%=ApplicationName %>
        Haryana Bijli Vitran Nigam</title>
    <meta name="description" content="This is page-header (.page-header &gt; h1)" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <link rel="stylesheet" type="text/css" href="css/styled.css">
    <link href="https://fonts.googleapis.com/css?family=Roboto+Condensed" rel="stylesheet">
    <link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
    <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
    <style type="text/css">
        .container {
            width: 1284px !important;
        }

        .brand a {
            color: #fff;
            font-size: 24px;
            text-decoration: none;
        }

        .navbar-inverse {
            background-color: #3187a5;
            border-color: #3187a5;
        }

        .loader {
            margin-left: 648px;
            margin-top: 200px;
            position: fixed;
            border: 16px solid #f3f3f3;
            border-radius: 50%;
            border-top: 16px solid #00bcd4;
            border-right: 16px solid #e67e22;
            border-bottom: 16px solid #00bcd4;
            border-left: 16px solid #27ae60;
            width: 120px;
            height: 120px;
            -webkit-animation: spin 2s linear infinite;
            animation: spin 2s linear infinite;
            z-index: 9999;
        }

        .modal {
            display: none; /* Hidden by default */
            position: fixed; /* Stay in place */
            z-index: 1; /* Sit on top */
            left: 0;
            top: 0;
            width: 100%; /* Full width */
            height: 100%; /* Full height */
            overflow: auto; /* Enable scroll if needed */
            background-color: rgb(0,0,0); /* Fallback color */
            background-color: rgba(0,0,0,0.4); /* Black w/ opacity */
        }

        /* Modal Content/Box */
        .modal-content {
            background-color: #fefefe;
            margin: 6% auto; /* 15% from the top and centered */
            padding: 20px;
            border: 1px solid #888;
            width: 80%; /* Could be more or less, depending on screen size */
        }

        /* The Close Button */
        .close {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
        }

            .close:hover,
            .close:focus {
                color: black;
                text-decoration: none;
                cursor: pointer;
            }

        @-webkit-keyframes spin {
            0% {
                -webkit-transform: rotate(0deg);
            }

            100% {
                -webkit-transform: rotate(360deg);
            }
        }

        @keyframes spin {
            0% {
                transform: rotate(0deg);
            }

            100% {
                transform: rotate(360deg);
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <a id="dlink" style="display: none;"></a>
        <div class="loader">
        </div>
        <div class="Dashboard container">
            <div class="navbar navbar-inverse" style="margin-bottom: 0px">
                <div class="navbar-inner">
                    <div class="container-fluid">
                        <small class="brand"><a id="lnkHome" href="javascript:void(0)" class="white"
                            runat="server" style="text-decoration: none; cursor: none">
                            <%=Logo%>
                            <%=ApplicationName%>
                        Haryana Bijli Vitran Nigam </a></small>
                        <!--/.brand-->
                        <ul class="nav ace-nav pull-right">
                            <li></li>
                            <li></li>
                            <li></li>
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
                <!-- End Hidden Area -->
            </div>
            <!--/.page-header-->
            <div class="row">
                <%--<div class="col-xs-12">
            <h3>
                UTTAR HARYANA BIJLI VITRAN NIGAM</h3>
        </div>--%>
                <div class="col-xs-12">
                    <form method="post">
                        <div class="DP">
                            <div class="col-md-2 col-sm-2" style="position: relative; display: inline-table; padding-left: 0px;">
                                <asp:DropDownList ID="ddlCircle" runat="server" ClientIDMode="Static" onchange="binddivision()"
                                    class="form-control" Style="width: 163px;">
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-2 col-sm-2" style="position: relative; display: inline-table; padding-left: 0px;">
                                <asp:DropDownList ID="ddlDivision" runat="server" ClientIDMode="Static" onchange="bindsubdivision()"
                                    class="form-control" Style="width: 120px;">
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-2 col-sm-2" style="position: relative; display: inline-table; padding-left: 0px;">
                                <asp:DropDownList ID="ddlSubDivision" runat="server" ClientIDMode="Static" class="form-control" onchange="binddata('0', 1);"
                                    Style="width: 120px;">
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-2 col-sm-2" style="position: relative; display: inline-table; padding-left: 0px;">
                                <input type="text" name="" id="txtfromdate" value="01-04-2022" style="padding: 10px;">
                                <%--<input type="text" name="" id="txtfromdate" value="01-01-2022" style="padding: 10px;">--%>
                                <span style="" class="calendar"><i class="fa fa-calendar" aria-hidden="true"></i>
                                </span>
                            </div>
                            <div class="col-md-2 col-sm-2" style="position: relative; display: inline-table;">
                                <input type="text" name="" id="txttodate" value="30-04-2022" style="padding: 10px;">
                                <span style="" class="calendar"><i class="fa fa-calendar" aria-hidden="true"></i>
                                </span>
                            </div>
                            <input type="button" class="btn btn-primary btn-sucess" value="Filter" id="btnFilter" />
                        </div>
                        <div class="DP">
                            <div class="col-md-6 col-sm-6" style="position: relative; display: inline-table;">
                                <span class="margin-left:30px;">( Results between <span id="spnfromdate"></span>  and
                            <span id="spntodate"></span>) </span>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-12">
                    <div class="button-section">
                        <a href="#" class="db-blue">Legends</a> <a href="#" class="db-skyblue">Total</a>
                        <%--<a href="#" class="db-green">Within Time (30 days)</a> <a href="#" class="db-orage">Beyond Time (Above 30 days)</a>--%>
                        <a href="#" class="db-green">Within Time</a> <a href="#" class="db-orage">Beyond Time</a>

                    </div>
                </div>
            </div>
            <br />
            <div class="tab">
                <button class="tablinks" onclick="binddata('0',this);" type="button" id="brnfirst">
                    All</button>
                <button class="tablinks" onclick="binddata('1',this);" type="button">
                    New connection</button>
                <button class="tablinks" onclick="binddata('2',this)" type="button">
                    Reconnection</button>
                <button class="tablinks" onclick="binddata('3',this)" type="button">
                    Extension of Load</button>
                <button class="tablinks" onclick="binddata('4',this)" type="button">
                    Reduction of Load</button>
                <button class="tablinks" onclick="binddata('5',this)" type="button">
                    Change of Name</button>
                <button class="tablinks" onclick="binddata('6',this)" type="button">
                    Extension+Change of Name</button>
            </div>
            <div class="all-tabs">
                <div id="Firm" class="tabcontent">
                    <%--<div class="col-lg-12">
                    <div class="registration">
                    </div>
                    <div class="application">
                        <h6>
                            Applications Received</h6>
                    </div>
                    <div class="approved">
                        <h6>
                            Approved</h6>
                    </div>
                    <div class="approved" style="width:67px">
                        <h6>
                            Rejected</h6>
                    </div>
                    <div class="approved four">
                        <h6>
                            Pending</h6>
                    </div>
                </div>--%>
                </div>
            </div>
            <!-- buttons -->
            <div id="myModal" class="modal">
                <!-- Modal content -->
                <div class="modal-content" style="height: 400px; overflow: scroll; overflow-x: hidden;">
                    <span class="close">&times;</span><br />
                    <h4>
                        <i class="icon-edit"></i><span style="color: #fff;" id="headComplaint">Connection Details</span>
                        <button type="button" style="vertical-align: top; float: right; margin-right: 20px; margin-top: -10px;"
                            class="btn btn-xs btn-success no-radius" onclick="return tableToExcel();">
                            <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                        </button>

                    </h4>



                    <div style="text-align: center">
                        <span id="spntitle" style="font-weight: bold; font-size: 16px;">Apply connections detail</span>
                    </div>

                    <br />
                    <table class="table table-bordered" id="tblComplaint">
                        <thead>
                            <tr>
                                <th>Sr. No.
                                </th>
                                <th>Application No.
                                </th>
                                <th>Consumer Name
                                </th>
                                <th>Mobile No.
                                </th>
                                <th>Category
                                </th>
                                <th>Load(in KW)
                                </th>
                                <th>Date Of Application
                                </th>
                                <th id="thdate">
                                    <span id="spndate">Released Date</span>
                                </th>

                            </tr>
                        </thead>
                        <tbody id="tbody">
                        </tbody>
                    </table>
                </div>
            </div>
            <script>
                var tableId = 'tblComplaint';
                $(document).ready(function () {
                    var d = new Date();
                    var month = d.getMonth() + 1;
                    var day = d.getDate();
                    var output = (day < 10 ? '0' : '') + day + '-' + (month < 10 ? '0' : '') + month + '-' + d.getFullYear();
                    bindCircle();
                    $('#spnfromdate').html('01-04-2017');
                    $('#spntodate').html(output);
                    $("#txttodate").val(output);
                    $('#btnFilter').click(function () {
                        binddata(0, 1);
                    });
                    $('.close').click(function () {
                        $('#myModal').hide();
                    });
                });
                $(function () {
                    $("#txttodate").datepicker({
                        dateFormat: 'dd-mm-yy'
                    });
                });

                $(function () {
                    $("#txtfromdate").datepicker({
                        dateFormat: 'dd-mm-yy'
                    });
                });
                function showmodel(obj, obj1, obj2) {
                    obj = obj.replace('_', ' ');
                    binddatabyCategory(obj, obj1, obj2);
                }
                function bindCircle() {
                    $.ajax({
                        type: "POST",
                        url: "PublicView.aspx/BindCircle",
                        data: JSON.stringify({}),
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (result) {
                            var strData = eval('(' + result.d + ')');
                            var html = '<option value=0>All</option>';
                            for (var i = 0; i < strData.district.length; i++) {
                                html = html + "<option value='" + strData.district[i].id + "'>" + strData.district[i].name + "</option>";
                            }
                            if ($('[id$=dbType]').val() == 'dh')
                                html = html + "<option value='-1'>SE/R-APDRP</option>";
                            else
                                html = html + "<option value='-1'>CGM Commerical</option>";
                            $("#ddlCircle").html(html);
                            binddivision();
                        }
                    });
                }
                function binddivision() {
                    var circleCode = $('#ddlCircle').val();
                    $.ajax({
                        type: "POST",
                        url: "PublicView.aspx/BindDivision",
                        data: JSON.stringify({ circleCode: circleCode }),
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (result) {
                            var strData = eval('(' + result.d + ')');
                            var html = '<option value=0>All</option>';
                            for (var i = 0; i < strData.division.length; i++) {
                                html = html + "<option value='" + strData.division[i].id + "'>" + strData.division[i].name + "</option>";
                            }
                            $("#ddlDivision").html(html);
                            bindsubdivision();
                        }
                    });
                }
                function bindsubdivision() {
                    var divCode = $('#ddlDivision').val();
                    $.ajax({
                        type: "POST",
                        url: "PublicView.aspx/BindSubDivision",
                        data: JSON.stringify({ divCode: divCode }),
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (result) {
                            var strData = eval('(' + result.d + ')');
                            var html = '<option value=0>All</option>';
                            for (var i = 0; i < strData.subdivision.length; i++) {
                                html = html + "<option value='" + strData.subdivision[i].id + "'>" + strData.subdivision[i].name + "</option>";
                            }
                            $("#ddlSubDivision").html(html);
                            binddata(0, 1);
                        }
                    });
                }
                function binddatabyCategory(cat, obj, obj1) {
                    var html = '';
                    $('.loader').show();

                    if (obj == 4) {
                        $('#spndate').html('Status');
                        $('#spntitle').html('Applied Connections Detail');
                    }
                    else if (obj == 5) {
                        $('#spndate').html('Rejected Date');
                        $('#spntitle').html('Rejected Connections Detail');
                    }
                    else if (obj == 6 || obj == 7 || obj == 8) {
                        $('#spndate').html('Reason');
                        $('#spntitle').html('Pending Connections Detail');
                    }
                    else {
                        $('#spntitle').html('Approved Connections Detail');
                        $('#spndate').html('Released Date');
                    }

                    var circlecode = $('#ddlCircle').val();
                    var divcode = $('#ddlDivision').val();
                    var subdivcode = $('#ddlSubDivision').val();
                    var fromdate = $('#txtfromdate').val();
                    var todate = $('#txttodate').val();
                    $('#spnfromdate').html(fromdate);
                    $('#spntodate').html(todate);
                    $.ajax({
                        type: "POST",
                        url: "PublicView.aspx/bindDatawithtype",
                        data: JSON.stringify({ CircleCode: circlecode, DivCode: divcode, SubDivCode: subdivcode, Category: cat, fromdate: fromdate, todate: todate, Type: obj, categorytype: obj1 }),
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (result) {
                            $('#myModal').show();
                            $('.loader').hide();
                            var strData = eval('(' + result.d + ')');
                            if (strData.data.length > 0) {
                                for (var i = 0; i < strData.data.length; i++) {
                                    html = html + "<tr><td>" + (i + 1) + "</td><td>" + strData.data[i]["ApplicationNumber"] + "</td><td>" + strData.data[i]["Name"] + "</td><td>" + strData.data[i]["PhoneNumberPermanent"] + "</td><td>" + strData.data[i]["CategoryConnection"] + "</td><td>" + strData.data[i]["ConnectedLoad"] + "</td><td>" + strData.data[i]["ApplyDate"] + "</td><td>" + (strData.data[i]["Status"] == '' ? (strData.data[i]["Pending"] == '' ? strData.data[i]["DateOfConnectionRelease"] : strData.data[i]["Pending"]) : strData.data[i]["Status"]) + "</td></tr>";
                                }
                            }
                            else
                                html = html + "<tr><td colspan='7'>No record found</td></tr>";
                            $('#tbody').html(html);


                        }
                    });
                }

                function binddata(newconnectionType, obj) {
                    $('button').removeClass('active');
                    if (obj == 1) {
                        $('#brnfirst').addClass('active');
                    }
                    else
                        $(obj).addClass('active');

                    var circlecode = $('#ddlCircle').val();
                    var divcode = $('#ddlDivision').val();
                    var subdivcode = $('#ddlSubDivision').val();
                    var fromdate = $('#txtfromdate').val();
                    var todate = $('#txttodate').val();
                    var splitfromdate = fromdate.split('-');
                    var splittodate = todate.split('-');
                    if (parseInt(splitfromdate[2].toString()) > parseInt(splittodate[2].toString()) && (fromdate != "" && todate != "")) {
                        alert('Start date must be less than End date.');
                        $('#txtfromdate').val('');
                        $('#txtfromdate').focus();
                    }
                    else if (parseInt(splitfromdate[1].toString()) > parseInt(splittodate[1].toString()) && parseInt(splitfromdate[2].toString()) == parseInt(splittodate[2].toString()) && (fromdate != "" && todate != "")) {
                        alert('Start date must be less than End date.');
                        $('#txtfromdate').val('');
                        $('#txtfromdate').focus();
                    }
                    else if (parseInt(splitfromdate[0].toString()) > parseInt(splittodate[0].toString()) && parseInt(splitfromdate[1].toString()) == parseInt(splittodate[1].toString()) && parseInt(splitfromdate[2].toString()) == parseInt(splittodate[2].toString()) && (fromdate != "" && todate != "")) {
                        alert('Start date must be less than End date.');
                        $('#txtfromdate').val('');
                        $('#txtfromdate').focus();
                    }
                    else {
                        $('.loader').show();
                        $('#spnfromdate').html(fromdate);
                        $('#spntodate').html(todate);
                        $.ajax({
                            type: "POST",
                            url: "PublicView.aspx/bindDate",
                            data: JSON.stringify({ CircleCode: circlecode, DivCode: divcode, SubDivCode: subdivcode, newconnectionType: newconnectionType, fromdate: fromdate, todate: todate }),
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            success: function (result) {
                                $('.loader').hide();
                                //cat = cat.replace(' ', '_');
                                var strData = eval('(' + result.d + ')');
                                var TotalPrevPending = 0;
                                var GrandTotalConnection = 0;
                                var TotalApproved = 0;
                                var TotalIntimeApproved = 0;
                                var TotalAfterTimeApproved = 0;
                                var TotalRejected = 0;
                                var TotalPending = 0;
                                var TotalInTimePending = 0;
                                var TotalAfterTimePending = 0;
                                var html = '<div class="col-lg-12"><div class="registration"></div><div class="application"><h6>Previous Pending</h6></div><div class="application"><h6>Applications Received</h6></div><div class="approved"><h6>Approved</h6></div><div class="approved" style="width:68px"><h6>Rejected</h6></div>' +
                               '<div class="approved four"><h6>Pending</h6></div></div>';
                                for (var i = 0; i < strData.data.length; i++) {
                                    TotalPrevPending = Number(TotalPrevPending) + Number(strData.data[i].PreviousPending);
                                    GrandTotalConnection = Number(GrandTotalConnection) + Number(strData.data[i].TotalConnection);
                                    TotalRejected = Number(TotalRejected) + Number(strData.data[i].RejectedConnection);
                                    TotalApproved = Number(TotalApproved) + Number(strData.data[i].ApprovedConnection);
                                    TotalIntimeApproved = Number(TotalIntimeApproved) + Number(strData.data[i].OnTimeApproved);
                                    TotalAfterTimeApproved = Number(TotalAfterTimeApproved) + Number(strData.data[i].Aftertimeapproved);
                                    TotalPending = Number(TotalPending) + Number(strData.data[i].PendingConnection);
                                    TotalInTimePending = Number(TotalInTimePending) + Number(strData.data[i].InTimePending);
                                    TotalAfterTimePending = Number(TotalAfterTimePending) + Number(strData.data[i].AfterTimePending);
                                    html = html + "<div class='col-lg-12'><div class='registration'><h6>" + strData.data[i]["Category"] + "</h6></div><div class='application'><a href='javascript:void(0)'><span>" + strData.data[i]["PreviousPending"] + "</span></a></div><div class='application'><a href='javascript:void(0)'><span>" + strData.data[i]["TotalConnection"] + "</span></a></div><div class='approved'><a href='javascript:void(0)'><span>" + strData.data[i]["ApprovedConnection"] + "</span></a> <a href='javascript:void(0)'><span class='db-green'>" + strData.data[i]["OnTimeApproved"] + "</span></a><a href='javascript:void(0)'> <span class='db-orage'>" + strData.data[i]["Aftertimeapproved"] + "</span></a>" +
                                    "</div><div class='application' style='width:54px;'><a href='javascript:void(0)'><span style='margin:0px 7px;'>" + strData.data[i]["RejectedConnection"] + "</span></a></div><div class=approved style='margin-left:19px'><a href='javascript:void(0)'><span>" + strData.data[i]["PendingConnection"] + "</span></a><a href='javascript:void(0)'> <span class=db-green>" + strData.data[i]["InTimePending"] + "</span></a><a href='javascript:void(0)'> <span class=db-orage>" + strData.data[i]["AfterTimePending"] + "</span></a></div></div>";
                                }
                                html = html + "<div class='col-lg-12'><div class='registration'><h6>Grand Total</h6></div><div class='application'><a href='javascript:void(0)'><span>" + TotalPrevPending + "</span></a></div><div class='application'><a href='javascript:void(0)'><span>" + GrandTotalConnection + "</span></a></div><div class='approved'><a href='javascript:void(0)'><span>" + TotalApproved + "</span></a> <a href='javascript:void(0)'><span class='db-green'>" + TotalIntimeApproved + "</span></a><a href='javascript:void(0)'> <span class='db-orage'>" + TotalAfterTimeApproved + "</span></a>" +
                                    "</div><div class='application' style='width:54px;'><a href='javascript:void(0)'><span style='margin:0px 7px;'>" + TotalRejected + "</span></a></div><div class=approved style='margin-left:19px'><a href='javascript:void(0)'><span>" + TotalPending + "</span></a><a href='javascript:void(0)'> <span class=db-green>" + TotalInTimePending + "</span></a><a href='javascript:void(0)'> <span class=db-orage>" + TotalAfterTimePending + "</span></a></div></div>";
                                $('#Firm').html(html);

                            }
                        });
                    }
                    return false;
                }


                var tableToExcel = (function (e) {

                    var uri = 'data:application/vnd.ms-excel;base64,'
        , template = '<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns="http://www.w3.org/TR/REC-html40"><head><!--[if gte mso 9]><xml><x:ExcelWorkbook><x:ExcelWorksheets><x:ExcelWorksheet><x:Name>{worksheet}</x:Name><x:WorksheetOptions><x:DisplayGridlines/></x:WorksheetOptions></x:ExcelWorksheet></x:ExcelWorksheets></x:ExcelWorkbook></xml><![endif]--></head><body><table>{table}</table></body></html>'
        , base64 = function (s) { return window.btoa(unescape(encodeURIComponent(s))) }
        , format = function (s, c) { return s.replace(/{(\w+)}/g, function (m, p) { return c[p]; }) }
                    return function (table, name, filename) {

                        table = tableId;
                        name = "Report";
                        filename = "Report.xls";
                        if (table != "") {
                            var ua = window.navigator.userAgent;
                            var msie = ua.indexOf("Edge");

                            if (!table.nodeType) table = document.getElementById(table)
                            $(table).find(':not(:visible)').remove();
                            if (msie == -1) {
                                var ctx = { worksheet: name || 'Worksheet', table: table.innerHTML }
                                document.getElementById("dlink").href = uri + base64(format(template, ctx));    // dlink is the id of hyperlink that is placed in master page with attribute display none.
                                document.getElementById("dlink").download = filename;                           // You can set dlink any where in the page according to your requirement like <a id="dlink" style="display: none;"></a>
                                document.getElementById("dlink").click();
                            }
                            else {
                                var filename = 'file.csv';
                                var outputCSV = "<table>" + table.innerHTML + "</table>";
                                var blob1 = new Blob([outputCSV], { type: 'text/csv;charset=utf-8;' });
                                //convert to array
                                window.navigator.msSaveBlob(blob1, "download.csv");
                            }

                        }
                        else {
                            $('#notificationMsg').html('<center  class="msg-info">No Record Found.</center>');
                            $('#dvNotification').show();
                        }
                    }
                    tableId = '';
                })()
            </script>
        </div>
    </form>
</body>
</html>
