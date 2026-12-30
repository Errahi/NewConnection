<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ROL_EOL_BHP_Change.aspx.cs" Inherits="ROL_EOL_BHP_Change"%>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">

    <meta charset="utf-8" />
    <title>MIS HT-Connection -
        <%=ApplicationName %>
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
    <!--fonts-->
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    <script type="text/javascript" >


    </script>
    <script type="text/javascript">
        (function (i, s, o, g, r, a, m) {
            i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
                (i[r].q = i[r].q || []).push(arguments)
            }, i[r].l = 1 * new Date(); a = s.createElement(o),
 m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
        })(window, document, 'script', '//www.google-analytics.com/analytics.js', 'ga');
        ga('create', 'UA-5596104-18', '112.196.3.243');
        ga('send', 'pageview');
    </script>
    <script type="text/javascript" >


</script>
    <style type="text/css">
        rect
        {
            width: 120px !important;
            height: 90px !important;
        }
        g
        {
            width: 120px !important;
            height: 90px !important;
        }
        </style>
</head>
<body>
    <form id="form1" runat="server">
        <br />
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
    </div>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand"><a id="lnkHome" href="ConnectionDashboard.aspx" class="white" style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    
                   <li><a href="ConnectionDashboard.aspx" class="success" id="A1">Back To New Connection</a> </li>
                    <li><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px;
                        text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
                    </li>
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
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>
    <!--/.page-header-->
    <div class="row-fluid">
        <div id="dvWholeDetail" style="padding: 10px 20px 0px 20px;">
            <div>
               
            </div>
            <div>
                <h3><asp:Literal ID="lbl_message" runat="server"></asp:Literal></h3>
           </div>

            <table class="table table-bordered table-condensed">
                <tr>
                    <td width="30%">
             <h3 style="text-align:center">Change BHP </h3>
                 <table id="Table1" class="table table-bordered table-condensed">
                     <tr>
                        <td class="bolder">Select Type </td>
                        <td><asp:DropDownList ID="drpType" runat="server">
                            <asp:ListItem Value="0" >---Select---</asp:ListItem>
                            <asp:ListItem Value="1" >Online</asp:ListItem>
                            <asp:ListItem Value="2"> Offline</asp:ListItem>
                            </asp:DropDownList></td>
                    </tr>
                     <tr>
                        <td class="bolder">&nbsp;</td>
                        <td><asp:HiddenField runat="server" ID="hndApplicationID" /> </td>
                    </tr>
                     <tr>
                        <td class="bolder">Application No *</td>
                        <td><asp:TextBox ID="txt_application_no" runat="server" style="width: 205px;"></asp:TextBox>
                            <asp:Button ID="btn_check_application" runat="server" Text="Search" CssClass="btn btn-success" OnClick="btn_check_application_Click" />
                        </td>
                    </tr>
                     <tr>
                        <td class="bolder">Name :-</td>
                        <td><asp:TextBox runat="server" ID="tName"></asp:TextBox>
                            
                            <asp:Label runat="server" style="font-size:20;font-size:medium;" ID="lblName" ></asp:Label> <asp:Label Visible="false"  runat="server" ID="lblBHPForm" ></asp:Label> 
                            <asp:Label runat="server" Visible="false" ID="lblConnectedLoad" ></asp:Label> 
                        </td>
                    </tr>
                     <tr>
                     <td>Father/Husband/Director/Partner *</td>
                        <td><asp:TextBox ID="txt_FatherName" Enabled="false" MaxLength="100" runat="server"></asp:TextBox></td>
                    </tr>
                     <tr>
                     <td>Correspondence Address<br /><br />
                     </td>
                        <td><asp:TextBox ID="txt_CorrectTheFullAddress" Enabled="false" MaxLength="100" runat="server"></asp:TextBox></td>
                    </tr>
                    
                     <tr>
                     <td >&nbsp;</td>
                        <td><asp:Literal ID="lblBHP" runat="server"></asp:Literal></td>
                    </tr>
                    
                     <tr>
                     <td>BHP</td>
                        <td><asp:TextBox ID="txt_BHP"  class="decimalnumbersOnly one-digits"    MaxLength="100" runat="server"></asp:TextBox>
                            <asp:Button runat="server" Text="Convert" ID="butBhp" OnClick="butBhp_Click"   /> 
                        </td>
                    </tr>
                    
                     <tr>
                     <td>Connected Load</td>
                        <td><asp:TextBox ID="txt_ConvertLoad"  MaxLength="100" runat="server"></asp:TextBox></td>
                    </tr>
                    
                     <tr>
                     <td>Remarks *</td>
                        <td><asp:TextBox ID="txtRemarks"  MaxLength="100" runat="server"></asp:TextBox></td>
                    </tr>
                    
                     <tr>
                     <td >
                        </td>
                        <td><asp:Button ID="btn_submit" runat="server" Text="Submit" CssClass="btn btn-success" OnClick="btn_submit_Click" OnClientClick="return validation()" /></td>
                    </tr>
                </table>
                    </td>
                <td>
                </td>
            </tr>
        </table>
    </div>
        
    </div>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://www.google.com/jsapi"></script>
    <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
  
    <script>
       
        function validation()
        {


            var dropdown = document.getElementById("drpType");
            // Get the selected value
            var selectedValue = dropdown.value;
            if (selectedValue == "0") {
                alert("Select Application Type");
                dropdown.focus();
                return false;
            }
            // Display the selected value (you can use this value as needed)
            var application_no = $('#txt_application_no');
            if ($(application_no).val().trim() == "") {
                alert("Please Enter Application No");
                $(application_no).focus();
                return false;
            }

            var father = $('#txt_FatherName');
            if ($(father).val().trim() == "") {
                alert("Please Enter Father/Husband/Director/Partner");
                $(father).focus();
                return false;
            }

            var full_address = $('#txt_CorrectTheFullAddress').val();
            if ($(full_address).val().trim() == "") {
                 alert("Please Enter Correspondence Address");
                $(full_address).focus();
                return false;
            }

            var ConvertLoad = $('#txt_ConvertLoad').val();
            if ($(ConvertLoad).val().trim() == "") {
                alert("Please Enter Convert Load ");
                $(ConvertLoad).focus();
                return false;
            }

            var remarks = $('#txtRemarks').val();
            if ($(remarks).val().trim() == "") {
                alert("Please Enter Remarks ");
                return false;
            }

            return true;
        }

        


    </script>
    </form>
</body>
</html>
