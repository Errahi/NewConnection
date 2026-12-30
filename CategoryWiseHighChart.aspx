<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="CategoryWiseHighChart.aspx.cs" Inherits="CategoryWiseHighChart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <link href="bootstrap/css/tipTip.css" rel="stylesheet" type="text/css" />
    <link href="bootstrap/css/jquery.orgchart.css" rel="stylesheet" type="text/css" />
    <!-- 2. Add the JavaScript to initialize the chart on document ready -->
    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <span id="lblTile">Consumer/ New Connection/ PDCO</span>
        </div>
    </div>
    <div class="row-fluid">
        <div class="span12">
            <div id="dvBillGraphDetail" style="height: 500px; overflow-x: auto;">
                <%=strHierarchy %>
            </div>
        </div>
    </div>
    <div id="dvGraphDetailByParameter" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal" aria-hidden="true">
                ×</button>
            <div>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i>Detail <span id="dvHeadingDetail" style="color: #fff; margin-left: 20px;">
                    </span>
                </h4>
            </div>
        </div>
        <div id="dvHighChartLoading" style="display: none; margin: 5px 0px 0px 200px;">
            <img id="imgLoader" style="margin-left: 248px;" src="bootstrap/img/loading.png" />
            <strong>loading....</strong>
        </div>
        <div class="modal-body" id="dvAppendChart" style="height: 330px;">
        </div>
    </div>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/bootstrap.js" type="text/javascript"></script>
    <%--  <script defer="defer" src="Scripts/jquery.tipTip.js" type="text/javascript"></script>--%>
    <script src="Scripts/jquery.orgchart.js" type="text/javascript"></script>
    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
    <script type="text/javascript">
        //        $("div").tipTip({ edgeOffset: 10 });
        $('#chart-source').orgChart({
            container: $('#chart-container'),
            stack: true,
            interactive: true
            //nodeClicked: onChartNodeClicked
        });

//        $('.btnAction').click(function () {
//            $('#dvHeadingDetail').html('');
//            $('#dvAppendChart').html('');
//            $('#dvGraphDetailByParameter').modal('show');
//            $('#dvHighChartLoading').show();
//            var _type = 0;
//            var _group = 0;
//            var _category = 0;
//            var _subDivision = 0;
//            var _RoleType = 0;
//            var _value = 0;
//            _type = $(this).attr('typeval');
//            _group = $(this).attr('GroupID');
//            _category = $(this).attr('CatID');
//            _subDivision = $(this).attr('SubDiv');
//            _value = $(this).attr('id');
//            _RoleType = $(this).attr('RoleType');

//            //alert(_RoleType)
//            // alert('Type:' + _type + ' Value : ' + _value + ' Group' + _group + ' Category:' + _category + ' SubDiv:' + _subDivision);

//            // ************************  Get PopDetail for SubDivision by [RoleType =3] *************************************
//            if (_RoleType == 3) {
//                $.ajax({
//                    type: "POST",
//                    url: "CommonService.asmx/GetGraphHierarchyDetailByType",
//                    data: JSON.stringify({ Type: _type, Value: _value, Group: _group, Category: _category, SubDivision: _subDivision }),
//                    contentType: "application/json; charset=utf-8",
//                    dataType: "json",
//                    success: function (result) {
//                        html = '';
//                        var _GroupDetail = 'NA';
//                        var _spanHeading = 'NA';
//                        var strData = eval('(' + result.d + ')');
//                        if (_type == 1) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> Group </th> <th> ledger </th> <th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead> <tbody>";
//                            _spanHeading = 'Sub Division Name';
//                        }
//                        if (_type == 2) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> Group </th> <th> ledger </th> <th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead> <tbody>";
//                            _spanHeading = 'Category Name';
//                        }
//                        if (_type == 3) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> ledger </th> <th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead> <tbody>";
//                            _spanHeading = 'Group';
//                        }
//                        if (_type == 4) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th> <th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead><tbody>";
//                        }
//                        if (strData.GraphDetail.length > 0) {
//                            var j = 1;
//                            for (var i = 0; i < strData.GraphDetail.length; i++) {
//                                //alert(strData.ExceptionList[0].RoleType.toString());
//                                var Group = strData.GraphDetail[i].Group;
//                                Group = Group - 100;
//                                if (_type == 1) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + Group + "</td><td>" + strData.GraphDetail[i].Ledger + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                    _GroupDetail = '' + strData.GraphDetail[i].SubDivisionName + '';
//                                }
//                                if (_type == 2) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + Group + "</td><td>" + strData.GraphDetail[i].Ledger + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                    _GroupDetail = '' + strData.GraphDetail[i].BCName + '';
//                                }
//                                if (_type == 3) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].Ledger + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                    _GroupDetail = '' + Group + '';
//                                }
//                                if (_type == 4) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                }
//                                j++;
//                            }
//                            html += "</tbody></table>";
//                            if (_type != 4) {
//                                $('#dvHeadingDetail').html('' + _spanHeading + ': ' + _GroupDetail + '');
//                            }
//                            else if (_type == 4) {
//                                _spanHeading = 'Ledger';
//                                $('#dvHeadingDetail').html('' + _spanHeading + ': ' + _value + '');
//                            }
//                            $('#dvAppendChart').html(html);
//                            html = '';

//                            $('#dvHighChartLoading').hide();

