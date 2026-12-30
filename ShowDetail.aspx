<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ShowDetail.aspx.cs" Inherits="ShowDetail" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
    <link href="bootstrap/css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="bootstrap/css/bootstrap-responsive.css" rel="stylesheet" type="text/css" />
    <link href="bootstrap/css/tipTip.css" rel="stylesheet" type="text/css" />
    <link href="bootstrap/css/jquery.orgchart.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
    <div id="dvBillGraphDetail">
        <%=strHierarchy %>
    </div>
    <div id="dvGraphDetailByParameter" class="modal hide fade" tabindex="-1" role="dialog"
        aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal" aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i>Detail
            </h4>
        </div>
        <div id="dvloading" style="display: none; margin-top: 5px;">
            <img id="imgLoader" style="margin-left: 248px;" src="bootstrap/img/loading.png" />
            <strong>loading....</strong>
        </div>
        <div class="modal-body" id="dvAppendChart">
        </div>
    </div>
    </form>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/bootstrap.js" type="text/javascript"></script>
    <script src="Scripts/jquery.tipTip.js" type="text/javascript"></script>
    <script src="Scripts/jquery.orgchart.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $("div").tipTip({ edgeOffset: 10 });
        });


        $('#chart-source').orgChart({
            container: $('#chart-container'),
            stack: true,
            interactive: true,
            nodeClicked: onChartNodeClicked
        });
        function onChartNodeClicked(node) {
            $('#dvGraphDetailByParameter').modal('show');
            $('#dvloading').show();
            var _type = $(node).attr('type');
            var _value = '';

            if (_type == 1) {
                _value = $(node).find("em").html()
            }
            else if (_type == 2) {
                _value = $(node).find("span").eq(0).html();
            }
            else if (_type == 3) {
                _value = $(node).find("span").eq(0).html();
            }
            else if (_type == 4) {
                _value = $(node).find("span").eq(0).html();
            }

            $.ajax({
                type: "POST",
                url: "CommonService.asmx/GetGraphHierarchyDetailByType",
                data: JSON.stringify({ Type: _type, Value: _value }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (result) {
                    html = '';
                    var strData = eval('(' + result.d + ')');
                    if (_type == 1) {
                        html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th> DivisionName </th> <th> Group </th> <th> ledger </th> <th> Previous Total </th> <th> Paid Total </th> <th> Defaulter </th> <th>  Net Total </th> </tr> </thead> <tbody>";
                    }
                    if (_type == 2) {
                        html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th> CategoryName </th> <th> Group </th> <th> ledger </th> <th> Previous Total </th> <th> Paid Total </th> <th> Defaulter </th> <th>  Net Total </th> </tr> </thead> <tbody>";
                    }
                    if (_type == 3) {
                        html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr> <th> Group </th> <th> ledger </th> <th> Previous Total </th> <th> Paid Total </th> <th> Defaulter </th> <th>  Net Total </th> </tr> </thead> <tbody>";
                    }
                    if (_type == 4) {
                        html = "<table class='table table-bordered table-striped' id='tblDivision'> <thead> <tr><th> Previous Total </th> <th> Paid Total </th> <th> Defaulter </th> <th>  Net Total </th> </tr> </thead><tbody>";
                    }
                    if (strData.GraphDetail.length > 0) {
                        for (var i = 0; i < strData.GraphDetail.length; i++) {
                            //alert(strData.ExceptionList[0].RoleType.toString());
                            if (_type == 1) {
                                html = html + "<tr><td>" + strData.GraphDetail[i].SubDivisionName + "</td><td>" + strData.GraphDetail[i].Group + "</td><td>" + strData.GraphDetail[i].Ledger + "</td><td>" + strData.GraphDetail[i].PrevTotal + "</td><td>" + strData.GraphDetail[i].PaidTotal + "</td><td>" + strData.GraphDetail[i].Defaulter + "</td><td>" + strData.GraphDetail[i].NetTotal + "</td></tr>";
                            }
                            if (_type == 2) {
                                html = html + "<tr><td>" + strData.GraphDetail[i].BCName + "</td><td>" + strData.GraphDetail[i].Group + "</td><td>" + strData.GraphDetail[i].Ledger + "</td><td>" + strData.GraphDetail[i].PrevTotal + "</td><td>" + strData.GraphDetail[i].PaidTotal + "</td><td>" + strData.GraphDetail[i].Defaulter + "</td><td>" + strData.GraphDetail[i].NetTotal + "</td></tr>";
                            }
                            if (_type == 3) {
                                html = html + "<tr><td>" + strData.GraphDetail[i].Group + "</td><td>" + strData.GraphDetail[i].Ledger + "</td><td>" + strData.GraphDetail[i].PrevTotal + "</td><td>" + strData.GraphDetail[i].PaidTotal + "</td><td>" + strData.GraphDetail[i].Defaulter + "</td><td>" + strData.GraphDetail[i].NetTotal + "</td></tr>";
                            }
                            if (_type == 4) {
                                html = html + "<tr><td>" + strData.GraphDetail[i].PrevTotal + "</td><td>" + strData.GraphDetail[i].PaidTotal + "</td><td>" + strData.GraphDetail[i].Defaulter + "</td><td>" + strData.GraphDetail[i].NetTotal + "</td></tr>";
                            }
                        }
                        html += "</tbody></table>"
                        $('#dvAppendChart').html(html);
                        //window.open('', window, 'resizable=no,width=200,height=200','menubar=no','location=no','toolbar=no','scrollbars=auto');
                        html = '';
                        $('#dvloading').hide();
                    }
                    else {
                        html = '<div style="margin-top:5px;margin-left:100px;">No Data Found</div>';
                        $('#dvAppendChart').html(html);
                        html = '';
                        $('#dvGraphDetailByParameter').modal('show');
                    }

                },
                error: function (xhr) { }
            });
        }
       
    </script>
</body>
</html>
