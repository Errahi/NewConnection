<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="HighChartFeeder.aspx.cs" Inherits="HighChartFeeder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <link href="bootstrap/css/tipTip.css" rel="stylesheet" type="text/css" />
    <link href="bootstrap/css/jquery.orgchart.css" rel="stylesheet" type="text/css" />
    <!-- 2. Add the JavaScript to initialize the chart on document ready -->
    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <span id="lblTile">Feeder Wise Chart</span> <a class="btn btn-small btn-danger no-radius pull-right"
                style="margin-right: 40px;" href="HighChart.aspx?SubDivision=<%= Request.QueryString["SubDivision"] %>&Cycle=<%= Request.QueryString["Cycle"] %>">
                View Chart</a>
        </div>
    </div>
    <div id="dvBillGraphDetail" style="height: 500px; overflow-x: auto;">
        <%=strHierarchy %>
    </div>
    <div id="dvGraphDetailByParameter" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i>Detail
            </h4>
        </div>
        <div id="dvHighChartLoading" style="display: none; margin: 5px 0px 0px 200px;">
            <img id="imgLoader" style="margin-left: 248px;" src="bootstrap/img/loading.png" />
            <strong>loading....</strong>
        </div>
        <h4 style="text-align: center;" class="smaller lighter green">
            <i class="icon-list alert-success"></i><span style="color: Green">Detail</span>
        </h4>
        <div class="modal-body" id="dvAppendChart" style="height: 330px;">
        </div>
    </div>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/bootstrap.js" type="text/javascript"></script>
    <%--  <script defer="defer" src="Scripts/jquery.tipTip.js" type="text/javascript"></script>--%>
    <script src="Scripts/jquery.orgchart.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
    <script type="text/javascript">
        //        $("div").tipTip({ edgeOffset: 10 });
        $('#chart-source').orgChart({
            container: $('#chart-container'),
            stack: true,
            interactive: true,
            nodeClicked: onChartNodeClicked
        });

        $('.btnAction').click(function () {
            $('#dvAppendChart').html('');
            $('#dvGraphDetailByParameter').modal('show');
            $('#dvHighChartLoading').show();
            var _type = $(this).attr('typeval');
            var _value = '';
            _value = $(this).attr('id');
            $.ajax({
                type: "POST",
                url: "CommonService.asmx/GetGraphHierarchyFeederDetailByType",
                data: JSON.stringify({ Type: _type, Value: _value }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (result) {
                    html = '';
                    var strData = eval('(' + result.d + ')');
                    if (_type == 1) {
                        html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th> <th> DivisionName </th> <th> Group </th> <th> ledger </th> <th> Previous Total </th> <th> Paid Total </th> <th> Defaulter </th> <th>  Net Total </th><th>  Unit Received </th><th> UnitConsumed </th> </tr> </thead> <tbody>";
                    }
                    if (_type == 2) {
                        html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th> <th> CategoryName </th> <th> Group </th> <th> ledger </th> <th> Previous Total </th> <th> Paid Total </th> <th> Defaulter </th> <th>  Net Total </th><th>  Unit Received </th><th> UnitConsumed </th> </tr> </thead> <tbody>";
                    }
                    if (_type == 3) {
                        html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th> <th> Group </th> <th> ledger </th> <th> Previous Total </th> <th> Paid Total </th> <th> Defaulter </th> <th>  Net Total </th><th>  Unit Received </th><th> UnitConsumed </th> </tr> </thead> <tbody>";
                    }
                    if (_type == 4) {
                        html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th>Sr. No</th> <th> Previous Total </th> <th> Paid Total </th> <th> Defaulter </th> <th>  Net Total </th><th>  Unit Received </th><th> UnitConsumed </th> </tr> </thead><tbody>";
                    }
                    if (strData.GraphDetail.length > 0) {
                        var j = 1;
                        for (var i = 0; i < strData.GraphDetail.length; i++) {
                            //alert(strData.ExceptionList[0].RoleType.toString());
                            var Group = strData.GraphDetail[i].Group;
                            Group = Group - 100;
                            if (_type == 1) {
                                html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].SubDivisionName + "</td><td>" + Group + "</td><td>" + strData.GraphDetail[i].Ledger + "</td><td class='green'>" + strData.GraphDetail[i].PrevTotal + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].Defaulter + "</td><td class='green'>" + strData.GraphDetail[i].NetTotal + "</td><td class='green'>" + strData.GraphDetail[i].UnitReceived + "</td><td class='green'>" + strData.GraphDetail[i].UnitConsumed + "</td></tr>";
                            }
                            if (_type == 2) {
                                html = html + "<tr><td>" + j + "</td><td>" + strData.GraphDetail[i].BCName + "</td><td>" + Group + "</td><td>" + strData.GraphDetail[i].Ledger + "</td><td class='green'>" + strData.GraphDetail[i].PrevTotal + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].Defaulter + "</td><td class='green'>" + strData.GraphDetail[i].NetTotal + "</td><td class='green'>" + strData.GraphDetail[i].UnitReceived + "</td><td class='green'>" + strData.GraphDetail[i].UnitConsumed + "</td></tr>";
                            }
                            if (_type == 3) {
                                html = html + "<tr><td>" + j + "</td><td>" + Group + "</td><td>" + strData.GraphDetail[i].Ledger + "</td><td>" + strData.GraphDetail[i].PrevTotal + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].Defaulter + "</td><td class='green'>" + strData.GraphDetail[i].NetTotal + "</td><td class='green'>" + strData.GraphDetail[i].UnitReceived + "</td><td class='green'>" + strData.GraphDetail[i].UnitConsumed + "</td></tr>";
                            }
                            if (_type == 4) {
                                html = html + "<tr><td>" + j + "</td><td class='green'>" + strData.GraphDetail[i].PrevTotal + "</td><td class='green'>" + strData.GraphDetail[i].PaidTotal + "</td><td class='green'>" + strData.GraphDetail[i].Defaulter + "</td><td class='green'>" + strData.GraphDetail[i].NetTotal + "</td><td class='green'>" + strData.GraphDetail[i].UnitReceived + "</td><td class='green'>" + strData.GraphDetail[i].UnitConsumed + "</td></tr>";
                            }
                            j++;
                        }
                        html += "</tbody></table>"
                        $('#dvAppendChart').html(html);
                        //window.open('', window, 'resizable=no,width=200,height=200','menubar=no','location=no','toolbar=no','scrollbars=auto');
                        html = '';
                        $('#dvHighChartLoading').hide();
                    }
                    else {
                        html = '<div style="margin-top:5px;margin-left:100px;">No Data Found</div>';
                        $('#dvAppendChart').html(html);
                        html = '';
                        $('#dvHighChartLoading').hide();
                    }

                },
                error: function (xhr) { }
            });
            return false;
        })
        function onChartNodeClicked(node) {

        }
     
       
    </script>
</asp:Content>