//                        }
//                        else {
//                            html = '<div style="margin-top:5px;margin-left:100px;">No Data Found</div>';
//                            $('#dvAppendChart').html(html);
//                            html = '';
//                            $('#dvHighChartLoading').hide();
//                        }

//                    },
//                    error: function (xhr) { }
//                });
//            }
//            // ************************  Get PopDetail for SC by [RoleType =2] *************************************
//            else if (_RoleType == 2) {
//                $.ajax({
//                    type: "POST",
//                    url: "CommonService.asmx/GetGraphHierarchyDetailByTypeForSC",
//                    data: JSON.stringify({ Type: _type, Value: _value, Group: _group, Category: _category, SubDivision: _subDivision }),
//                    contentType: "application/json; charset=utf-8",
//                    dataType: "json",
//                    success: function (result) {
//                        html = '';
//                        var _GroupDetail = 'NA';
//                        var _spanHeading = 'NA';
//                        var strData = eval('(' + result.d + ')');
//                        if (_type == 1) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> Name </th><th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead> <tbody>";
//                            _spanHeading = 'District Name';
//                        }
//                        if (_type == 2) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> Name </th><th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead> <tbody>";
//                            _spanHeading = 'Division Name';
//                        }
//                        if (_type == 3) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> Name </th><th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead> <tbody>";
//                            _spanHeading = 'Sub-Division';
//                        }
//                        if (_type == 4) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> Name </th> <th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead><tbody>";
//                            _spanHeading = 'Category';
//                        }
//                        if (strData.GraphDetail.length > 0) {
//                            var j = 1;
//                            for (var i = 0; i < strData.GraphDetail.length; i++) {
//                                if (_type == 1) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].Name + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                }
//                                if (_type == 2) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].Name + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                }
//                                if (_type == 3) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].Name + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                }
//                                if (_type == 4) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].Name + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                }
//                                j++;
//                            }
//                            html += "</tbody></table>";
//                            if (_type) {
//                                $('#dvHeadingDetail').html('' + _spanHeading + ': ' + _value + '');
//                            }
//                            $('#dvAppendChart').html(html);
//                            html = '';

//                            $('#dvHighChartLoading').hide();

//                        }
//                        else {
//                            html = '<div style="margin-top:5px;margin-left:100px;">No Data Found</div>';
//                            $('#dvAppendChart').html(html);
//                            html = '';
//                            $('#dvHighChartLoading').hide();
//                        }

//                    },
//                    error: function (xhr) { }
//                });
//            }

//            // ***********************************  MD Case  ****************************************
//            else if (_RoleType == 1) {
//                $.ajax({
//                    type: "POST",
//                    url: "CommonService.asmx/GetGraphHierarchyDetailByTypeForMD",
//                    data: JSON.stringify({ Type: _type, Value: _value, Group: _group, Category: _category, SubDivision: _subDivision }),
//                    contentType: "application/json; charset=utf-8",
//                    dataType: "json",
//                    success: function (result) {
//                        html = '';
//                        var _GroupDetail = 'NA';
//                        var _spanHeading = 'NA';
//                        var strData = eval('(' + result.d + ')');
//                        if (_type == 1) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> Name </th><th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead> <tbody>";
//                            _spanHeading = 'Head Office';
//                        }
//                        if (_type == 2) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> Name </th><th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead> <tbody>";
//                            _spanHeading = 'District Name';
//                        }
//                        if (_type == 3) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> Name </th><th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead> <tbody>";
//                            _spanHeading = 'Division Name';
//                        }
//                        if (_type == 4) {
//                            html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th><th> Name </th> <th> Bill Unit </th> <th> Previous Net Amount </th> <th> Paid Total </th> <th> Net Amount </th> <th> Arrear </th> <th> SOP </th> <th> FSA </th></tr> </thead><tbody>";
//                            _spanHeading = 'Sub-Division';
//                        }
//                        if (strData.GraphDetail.length > 0) {
//                            var j = 1;
//                            for (var i = 0; i < strData.GraphDetail.length; i++) {
//                                if (_type == 1) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].fsName + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                }
//                                if (_type == 2) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].fsName + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                }
//                                if (_type == 3) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].fsName + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                }
//                                if (_type == 4) {
//                                    html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].fsName + "</td><td>" + strData.GraphDetail[i].BillUnit + "</td><td class='green'>" + strData.GraphDetail[i].PrevRaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].RaiseAmount + "</td><td class='green'>" + strData.GraphDetail[i].ArialTotal + "</td><td class='green'>" + strData.GraphDetail[i].NetSOP + "</td><td class='green'>" + strData.GraphDetail[i].NetFSA + "</td></tr>";
//                                }
//                                j++;
//                            }
//                            html += "</tbody></table>";
//                            if (_type) {
//                                $('#dvHeadingDetail').html('' + _spanHeading + ': ' + _value + '');
//                            }
//                            $('#dvAppendChart').html(html);
//                            html = '';

//                            $('#dvHighChartLoading').hide();

//                        }
//                        else {
//                            html = '<div style="margin-top:5px;margin-left:100px;">No Data Found</div>';
//                            $('#dvAppendChart').html(html);
//                            html = '';
//                            $('#dvHighChartLoading').hide();
//                        }

//                    },
//                    error: function (xhr) { }
//                });
//            }
//            else {
//                $('#dvHighChartLoading').hide();
//            }
//            return false;
//        });
        function onChartNodeClicked(node) {

        }
    </script>
</asp:Content>
