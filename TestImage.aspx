<%@ Page Language="C#" Title="TestImage" AutoEventWireup="true" CodeFile="TestImage.aspx.cs"
    Inherits="TestImage" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="utf-8" />
    <title>Uttar Haryana bijli vitran nigam</title>
    <meta name="description" content="jQuery fullsizable Example" />
    <meta name="author" content="Matthias Schmidt - http://m-schmidt.eu" />
    <!-- Arquivos utilizados pelo jQuery lightBox plugin -->
    <script type="text/javascript" src="js/jquery.js"></script>
    <script type="text/javascript" src="js/jquery.lightbox-0.5.js"></script>
    <link rel="stylesheet" type="text/css" href="css/jquery.lightbox-0.5.css" media="screen" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="themes/font-awesome/css/font-awesome.min.css" />
    <!--[if IE 7]>
		  <link rel="stylesheet" href="themes/font-awesome/css/font-awesome-ie7.min.css" />
		<![endif]-->
    <!--fonts-->
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    <link href="Consumer/css/user-page-css.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript">
        $(function () {
            $('.ver a').lightBox();
        });
    </script>
    <style type="text/css">
        /* jQuery lightBox plugin - Gallery style */
        .ver
        {
            background-color: #444;
            padding: 10px;
            width: 520px;
        }
        .ver ul
        {
            list-style: none;
        }
        .ver ul li
        {
            display: inline;
        }
        .ver ul img
        {
            border: 5px solid #3e3e3e;
            border-width: 5px 5px 20px;
            width: 200px;
            height: 200px;
        }
        .ver ul a:hover img
        {
            border: 5px solid #fff;
            border-width: 5px 5px 20px;
            color: #fff;
        }
        .ver ul a:hover
        {
            color: #fff;
        }
    </style>
</head>
<body>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <a href="javascript:void(0);" class="brand"><small><i class="icon-unlock-alt"></i>Uttar
                    Haryana Bijli Vitran Nigam </small></a>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    <li class="light-blue user-profile" style="width: 150px; margin-right: -20px;"><a
                        data-toggle="dropdown" href="javascript:void(0);" class="user-menu dropdown-toggle">
                        <img class="nav-user-photo" width="150" height="150" src="../themes/images/user.png"
                            alt="Jason's Photo" />
                        <span id="user_info"><small style="font-size: 12px;">Welcome,
                            <asp:Label ID="lblUserName" runat="server"></asp:Label></small></span> </a>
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
    <div>
        <center>
            <fieldset style="width: 800px;">
                <legend>Documents</legend>
                <asp:DataList ID="rptVerify" runat="server" RepeatDirection="Horizontal" CssClass="ver"
                    RepeatColumns="3">
                    <ItemTemplate>
                        <ul>
                            <li><a href="<%# Eval("Filepath").ToString().TrimStart('/') %>">
                                <img src='<%# Eval("Filepath").ToString().TrimStart('/') %>' alt="" width="200" height="200" />
                            </a></li>
                        </ul>
                    </ItemTemplate>
                </asp:DataList>
            </fieldset>
        </center>
    </div>
    <div>
    </div>
</body>
</html>
