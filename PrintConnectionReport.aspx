<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeFile="PrintConnectionReport.aspx.cs" Inherits="PrintConnectionReport" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<%@ Register Assembly="Anthem" Namespace="Anthem" TagPrefix="anthem" %>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
    <html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>MIS Search HT Connection -
       <%-- <%=ApplicationName %>--%>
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
    <!--fonts->-
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />

    
   
    <style type="text/css">
        
#ui-datepicker-div
    {
        z-index: 9999999;
    }
        .sendEmail
        {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-color: #1798C4 #1798C4 #1487AD !important;
            color: #333333;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            border-radius: 6px 6px 6px 6px !important;
            font-size: 12px !important;
            line-height: normal !important;
            padding: 9px 14px !important;
        }
        .all-things
        {
            background: linear-gradient(to bottom, #727A86 0%, #505864 100%) repeat scroll 0 0 rgba(0, 0, 0, 0);
            border-bottom: 2px solid #CCCCCC;
            color: #FFFFFF;
            font-size: 16px;
            padding: 6px 10px;
        }
        .span_pageing ul
        {
            margin: 0;
            padding: 0;
        }
        .span_pageing ul li
        {
            display: inline;
            list-style: none outside none;
            margin: 0;
            padding: 0;
        }
        .span_pageing ul li a
        {
            border: 1px solid #EFEFEF;
            color: #FFFFFF;
            font-size: 12px;
            margin-right: 2px;
            padding: 2px 5px;
            text-decoration: none;
        }
        img {
    border: 0 none;
    height: auto;
    max-width: 100%;
    vertical-align: middle;
    width: 100px;
}
    </style>
</head>
<body>
 <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    
     <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">                   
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
    <div class="span12" >
    &nbsp;
    </div>
    <div style="clear:both;" ></div>
    <div class="row-fluid">
        <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%"
            Font-Size="8pt">
        </rsweb:ReportViewer>
    </div>
    </form>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
</body>
</html>
