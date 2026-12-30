<%@ Page Language="C#" AutoEventWireup="true" CodeFile="change_customer_form_data.aspx.cs" Inherits="change_customer_form_data"%>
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
             <h3 style="text-align:center">Change Customer Form Data</h3>
                 <table id="Table1" class="table table-bordered table-condensed">
                     <tr>
                        <td class="bolder">Application No *</td>
                        <td><asp:TextBox ID="txt_application_no" runat="server" style="width: 205px;"></asp:TextBox>
                            <asp:Button ID="btn_check_application" runat="server" Text="Search" CssClass="btn btn-success" OnClick="btn_check_application_Click" />
                        </td>
                    </tr>
                    <tr>
                        <td class="bolder">Mobile *</td>
                        <td><asp:TextBox ID="txt_PhoneNumberPermanent" MaxLength="10" runat="server" ></asp:TextBox></td>
                    </tr>
                     <tr>
                        <td class="bolder">Plot/Flat No/House No *</td>
                        <td><asp:TextBox ID="txt_HousePermanent" runat="server" ></asp:TextBox></td>
                    </tr>
                    <tr>
                     <td>Address Line 1*</td>
                        <td><asp:TextBox ID="txt_StreetNamePermanent" MaxLength="100" runat="server"></asp:TextBox></td>
                    </tr>
                     <tr>
                     <td>Landmark *</td>
                        <td><asp:TextBox ID="txt_ColonyPermanent" MaxLength="100" runat="server"></asp:TextBox></td>
                    </tr>
                     <tr>
                     <td>City/Village *</td>
                        <td><asp:TextBox ID="txt_CityPermanent" MaxLength="100" runat="server"></asp:TextBox></td>
                    </tr>
                     <tr>
                     <td>PinCode *</td>
                        <td><asp:TextBox ID="txt_pincode" MaxLength="6" runat="server"></asp:TextBox></td>
                    </tr>
                     <tr>
                     <td>Father/Husband/Director/Partner *</td>
                        <td><asp:TextBox ID="txt_FatherName" MaxLength="100" runat="server"></asp:TextBox></td>
                    </tr>
                     <tr>
                     <td>Correspondence Address<br /><br />
                         <asp:CheckBox ID="chk_same_abow" onchange="return check_change()" Text="Same as Ablow" runat="server" />
                     </td>
                        <td><asp:TextBox ID="txt_CorrectTheFullAddress" MaxLength="100" runat="server"></asp:TextBox></td>
                    </tr>
                    
                     <tr>
                     <td>Account Holder *</td>
                        <td><asp:TextBox ID="txt_account_holder" MaxLength="100" runat="server"></asp:TextBox></td>
                    </tr>

                     <tr>
                     <td>Account Number *</td>
                        <td><asp:TextBox ID="txt_account_no" MaxLength="100" runat="server"></asp:TextBox></td>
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
    <script src="Scripts/Dashboard/DemandNoticeRollbackWithRemarks.js" type="text/javascript"></script>
    <script>
        function validation()
        {
            var application_no = $('#txt_application_no');
            if ($(application_no).val().trim() == "") {
                alert("Please Enter Application No");
                $(application_no).focus();
                return false;
            }
            var phone = $('#txt_PhoneNumberPermanent');
            if ($(phone).val().trim() == "") {
                alert("Please Enter Phone No");
                $(phone).focus();
                return false;
            }

            if ($(phone).val().trim() != "")
            {
                var phoneno = /^\d{10}$/;
                if (!$(phone).val().match(phoneno))
                {
                    alert("Please Enter Phone No");
                    $(phone).focus();
                    return false;
                }
            }
            var house = $('#txt_HousePermanent');
            if ($(house).val().trim() == "") {
                alert("Please Enter Plot/Flat No/House No");
                $(house).focus();
                return false;
            }
            var streat = $('#txt_StreetNamePermanent');
            if ($(streat).val().trim() == "") {
                alert("Please Enter Address Line 1");
                $(streat).focus();
                return false;
            }
            var colony = $('#txt_ColonyPermanent');
            if ($(colony).val().trim() == "") {
                alert("Please Enter Landmark");
                $(colony).focus();
                return false;
            }
            var city = $('#txt_CityPermanent');
            if ($(city).val().trim() == "") {
                alert("Please Enter City/Village");
                $(city).focus();
                return false;
            }
            var pincode = $('#txt_pincode');
            if ($(pincode).val().trim() == "") {
                alert("Please Enter PinCode");
                $(pincode).focus();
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

            var _account_holder = $('#txt_account_holder');
            if ($(_account_holder).val().trim() == "") {
                alert("Please Enter Account Holder Name");
                $(_account_holder).focus();
                return false;
            }
            var _account_no = $('#txt_account_no');
            if ($(_account_no).val().trim() == "") {
                alert("Please Enter Account Number");
                $(_account_no).focus();
                return false;
            }
            return true;
        }

        $("#chk_same_abow").click(function () {
             if ($(this).is(':checked'))
             {
                 var Landmark = $('#txt_ColonyPermanent').val().trim() ? 'near ' + $('#txt_ColonyPermanent').val() + '' : '';
                 var PermanentAddress = $('#txt_HousePermanent').val().trim() + ' ' + $('#txt_StreetNamePermanent').val().trim() + ' ' + $('#txt_CityPermanent').val().trim() + ' ' + Landmark + ' ' + $('#txt_pincode').val().trim();
                 $('#txt_CorrectTheFullAddress').val(PermanentAddress);
            }
             else
             {
                 $('#txt_CorrectTheFullAddress').val('');
            }
        })


    </script>
    </form>
</body>
</html>
