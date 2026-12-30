<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ErrorPage.aspx.cs" Inherits="ErrorPage" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Error Page</title>
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    <link href="Consumer/css/user-page-css.css" rel="stylesheet" type="text/css" />
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    
</head>
<body>
 <div class="navbar navbar-inverse">
                <div class="navbar-inner">
                    <div class="container-fluid">
                        <a href="javascript:void(0);" class="brand"><small><i class="icon-unlock-alt"></i>Dakshin
                            Haryana Bijli Vitran Nigam </small></a>
                        <!--/.brand-->
                        <ul class="nav ace-nav pull-right">
                            <li class="grey" style="padding: 12px 3px;"><a title="See Detail" data-toggle="dropdown"
                                class="dropdown-toggle" href="javascript:void(0);"><i class="icon-tasks"></i><span
                                    id="NewMessage" class="badge badge-grey">0</span> </a>
                              
                            </li>
                            <li class="light-blue user-profile"><a data-toggle="dropdown" href="javascript:void(0);"
                                class="user-menu dropdown-toggle">
                                <img class="nav-user-photo" src="../themes/images/user.png" alt="Jason's Photo" />
                                <span id="user_info"><small>Welcome,</small>
                                 
                                </span><i class="icon-caret-down"></i></a>
                              
                            </li>
                        </ul>
                        <!--/.w8-nav-->
                    </div>
                    <!--/.container-fluid-->
                </div>
                <!--/.navbar-inner-->
            </div>
    <form id="form1" runat="server">
    <div>
    <h1>Error Page</h1>
    <center>
    <h3>An Error has occured</h3>
    <p>An unexpected error occurred on our website. The website administrator has been notified to resolve the technical issue.</p><br />
    <a href="Login.aspx" style="text-decoration:none;" >Return to Login page.</a>
    </center>
    <div style="clear:both;" ></div>
    </div>
    </form>
</body>
</html>
