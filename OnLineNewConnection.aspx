<%@ Page Language="C#" AutoEventWireup="true" CodeFile="OnlineNewConnection.aspx.cs"
    Inherits="OnLineNewConnection" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>HBVN LTD APPLICATION & AGREEMENT FORM IN RESPECT OF H.T. INDUSTRIAL</title>
    <meta name="description" content="This is page-header (.page-header &gt; h1)" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" type="text/css" href="css/demo.css" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />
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

    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="Scripts/jquery-1.4.3.min.js" type="text/javascript"></script>

    <style type="text/css">
        .btnlogin {
            width: 150px;
            cursor: pointer;
            background: rgb(61, 157, 179);
            padding: 8px 5px;
            font-family: 'BebasNeueRegular', 'Arial Narrow',Arial,sans-serif;
            color: #fff;
            font-size: 24px;
            border: 1px solid rgb(28, 108, 122);
            margin-bottom: 10px;
            text-shadow: 0 1px 1px rgba(0, 0, 0, 0.5);
            -webkit-border-radius: 3px;
            -moz-border-radius: 3px;
            border-radius: 3px;
            -webkit-box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            -moz-box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            -webkit-transition: all 0.2s linear;
            -moz-transition: all 0.2s linear;
            -o-transition: all 0.2s linear;
            transition: all 0.2s linear;
        }

        .input-lg {
            border-radius: 6px;
            font-size: 17px;
            height: 45px;
            line-height: 1.235;
            padding: 10px 15px;
        }

        .form-control {
            border: 2px solid #bdc3c7;
            border-radius: 6px;
            box-shadow: none;
            color: #34495e;
            font-family: "Lato",Helvetica,Arial,sans-serif;
            font-size: 15px;
            height: 42px;
            line-height: 1.467;
            padding: 8px 12px;
            transition: border 0.25s linear 0s, color 0.25s linear 0s, background-color 0.25s linear 0s;
        }

        .wrapperHead {
            background-color: #10365d;
            padding: 0px 4px 0px 0px;
            float: left;
            border-radius: 0px 15px 15px 0px;
            overflow: hidden;
            margin-left: -11px;
            margin: 10px 0px 10px -7px;
        }

        .subHead {
            display: block;
            float: left;
            background-image: url(images/micro_arrow_go.png);
            background-position: right 3px;
            background-repeat: no-repeat;
            color: #FFF;
            padding: 5px 40px 5px 10px;
        }

        .seperator {
            height: 1px;
            background: #CCC;
            margin-top: 12px;
        }
    </style>
    <style type="text/css">
        /*For Popup Message box Start*/

        .web_dialog_overlay {
            position: fixed;
            top: 0;
            right: 0;
            bottom: 0;
            left: 0;
            height: 100%;
            width: 100%;
            margin: 0;
            padding: 0;
            background: #000000;
            opacity: .15;
            filter: alpha(opacity=15);
            -moz-opacity: .15;
            z-index: 101;
            display: none;
            position: absolute;
        }

        .web_dialog {
            display: none;
            position: fixed;
            width: 380px;
            height: 150px;
            top: 50%;
            left: 50%;
            margin-left: -190px;
            margin-top: -100px;
            background-color: #ffffff;
            border: 2px solid #336699;
            padding: 0px;
            z-index: 102;
            font-family: Verdana;
            font-size: 10pt;
            position: fixed;
        }

        .web_dialog_title {
            border-bottom: solid 2px #336699;
            background-color: #336699;
            padding: 4px;
            color: White;
            font-weight: bold;
        }

            .web_dialog_title a {
                color: White;
                text-decoration: none;
            }

        .align_right {
            text-align: right;
        }
        /*Pop Up End*/
        .LabelClass {
            font-family: Bookman Old Style;
            color: #000000;
            font-size: 16px;
            font-weight: normal;
        }
    </style>
    <style type="text/css">
        span {
            color: #FDBA14;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.8);
        }

        body {
            background: #fff;
        }

        th {
            font-size: 13px;
        }

        table {
            border: 1px solid #DDDDDD;
        }

        .Apply {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-color: #1798C4 #1798C4 #1487AD !important;
            color: #333333;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            border-radius: 6px 6px 6px 6px !important;
            font-size: 16px !important;
            line-height: normal !important;
            padding: 9px 14px !important;
        }

        .uploadbutton {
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
            width: 166px !important;
            height: 32px;
        }

        .btnsmall {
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
            width: 80px !important;
            height: 32px;
        }

        select, input, textarea {
            margin: 0 !important;
        }

        .container {
            width: 1170px;
        }

        .clear {
            clear: both;
        }
    </style>
