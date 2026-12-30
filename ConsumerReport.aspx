<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ConsumerReport.aspx.cs" Inherits="ConsumerReport" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta content="" charset="utf-8" />
    <title>HT-Connection Report</title>
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <link rel="stylesheet" type="text/css" href="css/animate-custom.css" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <link rel="stylesheet" href="../themes/font-awesome/css/font-awesome.min.css" />
    <!--[if IE 7]>
		  <link rel="stylesheet" href="themes/font-awesome/css/font-awesome-ie7.min.css" />
		<![endif]-->
    <!--page specific plugin styles-->
    <link rel="stylesheet" href="../themes/css/w8.min.css" />
    <!--fonts-->
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="../themes/css/w8.min.css" />
    <link rel="stylesheet" href="../themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="../themes/css/w8-skins.min.css" />
    <link href="Consumer/css/user-page-css.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="Form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <div class="container-fluid">
        <center>
            <h1>
                <span>Haryana Bijli Vitran Nigam </span>
            </h1>
        </center>
    </div>
    <div class="container" style="background: #eee; margin: 20px auto;">
        <div id="container_demo" class="alert-block alert-Msg">
            <div id="wrapper" style="min-height: 50px !important;">
                <div id="dvTitle">
                    <div id="dvDescription" style="padding: 12px 0 0 29px; vertical-align: top; font-size: 14px;
                        line-height: 28px;">
                        <center>
                            <h4>
                                <span>HARYANA BIJLI VITRAN NIGAM TRACKING OF ONLINE NEW CONNECTION</span>
                            </h4>
                        </center>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div style="background: #fff;" class="container">
        <div class="row-fluid">
            <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%"
                ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt">
            </rsweb:ReportViewer>
        </div>
    </div>
    </form>
</body>
</html>
