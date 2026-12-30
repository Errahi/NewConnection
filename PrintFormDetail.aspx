<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PrintFormDetail.aspx.cs"
    Inherits="PrintFormDetail" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<%@ Register Assembly="Anthem" Namespace="Anthem" TagPrefix="anthem" %>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <link rel="stylesheet" type="text/css" href="css/animate-custom.css" />
    <link href="bootstrap/css/table.css" rel="stylesheet" type="text/css" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <div class="container">
        <div class="row-fluid">
            <div>
                <h1>
                    <img src="bootstrap/img/HVPNLOGO.jpg" style="height: 99px;" />
                    <span class="white">Haryana Bijli Vitran Nigam </span>
                </h1>
            </div>
        </div>
        <div id="container_demo">
            <div id="wrapper" style="min-height: 50px !important;">
                <div id="dvTitle">
                    <div id="dvLogo" style="float: left;">
                        <img alt="" src="bootstrap/img/uhbvn.PNG" height="120" width="120" />
                    </div>
                    <div id="dvDescription" style="padding: 30px 0 0 142px; vertical-align: top;">
                        <p>
                            HARYANA BIJLI VITRAN NIGAM LTD APPLICATION & AGREEMENT FORM IN RESPECT OF H.T. INDUSTRIAL
                            / STEEL FURNACES/ BULK SUPPLY / PUBLIC WATER WORKS SUPPLY ON HT (ABOVE 70 KW) /
                            RAILWAYS FOR TRACTION SUPPLY
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div class="row-fluid">
        <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%"
            Font-Size="8pt">
        </rsweb:ReportViewer>
    </div>
    </form>
</body>
</html>
