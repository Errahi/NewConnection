<%@ Page Language="C#" AutoEventWireup="true" CodeFile="OnlineApplyNewCon.aspx.cs" Inherits="OnlineApplyNewCon" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html" />
    <title>DHBVN APPLICATION FORM</title>
    <meta name="author" content="Jake Rocheleau" />
    <%--<link rel="stylesheet" type="text/css" href="bootstrap/css/bootstrap.min.css" />--%>
    <style type="text/css">
        .datatable {
            width: 99%;
        }


        .submitbtn {
            background-image: linear-gradient(#97c16b, #8ab959);
            border-bottom: 1px solid #648c3a;
            color: #fff;
            cursor: pointer;
            height: 35px;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            text-shadow: 1px 1px 0px rgba(0,0,0,0.3);
            overflow: hidden;
            outline: none;
            width: 200px;
        }

        .submitbtnNew {
            background-image: linear-gradient(#97c16b, #8ab959);
            border-bottom: 1px solid #648c3a;
            border-radius: 6px;
            color: #fff;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            height: 35px;
            outline: medium none;
            overflow: hidden;
            text-shadow: 1px 1px 0 rgba(0, 0, 0, 0.3);
            width: 100px;
        }

        .modal.fade.in {
            top: 5%;
        }

        .modal.fade {
            top: -25%;
            transition: opacity 0.3s linear 0s, top 0.3s ease-out 0s;
        }

        .fade.in {
            opacity: 1;
        }

        .modal {
            background-clip: padding-box;
            background-color: #fff;
            border: 1px solid rgba(0, 0, 0, 0.3);
            border-radius: 6px;
            box-shadow: 0 3px 7px rgba(0, 0, 0, 0.3);
            left: 50%;
            margin-left: -487px;
            outline: 0 none;
            position: fixed;
            top: 10%;
            width: 971px;
            z-index: 1050;
        }

        .fade {
            opacity: 0;
            transition: opacity 0.15s linear 0s;
        }

        .modal-header {
            background: #006dcc none repeat scroll 0 0;
            border-bottom: 3px solid #000000;
            padding: 9px 15px;
        }

        .btn:first-child {
        }

        button.btn, input.btn[type="submit"] {
            left: 0;
            top: 0;
        }

        .pull-right {
            float: right;
        }

        .btn-danger {
            background-color: #da4f49;
            background-image: linear-gradient(to bottom, #ee5f5b, #bd362f);
            background-repeat: repeat-x;
            border-color: #bd362f #bd362f #802420;
            color: #fff;
            text-shadow: 0 -1px 0 rgba(0, 0, 0, 0.25);
        }

        .btn {
            background-color: #f5f5f5;
            background-image: linear-gradient(to bottom, #fff, #e6e6e6);
            background-repeat: repeat-x;
            border-bottom: 0 none #b3b3b3;
            border-radius: 4px;
            border-right: 0 none #e6e6e6;
            border-top: 0 none #e6e6e6;
            box-shadow: 0 1px 0 rgba(255, 255, 255, 0.2) inset, 0 1px 2px rgba(0, 0, 0, 0.05);
            color: #333;
            cursor: pointer;
            display: inline;
            font-size: 14px;
            line-height: 20px;
            margin-bottom: 0;
            padding: 0px 12px;
            text-align: center;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.75);
            vertical-align: middle;
        }

        .modal-body {
            max-height: 400px;
            overflow-y: auto;
            padding: 15px;
            position: relative;
        }

        label {
            display: block;
            margin-bottom: 5px;
            padding-top: 10px;
        }
        .editbtn {
            background-image: linear-gradient(#97c16b, #8ab959);
            border-bottom: 1px solid #648c3a;
            color: #fff;
            cursor: pointer;
            border-radius: 6px;
            text-shadow: 1px 1px 0px rgb(0 0 0 / 30%);
            overflow: hidden;
            outline: none;
            width: 52px;
        }


        .searchmemberdetail {
            background-image: linear-gradient(#97c16b, #8ab959);
            border-bottom: 1px solid #648c3a;
            color: #fff;
            cursor: pointer;
            border-radius: 6px;
            text-shadow: 1px 1px 0px rgb(0 0 0 / 30%);
            overflow: hidden;
            outline: none;
            width: 135px;
        }
    </style>
    <link href="css/NewConStyle.css" rel="Stylesheet" type="text/css" />
    <link href="css/CalendarControl.css" rel="stylesheet" type="text/css" />
    <link href="css/wss.css" rel="stylesheet" type="text/css" />
    <script>
        (function (i, s, o, g, r, a, m) {
            i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
                (i[r].q = i[r].q || []).push(arguments)
            }, i[r].l = 1 * new Date(); a = s.createElement(o),
  m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
        })(window, document, 'script', '//www.google-analytics.com/analytics.js', 'ga');

        ga('create', 'UA-75630360-2', 'auto');
        ga('send', 'pageview');

    </script>
</head>
<body>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;">
        <div style="margin: 175px 0 0 0px;">
            <img id="img1" src="bootstrap/img/processing.gif" />
            <strong>loading....</strong>
        </div>
    </div>
    <div id="dvSaveloading" style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;">
        <div style="margin: 175px 0 0 0px;">
            <img id="img2" src="bootstrap/img/processing.gif" />
            <strong>saving....</strong>
        </div>
    </div>
    <form onsubmit="return false">
        <%--<a href="javascript: void(0)" class="submitbtn" style="padding-top: 10px; width: 30%;"
        onclick="window.open('http://112.196.3.254/applicationform/testpay.aspx?name='+document.getElementById('hdnRegistrationNumber').value)">
        Online Payment </a>--%>
        <div class="container">
            <div class="header">
                <div style="background-color: #7EBAE7;" class="navbar-inner">
                    <div style="width: 45%; float: left;">
                        <img src="bootstrap/img/dhbvn_small.png" />
                        <h2 style="float: right; margin-right: 68px;">Dakshin Haryana Bijli Vitran Nigam
                        </h2>
                    </div>
                    <%-- <div style="width: 50%; float: right;">
                    <img src="bootstrap/img/dhbvn_small.png">
                    <h2 style="float: right; margin-right: 84px;">
                        Dakshin Haryana Bijli Vitran Nigam
                    </h2>
                </div>--%>
                </div>
            </div>
            <div class="clear">
            </div>
            <div class="wrapper">
                <!-- left navigation starts -->
                <table width="100%" border="0" cellspacing="0" cellpadding="0">
                    <tr>
                        <td class="content_td">
                            <!-- page content starts -->
                            <div id="dvApply" class="page_content">
                                <table width="100%" border="0" cellspacing="0" cellpadding="0">
                                    <tr>
                                        <td id="centralcolumn">
                                            <!--Page Title Starts-->
                                            <div class="title_container">
                                                <h1 style="margin-left: 370px;">Online Application form for New Connection
                                                </h1>
                                            </div>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>

                                            
                                            <table class="datatable BorderThin ppp" id="Table1" width="100%" cellspacing="0" cellpadding="0"
                                                border="0">
                                                <tbody>
                                                    <tr class="td_even">




                                             <td class="label_holder">
                                                            <span class="right"><span>Applicant Type :<span style="color: Red;" class="error">*</span>:</span></span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <span class="left">
                                                                <select id="ddlProfession" style="width: 220px;" onchange="return FillProfession();"
                                                                    tabindex="7">
                                                                    <option value="0">--- Select ---</option>
                                                                    <option value="Individual">Individual</option>
                                                                    <option value="State Govt Department or Institution">State Govt Department or Institution</option>
                                                                    <option value="Central Govt Department or Institution">Central Govt Department or Institution</option>
                                                                    <option value="Private Institution or establishment">Private Institution or establishment</option>
                                                                </select>
                                                            </span>
                                                        </td>

                                                         <td>
                                                            <span class="right">Application For: <span style="color: Red;" class="error">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <select id="ddlNewConnReConn" class="select_field" tabindex="5" style="width: 79%;">
                                                                    <option value="1">New connection</option>
                                                                    <option value="2" id="opreconnection">Reconnection</option>
                                                                    <option value="3" id="opEOL">Extension of Load</option>
                                                                    <option value="4" id="opROL">Reduction of Load</option>
                                                                    <option value="5" id="opCN">Change of Name</option>
                                                                    <%--    <option value="6">Extension+Change of Name</option>--%>
                                                                </select>
                                                            </span>
                                                        </td>



                                                        
                                                        <td>
                                                            <span class="right"><span>Category:</span><span class="red">*</span> </span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <select id="ddlCategoryOfConnection" class="select_field" tabindex="3">
                                                                    <option value="0">--- Select ---</option>
                                                                    <option value="DS">Domestic (DS)</option>
                                                                    <option value="NDS">Non-Domestic (NDS)</option>
                                                                    <option value="AP">Agriculture Pump (AP)</option>
                                                                    <option value="HT Industry">HT Industry</option>
                                                                    <option value="LT Industry">LT Industry</option>
                                                                    <option value="BS">Bulk Supply</option>
                                                                    <option value="RT">Railway Traction</option>
                                                                    <option value="DMRC">DMRC</option>
                                                                    <option value="IHDL">Independent Hording or Decorative Light</option>
                                                                    <option value="SL">Street Light</option>
                                                                    <option value="PWW">Public Water Wrok</option>
                                                                    <option value="LI">Lift Irrigation</option>
                                                                    <option value="BDS">Bulk Supply Domestic</option>
                                                                    <!--<option value="Saubhagya" id="opCSaubhgya">Saubhagya</option>-->
                                                                    <option value="FPO">FPO</option>
                                                                    <option value="EVCS">Electric Vehicle Charging Station-NDS</option>
                                                                </select>
                                                            </span>
                                                        </td>
                                                         </tr>
                                                        <tr style="display: none;" id="tr_FamilyID" class="even">
                                                        <td id="td_lblFamilyID" class="bolder" style="display: none;" colspan="3">
                                                            <span class="right"><span>Enter Family/Aadhar ID</span><span style="color: Red; margin-left: 2px;" class="error">*</span>
                                                            </span>
                                                        </td>
                                                        <td id="td_txtFamilyID" style="display: none;" colspan="2">
                                                            <input type="text" runat="server" title="Family ID..."
                                                                maxlength="12" class="inp_field" id="txtPPPFamilyID" clientidmode="Static" />
                                                            <button tabindex="40" onclick="return BindPPPMemberDetail();" style="text-decoration: none; cursor: pointer;" class="searchmemberdetail" id="btnFindMember" title="click here to search member detail.">
                                                                Search Member Detail</button>

                                                        </td>

                                                    </tr>
                                                    <tr style="display: none;" id="tr_MemberDetail" class="even">
                                                        <td id="td_MemberDetail" style="display: none;">
                                                            <span class="right"><span>Select Member</span><span style="color: Red; margin-left: 2px;" class="error">*</span>
                                                            </span>
                                                        </td>
                                                        <td id="td_ddlMemberDetail" style="display: none;" colspan="2">
                                                            <select tabindex="2" id="ddlMember" class="select_field">
                                                                <option value="0">--- Select ---</option>
                                                            </select>
                                                            <button tabindex="40" onclick="return SendOTP();" style="text-decoration: none; cursor: pointer;" class="searchmemberdetail" id="btnSendOTP" title="click here to send OTP.">
                                                                Send OTP</button>
                                                        </td>
                                                        <td id="td_OTPLabel" style="display: none;">
                                                            <span class="right"><span>Enter Valid OTP</span><span style="color: Red; margin-left: 2px;" class="error">*</span>
                                                            </span>
                                                        </td>
                                                        <td id="td_OTPText" colspan="3" style="display: none;">
                                                            <input type="text" runat="server" title="Enter OTP..."
                                                                maxlength="10" class="inp_field" id="txtEnterOTP" clientidmode="Static" />

                                                            <button tabindex="40" onclick="return ValidateOTP();" style="text-decoration: none; cursor: pointer;" class="searchmemberdetail" id="btnValidateOTP" title="click here to validate OTP.">Validate OTP</button>
                                                        </td>
                                                    </tr>


                                                </tbody>
                                            </table>


                                            <table width="100%" border="0" cellpadding="0" cellspacing="0" class="datatable notppp">
                                                <tr class="td_header_rounded">
                                                    <td class="left">&nbsp;
                                                    </td>
                                                    <td class="center">
                                                        <span id="lblGeneralInfo">General Information<span id="spnKnowSubdiv"><a onclick="return FindArea();"
                                                            style="cursor: pointer; margin-left: 5px;">Click Here If you dont know your subdivision</a></span></span>
                                                    </td>
                                                    <td class="right" style="padding-left: 40px; text-align: left !important;">
                                                        <%--&nbsp; <a style="cursor: pointer;" onclick="return FindArea();">Click Here If you dont
                                                        know your subdivision</a>--%>
                                                    </td>
                                                </tr>
                                            </table>
                                            <table class="datatable BorderThin notppp" id="Table1" width="100%" cellspacing="0" cellpadding="0"
                                                border="0">
                                                <tbody>
                                                    <tr class="td_even">
                                                        <td>
                                                            <span class="right"><span id="ConsumerCategoryResource">Circle :</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <select tabindex="1" style="width: 79%" id="ddlCircle" class="select_field">
                                                                    <option value="0">--- Select ---</option>
                                                                </select>
                                                            </span>
                                                        </td>
                                                        <td>
                                                            <span class="right"><span id="Others">SubDivision:</span></span>
                                                        </td>
                                                        <td>
                                                            <select tabindex="2" style="width: 79%" id="ddlSubDivision" class="select_field">
                                                                <option value="0">--- Select ---</option>
                                                            </select>
                                                        </td>

                                                    </tr>
                                                    <tr class="td_odd">
                                                        <td>
                                                            <span class="right"><span>Date:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <input type="text" tabindex="4" id="txtDate" disabled="disabled" value="" />
                                                            </span>
                                                            <div id="dvFromdate" style="display: none;" class="col-3">
                                                                <label>
                                                                    From Date
                                                                <input id="txtFromDateTEmp" class="nav-search-input input-large datepicker" maxlength="10" />
                                                                </label>
                                                            </div>
                                                            <div id="dvTodate" style="display: none;" class="col-3">
                                                                <label>
                                                                    To Date
                                                                <input id="txtToDate" class="nav-search-input input-large datepicker" maxlength="10" />
                                                                </label>
                                                            </div>
                                                        </td>
                                                       
                                                       
                                                        <td>
                                                            <span class="right">Type of Supply: <span class="error" style="color: Red;">*</span></span>
                                                        </td>
                                                        <td>
                                                            <select id="ddlTypeOfConnection" tabindex="6" class="select_field" style="width: 81%;">
                                                                <option value="2">Permanent</option>
                                                                <option value="1" id="optypeofconnection">Temporary</option>
                                                                <option value="3" id="opt_flood_connection" style="display:none;">Temporary Flood Connection</option>
                                                            </select>
                                                        </td>
                                                    </tr>
                                                    <tr class="td_odd" style="display: none;" id="tr_dateofdisconnection">
                                                        <td>
                                                            <span class="right"><span>Date of Disconnection</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <input type="text" id="txtdateofdisconnection" class="nav-search-input input-large dateofdisconnection" />
                                                            </span>
                                                        </td>
                                                        <td></td>
                                                        <td></td>
                                                        <td></td>
                                                        <td></td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                            <table width="100%" border="0" cellpadding="0" cellspacing="0" class="datatable notppp">
                                                <tr class="td_header_rounded">
                                                    <td class="left">&nbsp;
                                                    </td>
                                                    <td class="center">
                                                        <span><span>Applicant Particulars Details</span></span>
                                                    </td>
                                                    <td class="right">&nbsp;
                                                    </td>
                                                </tr>
                                            </table>
                                            <table class="datatable BorderThin notppp" width="100%" cellspacing="0" cellpadding="0"
                                                border="0">
                                                <tbody>
                                                   
                                            <tr class="td_odd">

                                                <td id="td_StateDeptddl"  colspan="1">  
                                                    <select tabindex="1" style="width: 95%" id="ddlStateDept" class="select_field">
                                                                <option value="0">--- Select State Dept ---</option>
                                                            </select>
                                                     </td>
                                                        <td class="label_holder">
                                                            <span class="left"><span id="Span6">Individual/Firm Name:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td class="label_holder" style="">
                                                            <span class="left">
                                                                <select name="ddlFirstName" style="width: 100%" id="ddlFirstName" class="select_field"
                                                                    tabindex="9">
                                                                    <option value="0">-- Select --</option>
                                                                    <option value="1">Mr</option>
                                                                    <option value="2">Mrs</option>
                                                                    <option value="3">Ms</option>
                                                                    <option value="4">M/S</option>
                                                                </select>
                                                            </span>
                                                        </td>
                                                        <td colspan="2" class="label_holder">
                                                            <span class="left">
                                                                <input id="inpApplicantName" class="inp_field validname UserName" maxlength="98" placeholder="Enter First Name as per aadhar"
                                                                    runat="server" onblur="return ValidateName(this);" name="experience" tabindex="10" title="Enter First Name as per aadhar"
                                                                    style="width: 200px;" autocomplete="off" />
                                                            </span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <input id="txtlastname" class="inp_field validname UserName" maxlength="98" placeholder="Enter Last Name as per aadhar"
                                                                    runat="server" onblur="return ValidateName(this);" name="experience" tabindex="10" title="Enter last name as per aadhar"
                                                                    style="width: 190px;" autocomplete="off" />
                                                            </span>
                                                        </td>

                                                    </tr>
                                                  
                                                    <tr class="td_odd">
                                                        <td class="label_holder" id="td_lblnamedesignation" style="width: 197px">
                                                            <span class="right"><span>Name & Designation :</span></span>
                                                        </td>
                                                        <td class="label_holder"  id="td_inputnamedesignation">
                                                            <span class="left">
                                                                <input maxlength="60" id="inpDesigntName" tabindex="11" runat="server" clientidmode="Static" autocomplete="off" />
                                                            </span>
                                                        </td>


                                                          <td class="label_holder" id="td_AuthorisedSignatoryFirstName" style="display:none;">
                                                               <input maxlength="80" id="txtAuthorizedSignatoryFirstName" class="inp_field validname" style="width:190px;" tabindex="11" runat="server" clientidmode="Static" autocomplete="off" title="First name of authorized signatory" placeholder="First name of authorized signatory" onblur="return ValidateName(this);"/>
                                                        </td>
                                                        <td class="label_holder" id="td_AuthorisedSignatoryLastName" style="display:none;">
                                                               <input maxlength="80"  id="txtAuthrizedSignatoryLastName" class="inp_field validname" tabindex="11" style="width:190px;" runat="server" clientidmode="Static" autocomplete="off" title="Last name of authorized signatory" placeholder="Last name of authorized signatory" onblur="return ValidateName(this);"/>
                                                        </td>


                                                        <td class="label_holder" style="width:50px;">
                                                            <span class="right" ><span id="OccupationResource">Father/Husband/Director/Partner:</span><span
                                                                class="red">*</span></span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <span class="left" style="width:50px;">
                                                                <input maxlength="50" style="width:70px;" id="inpFathersName" tabindex="12" runat="server" clientidmode="Static" autocomplete="off" />
                                                            </span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <span class="left"><span>Identity Proof :</span><span class="red">*</span></span>
                                                        </td>
                                                        <td class="label_holder" colspan="2">

                                                            <span class="left">
                                                                <select name="ID" style="width:70px;" id="inpIdentityName" onchange="return FillChange();" class="select_field"
                                                                    tabindex="9">
                                                                    <option value="">-Select-</option>
                                                                    <option value="Passport">Passport</option>
                                                                    <option value="Pan card">Pan card</option>
                                                                    <option value="Aadhaar card">Aadhaar card</option>
                                                                    <option value="Driving license">Driving license</option>
                                                                    <option value="Ration card">Ration card</option>
                                                                    <option value="Electoral identity card">Electoral identity card</option>
                                                                    <option value="PPP ID">PPP ID</option>
                                                                    <option value="Other">Photo identity card issued by a Govt Agency</option>
                                                                    
                                                                   
                                                                </select>
                                                            </span>
                                                            <input maxlength="25" style="display:none;width: 85%;" id="inpIdentityName1" runat="server" clientidmode="Static" autocomplete="off" class="alphanumeric inp_field"
                                                                    tabindex="13" />
                                                            <%--<input type="text" id="txtDTName" class="nav-search-input-1  " style="display:none;width: 30%" />--%>



                                                            <%--<span class="left">
                                                                <input maxlength="25" style="width: 85%;" id="inpIdentityName" runat="server" clientidmode="Static" autocomplete="off" class="alphanumeric inp_field"
                                                                    tabindex="13" />
                                                            </span>--%>
                                                        </td>
                                                    </tr>
                                                      <tr class="td_odd">
                                                         <td  colspan="4">
                                                            <b>Authorized Area [Y/N]:</b> <span class="red">*</span>
                                                            <select  id="txtConnAthorizedArea" tabindex="21">
                                                                    <option value="Select">--Select--</option>
                                                                    <option value="Yes">Yes</option>
                                                                    <option value="No">No</option>
                                                                </select>
                                                            
                                                         </td>
                                                          <td style="text-align:left;">&nbsp;</td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                            <table class="datatable BorderThin notppp" width="100%" id="RegistrationFirstTable" cellspacing="0"
                                                cellpadding="0" border="0">
                                                <tbody>
                                                    <tr class="td_even">
                                                        <td colspan="6">
                                                            <strong><span><span>Address at which supply is required(Please enter complete details)</span></span></strong>
                                                        </td>
                                                    </tr>
                                                    <tr id="trbillingAddress2" class="td_even">
                                                        <td class="label_holder">
                                                            <span class="right"><span>Plot/Flat No/House No:</span><span class="red">*</span>
                                                            </span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <span class="left">
                                                                <input name="txtFullAddress" tabindex="14" type="text" maxlength="50" id="txtFullAddress"
                                                                    runat="server" class="alphanumeric inp_field" size="20" clientidmode="Static" autocomplete="off" /></span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <span class="right"><span>Address Line1:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <input name="txtStreetName" type="text" maxlength="50" id="txtStreetName" runat="server" clientidmode="Static" autocomplete="off" tabindex="15"
                                                                    class="alphanumeric inp_field" size="20" /></span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <span class="right"><span>Landmark:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span id="Label29" class="left">
                                                                <input name="txtConnLandMark" type="text" tabindex="16" maxlength="30" id="txtConnLandMark" runat="server" clientidmode="Static" autocomplete="off"
                                                                    class="alphanumeric inp_field" size="20" /></span>
                                                        </td>
                                                    </tr>
                                                    <tr class="td_odd">
                                                        <td class="label_holder">
                                                            <span class="right"><span>City/Village:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <input name="txtCity" type="text" tabindex="17" maxlength="50" id="txtCity" class="alphanumeric inp_field" runat="server" clientidmode="Static" autocomplete="off"
                                                                    size="20" /></span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <span style="margin-left: 60px;" id="PinCodeResource">PinCode:</span><span class="red">*</span>
                                                        </td>
                                                        <%--<td>
                                                            <span id="Label23" class="left">
                                                                <input name="txtPinCode" onkeypress="return validatealphanumeric(event);" type="text"
                                                                    tabindex="18" maxlength="6" id="txtPinCode" style="text-align: left;" class="inp_field" runat="server" clientidmode="Static" autocomplete="off"
                                                                    size="20" /></span>
                                                        </td>--%>
                                                        <td>
                                                            <span class="left">
                                                                <select tabindex="1" style="width: 79%" id="ddlPinCode" class="select_field">
                                                                    <option value="0">--- Select ---</option>
                                                                </select>
                                                            </span>
                                                        </td>

                                                           <td class="label_holder">
                                                            <span class="right"><span>Aadhar Number:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <input id="txtAddressAdharNo" onkeypress="return validatealphanumeric(event);" maxlength="12" runat="server" clientidmode="Static" autocomplete="off"
                                                                    tabindex="22" /></span>
                                                        </td>

                                                        


                                                    </tr>


                                                    <tr class="td_even">

                                                        <td class="label_holder">
                                                            <span id="Label12432" class="right"><span id="emailResource">Email:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span id="Label24" class="left">
                                                                <input name="txtSupplyEmail" type="text" maxlength="50" id="inpEmailID" tabindex="19"
                                                                    runat="server" class="inp_field" size="20" clientidmode="Static" autocomplete="off" /></span>
                                                            <div id="dvEmailLoader" style="display: none; margin: padding: 0 0px 0 65px; position: absolute;">
                                                                <img id="img3" style="margin-left: 350px;" src="bootstrap/img/Dashloader.gif" />
                                                                <strong>checking....</strong>
                                                            </div>
                                                        </td>

                                                        <td class="label_holder">
                                                            <span id="Label30" class="right"><span id="mobileNumber">Mobile:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span id="Label225" class="left">
                                                                <input name="txtSupplyMobileNumber" style="text-align: left;" onkeypress="return validatealphanumeric(event);"
                                                                    runat="server" type="text" tabindex="20" maxlength="10" id="txtTelephonePermanent" clientidmode="Static" autocomplete="off"
                                                                    class="inp_field" size="20" /></span> <span style="float: left;">
                                                                        <button class="submitbtn" id="btnVerifyMobile" title="Click here to verify your mobile number."
                                                                            style="float: left; margin: 0px; padding: 0px; height: 22px; font-size: 12px; width: 160px; margin-top: 2px; margin-bottom: 2px; display: none;">
                                                                            Verify Mobile Number</button></span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <span id="Label38" class="right"><span id="Label39">Authorized Area [Y/N]:</span></span>
                                                        </td>
                                                        <td>
                                                           <%-- <span id="Label40" class="left">
                                                                <select style="width: 158px;" id="txtConnAthorizedArea" tabindex="21">
                                                                    <option value="Select">--Select--</option>
                                                                    <option value="Yes">Yes</option>
                                                                    <option value="No">No</option>
                                                                </select>
                                                            </span>--%>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                     


                                                        <td class="label_holder">
                                                            <span class="right"><span>Property ID:</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <input name="txtPropertyID" type="text" tabindex="17" id="txtPropertyID" class="alphanumeric inp_field" runat="server" clientidmode="Static" autocomplete="off" /></span>
                                                        </td>




                                                        <td class="label_holder">
                                                            <span class="right"><span>Haryana Udhyam Memorandum(HUM)ID:</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <input name="txtHUMID" type="text" tabindex="23" id="txtHUMID" class="alphanumeric inp_field" maxlength="20" runat="server" clientidmode="Static" autocomplete="off" /></span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <span class="right"><span>Parivar Pehchan Patra(PPP)ID:</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left">
                                                                <input name="txtPPPID" type="text" tabindex="24" id="txtPPPID" class="alphanumeric inp_field" maxlength="8" runat="server" clientidmode="Static" autocomplete="off" /></span>
                                                        </td>


                                                    </tr>
                                                    <tr class="td_even">
                                                        <td class="label_holder" style="width: 160px;">
                                                            <span id="Span8">Correspondence Address:</span><span class="red">*</span>
                                                        </td>
                                                        <td>
                                                            <span id="Span7" class="left">
                                                                <input type="checkbox" size="20" class="inp_field" id="chkPermanentAddress" tabindex="20" runat="server" clientidmode="Static" autocomplete="off"
                                                                    style="text-align: left; margin-top: 3px" name="chkPermanentAddress" />&nbsp;&nbsp;Same
                                                        as above
                                                        </td>
                                                        <td colspan="4" class="label_holder">
                                                            <span class="left" id="Span9">
                                                                <input tabindex="22" style="width: 635px" maxlength="2000" class="alphanumeric inp_field" runat="server" clientidmode="Static" autocomplete="off"
                                                                    id="txtPermanentAddress" /></span>
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                            <table width="100%" border="0" cellpadding="0" cellspacing="0" class="datatable notppp">
                                                <tr class="td_header_rounded">
                                                    <td class="left">&nbsp;
                                                    </td>
                                                    <td class="center">
                                                        <span><span id="RequestedLoadContractDemandResource">Applied Load Details</span></span>
                                                    </td>
                                                    <td class="right">&nbsp;
                                                    </td>
                                                </tr>
                                            </table>
                                            <table width="100%" cellspacing="0" cellpadding="0" border="0" id="Table4" class="datatable BorderThin notppp">
                                                <tbody>
                                                    <tr class="td_odd">
                                                        <td class="label_holder">
                                                            <span class="right"><span>Connected Load [KW]: (In case of AP Category entered load
                                                            in BHP)</span><span class="red">*</span> </span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <span class="left">
                                                                <input type="text" tabindex="23" style="text-align: left;" class="decimalnumbersOnly one-digits"
                                                                    id="txtConnectionLoad" maxlength="6" name="txtConnectionLoad" runat="server" clientidmode="Static" autocomplete="off" /></span>
                                                            <span id="spnconnloadBHP" style="display: none;"></span><span id='bhpkw' style="margin-left: 2px; display: none;">kw</span>
                                                        </td>
                                                        <td class="label_holder">
                                                            <input type="text" tabindex="24" placeholder="To" style="text-align: left; display: none;"
                                                                class="decimalnumbersOnly one-digits" id="txtConnectionLoadTo" maxlength="6"
                                                                name="txtConnectionLoadTo" runat="server" clientidmode="Static" autocomplete="off" />
                                                            <span style="display: none;" id="spnconnloadToBHP"></span><span id="bhpTokw" style="margin-left: 2px; display: none;">kw</span>
                                                        </td>
                                                        <td class="label_holder" id="td_space"></td>
                                                        <td class="label_holder">
                                                            <span class="right"><span>Contract Demand [KVA] :</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left" id="Span3">
                                                                <input tabindex="24" maxlength="10" class="inp_field decimalnumbersOnly one-digits"
                                                                    style="text-align: left;" id="txtConnLoadKWKVA" runat="server" clientidmode="Static" autocomplete="off" /></span>
                                                        </td>
                                                        <td>
                                                            <input tabindex="24" maxlength="10" placeholder="To" class="inp_field decimalnumbersOnly one-digits"
                                                                style="text-align: left; display: none;" id="txtConnLoadKWKVATo" runat="server" clientidmode="Static" autocomplete="off" />
                                                        </td>
                                                    </tr>
                                                    <tr class="td_even">
                                                        <td class="label_holder">
                                                            <span  class="right" ><span>Purpose of Supply:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td>
                                                            <span >
                                                                <input tabindex="25" maxlength="20" id="txtPurposeSupply" class="alphanumeric inp_field" runat="server" clientidmode="Static" autocomplete="off" /></span>
                                                        </td>

                                                        <td class="label_holder" id="td_SmartMeterType" style="display:none;">
                                                            <span class="right"><span>Smart Meter Type:</span><span class="red">*</span></span>
                                                        </td>
                                                        <td id="td_SmartMeterType1" style="display:none;">
                                                            <span class="left" id="spnSmartMeterType" >
                                                                <select style="width: 158px;" class="select_field" tabindex="26" id="ddlSmartMeterType"
                                                                    name="ddlSmartMeterType">
                                                                    <option value="0">--Select--</option>
                                                                    <option value="PREPAID">PREPAID</option>
                                                                    <option value="POSTPAID">POSTPAID</option>
                                                                </select></span>
                                                        </td>

                                                       
                                                        <td class="label_holder" style="width: 161px;">
                                                            <span class="right" id="Span4"><span>Supply Metering Equipment:</span></span>
                                                        </td>
                                                        <td>
                                                            <span class="left" id="Span5">
                                                                <select style="width: 158px;" class="select_field" tabindex="26" id="ddlSupplyEquipment"
                                                                    name="ddlSupplyEquipment">
                                                                    <option value="2">Department</option>
                                                                    <option value="1">Consumer</option>
                                                                </select></span>
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                            <table width="100%" border="0" cellpadding="0" cellspacing="0" class="datatable notppp">
                                                <tr class="td_header_rounded">
                                                    <td class="left">&nbsp;
                                                    </td>
                                                    <td class="center">
                                                        <span><span id="Span1">Document</span><span style="margin-left: 20px;">Please upload
                                                        self attested .jpg , .jpeg, .pdf and .png files.</span></span>
                                                    </td>
                                                    <td class="right">&nbsp;
                                                    </td>
                                                </tr>
                                            </table>
                                            <table class="datatable BorderThin notppp" id="Table2" width="100%" cellspacing="0" cellpadding="0"
                                                border="0">
                                                <tbody>
                                                    <tr class="td_odd">
                                                        <td width="30" class="label_holder">
                                                            <span class="right"><span>User Photo:(File size must be less than 50KB.)</span><span
                                                                class="red">*</span></span>
                                                        </td>
                                                        <td width="20">
                                                            <input id="txtUploadFile" tabindex="27" type="file" accept=".jpg,.jpeg,.png" /><br />
                                                        </td>
                                                        <td width="30" class="label_holder">
                                                            <span class="right"> 
                                                                <span id="hndProof">Proof Of Ownership:</span><span>(File size must be less than 500KB.)</span>
                                                                <span id="hndStar"
                                                                class="red">*</span>
                                                                <span  style="display:none;text-decoration:none;font-size:10px;" id="spndownload">Download Docs<a href="././DownloadFile/40_SC_D_2023.pdf"> Affidavit,Indemnity Bond</a> </span>
                                                            </span>
                                                             
                                                        </td>
                                                        <td width="20">
                                                            <input id="txtOwnership" tabindex="28" type="file" accept=".jpg,.jpeg,.png,.pdf" />
                                                        </td>
                                                    </tr>
                                                    <tr class="td_even">
                                                        <td width="30" class="label_holder">
                                                            <span class="right"><span>Proof Of Identity:(File size must be less than 500KB.)</span><span
                                                                class="red">*</span></span>
                                                        </td>
                                                        <td width="20">
                                                            <input id="txtIdentityFile" tabindex="29" type="file" accept=".jpg,.jpeg,.png,.pdf" />
                                                        </td>
                                                        <td width="30" class="label_holder testRpt" style="display: none;">
                                                            <span class="right"><span>Test Report:(File size must be less than 500KB.)</span><span
                                                                class="red">*</span></span>
                                                        </td>
                                                        <td width="20" class="testRpt" style="display: none;">
                                                            <input id="txtTestReportFile" tabindex="30" type="file" accept=".jpg,.jpeg,.png,.pdf" />
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                            <table width="100%" border="0" cellpadding="0" cellspacing="0" class="datatable notppp">
                                                <tr class="td_header_rounded">
                                                    <td class="left">&nbsp;
                                                    </td>
                                                    <td class="center">
                                                        <span><span id="Span2">If Details of Connection on the same premise/property/other connections
                                                        in the name of Applicant(Optional)</span></span>
                                                    </td>
                                                    <td class="right">&nbsp;
                                                    </td>
                                                </tr>
                                            </table>
                                            <table class="datatable BorderThin notppp" id="Table3" width="100%" cellspacing="0" cellpadding="0"
                                                border="0">
                                                <tbody>
                                                    <tr class="td_odd">
                                                        <td width="30" class="label_holder">
                                                            <span class="right"><span>Account Holder:</span><span class="red" id="spn_mandsign_acchol"
                                                                style="display: none">*</span></span>
                                                        </td>
                                                        <td width="20">
                                                            <input id="txtAccountHolder" tabindex="31" maxlength="100" class="alphanumeric inp_field" runat="server" clientidmode="Static" autocomplete="off" /><br />
                                                        </td>
                                                        <td width="30" class="label_holder">
                                                            <span class="right"><span>Account Number:(Enter 10 digit account number)</span><span class="red" id="spn_mandsign_accno"
                                                                style="display: none">*</span></span>
                                                        </td>
                                                        <td width="20">
                                                           <!-- <input type="text" inputmode="numeric" onkeypress="return isNumberKey(event)" id="txtAccountNumber" tabindex="32" maxlength="10" />-->
														   <input type="text"  id="txtAccountNumber" tabindex="32" maxlength="10" />
                                                        </td>
                                                        <td width="30" class="label_holder">
                                                            <span class="right"><span>Address:</span><span class="red" id="spn_mandsign_addr"
                                                                style="display: none">*</span></span>
                                                        </td>
                                                        <td width="20">
                                                            <input id="txtExisAccAddress" tabindex="33" maxlength="500" class="alphanumeric inp_field" runat="server" clientidmode="Static" autocomplete="off" />
                                                        </td>
                                                    </tr>
                                                    <tr class="td_even">
                                                        <td width="30" class="label_holder">
                                                            <span class="right"><span>Category:</span><span class="red" id="spn_mandsign_cate"
                                                                style="display: none">*</span></span>
                                                        </td>
                                                        <td width="20">
                                                            <input id="txtCategory" tabindex="34" runat="server" clientidmode="Static" autocomplete="off" />
                                                        </td>
                                                        <td width="30" class="label_holder">
                                                            <span class="right"><span>Connected Load [KW]:</span><span class="red" id="spn_mandsign_connload"
                                                                style="display: none">*</span></span>
                                                        </td>
                                                        <td width="20">
                                                            <input id="txtExistConnLoad" style="text-align: left;" class="decimalnumbersOnly one-digits"
                                                                maxlength="5" tabindex="35" runat="server" clientidmode="Static" autocomplete="off" />
                                                        </td>
                                                        <td width="30" class="label_holder">
                                                            <span class="right"><span>Contract Demand [KVA]:</span>
                                                                <%--<span class="red" id="spn_mandsign_contdemand" style="display:none">*</span>--%>
                                                            </span>
                                                        </td>
                                                        <td width="20">
                                                            <input id="txtExistContractDemand" tabindex="36" style="text-align: left;" class="decimalnumbersOnly one-digits"
                                                                disabled="disabled" maxlength="5" runat="server" clientidmode="Static" autocomplete="off" />
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                                <div class="datatable_holder_2 notppp">
                                    <table width="100%" border="0" cellpadding="0" cellspacing="0" class="datatable notppp">
                                        <tr>
                                            <td colspan="3">
                                                <h2>I/we make the following declaration;
                                                </h2>
                                                <ul>
                                                    <li>The information provided in this application is true to my knowledge.</li>
                                                    <li>I/We agree to abide by all the Rules & Regulations of the Nigam & HERC.</li>
                                                    <li>I/We will deposit electricity dues and old dues if any , as per the applicable electricity
                                                    tariff and other charges failing which the supply of electricity will be liable
                                                    to be disconnected. </li>
                                                    <li>I/We will own the responsibility of security and safety of the meter, cut-out and
                                                    the installation </li>
                                                    <li>I/We am/are the owner(s) / legal occupier of the premises in which supply of electricity
                                                    is hereby requisitioned for which true copies of documents are submitted.</li>
                                                    <li>That the internal wiring at the premises has been got executed and tested by a Licensed Electrical Contractor/ designated officer of the Government and test certificate is available with the applicant</li>
                                                </ul>
                                            </td>
                                        </tr>
                                    </table>
                                    <table width="100%" border="0" cellpadding="0" cellspacing="0" class="datatable notppp">
                                        <tr>
                                            <td width="5">
                                                <label class="right">
                                                    <input name="chkAgreementCondition" tabindex="37" type="checkbox" id="chkAgreementCondition" />
                                                </label>
                                            </td>
                                            <td width="280">
                                                <h2>
                                                    <span id="TermsAndConditionResource">I/ we agree to the terms and conditions</span></h2>
                                            </td>
                                        </tr>
                                    </table>
                                    <table>
                                        <tr>
                                            <td></td>
                                            <td></td>
                                        </tr>
                                    </table>
                                    <table>
                                        <tr>
                                            <td>
                                                <div id="divGenerateRandomValues">
                                                </div>
                                            </td>
                                            <td style="padding-left: 20px !important;">
                                                <span id="Span10">Enter the given image text : </span>
                                                <input type="text" id="textInput" maxlength="10" />
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <div class="button_holder notppp">
                                    <button tabindex="38" onclick="return ApplyForUHBVN();" style="text-decoration: none; cursor: pointer;"
                                        class="submitbtn">
                                        Apply</button>
                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <button id="btnBack" tabindex="39" onclick="return BackToPage();" style="text-decoration: none; cursor: pointer;"
                                    class="submitbtn">
                                    Back</button>
                                </div>
                            </div>
                        </td>
                    </tr>
                </table>
                <div class="separator">
                </div>
                <div id="dvProceed" class="datatable_holder_2" style="display: none;">
                    <table width="100%" cellspacing="0" cellpadding="0" border="0" class="datatable">
                        <tbody>
                            <tr>
                                <td style="text-align: center;" colspan="2">
                                    <span style="padding-top: 10px; font-size: 14px">Your application has been submitted
                                    successfully . Your application No is : </span><span id="CreatedAppNo" style="font-size: 14px;"
                                        style="padding-top: 10px;"></span>
                                    <br />
                                    <br />
                                    <span style="font-size: 14px">
								    <a href="javascript:void(0);" id="A1" onclick="return PrintView();"
                                        class="Apply" style="padding-top: 10px; font-size: 14px">Please download the application
                                    from here </a> and check all the columns carefully. </span>
                                    <br />
                                </td>
                            </tr>
                            <br />
                            <tr>
                                <td style="text-align: center; width: 100%; font-size: 12px;">
                                    <span style="font-size: 14px;">Are you sure you want to submit the application finally
                                    ?</span>
                                </td>
                            </tr>
                            <tr id="dvEdit" style="float: left;">
                                <td style="width: 500px"></td>
                                <td style="text-align: center; width: 40%;">
                                    <button id="lnkFinalSave" class="submitbtn" onclick="return FinalSave();" style="padding-top: 10px; width: 100%;">
                                        Yes Submit</button>
                                </td>
                                <td style="text-align: center; width: 33%; display: none;">
                                    <button style="padding-top: 10px; width: 100%; margin-left: 80px;" class="submitbtn"
                                        onclick="return Edit();" id="lnkEdit">
                                        No I want to edit</button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <div id="dvSuccess" class="datatable_holder_2" style="display: none;">
                    <div>
                        <div id="dvConnApplied" style="width: 100%; margin: 46px 10px 10px;">
                            <div>
                                <h4 style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">You have applied successfully.</h4>
                                <br />
                                <strong><span style="display: none; font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Your Registration Number is :</span> &nbsp;&nbsp;&nbsp;&nbsp;<span id="spnRegistrationNumber"
                                    style="display: none; font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;"></span></strong><br />
                                <strong><span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">E-Form Number is : </span>&nbsp;&nbsp;&nbsp;&nbsp;<span id="spnApplicationNumber"
                                    style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;"></span></strong><br />
                                <strong><span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Your payment mode is offline. Please pay at the subdivision.</span></strong><br />
                                <strong><span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Application form will be sent to the S/Division for processing and S/Division will
                                contact you.</span></strong><br />
                                <br />
                                <strong><span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;">We have send you your online Connection detail to your Email and Phone. So please
                                check your Email and Phone.</span></strong>
                            </div>
                            <div class="clearfix">
                            </div>
                            <div style="float: right; margin-right: 20px;" id="Div2">
                                <button id="Button1" tabindex="55" onclick="return BackToPage();" style="text-decoration: none; cursor: pointer; margin-right: 10px;"
                                    class="submitbtn">
                                    Back</button>
                                <div align="center" style="float: right; margin-right: 10px; width: 174px; height: 34px;"
                                    class="submitbtn">
                                    <div style="padding-top: 8px;">
                                        <a style="color: white; text-decoration: none; font-size: 15px" id="ancManual" target="_blank"
                                            href='javascript:void(0);'>Print</a>
                                    </div>
                                    <%--  <a class="submitbtn" id="ancManual" target='_blank' href='javascript:void(0);'>Apply
                                Manual</a>--%>
                                </div>
                            </div>
                            <div class="clearfix">
                            </div>
                            <div class="clearfix">
                            </div>
                            <div style="margin: 10; display: none;">
                                <p style="margin-left: 10px; font-family: Arial,Verdana,Sans-Serif; font-size: 12px; color: Green; font-style: normal;">
                                    <b>Do not press Back or Refresh button</b> when user are required to upload<br />
                                    their photograph and Documents. And preferred extensions for uploading files are
                                .gif, .jpg, .jpeg, .png only.
                                </p>
                            </div>
                            <div id="dvPrintForm" style="width: 95%; padding-top: 10px; display: none; margin-left: 100px; margin: 40px;">
                                <div style="float: right;">
                                    <input type="button" id="btnPrintForm" name="" style="float: right; margin-right: 20px;"
                                        value="Print Detail" class="uploadbutton" />
                                </div>
                                <div style="float: left;" id="GotoLogin">
                                    <a href="javascript:void(0);" id="lnkLoginForm" onclick="return BackToPage();" class="Apply"
                                        style="padding-top: 10px; text-decoration: none;">Go to Traking page</a>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div style="clear: both; margin-top: 20px;">
                            </div>
                            <!-- Instructions for Applicants -->
                        </div>
                    </div>
                </div>
                <input type="hidden" value="0" id="hdnApplicationNumber" />
                <input type="hidden" value="" id="hdVid" runat="server" clientidmode="Static" />
                <input type="hidden" value="" id="hdnUserType" runat="server" clientidmode="Static" />
                <input type="hidden" value="0" id="hdnRegistrationNumber" />
                <input type="hidden" value="0" id="hdnCircle" />
                <input type="hidden" value="0" id="hdnApplicationID" />
                <input type="hidden" value="0" id="hdnTotalFeeAmont" />
                <input type="hidden" value="0" id="hdnMobileNumber" />
                <input id="hdnDemand" type="hidden" value="0" />
                <input type="hidden" value="0" id="hdnTxnNumber" />
                <input type="hidden" value="0" id="hdnPPPMemberID" />
                <input type="hidden" value="0" id="hdnPPPFamilyID" />
                <input type="hidden" value="0" id="hdnPPPAadharID" />
                <input type="hidden" value="0" id="hdnIsPPPVerified" />
                <input type="hidden" value="" id="hdnPPPVerifiedProof" />
                <input type="hidden" value="" id="hdnIsSmartMeterSubdiv" />
            </div>
            <!-- Get Popup File Details -->
            <div id="dvFindArea" style="display: none; width: 700px;" class="modal fade" tabindex="-1"
                role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button aria-hidden="true" data-dismiss="modal" class="btn btn-xs btn-danger pull-right"
                                type="button">
                                X
                            </button>
                            <h4 id="myModalLabel" class="modal-title" style="color: White; font-size: 18px;">Find Your Area</h4>
                        </div>
                        <div id="tblFileDetail" class="modal-body" style="margin-top: 10px; height: 300px; overflow-y: auto;">
                            <table style="width: 100%; float: left; text-align: left;">
                                <tr>
                                    <td style="width: 30%;">
                                        <label>
                                            Select District</label>
                                    </td>
                                    <td>
                                        <select id="ddlAreaCircle" style="width: 80%;" onchange="return BindDivisionByCircleID();">
                                            <option value="0">--- Select some option ---</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <label>
                                            Select City</label>
                                    </td>
                                    <td>
                                        <select style="width: 80%;" id="ddlAreaSubDivision" onchange="return SearchArea();">
                                            <option value="0">--- Select some option ---</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <label>
                                            Select Area/Colony &nbsp;<span style="color: Red;">*</span></label>
                                    </td>
                                    <td>
                                        <select style="width: 80%;" id="ddlAera" onchange="return FillAreaDetail();">
                                            <option value="0">--- Select some option ---</option>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <button id="btnOk" type="button" tabindex="18" class="submitbtnNew">
                                            OK</button>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <div aria-hidden="false" aria-labelledby="myModalLabel" role="dialog" tabindex="-1"
                class="modal fade in" style="width: 500px; left: 69%; top: 20%; bottom: 10%; height: 263px; display: none;"
                id="dvConfirmBox">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="btn btn-xs btn-danger pull-right" data-dismiss="modal"
                                aria-hidden="true">
                                X</button>
                            <h2 style="color: White; font-size: 18px;" class="modal-title centerTest" id="H1">Payment Detail</h2>
                        </div>
                        <div style="height: 250px; overflow-y: auto; margin-top: 0px;" class="modal-body"
                            id="dvpaymnet">
                            <table style="width: 100%; float: left; text-align: left;">
                                <tbody>
                                    <tr>
                                        <td>
                                            <div class="centerTest">
                                                <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Total
                                                Fee is : <span style="font-weight: bold; margin-left: 5px">Rs.</span><span id="spnTotalAppFee"
                                                    style="font-weight: bold;"> </span></span>
                                            </div>
                                            <br />
                                            <ul>
                                                <li style="margin-top: 2px;">1. <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">Application Processing Fee :<span style="font-weight: bold; margin-left: 5px">Rs.</span>
                                                    <span id="spnApplicationFee" style="font-weight: bold;"></span></span></li>
                                                <li style="margin-top: 2px;" id="tr_ACDCharges">2. <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">Advance Consumption
                                                Deposit Fee : <span style="font-weight: bold; margin-left: 5px; margin-top: 2px;">Rs.</span><span
                                                    id="spnACDCharges" style="font-weight: bold; text-align: right;"></span></span>
                                                </li>
                                                <li style="margin-top: 2px;" id="tr_reconnectioncharges">2. <span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">Reconnection Charges
                                                :<span style="font-weight: bold; margin-left: 5px">Rs.</span> <span id="spnReconnectionCharges"
                                                    style="font-weight: bold; text-align: right;"></span></span></li>
                                                <li class="Demand" style="margin-top: 2px;">3. <span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">Meter Security/Meter
                                                cost : <span style="font-weight: bold; margin-left: 5px">Rs.</span><span id="spnMeterCost"
                                                    style="font-weight: bold; text-align: right;"></span></span> </li>
                                                <li class="Demand" style="margin-top: 2px;">4. <span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Meter Installation Charges : <span
                                                    style="font-weight: bold; margin-left: 5px">Rs.</span><span id="spnMeterInstlcharge"
                                                        style="font-weight: bold; text-align: right;"></span></span> </li>
                                                <li class="Demand" style="margin-top: 2px;">5. <span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">Meter Cup Board
                                                Charges : <span style="font-weight: bold; margin-left: 5px">Rs.</span><span id="spnMeterCupcharge"
                                                    style="font-weight: bold; text-align: right;"></span></span> </li>
                                                <li class="Demand" style="margin-top: 2px;">6. <span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">LT-CTs [set of
                                                4] Charges : <span style="font-weight: bold; margin-left: 5px">Rs.</span><span id="spnLTCTsSet"
                                                    style="font-weight: bold; text-align: right;"></span></span> </li>
                                                <li class="Demand" style="margin-top: 2px;">7. <span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">Meter Testing
                                                Charges :<span style="font-weight: bold; margin-left: 5px">Rs.</span> <span id="spnMeterTstcharge"
                                                    style="font-weight: bold; text-align: right;"></span></span></li>
                                                <li class="Demand" style="margin-top: 2px;">8. <span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">LT-CT Testing
                                                Charges :<span style="font-weight: bold; margin-left: 5px">Rs.</span> <span id="spnLTCTTesting"
                                                    style="font-weight: bold; text-align: right;"></span></span></li>
                                                <li class="Demand" style="margin-top: 2px;">9. <span class="Demand" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif; margin-left: 5px">Fixed Service
                                                Connection Charges :<span style="font-weight: bold; margin-left: 5px">Rs.</span>
                                                    <span id="spnFixScocharge" style="font-weight: bold; text-align: right;"></span>
                                                </span></li>
                                            </ul>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 5px;"></td>
                                    </tr>
                                    <tr>
                                        <td colspan="2">
                                            <span style="padding-left: 90px;" id="spnManual">
                                                <button style="width: 21%; padding-top: 1px; height: 25px" class="submitbtn" onclick="return ManualPayment();" id="btnManual">
                                                    Manual</button>
                                            </span>
                                            <div class="centerTest">
                                                <div id="dvOnlinePayment" class="submitbtn" style="width: 21%; float: left; margin-left: 80px; height: 25px;">
                                                    <div style="padding-top: 2px; height: 21px">
                                                        <a onclick="window.open('testpay.aspx?Circle='+document.getElementById('hdnCircle').value+'&Demand='+document.getElementById('hdnDemand').value+'&name='+document.getElementById('hdnRegistrationNumber').value,'_self')"
                                                            style="color: white; text-decoration: none; font-size: 16px;" href="javascript: void(0)">Pay Now</a>
                                                    </div>
                                                </div>
                                                <div id="dvBackToHome" class="submitbtn" style="width: 29%; float: left; margin-left: 80px; height: 25px;">
                                                    <div style="padding-top: 2px; height: 21px">
                                                        <a id="aBackToHome" style="color: white; text-decoration: none; font-size: 16px;" title="click here to go home page." href="login.aspx">Back To Home</a>
                                                    </div>
                                                </div>
                                            </div>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2">
                                            <div id="cscpayment" align="center" class="submitbtn" style="margin-left: 82px; height: 25px;">
                                                <div style="padding-top: 2px; height: 21px">
                                                    <a class="" onclick="window.open('testpay.aspx?Circle='+document.getElementById('hdnCircle').value+'&REGNO='+document.getElementById('hdnRegistrationNumber').value+'&Amount='+document.getElementById('hdnTotalFeeAmont').value,'_self')"
                                                        style="color: white; text-decoration: none; font-size: 16px;" href="javascript: void(0)">CSC Payment</a>
                                                </div>
                                            </div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                            <div style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;"
                                id="dvFinalSaveLoading">
                                <div style="margin: 154px 0 0 -400px">
                                    <img src="bootstrap/img/activity.gif" id="img4">
                                    <strong>saving....</strong>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div aria-hidden="false" aria-labelledby="myModalLabel" role="dialog" tabindex="-1"
                class="modal fade in" style="width: 410px; left: 69%; top: 20%; bottom: 10%; display: none; height: 220px;"
                id="dvVerifyMobileNumber">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="btn btn-xs btn-danger pull-right" data-dismiss="modal"
                                aria-hidden="true">
                                X</button>
                            <h2 style="color: White; font-size: 16px;" class="modal-title" id="H2">Verify Your Contact Number</h2>
                        </div>
                        <div style="overflow-y: auto; margin-top: 0px;" class="modal-body" id="Div3">
                            <table style="width: 100%; float: left; text-align: left;">
                                <tbody>
                                    <tr>
                                        <td>
                                            <span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Please
                                            enter the valid 4 digits OTP which is send as text message on your entered mobile
                                            number. <span id="Span12" style="font-weight: bold; padding-left: 0px;"></span>
                                            </span>
                                            <br />
                                            <br />
                                            <span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Your
                                            Mobile Number is : <span id="spn_MobileNumber" style="font-weight: bold; padding-left: 10px;"></span></span>
                                            <br />
                                            <br />
                                            <span style="font-size: 13px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Enter
                                            OTP Number : <span id="Span11" style="font-weight: bold; text-align: right;"></span>
                                                <span style="color: Red;">*</span><span style="font-weight: bold; margin-left: 5px">
                                                    <input type="text" id="txtOTP" class="inp_field" onkeypress="return validatealphanumeric(event);"
                                                        maxlength="6" style="width: 150px;" /></span></span>
                                            <br />
                                            <%--<span style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;">Total
                                            Fee is : <span id="Span12" style="font-weight: bold; padding-left: 193px;">
                                            </span><span style="font-weight: bold; margin-left: 5px">Rs.</span></span>--%>
                                            <%--<br />
                                        <span id="Span13" style="font-size: 15px; font-family: Tahoma,Arial,Helvetica,sans-serif;">
                                        </span>--%>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 5px;"></td>
                                    </tr>
                                    <%-- <tr>
                                    <td colspan="2">
                                        <span style="padding-left: 90px;" id="Span14">
                                            <button style="width: 21%; padding-top: 1px; height: 25px" class="submitbtn" onclick="return ManualPayment();"
                                                id="Button2">
                                                Manual</button>
                                        </span>
                                        <div id="Div5" align="center" class="submitbtn" style="width: 21%; float: right;
                                            margin-right: 100px; height: 25px;">
                                            <div style="padding-top: 2px; height: 21px">
                                                <a onclick="window.open('http://112.196.3.254/ApplicationForm/testpay.aspx?Circle='+document.getElementById('hdnCircle').value+'&name='+document.getElementById('hdnRegistrationNumber').value,'_self')"
                                                    style="color: white; text-decoration: none; font-size: 16px;" href="javascript: void(0)">
                                                    Online</a>
                                            </div>
                                        </div>
                                    </td>
                                </tr>--%>
                                    <tr>
                                        <td colspan="2">
                                            <div id="Div6" align="center" class="submitbtn" style="margin-left: 82px; height: 20px;">
                                                <div style="padding-top: 2px; height: 18px">
                                                    <a class="" id="btnVerifyMobileNo" style="color: white; text-decoration: none; font-size: 14px;"
                                                        href="javascript: void(0)">Verify</a>
                                                </div>
                                            </div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                            <div style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;"
                                id="Div7">
                                <div style="margin: 154px 0 0 -400px">
                                    <img src="bootstrap/img/activity.gif" id="img5">
                                    <strong>saving....</strong>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
			
		<div id="ECS_modal" class="modal fade in" role="dialog" style="display: none;" aria-hidden="false">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" style="font-size: 19px;float: right;" >×</button>
                        <h4 class="modal-title" style="color: red; text-align: center; font-size: 20px;">NEW AND RENEWABLE ENERGY DEPARTMENT, HARYANA</h4>
                    </div>
                    <div class="modal-body" style="font-size: 16px;">
                       <img src="Ch2224.jpg" style="max-width:100%;" />
                    </div>
                </div>
            </div>
        </div>
			


            <div aria-hidden="false" aria-labelledby="myModalLabel" role="dialog" tabindex="-1" class="modal fade in" style="width: 500px; left: 69%; top: 20%; bottom: 10%; height: 263px; display: none;" id="dvFirstModal">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="btn btn-xs btn-danger pull-right" data-dismiss="modal" aria-hidden="true" id="dvFirstModal_close" >X</button>
                            <h2 style="color: White; font-size: 18px;" class="modal-title centerTest">Information</h2>
                        </div>
                        <div style="height: 250px; overflow-y: auto; margin-top: 0px;" class="modal-body" >
                           <h1>If you want a temporary flood connection,  then choose  "Temporary Flood connection" under "Type of Supply".</h1>
                        </div>
                    </div>
                </div>
            </div>



    </form>
    <script type="text/javascript">
        var elems = Array.prototype.slice.call(document.querySelectorAll('.js-switch'));

        elems.forEach(function (html) {
            var switchery = new Switchery(html);
        });
    </script>
    <!-- Upload Document Part -->
    <!-- Show Document Detail -->
    <div id="dvHiddenArea">
        <input id="hdnCircleID" type="hidden" value="000" />
        <input type="hidden" id="ApplicationID" />
    </div>
    <!-- End Apply Form Send when user apply for new connection -->
	<script src="Scripts/aes.js"></script>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script defer="defer" src="Scripts/jquery-1.8.3.min.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
    <script defer="defer" src="Scripts/Dashboard/AppyNew.js?v=1.4" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery-ui-1.10.3.custom.min.js"></script>
    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery.ui.touch-punch.min.js"></script>
	
    <%--  <script type="text/javascript" src="https://services.digitallocker.gov.in/requester/api/1/dl.js"  id="dlshare" data-app-id="SHA-256" data-app-hash="YOUR_APP_HASH" time-stamp="30"
        data-upload-url="UploadReceipt.ashx"></script>--%>
    <%--    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />--%>
    <style>
        .ui-datepicker {
            display: none;
            padding: 0.2em 0.2em 0;
            width: 24em;
        }
        .auto-style1 {
            width: 197px;
        }
    </style>
    <script type="text/javascript">
        var SiteUrl = 'http://112.196.3.247/CirculaNon Pollutingind.pdf';
        $(document).ready(function () {
            $(".notppp").hide();

            $("#dvFirstModal_close").click(function () {
                $("#dvFirstModal").hide();
            });


            $("#lnkFinalSave").click(function () {
                //                var fee = Number($("#txtConnectionLoad").val());
                //                var ApplicationFeeAmount = 0;
                //                if (fee > 2) {
                //                    ApplicationFeeAmount = fee * 20;
                //                }
                //                else {
                //                    ApplicationFeeAmount = 20
                //                }
                //                ApplicationFeeAmount = ApplicationFeeAmount + " Rs."
                //                $("#spnApplicationFee").html(ApplicationFeeAmount);
                //                $("#dvConfirmBox").modal('show');

            });
            window.location.hash = "no-back-button";
            window.location.hash = "Again-No-back-button"; //again because google chrome don't insert first hash into history
            window.onhashchange = function () { window.location.hash = "no-back-button"; }


            var d = new Date();
            var currentMonth = d.getMonth();
            var currentDate = d.getDate();
            var currentYear = d.getFullYear();


            var strDate = d.getDate() + "/" + (d.getMonth() + 1) + "/" + d.getFullYear();
            $('#txtDate').val(strDate);
            $('a.liveURL').attr('href', '' + SiteUrl + '');



            $(".datepicker").datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true });


            $(".dateofdisconnection").datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate - 1) });


            //            $("#ddlTypeOfConnection").change(function () {
            //                if ($("#ddlTypeOfConnection option:selected").val() == "1") {
            //                    $("#dvFromdate").show();
            //                    $("#dvTodate").show();
            //                    $("#dvFromdate").val('');
            //                    $("#dvTodate").val('');

            //                }
            //                else {
            //                    $("#dvFromdate").hide();
            //                    $("#dvTodate").hide();
            //                    $("#dvFromdate").val('');
            //                    $("#dvTodate").val('');
            //                }
            //            });


            $(function () {
                $(':text').bind('keydown', function (e) {
                    //on keydown for all textboxes
                    if (e.target.className != "searchtextbox") {
                        if (e.keyCode == 13) { //if this is enter key
                            e.preventDefault();
                            return false;
                        }
                        else
                            return true;
                    }
                    else
                        return true;
                });
            });

        });

    $("#ddlProfession").change(function () {
            if ($("#ddlProfession").val() != "0") {
                if ($("#ddlProfession option:selected").val() == 'Individual' && ($('#ddlNewConnReConn option:selected').val() == "1" || $('#ddlNewConnReConn option:selected').val() == "5")) {
                    $("#tr_FamilyID").hide();
                    $("#td_lblFamilyID").hide();
                    $("#td_txtFamilyID").hide();
                    $(".notppp").hide();
                }
                else {
                    $("#tr_FamilyID").hide();
                    $("#td_lblFamilyID").hide();
                    $("#td_txtFamilyID").hide();
                    $(".notppp").show();
                }
            }
            else {
                $("#tr_FamilyID").hide();
                $("#td_lblFamilyID").hide();
                $("#td_txtFamilyID").hide();
                $(".notppp").hide();
                $("#ddlFirstName").val(0);
            }
        })


        $("#ddlCategoryOfConnection").change(function () {
            var ApplicationType = $('#ddlNewConnReConn option:selected').val();
            var CategoryCode = $('#ddlCategoryOfConnection option:selected').val();


            if (ApplicationType == "0") {
                $("#tr_FamilyID").hide();
                $("#td_lblFamilyID").hide();
                $("#td_txtFamilyID").hide();
                $(".notppp").hide();
            }

            else if (CategoryCode == "0") {
                $("#tr_FamilyID").hide();
                $("#td_lblFamilyID").hide();
                $("#td_txtFamilyID").hide();
                $(".notppp").hide();
            }

            else if (ApplicationType == "0" && CategoryCode == "0") {
                $("#tr_FamilyID").hide();
                $("#td_lblFamilyID").hide();
                $("#td_txtFamilyID").hide();
                $(".notppp").hide();
            }

            else if (ApplicationType != "0" && (ApplicationType == "1" || ApplicationType == "5") && CategoryCode != "0" && $("#ddlProfession option:selected").val() == 'Individual') {
                $("#tr_FamilyID").show();
                $("#td_lblFamilyID").show();
                $("#td_txtFamilyID").show();
                $(".notppp").hide();
            }
            else {
                $("#txtPPPFamilyID").val('');
                $("#ddlMember").val('0');
                $("#txtEnterOTP").val('');
                $("#tr_FamilyID").hide();
                $("#td_lblFamilyID").hide();
                $("#td_txtFamilyID").hide();
                $("#tr_MemberDetail").hide();
                $(".notppp").show();
            }

        })


        $("#ddlNewConnReConn").change(function () {
            var ApplicationType = $('#ddlNewConnReConn option:selected').val();
            var CategoryCode = $('#ddlCategoryOfConnection option:selected').val();

            if (ApplicationType == "0") {
                $("#tr_FamilyID").hide();
                $("#td_lblFamilyID").hide();
                $("#td_txtFamilyID").hide();
                $(".notppp").hide();
            }

            //else if (CategoryCode == "0") {
            //    $("#td_lblFamilyID").hide();
            //    $("#td_txtFamilyID").hide();
            //    $(".notppp").hide();
            //}

            //else if (ApplicationType == "0" && CategoryCode == "0") {
            //    $("#td_lblFamilyID").hide();
            //    $("#td_txtFamilyID").hide();
            //    $(".notppp").hide();
            //}

            else if (ApplicationType != "0" && (ApplicationType == "1" || ApplicationType == "5") && CategoryCode != "0" && $("#ddlProfession option:selected").val() == 'Individual') {
                $("#td_lblFamilyID").show();
                $("#td_txtFamilyID").show();
                $("#tr_FamilyID").show();
                $(".notppp").hide();
            }
            else {
                $("#txtPPPFamilyID").val('');
                $("#ddlMember").val('0');
                $("#txtEnterOTP").val('');
                $("#td_lblFamilyID").hide();
                $("#td_txtFamilyID").hide();
                $("#tr_FamilyID").hide();
                $("#tr_MemberDetail").hide();
                $(".notppp").show();
            }

        })


        $("#ddlProfession").change(function () {
            if ($("#ddlProfession").val() != "0") {
                if ($("#ddlProfession option:selected").val() == 'Central Govt Department or Institution' || $("#ddlProfession option:selected").val() == 'State Govt Department or Institution' || $("#ddlProfession option:selected").val() == 'Private Institution or establishment') {
                    $("#ddlFirstName").val(4);
                    $("#ddlFirstName").prop("disabled", true);

                    $("#td_lblnamedesignation").hide();
                    $("#td_inputnamedesignation").hide();
                    $('#inpApplicantName').prop('title', 'Enter name of applicant');
                    $('#inpApplicantName').prop('placeholder', 'Enter name of applicant');
                    $('#inpIdentityName').prop('placeholder', 'Enter Identity Proof Name');
                    $("#td_AuthorisedSignatoryFirstName").show();
                    $("#td_AuthorisedSignatoryLastName").show();
                    $("#txtlastname").hide();
                    $("#td_identityprooflbl").hide();
                    $(".authorizationletter").show();
                    }
                else {
                    $("#ddlFirstName").val(1);
                    $("#ddlFirstName").prop("disabled", false);
                    $("#txtlastname").show();
                    $("#td_lblnamedesignation").show();
                    $("#td_inputnamedesignation").show();
                    $('#inpApplicantName').prop('title', 'Enter First Name as per aadhar');
                    $('#inpApplicantName').prop('placeholder', 'Enter First Name as per aadhar');
                    $('#inpApplicantName').prop('placeholder', 'Enter name of applicant');
                    $('#inpIdentityName').prop('placeholder', '');
                    $("#td_AuthorisedSignatoryFirstName").hide();
                    $("#td_AuthorisedSignatoryLastName").hide();
                    $("#td_identityprooflbl").show();
                    $(".authorizationletter").hide();
                }

                if ($("#ddlProfession option:selected").val() == 'Individual') {
                    $('#inpDesigntName').val('');
                    $('#inpDesigntName').prop("disabled", true);
                    //                    $("#inpDesigntName").attr("disabled", "disabled");
                }
                else {
                    $('#inpDesigntName').val('');
                    $('#inpDesigntName').prop("disabled", false);
                    //                    $("#inpDesigntName").removeAttr("disabled", "disabled");
                }

            }
            else {

                $("#ddlFirstName").val(0);
            }

        });


        $("#ddlCategoryOfConnection").change(function () {
            if ($("#ddlCategoryOfConnection option:selected").val() != '0' && ($("#ddlCategoryOfConnection option:selected").val() == 'HT Industry' || $("#ddlCategoryOfConnection option:selected").val() == 'LT Industry' || $("#ddlCategoryOfConnection option:selected").val() == 'FPO')) {
                window.location = 'https://investharyana.in';
                $("#btnApplyNewConnection").hide();
            }
            else {
                if ($("#ddlCategoryOfConnection option:selected").val() != '0') {
                    if ($("#ddlCategoryOfConnection option:selected").val() != 'HT Industry' && ($("#ddlNewConnReConn option:selected").val() != "3" && $("#ddlNewConnReConn option:selected").val() != "6" && $("#ddlNewConnReConn option:selected").val() != "4")) {
                        $("#txtConnectionLoad").val('');

                        $("#txtConnectionLoadTo").val('');
                        $("#txtConnLoadKWKVATo").val('');
                        $("#txtConnectionLoadTo").hide();
                        $("#td_space").show();
                        $("#txtConnLoadKWKVATo").hide();

                        $("#txtConnLoadKWKVATo").removeAttr("disabled", "disabled");
                        $('#txtExistContractDemand').attr("disabled", "disabled");
                    }

                    else if ($("#ddlCategoryOfConnection option:selected").val() == 'HT Industry' && ($("#ddlNewConnReConn option:selected").val() != "3" && $("#ddlNewConnReConn option:selected").val() != "6" && $("#ddlNewConnReConn option:selected").val() != "4")) {
                        $("#txtConnectionLoad").val('');

                        $("#txtConnectionLoadTo").val('');
                        $("#txtConnLoadKWKVATo").val('');
                        $("#txtConnectionLoadTo").hide();
                        $("#td_space").show();
                        $("#txtConnLoadKWKVATo").hide();

                        $("#txtConnLoadKWKVATo").removeAttr("disabled", "disabled");
                        $('#txtExistContractDemand').removeAttr("disabled");
                    }

                    else if ($("#ddlCategoryOfConnection option:selected").val() == 'HT Industry' && ($("#ddlNewConnReConn option:selected").val() == "3" || $("#ddlNewConnReConn option:selected").val() != "6" || $("#ddlNewConnReConn option:selected").val() == "4")) {
                        $("#td_space").hide();
                        $("#txtConnectionLoad").val('');

                        $("#txtConnectionLoadTo").val('');
                        $("#txtConnLoadKWKVATo").val('');
                        $("#txtConnectionLoadTo").show();
                        $("#txtConnLoadKWKVATo").show();

                        $("#txtConnLoadKWKVATo").removeAttr("disabled", "disabled");
                        $('#txtExistContractDemand').removeAttr("disabled");
                    }

                    else if ($("#ddlCategoryOfConnection option:selected").val() != 'HT Industry' && ($("#ddlNewConnReConn option:selected").val() == "3" || $("#ddlNewConnReConn option:selected").val() != "6" || $("#ddlNewConnReConn option:selected").val() == "4")) {
                        $("#td_space").hide();
                        $("#txtConnectionLoad").val('');

                        $("#txtConnectionLoadTo").val('');
                        $("#txtConnLoadKWKVATo").val('');
                        $("#txtConnectionLoadTo").show();
                        $("#txtConnLoadKWKVATo").show();

                        $("#txtConnLoadKWKVATo").attr("disabled", "disabled");
                        $('#txtExistContractDemand').attr("disabled", "disabled");
                    }
                }
                else {
                    $('#inpDesigntName').prop("disabled", false);
                }

            }


            if ($("#ddlNewConnReConn option:selected").val() == "2") {
                if (($("#ddlCategoryOfConnection option:selected").val() != '0') && ($("#ddlCategoryOfConnection option:selected").val() == 'RT' || $("#ddlCategoryOfConnection option:selected").val() == 'DMRC' || $("#ddlCategoryOfConnection option:selected").val() == 'IHDL' || $("#ddlCategoryOfConnection option:selected").val() == 'LI' || $("#ddlCategoryOfConnection option:selected").val() == 'BDS' || $("#ddlCategoryOfConnection option:selected").val() == 'Saubhagya' || $("#ddlCategoryOfConnection option:selected").val() == 'PWW')) {
                    $("#opreconnection").hide();
                    $("#tr_dateofdisconnection").hide();
                }
                else {
                    $("#opreconnection").show();
                    $("#tr_dateofdisconnection").show();
                }
            }

            else if (($("#ddlNewConnReConn option:selected").val() != "2") && ($("#ddlCategoryOfConnection option:selected").val() != '0') && ($("#ddlCategoryOfConnection option:selected").val() == 'RT' || $("#ddlCategoryOfConnection option:selected").val() == 'DMRC' || $("#ddlCategoryOfConnection option:selected").val() == 'IHDL' || $("#ddlCategoryOfConnection option:selected").val() == 'LI' || $("#ddlCategoryOfConnection option:selected").val() == 'BDS' || $("#ddlCategoryOfConnection option:selected").val() == 'Saubhagya' || $("#ddlCategoryOfConnection option:selected").val() == 'PWW')) {
                $("#opreconnection").hide();
            }

            else {
                $("#opreconnection").show();
            }

            if (($("#ddlCategoryOfConnection option:selected").val() != 'AP' || $("#ddlCategoryOfConnection option:selected").val() != 'Saubhagya') && Number($("#txtConnectionLoad").val()) > 50) {
                $("#txtConnLoadKWKVA").val('');
                $("#txtConnLoadKWKVA").removeAttr("disabled", "disabled");

            }
            else {
                $("#txtConnLoadKWKVA").val('');
                $("#txtConnLoadKWKVA").attr("disabled", "disabled");
            }


        });


 


        //$("#ddlCategoryOfConnection").change(function () {
        //    if ($("#ddlCategoryOfConnection option:selected").val() != '0' && $("#ddlCategoryOfConnection option:selected").val() != 'NDS') {
        //        if ($("#ddlCategoryOfConnection option:selected").val() != '0' && $("#ddlCategoryOfConnection option:selected").val() != 'NDS' && $("#ddlTypeOfConnection option:selected").val() == "1") {
        //            $("#optypeofconnection").hide();
        //            $("#ddlTypeOfConnection").val(2);
        //        }
        //        else {
        //            $("#optypeofconnection").hide();
        //        }
        //        $("#optypeofconnection").hide();
        //    }

        //    else {
        //        $("#optypeofconnection").show();
        //    }
        //});








        $("#ddlCategoryOfConnection").change(function () {
            if ($("#ddlCategoryOfConnection").val() == 'Saubhagya') {
                $("#opreconnection").hide();
                $("#opEOL").hide();
                $("#opROL").hide();
                $("#opCN").hide();
            }
            else {
                $("#opreconnection").show();
                $("#opEOL").show();
                $("#opROL").show();
                $("#opCN").show();
            }
        })


        $("#ddlNewConnReConn").change(function () {
            if ($("#ddlNewConnReConn option:selected").val() == "1") {
                $("#optypeofconnection").show();
            }
            else {
                $("#optypeofconnection").hide();
            }
        })



        $("#ddlNewConnReConn").change(function () {
            if ($("#ddlNewConnReConn option:selected").val() == "2") {
                if (($("#ddlCategoryOfConnection option:selected").val() != '0') && ($("#ddlCategoryOfConnection option:selected").val() == 'RT' || $("#ddlCategoryOfConnection option:selected").val() == 'DMRC' || $("#ddlCategoryOfConnection option:selected").val() == 'IHDL' || $("#ddlCategoryOfConnection option:selected").val() == 'LI' || $("#ddlCategoryOfConnection option:selected").val() == 'BDS' || $("#ddlCategoryOfConnection option:selected").val() == 'Saubhagya' || $("#ddlCategoryOfConnection option:selected").val() == 'PWW')) {
                    $("#opreconnection").hide();
                    $("#tr_dateofdisconnection").hide();
                }
                else {
                    $("#opreconnection").hide();
                    $("#tr_dateofdisconnection").show();
                }
            }
            else {
                $("#tr_dateofdisconnection").hide();
            }
        });


        $("#ddlTypeOfConnection").change(function () {
            if ($("#ddlTypeOfConnection option:selected").val() != '0' && $("#ddlTypeOfConnection option:selected").val() == '1') {
                $("#opEOL").hide();
            }
            else {
                $("#opEOL").show();
            }
        })


        //$("#ddlNewConnReConn").change(function () {
        //    if ($("#ddlNewConnReConn option:selected").val() == "3") {
        //        $("#optypeofconnection").hide();
        //    }
        //    else {
        //        $("#optypeofconnection").show();
        //    }
        //});


        $("#ddlNewConnReConn").change(function () {
            if ($("#ddlNewConnReConn option:selected").val() == "2" || $("#ddlNewConnReConn option:selected").val() == "3" || $("#ddlNewConnReConn option:selected").val() == "4" || $("#ddlNewConnReConn option:selected").val() == "5" || $("#ddlNewConnReConn option:selected").val() == "6") {
                $("#opCSaubhgya").hide();
            }
            else {
                $("#opCSaubhgya").show();
            }
        });



        $("#ddlNewConnReConn").change(function () {
            if (($("#ddlNewConnReConn option:selected").val() == "3" || $("#ddlNewConnReConn option:selected").val() == "6" || $("#ddlNewConnReConn option:selected").val() == "4") && $("#ddlCategoryOfConnection option:selected").val() == 'HT Industry') {
                $("#td_space").hide();
                $("#txtConnectionLoad").val('');

                $("#txtConnectionLoadTo").val('');
                $("#txtConnLoadKWKVATo").val('');
                $("#txtConnectionLoadTo").show();
                $("#txtConnLoadKWKVATo").show();
                $("#txtExistContractDemand").removeAttr('disabled');
            }
            else if (($("#ddlNewConnReConn option:selected").val() == "3" || $("#ddlNewConnReConn option:selected").val() == "6" || $("#ddlNewConnReConn option:selected").val() == "4") && $("#ddlCategoryOfConnection option:selected").val() != 'HT Industry') {
                $("#td_space").hide();
                $("#txtConnectionLoad").val('');

                $("#txtConnectionLoadTo").val('');
                $("#txtConnLoadKWKVATo").val('');
                $("#txtConnectionLoadTo").show();
                $("#txtConnLoadKWKVATo").show();

                $("#txtConnLoadKWKVATo").attr("disabled", "disabled");
                $("#txtExistContractDemand").attr("disabled", "disabled");
            }

            else {
                $("#txtConnectionLoad").val('');

                $("#txtConnectionLoadTo").val('');
                $("#txtConnLoadKWKVATo").val('');
                $("#txtConnectionLoadTo").hide();
                $("#td_space").show();
                $("#txtConnLoadKWKVATo").hide();
                $("txtExistContractDemand").attr("disabled", "disabled");
            }

            if (($("#ddlCategoryOfConnection option:selected").val() != 'AP' || $("#ddlCategoryOfConnection option:selected").val() != 'Saubhagya') && Number($("#txtConnectionLoad").val()) > 50) {
                $("#txtConnLoadKWKVA").val('');
                $("#txtConnLoadKWKVA").removeAttr("disabled", "disabled");

            }
            else {
                $("#txtConnLoadKWKVA").val('');
                $("#txtConnLoadKWKVA").attr("disabled", "disabled");
            }

        });

        $('#seeInstruction').click(function () {
            $('#dvDocuments').slideToggle("Fast");
        });

        // Show List Of Polluting Industries
        $('#lnklistDetail').click(function () {
            $('#dvPollutingList').modal('show');
        });

        // Show Terms And Conditions
        $('#lnkTermConditions').click(function () {
            var FullAddress = 'House :' + $('#txtFullAddress').val() + ', Street:' + $('#txtStreetName').val() + ', Colony:' + $('#txtColony').val() + ', City:' + $('#txtCity').val() + ', Pin Code:' + $('#ddlPinCode').val() + '';
            $('#spnConsumerName').html($('#inpApplicantName').val());
            $('#spnFatherName').html($('#inpFathersName').val());
            $('#spnAddress').html(FullAddress);
            $('#dvTermAndConditions').modal('show');
        });

        $("#chkPermanentAddress").click(function () {
            if ($(this).is(':checked')) {
                var Landmark = $('#txtConnLandMark').val().trim() ? 'near ' + $('#txtConnLandMark').val() + '' : '';
                var PermanentAddress = $('#txtFullAddress').val().trim() + ' ' + $('#txtStreetName').val().trim() + ' ' + $('#txtCity').val().trim() + ' ' + Landmark + ' ' + $('#ddlPinCode').val().trim();
                $('#txtPermanentAddress').val(PermanentAddress);
                if ($("#ddlNewConnReConn").val() == "3" || $("#ddlNewConnReConn").val() == "4" || $("#ddlNewConnReConn").val() == "5" || $("#ddlNewConnReConn").val() == "6") {
                    $('#txtExisAccAddress').val(PermanentAddress);
                    $('#txtExisAccAddress').attr('disabled', 'disabled');
                }
                else {
                    $('#txtExisAccAddress').val('');
                    $('#txtExisAccAddress').removeAttr('disabled');
                }
            }
            else {
                $('#txtPermanentAddress').val('');
                $('#txtExisAccAddress').val('');
                $('#txtExisAccAddress').removeAttr('disabled');
            }
        })



        $(function(){

            $("#ddlCircle, #ddlSubDivision, #ddlCategoryOfConnection, #ddlNewConnReConn, #txtConnectionLoad").change(function () {
                
            var load = $("#txtConnectionLoad").val();
            var status = $("#ddlCircle").val();
            var subdivision = $("#ddlSubDivision").val();
            var cat = $("#ddlCategoryOfConnection").val();
            var app = $("#ddlNewConnReConn").val();
            //alert(subdivision);
            //alert(status);

            if ((status == "113" || status == "114" || status == "120") && (subdivision == "747" || subdivision == "725" || subdivision == "384" || subdivision == "385" || subdivision == "721" || subdivision == "723" || subdivision == "724" || subdivision == "727" || subdivision == "714" || subdivision == "383" || subdivision == "250" || subdivision == "356" || subdivision == "357" || subdivision == "358") && (cat == "DS" || cat == "NDS" || cat == "LT Industry" ) && (app == "1") && (load > 0 && load <=20) ) {
                $("#td_SmartMeterType").show();
                $("#td_SmartMeterType1").show();

            } else {
                $("#td_SmartMeterType").hide();
                $("#td_SmartMeterType1").hide();

            }
            
        });

        });
      
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode
            if (charCode > 31 && (charCode < 48 || charCode > 57))
                return false;
            return true;
        }
   
    </script>
</body>
</html>