</head>
<body>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;">
        <div style="margin: 175px 0 0 618px;">
            <img id="img1" src="bootstrap/img/processing.gif" />
            <strong>loading....</strong>
        </div>
    </div>
    <div id="dvSaveloading" style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;">
        <div style="margin: 175px 0 0 618px;">
            <img id="img2" src="bootstrap/img/processing.gif" />
            <strong>saving....</strong>
        </div>
    </div>
    <form id="form1" runat="server" class="form-horizontal">
        <div class="navbar navbar-inverse">
            <div class="navbar-inner">
                <div class="container-fluid">
                    <small class="brand">
                        <img src="bootstrap/img/uhbvn_small.png" />&nbsp;&nbsp;Uttar Haryana Bijli Vitran
                    Nigam </small>
                    <!--/.brand-->
                    <ul class="nav ace-nav pull-right">
                        <small class="brand">
                            <img src="bootstrap/img/dhbvn_small.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                        Nigam </small>
                    </ul>
                    <!--/.w8-nav-->
                </div>
                <!--/.container-fluid-->
            </div>
            <!--/.navbar-inner-->
        </div>
        <div class="space-12">
        </div>
        <div class="container" style="background: #438eb9 none repeat scroll 0 0; border-radius: 7px 7px 7px 7px; margin: 5px auto;">
            <div id="container_demo">
                <div id="wrapper" style="min-height: 50px !important;">
                    <div id="dvTitle">
                        <%--<div id="dvLogo" style="float: left; box-shadow: 0 0 4px -2px #555555;">
                        <img alt="" src="bootstrap/img/uhbvn.PNG" style="width: 120px;" />
                    </div>--%>
                        <div id="dvDescription" style="vertical-align: top; font-size: 14px;">
                            <h2 style="text-align: left; color: #fff !important; margin-bottom: 5px; font-weight: bold;">HARYANA BIJLI VITRAN NIGAM LTD APPLICATION
                                & AGREEMENT FORM IN RESPECT OF CONSUMERS WITH INDUSTRIAL ANY LOAD AND OTHER CATEGORY
                                ABOVE 20 KW </h2>

                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div id="dvApply" class="container" style="background: #e5e5e5 none repeat scroll 0 0; border-radius: 7px 7px;">
            <div id="dvFormDetail" style="width: 100%;">
                <div id="tblConnectionDetail">
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="wrapperHead">
                                <span class="subHead">General Details</span>
                                <div class="clear">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Circle <span style="color: Red;" class="error">*</span></label>
                                        <div class="controls">
                                            <select tabindex="1" id="ddlCircle">
                                                <option value="0">--- Select some option ---</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            SubDivision <span style="color: Red;" class="error">*</span></label>
                                        <div class="controls">
                                            <select tabindex="2" id="ddlSubDivision">
                                                <option value="0">--- Select some option ---</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="wrapperHead">
                                <span class="subHead">Premise Details  where connection is required</span>
                                <div class="clear">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Category <span style="color: Red;" class="error">*</span></label>
                                        <div class="controls">
                                            <select id="ddlCategoryOfConnection" onchange="return GetCategoryOfConnection();"
                                                tabindex="37">
                                                <option value="0">--- Select some category ---</option>
                                                <option value="DS">Domestic (DS)</option>
                                                <option value="NDS">Non-Domestic (NDS)</option>
                                                <option value="AP">Agriculture Pump (AP)</option>
                                                <%--<option value="Other">Other (Industry, Bulk Supply. Street light, PWW etc.)</option>--%>
                                                <option value="HT Industry">HT Industry</option>
                                                <option value="LT Industry">LT Industry</option>
                                                <option value="BS">Bulk Supply</option>
                                                <option value="RT">Railway Traction</option>
                                                 <option value="DMRC">DMRC</option>
                                                <option value="IHDL">Independent Hording or Decorative Light</option>
                                                <option value="SL">Street Light</option>
                                                <option value="PWW">Public Water Wrok</option>
                                            </select><a href="http://www.uhbvn.com/documents/circular/SC2013/SC_U_30_2013.pdf"
                                                title="Help" style="text-decoration: none;" target="_blank"> <i class="icon-large icon-question-sign"></i></a>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Sub-Category <span style="color: Red;" class="error">*</span></label>
                                        <div class="controls">
                                            <select id="ddlChangeOfConnection" onclick="return GetChangeOfConnection()" tabindex="38"
                                                class="input-large" style="display: none;">
                                            </select>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <div class="controls">
                                            <select id="ddlBulkSupply" class="input-small" tabindex="40" style="float: left; display: none;">
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="span6">
                                <div class="control-group">
                                    <label class="control-label">
                                        Connection <span style="color: Red;" class="error">*</span></label>
                                    <div class="controls">
                                        <select id="ddlNewConnReConn" tabindex="41">
                                            <option value="1">New connection</option>
                                            <option value="2">Reconnection</option>
                                            <option value="3">Extension of Load</option>
                                            <option value="3">Reduction of Load</option>
                                            <option value="4">Change of name</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="span6">
                                <div class="control-group">
                                    <label class="control-label">
                                        Type of Connection</label>
                                    <div class="controls">
                                        <select id="ddlTypeOfConnection" tabindex="40">
                                            <option value="1">Temporary</option>
                                            <option value="2">Permanent</option>
                                        </select><a href="http://www.uhbvn.com/documents/circular/SC2013/SC_U_30_2013.pdf"
                                            title="Help" style="text-decoration: none;" target="_blank"> <i class="icon-large icon-question-sign"></i></a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="wrapperHead">
                                <span class="subHead">Applicant Particulars</span>
                                <div class="clear">
                                </div>
                            </div>

                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select Profession</label>
                                        <div class="controls">
                                            <select id="ddlProfession" onchange="return FillProfession();" tabindex="22">
                                                <option value="0">--- Select some option ---</option>
                                                <option value="Government Employee">Government Employee</option>
                                                <option value="Other">Other</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Applicant's Name
                                        <br />
                                            (In Capital)<span style="color: Red;" class="error">*</span></label>
                                        <div class="controls">
                                            <select id="ddlNameType" tabindex="3" class="input-mini">
                                                <option value="Mr">Mr</option>
                                                <option value="Ms">Ms</option>
                                            </select>
                                            <input type="text" id="inpApplicantName" class="validname UserName" onblur="return ValidateName(this);"
                                                tabindex="4" maxlength="99" placeholder="Enter name" style="width: 142px;" />
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Email ID<span style="color: Red;" class="error">*</span></label>
                                        <div id="dvEmailLoader" style="display: none; margin: padding: 0 0px 0 65px; position: absolute;">
                                            <img id="img3" style="margin-left: 350px;" src="bootstrap/img/Dashloader.gif" />
                                            <strong>checking....</strong>
                                        </div>
                                        <div class="controls">
                                            <input type="text" id="inpEmailID" maxlength="100" class="emailid" tabindex="6" maxlength="99"
                                                placeholder="Enter email id" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Father's Name / Husband's Name <span style="color: Red;" class="error">*</span></label>
                                        <div class="controls">
                                            <input type="text" id="inpFathersName" class="validname UserName" onblur="return ValidateName(this);"
                                                tabindex="5" maxlength="99" placeholder="Enter father/Husband's name" />
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="span6">
                                <div class="control-group">
                                    <label class="control-label">
                                        ID Proof (Any One) <span style="color: Red;" class="error">*</span></label>
                                    <div class="controls">
                                        <select tabindex="7" id="ddlIdentity" style="width: 30%;">
                                            <option value="Voter Identity Card No">Voter Identity Card No</option>
                                            <option value="Ration Card No">Ration Card No</option>
                                            <option value="Receipt of House Tax No">Receipt of House Tax</option>
                                            <option value="Driving License No">Driving License No</option>
                                            <option value="Chulla Tax No">Chulla Tax</option>
                                            <option value="Aadhar Card">Aadhar Card No</option>
                                        </select>
                                        <input type="text" id="inpUserID" maxlength="16" class="alphanumeric" placeholder="Enter ID proof"
                                            tabindex="8" style="width: 31%;" />
                                    </div>
                                </div>
                            </div>
                            <div class="span6">
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="wrapperHead">
                                <span class="subHead">Premise Details  where connection is required</span>
                                <div class="clear">
                                </div>
                            </div>

                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            House/Flat/Floor No.</label>
                                        <div class="controls">
                                            <textarea id="txtFullAddress" rows="1" cols="5" class="alphanumeric" maxlength="2000"
                                                placeholder="Enter House/Flat/Floor No" tabindex="9"></textarea>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Street Name</label>
                                        <div class="controls">
                                            <input type="text" id="txtStreetName" class="alphanumeric" maxlength="150" placeholder="Enter street name"
                                                tabindex="10" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Colony/Locality</label>
                                        <div class="controls">
                                            <input type="text" id="txtColony" class="alphanumeric" maxlength="150" placeholder="Enter colony/locality"
                                                tabindex="11" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            City</label>
                                        <div class="controls">
                                            <input type="text" id="txtCity" class="alphanumeric" maxlength="150" placeholder="Enter city"
                                                tabindex="12" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Pin Code No.</label>
                                        <div class="controls">
                                            <input type="text" id="txtPinCode" class="OnlyNumbers" maxlength="6" placeholder="Enter pin code"
                                                tabindex="13" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Telephone No<br />
                                            (With STD Code)</label>
                                        <div class="controls">
                                            <input type="text" id="txtStd" maxlength="3" readonly="readonly" value="+ 91" style="width: 30px;" />
                                            <input type="text" id="txtTelephoneNumber" maxlength="10" tabindex="14" class="OnlyNumbers"
                                                placeholder="Enter telephone number" style="width: 41%;" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="wrapperHead">
                                <span class="subHead">Permanent Address same as Above
                                    <input type="checkbox" onchange="return GetAddress(this);" id="chkSameAsBove" tabindex="15" /></span>
                                <div class="clear">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            House/Flat/Floor No.</label>
                                        <div class="controls">
                                            <textarea id="txtHousePermanent" rows="1" cols="5" class="alphanumeric" maxlength="2000"
                                                placeholder="Enter House/Flat/Floor No" tabindex="16"></textarea>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Street Name</label>
                                        <div class="controls">
                                            <input type="text" id="txtStreetPermanent" class="alphanumeric" maxlength="150" placeholder="Enter street name"
                                                tabindex="17" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Colony/Locality</label>
                                        <div class="controls">
                                            <input type="text" id="txtColonyPermanent" class="alphanumeric" maxlength="150" placeholder="Enter colony/locality"
                                                tabindex="18" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            City</label>
                                        <div class="controls">
                                            <input type="text" id="txtCityPermanent" class="alphanumeric" maxlength="150" placeholder="Enter city"
                                                tabindex="19" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Pin Code No.</label>
                                        <div class="controls">
                                            <input type="text" id="txtPinCodePermanent" class="OnlyNumbers" maxlength="6" placeholder="Enter pin code"
                                                tabindex="20" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Telephone No<br />
                                            (With STD Code)</label>
                                        <div class="controls">
                                            <input type="text" id="txtCodePermanent" maxlength="3" readonly="readonly" value="+ 91"
                                                style="width: 30px;" />
                                            <input type="text" id="txtTelephonePermanent" maxlength="10" tabindex="21" class="OnlyNumbers"
                                                placeholder="Enter telephone number" style="width: 41%;" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="wrapperHead">
                                <span class="subHead">Applied Load Details:</span>
                                <div class="clear">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Applied Load (KW)<span style="color: Red;" class="error">*</span></label>
                                        <div class="controls">
                                            <select id="ddlConnectedLoadType" tabindex="42" style="width: 70px;">
                                                <option value="KW">KW</option>
                                                <%--<option value="KVA">KVA</option>--%>
                                            </select>
                                            <input type="text" id="txtConnectionLoad" onkeypress="return validatealphanumeric(event);"
                                                maxlength="5" placeholder="Enter load KW" tabindex="43" style="width: 31%;" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label" id="thKVA">
                                            Applied Load (KVA)<span style="color: Red;" class="error AppliedLoadKVA"> *</span></label>
                                        <div class="controls" id="tdKVA">
                                            <select id="ddlConnectedLoadyTypeKWKVA" tabindex="44" style="width: 70px;">
                                                <option value="KVA">KVA</option>
                                                <%--<option value="KW">KW</option>--%>
                                            </select>
                                            <input type="text" id="txtConnLoadKWKVA" onkeypress="return validatealphanumeric(event);"
                                                maxlength="5" placeholder="Enter load KVA" tabindex="45" style="width: 31%;" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Voltage at which supply required <span style="color: Red;" class="error">*</span></label>
                                        <div class="controls">
                                            <select id="ddlVoltageSupplyReq" tabindex="46">
                                                <option value="0">-- select voltage ---</option>
                                                <option value="440">440 V</option>
                                                <option value="132">132 KV</option>
                                                <option value="66">66 KV</option>
                                                <option value="33">33 KV</option>
                                                <option value="11">11 KV</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="wrapperHead">
                                <span class="subHead">Existing Account No. (if any)</span>
                                <div class="clear">
                                </div>
                            </div>

                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Category</label>
                                        <div class="controls">
                                            <input type="text" id="txtExistingCategory" class="alphabets" placeholder="Enter category"
                                                maxlength="150" tabindex="47" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Account No.</label>
                                        <div class="controls">
                                            <input type="text" id="txtExistingAccountNo" class="OnlyNumbers" placeholder=" Enter account number"
                                                maxlength="16" tabindex="48" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="row-fluid">

                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Supply Meter & Metering Equipment 
                                        </label>
                                        <div class="controls">
                                            <select id="ddlSupplyMeterEquipment" tabindex="40">
                                                <option value="1">Yes</option>
                                                <option value="2">No</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Date : <span style="color: Red;" class="error">*</span></label>
                                        <div class="controls">
                                            <input type="text" id="txtDate" disabled="disabled" tabindex="52" value="" style="width: 195px;" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <center>
                                <input type="checkbox" id="chkTermConditions" tabindex="53" />
                                <span><b>I accept the <a id="lnkTermConditions" style="text-decoration: none; cursor: pointer;">Term and Conditions.</a></b></span></center>
                        </div>
                    </div>
                </div>
            </div>
            <div style="width: 100%; margin: 20px 0px;" align="center">
                <a onclick="return ApplyForUHBVN();" style="text-decoration: none; cursor: pointer; width: 80px;"
                    tabindex="54" class="stylezI5kG1Ny7h">Apply</a> <a id="btnBack" tabindex="55"
                        onclick="return BackToPage();" style="text-decoration: none; cursor: pointer;"
                        class="stylezI5kG1Ny7h">Back to Login</a>
            </div>
            <div style="clear: both;">
            </div>
        </div>
        <!-- Upload Document Part -->
        <div id="dvSuccess" class="container" style="display: none; background: #fff;">
            <div>
                <div id="dvConnApplied" style="width: 100%; margin: 46px 10px 10px;">
                    <h4>You have applied successfully.</h4>
                    <br />
                    <strong><span style="display: none;">Your Registration Number is :</span> &nbsp;&nbsp;&nbsp;&nbsp;<span
                        id="spnRegistrationNumber" style="display: none;"></span></strong><br />
                    <strong><span>E-Form Number is : </span>&nbsp;&nbsp;&nbsp;&nbsp;<span id="spnApplicationNumber"></span></strong><br />
                    <strong><span>Application form will be sent to the S/Division for processing and S/Division
                    will contact you.</span></strong>
                </div>
                <div class="clearfix">
                </div>
                <div id="dvParticulars">
                    <h4>Fill the following details given below :</h4>
                    <br />
                    DETAILS OF CALCULATION OF LOAD TO BE FILLED BY APPLICANT (Norms liable to revise
                from time to time)
                <br />
                    <div style="overflow-x: scroll;">
                        <table id="tblCalculationLoad" class="table table-bordered table-hover table-condensed alert-success">
                            <thead>
                                <tr>
                                    <th>Sr.No.
                                    </th>
                                    <th>Particulars
                                    </th>
                                    <th>No. of points
                                    </th>
                                    <th>Total Load (In KW)
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>1.
                                    <input class="particularID" type="hidden" id="1" />
                                    </td>
                                    <td>Light Point (40 watt each)
                                    </td>
                                    <td>
                                        <input type="text" maxlength="3" class="numbersOnly nop" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly tload" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>2.<input class="particularID" type="hidden" id="2" />
                                    </td>
                                    <td>Fan Point (60 watt each)
                                    </td>
                                    <td>
                                        <input type="text" maxlength="3" class="numbersOnly nop" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly tload" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>3.<input class="particularID" type="hidden" id="3" />
                                    </td>
                                    <td>Wall socket (5 Amp) (6 sockets or part thereof=40 watts)
                                    </td>
                                    <td>
                                        <input type="text" maxlength="3" class="numbersOnly nop" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly tload" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>4.<input class="particularID" type="hidden" id="4" />
                                    </td>
                                    <td>Wall Socket (15 A) (6 sockets or part thereof= 1KW)
                                    </td>
                                    <td>
                                        <input type="text" maxlength="3" class="numbersOnly nop" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly tload" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>5.<input class="particularID" type="hidden" id="5" />
                                    </td>
                                    <td>Rose Outlets for light Point<br />
                                        <ol type="i">
                                            <li>For DS :- 1 to 5 rose outlets (40 watts), 6 to 10 rose outlets (2*40 watts)</li>
                                            <li>For NDS: 40 watt fro each rose outlet</li>
                                        </ol>
                                    </td>
                                    <td>
                                        <input type="text" maxlength="3" class="numbersOnly nop" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly tload" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>6.<input class="particularID" type="hidden" id="6" />
                                    </td>
                                    <td>Air Conditioners through wall socket (take actual load as per capacity)
                                    </td>
                                    <td>
                                        <input type="text" maxlength="3" class="numbersOnly nop" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly tload" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>7.<input class="particularID" type="hidden" id="7" />
                                    </td>
                                    <td>Geysers through wall socket (take actual load as per capacity)
                                    </td>
                                    <td>
                                        <input type="text" maxlength="3" class="numbersOnly nop" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly tload" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>8.<input class="particularID" type="hidden" id="8" />
                                    </td>
                                    <td>Any other load of fractional H.P. (Not required)
                                    </td>
                                    <td>
                                        <input type="text" maxlength="3" class="numbersOnly nop" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly tload" />
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <h4>DETAILS OF ANY OTHER LOAD, i.e. Industrial/AP/Bulk/PWW etc.
                    </h4>
                    <div style="overflow-x: scroll;">
                        <table id="tblOtherLoad" class="table table-bordered table-hover table-condensed alert-success">
                            <thead>
                                <tr>
                                    <th>Sr.No.
                                    </th>
                                    <th>Detail Of Moters / Equipment
                                    </th>
                                    <th>BHP
                                    </th>
                                    <th>Load (In KW)
                                    </th>
                                    <th>Remarks, if any
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>1.
                                    </td>
                                    <td>
                                        <input type="text" maxlength="200" class="alphanumeric detailMEntOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly bhpOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly loadinKWOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="100" class="alphanumeric remarksOL" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>2.
                                    </td>
                                    <td>
                                        <input type="text" maxlength="200" class="alphanumeric detailMEntOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly bhpOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly loadinKWOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="100" class="alphanumeric remarksOL" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>3.
                                    </td>
                                    <td>
                                        <input type="text" maxlength="200" class="alphanumeric detailMEntOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly bhpOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly loadinKWOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="100" class="alphanumeric remarksOL" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>4.
                                    </td>
                                    <td>
                                        <input type="text" maxlength="200" class="alphanumeric detailMEntOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly bhpOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly loadinKWOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="100" class="alphanumeric remarksOL" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>5.
                                    </td>
                                    <td>
                                        <input type="text" maxlength="200" class="alphanumeric detailMEntOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly bhpOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="7" class="numbersOnly loadinKWOL" />
                                    </td>
                                    <td>
                                        <input type="text" maxlength="100" class="alphanumeric remarksOL" />
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <table class="table table-bordered table-hover table-condensed alert-success">
                        <tr>
                            <td colspan="5">
                                <a id="lnkSaveParticulars" onclick="return SaveParticulars();" style="text-decoration: none; cursor: pointer; margin-right: 5px;"
                                    class="Apply pull-right">Save</a>
                            </td>
                        </tr>
                    </table>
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
                            style="padding-top: 10px; text-decoration: none;">Go to login page</a>
                    </div>
                    <div class="clearfix">
                    </div>
                </div>
                <div style="clear: both; margin-top: 20px;">
                </div>
                <!-- Instructions for Applicants -->
                <div id="dvDocuments" style="width: 98%; margin: 68px 10px 10px; display: none; border-style: dotted;">
                    <h4 style="text-align: center;" class="smaller lighter green">
                        <i class="icon-list alert-success"></i><span style="color: Green">Instructions for Applicants:
                        - </span>
                    </h4>
                    <p>
                        List of documents to be attached with A&A Form (if required, Specimen of indemnity
                    bond and resolution is available at SDO office)
                    </p>
                    <p>
                        1. Copy of registration deed/ Municipal or Panchayat Tax Assessment Notice/ Allotment
                    letter by HUDA/HSIDC/ Lease Deed / Rent Receipt.
                    </p>
                    <p>
                        2. Consent of landlord or Indemnity Bond if consent of landlord not available, in
                    case of tenant seeking connection.
                    </p>
                    <p>
                        3. General power of attorney in favor of signatory, in case of joint ownership &
                    partnership firms; Certified true copy of the resolution, authorizing the signatory
                    to deal with the HVPN, passed by the Board of Directors, in case of companies (as
                    applicable).
                    </p>
                    <p>
                        4. Self attested photocopy of the partnership deed in case of partnership firms
                    / Memorandum & Article of association in case of companies (as applicable).
                    </p>
                    <p>
                        5. Copy of the Lay Out Plan of the factory premises showing proposed location of
                    meter & metering equipments i.e. meter & metering equipments should be located in
                    a separate room at the main entrance of the factory premises having direct access
                    from the main road.
                    </p>
                    <p>
                        6. No objection certificate from Haryana Water & Air Pollution Control Board (if
                    applicable)
                    </p>
                    <p>
                        7. Attested copy of any one of documents Ration Card No./Voter Identity Card No.
                    / Pan No. /Driving License No (Any one).
                    </p>
                </div>
            </div>
        </div>
        <!-- Show Document Detail -->
        <div id="dvShowDetail" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" id="Closepopup" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h4 class="smaller white" style="text-align: left;">
                    <i class="icon-list"></i><span style="color: White;">Documents</span>
                </h4>
            </div>
            <div id="dvUploadLoader" style="display: none; margin-left: 110px; margin-bottom: 10px; margin-top: 102px; position: absolute; z-index: 50">
                <img id="imgloader" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
                <strong>Saving....</strong>
            </div>
            <div class="modal-body" id="dvAppendChart">
                <div>
                    <span style="color: Green; float: left; font-style: inherit; font-weight: bold; font-family: Times new Roman,verdana,Sans-serif; font-size: 14px; margin-top: -10px;">Instruction for Uploading File:- File name
                    does not contain any special character.<br />
                        It should be eg : image01(.jpg, .jpeg, .png).</span>
                </div>
                <div>
                    <input type="button" class="UPloadButton btnupd" style="float: right;" value="Upload Document"
                        id="inpBtnUpload" />
                    <input type="hidden" id="hdnSuccessDocument" value="0" />
                </div>
                <div id="Div1" style="margin-top: 43px;">
                    <table width="100%" class="table table-bordered table-striped">
                        <tr>
                            <th>Document
                            </th>
                            <th>Option
                            </th>
                            <th>Document Title
                            </th>
                            <th>File
                            </th>
                            <th>Image
                            </th>
                        </tr>
                        <tbody>
                            <tr>
                                <td>1. Copy of registration deed/ Municipal or Panchayat Tax Assessment Notice/ Allotment
                                letter by HUDA/HSIDC/ Lease Deed / Rent Receipt. <b>Or</b>
                                </td>
                                <td>
                                    <input type="checkbox" id="inpchk1" />
                                </td>
                                <td>
                                    <input type="text" id="inpDocTitle1" maxlength="150" style="width: 90px;" onblur="return CheckDocumentTitle(this.value,this.id);"
                                        class="inpdocTitle" />
                                </td>
                                <td>
                                    <input type="file" id="inpFileUpd1" onchange="return GetDocumentPic(this);" />
                                </td>
                                <td class="imageupload">
                                    <a href="javascript:void(0);">
                                        <img height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td>2. Consent of landlord or Indemnity Bond if consent of landlord not available, in
                                case of tenant seeking connection.
                                </td>
                                <td>
                                    <input type="checkbox" id="inpchk2" />
                                </td>
                                <td>
                                    <input type="text" id="inpDocTitle2" maxlength="150" onblur="return CheckDocumentTitle(this.value,this.id);"
                                        style="width: 90px;" class="inpdocTitle" />
                                </td>
                                <td>
                                    <input type="file" id="inpFileUpd2" onchange="return GetDocumentPic(this);" />
                                </td>
                                <td>
                                    <a href="javascript:void(0);">
                                        <img height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td>3. Certified true copy of the resolution, authorizing the signatory to deal with
                                the HVPN, passed by the Board of Directors.
                                </td>
                                <td>
                                    <input type="checkbox" id="inpchk3" />
                                </td>
                                <td>
                                    <input type="text" id="inpDocTitle3" maxlength="150" onblur="return CheckDocumentTitle(this.value,this.id);"
                                        style="width: 90px;" class="inpdocTitle" />
                                </td>
                                <td>
                                    <input type="file" id="inpFileUpd3" onchange="return GetDocumentPic(this);" />
                                </td>
                                <td>
                                    <a href="javascript:void(0);">
                                        <img height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td>4. Self attested photocopy of the partnership deed in case of partnership firms
                                / Memorandum & Article of association in case of companies
                                </td>
                                <td>
                                    <input type="checkbox" id="inpchk4" />
                                </td>
                                <td>
                                    <input type="text" id="inpDocTitle4" maxlength="150" style="width: 90px;" onblur="return CheckDocumentTitle(this.value,this.id);"
                                        class="inpdocTitle" />
                                </td>
                                <td>
                                    <input type="file" id="inpFileUpd4" onchange="return GetDocumentPic(this);" />
                                </td>
                                <td>
                                    <a href="javascript:void(0);">
                                        <img height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td>5. Copy of the Lay Out Plan of the factory premises showing proposed location of
                                meter & metering equipments
                                </td>
                                <td>
                                    <input type="checkbox" id="inpchk5" />
                                </td>
                                <td>
                                    <input type="text" id="inpDocTitle5" maxlength="150" onblur="return CheckDocumentTitle(this.value,this.id);"
                                        style="width: 90px;" class="inpdocTitle" />
                                </td>
                                <td>
                                    <input type="file" id="inpFileUpd5" onchange="return GetDocumentPic(this);" />
                                </td>
                                <td>
                                    <a href="javascript:void(0);">
                                        <img height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td>6. No objection certificate from Haryana Water & Air Pollution Control Board (if
                                applicable).
                                </td>
                                <td>
                                    <input type="checkbox" id="inpchk6" />
                                </td>
                                <td>
                                    <input type="text" id="inpDocTitle6" maxlength="150" onblur="return CheckDocumentTitle(this.value,this.id);"
                                        style="width: 90px;" class="inpdocTitle" />
                                </td>
                                <td>
                                    <input type="file" id="inpFileUpd6" onchange="return GetDocumentPic(this);" />
                                </td>
                                <td>
                                    <a href="javascript:void(0);">
                                        <img height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td>7. Attested copy of any one of documents Ration Card No./Voter Identity Card No.
                                / Pan No. /Driving License No (Any one).
                                </td>
                                <td>
                                    <input type="checkbox" id="inpchk7" />
                                </td>
                                <td>
                                    <input type="text" id="inpDocTitle7" maxlength="150" style="width: 90px;" onblur="return CheckDocumentTitle(this.value,this.id);"
                                        class="inpdocTitle" />
                                </td>
                                <td>
                                    <input type="file" id="inpFileUpd7" onchange="return GetDocumentPic(this);" />
                                </td>
                                <td>
                                    <a href="javascript:void(0);">
                                        <img height="50" width="50" style="height: 50px; width: 50px;" src="" />
                                    </a>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <input type="hidden" id="hdnRegistrationNumber" />
                </div>
            </div>
        </div>
        <!--Start Apply Form Send when user apply for new connection -->
        <div style="margin: 0 auto; width: 800px; display: none;" id="DVPrintForNewUser"
            runat="server">
            <div>
                <div style="float: right; font-size: 14px; line-height: 24px; padding: 15px 0 0; vertical-align: top; width: 590px;">
                    HARYANA BIJLI VITRAN NIGAM LTD APPLICATION & AGREEMENT FORM IN RESPECT OF H.T. INDUSTRIAL
                / STEEL FURNACES / BULK SUPPLY / PUBLIC WATER WORKS SUPPLY ON HT (ABOVE 70 KW) /
                RAILWAYS FOR TRACTION SUPPLY
                </div>
                <div style="clear: both;">
                </div>
            </div>
            <div style="margin: 20px 0; text-align: left;">
                <table style="width: 500px; text-align: left; float: left;" border="1" cellpadding="0"
                    cellspacing="0" align="left">
                    <tbody>
                        <tr>
                            <th style="padding: 5px; border: 1px solid #CCC; text-align: left;">Name Of the Sub-Division
                            </th>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label>
                                    City</label>
                            </td>
                        </tr>
                        <tr>
                            <th style="padding: 5px; border: 1px solid #CCC; text-align: left;">Aplication No.
                            </th>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblApplicationNo">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <th style="padding: 5px; border: 1px solid #CCC; text-align: left;">Date of Receipt
                            </th>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblDate">
                                </label>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <div style="float: right;">
                    <%--  <img src="~/images/uhbvn.PNG" height="110" width="110">--%>
                    <%-- <img alt="" src="bootstrap/img/uhbvn.PNG" height="80" width="80" />--%>
                </div>
                <div style="clear: both;">
                </div>
            </div>
            <div>
                <table style="width: 790px; text-align: left; float: left; margin: 0 0 60px 0;" border="1"
                    cellpadding="0" cellspacing="0">
                    <tbody>
                        <tr>
                            <th style="padding: 5px; border: 1px solid #CCC; text-align: left; width: 10px;">Sr. No.
                            </th>
                            <th colspan="2" style="padding: 5px; border: 1px solid #CCC; text-align: left;">Applicant Full Detail
                            </th>
                        </tr>
                        <tr>
                            <td width="50" style="padding: 5px; border: 1px solid #CCC;">1
                            </td>
                            <td width="506" style="padding: 5px; border: 1px solid #CCC;">Applicant Name
                            </td>
                            <td width="172" style="padding: 5px; border: 1px solid #CCC;">
                                <label id="ApplicantName">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">2
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Father Name
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="FatherName">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">3
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Full Address of premises at which supply is required
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblFullAddress">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">4
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Telephone No. (If any)
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblTelephoneNo">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">5
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Permanent Address (Residential)
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblPermanentAddress">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">6
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Bank Account No. (If any)
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblBankAccountNo">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">7
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Name of Bank with Address
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblNameOFBankAddress">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">8
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Ration Card No./ Voter Card No./ Pan No./ Driving License No. (Any one)
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="RelationCardNo">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">9
                            </td>
                            <td colspan="2" style="padding: 5px; border: 1px solid #CCC;">Details of any other connection in the name of applicant (If any)
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;"></td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Category
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblCategory">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;"></td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Account No.
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblAccountNo">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;"></td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Address
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblAddress">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">10
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Details of any other connection in the in the same premises (If any)
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblDetailOfotherConnection">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">11
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">If Tenant, Landlord's Name & Address
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblTenate">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">12
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Category of connection [H.T. Industrial & Steel Furnaces/ Bulk Supply/ Bulk Supply
                            (Domestic & Non- Domestic above 70KW), Railways for traction, Public Water Works]
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblCategoryofConnection">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">13
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Type of Industry
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblTypeOFIndustry">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">A
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Seasonal / Non-Seasonal
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblSeasonalNon-Seasonal">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">B
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Polluting / Non-Polluting
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblPollutin">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">14
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Type of Connection (Temporary Or Permanent)
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblTypeOFConnection">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">15
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Connected Load/ Contract Demand, Applied For (in KW / KVA)
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblConnectedLoad">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">16
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Voltage at which supply required (11KV, 33KV, 66KV, 132KV)
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblVoltage">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">17
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Whether New Connection, Reconection or Extension/ Reduction in load or Change of
                            name
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblWhetherNewConnection">
                                </label>
                            </td>
                        </tr>
                        <tr>
                            <td style="padding: 5px; border: 1px solid #CCC;">18
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">Existing Account No. (If any) (For Reconection, Extension/ Reduction in load or
                            Change of name)
                            </td>
                            <td style="padding: 5px; border: 1px solid #CCC;">
                                <label id="lblExistingAccountno">
                                </label>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <div style="float: left; margin-bottom: 30px; width: 800px;">
                <table style="width: 300px; text-align: left; float: left; margin: 0 0 20px 0;" border="1"
                    cellpadding="0" cellspacing="0">
                    <tr>
                        <th>Date:
                        </th>
                        <td style="padding: 5px; border-bottom: 1px solid #CCC;">12/10/2013
                        </td>
                    </tr>
                </table>
                <div style="float: right;">
                    <strong>Signature of Applicant</strong>
                </div>
            </div>
            <div style="clear: both;">
            </div>
        </div>
        <!-- List Of Polluting Industries -->
        <div id="dvPollutingList" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h4 class="smaller" style="text-align: left; color: White;">
                    <i class="icon-list"></i>Polluting Industries
                </h4>
            </div>
            <div class="modal-body">
                <div id="dvList">
                    <div id="dvFirst">
                        <center>
                            <span>Annexure-B</span></center>
                        <br />
                        <b>List of 17 Categories of Highly Polluting Industries Recuring NOC/ CONSENT To Establish
                        Industrial Units :</b>
                        <ol>
                            <li>Fertilizer (Nitrogen/Phosphate) .</li>
                            <li>Sugar .</li>
                            <li>Cement.</li>
                            <li>Fermentation and Distillary.</li>
                            <li>Aluminum.</li>
                            <li>Petro-Chemicals.</li>
                            <li>Thermal Power.</li>
                            <li>Oil Refinery.</li>
                            <li>Sulphuric Acid.</li>
                            <li>Tanneries..</li>
                            <li>Copper Smelter.</li>
                            <li>Zinc Smelter.</li>
                            <li>Iron And Steel.</li>
                            <li>Pulp And Paper.</li>
                            <li>Dye And Dye Intermediated.</li>
                            <li>Pesticides Manufacturing & Formulation.</li>
                            <li>Basic Drugs And Phar-maceuticals.</li>
                        </ol>
                    </div>
                    <div id="dvSec">
                        <center>
                            <span>Annexure -c-1</span></center>
                        <br />
                        <b>List Of Polluting Industries Regrading NOC/CONSENT To Establish And Consent To Operate
                        :</b>
                        <ol>
                            <li>Manufacturing of Inorganic Chemicals (Acids,Alkali,Metallic compound) HF,Zinc Sulphate,CPW,Indigo
                            Blue, Zink Chloride, Zinc Silicate, Lime Pigments And Castic Soda.</li>
                            <li>Lead Smelting (Primary And Secondary).</li>
                            <li>Manufacturing of Organic Chemicals (Metallic organic, hetero cyclic, Benzene related
                            compound, acrylic, plastic etc.).</li>
                            <li>Dyeing and printing process of cotton and synthetic textile industry.</li>
                            <li>Manufacturing of lubrication oil & grease.</li>
                            <li>Electroplating, pickling/phosphating units are required to install E.T.P within
                            six month failing which non-complying units will be included for consent management.</li>
                            <li>Manmade fire industries.</li>
                            <li>Manufacturing of asbestos sneets.</li>
                            <li>Stone crushers & Pulverisers.</li>
                            <li>Food processing, vanaspati & oil refining process, malt processing, solvent extraction
                            plants, vanaspati and oil refining are required to provide multicyclones and 100
                            feet scale height within six month failing which non-complying units will be included
                            for consent management. Shella rice manufacturing units are required to provide
                            multi-cyclone and conventional biological E.T.P with six month failing which non-complying
                            units will be included for consent management.</li>
                            <li>Glue a celatine industries ( using raw bones or animal material and basic manufacturing
                            of detergents).</li>
                            <li>Explosives.</li>
                            <li>Foundries having more than 150 tonnes of casting per month only to be included for
                            consent management. For refractories and ceramic units report of canal pollution
                            Control Board with regard to quality of fuel used to be accepted and these units
                            are included for consent management.</li>
                            <li>Manufacturing of tyres, rubber and synthetic rubber (used for vehicles only). Rubber
                            reclaim.</li>
                            <li>Industeries manufacturing Acetylene, Chlorine, Carbondi-oxide, Carbon-monoxide.</li>
                            <li>All other type of large medium insudtrial units requiring mandatory consent to establish/operate
                            as per provisions of the water and air act.</li>
                        </ol>
                    </div>
                    <div id="dvThird">
                        <center>
                            <span>Annexure-c-2</span></center>
                        <br />
                        <b>List Of Small Scale Polluting Industries For Which Single Widow System is authories
                        to grant consent To Establish/Operate:</b>
                        <ol>
                            <li>Manfacturing of paint and varnish (above 5.00 lacs).</li>
                            <li>Card Mills (except cottage industries).</li>
                            <li>Food Processing, Milk Processing, Oil Processing units, Roller Flour Mills are required
                            to provide cyclones within six month failing which non complying units will be included.</li>
                            <li>L.P.G. Bottling Plant, Oxygen, Oxides Of Nitrogen etc.</li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>
        <!-- Show Terms And Conditions -->
        <div id="dvTermAndConditions" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="close" data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h4 class="smaller" style="text-align: left; color: White;">
                    <i class="icon-list"></i>Terms And Conditions
                </h4>
            </div>
            <div class="modal-body alert-success">
                <div id="dvDeclaration" style="text-align: justify; color: Black;">
                    <center>
                        <span>DECLARATION</span></center>
                    <br />
                    <p>
                        I <span id="spnConsumerName"></span>, son/daughter/wife of <span id="spnFatherName"></span>, resident of <span id="spnAddress"></span>, (here in after referred to as
                    the “Applicant”, which term shall mean and include executors, administrators, heirs,
                    successors and assignees), do hereby swear and declare as under:
                    </p>
                    <b>OR</b>
                    <br />
                    <p>
                        The __________________, a comp any incorporated under the provisions of the companies
                    Act – 1956, a sole proprietorship, a partners hip, a partnership having its registered
                    office at -- (hereinafter referred to as “Applicant”, which expression sh all unless
                    repugnant to the context or meaning thereof, include its successors and assignees),
                    do here by swear and declare as under:
                    </p>
                    <br />
                    <div>
                        <ol>
                            <li>THAT the applicant is a legal occupant / owner / landlord of the premises at ______________
                            in support of which the applicant has enclosed a proof of occupancy / owner ship.
                            </li>
                            <li>THAT In case of tenant; the written consent of th e Landlord of the Applicant’s
                            taking of the said electricity supply is enclosed herewith. </li>
                            <li>THAT the applicant has requested the Uttar Haryan a Bijli Vitran Nigam Ltd (UHBVN)
                            (here in after referred to as the “Supplier”) to provide a service connection in
                            the above-mentioned premises in the Applicant’s name for the purpose mentioned in
                            the application & agreement form. And </li>
                            <li>THAT the Applicant hereby further agrees and undertakes:
                            <ol type="i">
                                <li>The applicant desires to have and agrees to take Electrical supply for th e purpose
                                    stated in the Application and Agreement form, from the supplier at the premises
                                    stated, not exceeding the sanctioned load of the installation. And </li>
                                <li>To indemnify the supplier against all proceedings, claims, demands, costs, damages,
                                    expenses that supplier may incur by reason of a fresh service connection to the
                                    Applicant. And </li>
                                <li>That all the electrical work done within its / their premises are as per the provisions
                                    of Electricity Act 2003, and indemnify supplier against any loss to the applicant
                                    accrued on this account. Further, applicant agrees that if there is any harm / loss
                                    to the property of supplier, due to the fault of the electrical network within the
                                    premis es of the Applicant, all the liabili ties shall have to be borne by the applicant.
                                    Further, that the lift installed (if applicable) has been inspected and certified
                                    by the Lift Inspector and the all the fire safe ty norms have been complied with
                                    and the necessary fire clearance certificate (if applicable) has been issued by
                                    the competent authority. The applicant indemnifies the supplier against all proceedings,
                                    claims, demands, cost s, damages, and expenses that supplier may incur by violation
                                    of the a bove regulations. And </li>
                                <li>To accept and abide by all norms, Conditions of Supply, including Schedules of Tariffs,
                                    Schedule of General and Miscellaneous Charges, as per the provisions of The Electri
                                    city Act-2003 and other applicable laws in force, Rules / Regulations / Orde rs
                                    / Directives / Notification issued and enforced under applicable laws by HERC /
                                    CEA / Govt. of Indi a / Govt. of Haryana and any other instructions / circulars
                                    issued by supplier / Nigam from time to time, and as amended from time to time,
                                    for equitable and efficient distribution of electric energy. And </li>
                                <li>To pay for the said supply in accordance with the rele vant applicable Schedule
                                    of tariffs and also to pay all such other proper charges (including MMC, if applicable),
                                    as may become due, to the supplier, from time to time at rates laid down in the
                                    Standard Schedule of General & Miscellaneous Charges prescribed by the supplier.
                                    And </li>
                                <li>To pay taxes / duties, as may be levied on the sale of electricity to the ap plicant
                                    by the supplier. And </li>
                                <li>Require the supplier to supply with the necessary meter/meters on hire in terms
                                    of the section-55of the Electricity Act-2003. The applic ant agrees to give the
                                    Supplier such Meter Security and Monthly Meter service Charges, as may be required
                                    for the price of the meter/meters, whenever called upon to do so. In case, meter
                                    is not readily available, the applicant may be permitted to arrange own meter of
                                    standard specification as approved by the supplier. And </li>
                                <li>To be responsible for the safe custody of the me ters, CTs, PTs, Cables etc provided
                                    by supplier and in case there is any damage to these equipments due to reasons attributable
                                    to the applicant, the same shall be chargeable to the Applican t. Further all repercussions,
                                    on account of breakage of seals of meters etc, Direct / dishonest/ abstraction of
                                    energy shall be to the account of applicant as per the extant rules of supplier.
                                    And </li>
                                <li>To allow clear and un-encumbered access to the meters for the purpose of meter reading
                                    and it’s checking. And </li>
                                <li>That the applicant shall have no ob jection at any time to the rights of the supplier
                                    to supply energy to any other consumer from the service line or appa ratus installed
                                    on the applicants premises. And </li>
                                <li>That the supplier shall not be he ld responsible for any interruption / diminution
                                    of supply beyond its control. And </li>
                                <li>That the supply shall be used for the purpose that it has been sanctioned by the
                                    supplier and shall not be misused in any way to serve any other purpose. And
                                </li>
                                <li>That the supply shall not be extended/ sublet to any other premises. And </li>
                                <li>That the Applicant’s industry/trade has not b een declared to be obnoxious, hazardous/
                                    pollutant by any Government agency and that no court orders ar e being infringed
                                    by grant of applied electricity connection at the Applicant’s premises. And
                                </li>
                                <li>That grant of electricity connection will not confer any legal right for regularization
                                    of building/ land use in respect to the electricity connection provided at th e
                                    Applicant’s premises. And</li>
                                <li>That the supplier shall be at liberty to adjust the electricity consumpti on charges
                                    along with any other charges against the security deposits paid by the Applicant,
                                    in the event of termination of agreement or in case of any contractual default.
                                    And</li>
                                <li>To pay any sum which may be found to become paya ble to Supplier with rega rds to
                                    all liabilities personally as well as by means of both movable and immovable properties.
                                    And</li>
                                <li>To deposit additional consumption security / ACD as revised by UHBVN from time to
                                    time as per the prevailing regulations of HERC. And</li>
                                <li>That the supplier shall be at liber ty to transfer the dues remaini ng unpaid by
                                    the applicant to other service connection(s) that may stand in the App licants name
                                    and recover the same against the Consumption security / ACD. And</li>
                                <li><b>That the applicant would let supplier disconnect the service connection under
                                    reference, in the event of any default, non-compliance of statutor y provisions
                                    and in the ev ent of legally binding directive by a statuary authority(s) to effect
                                    such an order. This shall be without prejudice to any other rights of supplier including
                                    that of getting its payment as on the date of connection. And</b></li>
                                <li><b>The applicant is not a DEFAULTER under the jurisdiction of UHBVN and DHBVN. And</b></li>
                                <li><b>There is no outstanding defaulting amount agains t the premises on which the
                                    connection is being sought. And</b></li>
                                <li><b>To pay any sum which may be found to become payable to supplier with regards
                                    to past dues of supply to the above premises. In case of an y defaulting amount
                                    on the premises, the Nigam reserves the right to disconnect the supply besides taking
                                    action for the recovery of dues as per the provisions of relevant applicab le laws
                                    in force. And</b></li>
                                <li>That the applicant shall abide by the power cut, restricted/peak load hour’s restrictions
                                    imposed by the Supplier from time to time. And</li>
                                <li>All details furnished in this Application and Agreement forms are true to the Applicant’s
                                    knowledge. If any information is found incorrect / concealed at a later stage, then
                                    the supplier will have the right to withhold / disconnect supply without any notice,
                                    as the case may be a nd forfeit the s ecurities deposited with the supplier and
                                    the supplier will have right to ad just all dues against the s ecurity deposits.
                                    And</li>
                                <li>The Applicant further agrees that this declaration given by him will be construed
                                    as an agreement with the (UHBVN) / Supplier to the above effect. </li>
                            </ol>
                            </li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>
        <div id="dvHiddenArea">
            <input id="hdnCircleID" type="hidden" value="000" />
            <input type="hidden" id="ApplicationID" />
        </div>
        <!-- End Apply Form Send when user apply for new connection -->
        <script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
        <%--  <script defer="defer" src="Scripts/jquery-1.7.2.min.js" type="text/javascript"></script>--%>
        <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
        <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
        <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
        <script defer="defer" src="Scripts/Dashboard/AppyNew.js" type="text/javascript"></script>
        <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
        <script type="text/javascript">
            var SiteUrl = 'http://112.196.3.247/CirculaNon Pollutingind.pdf';
            $(document).ready(function () {
                window.location.hash = "no-back-button";
                window.location.hash = "Again-No-back-button"; //again because google chrome don't insert first hash into history
                window.onhashchange = function () { window.location.hash = "no-back-button"; }

                var d = new Date();
                var strDate = d.getDate() + "/" + (d.getMonth() + 1) + "/" + d.getFullYear();
                $('#txtDate').val(strDate);
                $('a.liveURL').attr('href', '' + SiteUrl + '');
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
                var FullAddress = 'House :' + $('#txtFullAddress').val() + ', Street:' + $('#txtStreetName').val() + ', Colony:' + $('#txtColony').val() + ', City:' + $('#txtCity').val() + ', Pin Code:' + $('#txtPinCode').val() + '';
                $('#spnConsumerName').html($('#inpApplicantName').val());
                $('#spnFatherName').html($('#inpFathersName').val());
                $('#spnAddress').html(FullAddress);
                $('#dvTermAndConditions').modal('show');
            });
        </script>
    </form>
</body>
</html>
