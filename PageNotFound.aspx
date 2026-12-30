<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PageNotFound.aspx.cs" Inherits="ErrorPage" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Page Not Fond</title>
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    <link href="Consumer/css/user-page-css.css" rel="stylesheet" type="text/css" />
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
</head>
<body>
    <form id="form1" runat="server" style="margin-top: -13px; margin-left: -20px;">
    <div class="container-fluid grey" style="margin-top: -13px; margin-left: -20px;">
        <!--/.brand-->
        <ul class="ace-nav">
            <li class="grey" style="padding: 12px 3px; list-style: none;"><a href="javascript:void(0);"
                class="brand"><small class="brand">
                    <img src="bootstrap/img/dhbvn_small.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                    Nigam </small></a></li>
            <li class="light-blue user-profile" style="list-style: none;"><a data-toggle="dropdown"
                href="javascript:void(0);" class="user-menu dropdown-toggle">
                <img class="nav-user-photo" src="../themes/images/user.png" alt="Jason's Photo" />
                <span id="user_info"><small>Welcome</small> </span><i class="icon-caret-down"></i>
            </a></li>
        </ul>
        <!--/.w8-nav-->
    </div>
    <!--/.container-fluid-->
    <div>
        <center>
            <h1>
                Page Not Found</h1>
            <p>
                The page you requested could not be found.</p>
            <br />
            <a href="Login.aspx" style="text-decoration: none;">Return to Login page.</a>
        </center>
        <div style="clear: both;">
        </div>
    </div>
    </form>
</body>
</html>
