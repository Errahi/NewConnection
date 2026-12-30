<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BillDetail.aspx.cs" Inherits="BillDetail" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bill Detail</title>
    <link href="bootstrap/css/bootstrap-responsive.css" rel="stylesheet" type="text/css" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" type="text/css" />
    <link href="bootstrap/css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
    <div id="dvBillGraphDetail">
        
    </div>
    </form>
   
    <%--<script src="bootstrap/js/bootstrap.js" type="text/javascript"></script>
    <script src="bootstrap/js/bootstrap.min.js" type="text/javascript"></script>--%>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
    <script type="text/javascript">
       google.load("visualization", "1", { packages: ["corechart"] });
        google.setOnLoadCallback(drawChart);
        function drawChart() {
        var data = google.visualization.arrayToDataTable([
          ['Cycle', 'BillUnits'],
            <%=strData %>
        ]);

            var options = {
                title: '2013 Bill Wise Detail',
                hAxis: { title: '', titleTextStyle: { color: 'red'} },
                height: 300
            };

            var chart = new google.visualization.ColumnChart(document.getElementById('dvBillGraphDetail'));
            chart.draw(data, options);
            
            chart.draw(data, options);
        }
    </script>
</body>
</html>
