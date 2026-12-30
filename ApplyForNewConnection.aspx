<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ApplyForNewConnection.aspx.cs"
    Inherits="ApplyForNewConnection" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>HVPN LTD APPLICATION & AGREEMENT FORM IN RESPECT OF H.T. INDUSTRIAL</title>
    <%--<link rel="stylesheet" type="text/css" href="css/demo.css" />--%>
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <link rel="stylesheet" type="text/css" href="css/animate-custom.css" />
    <link href="bootstrap/css/table.css" rel="stylesheet" type="text/css" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        span
        {
            color: #FDBA14;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.8);
        }
        textarea
        {
            resize: none;
        }
        .UPloadButton
        {
            /*background: linear-gradient(to bottom, #599BB3 5%, #408C99 100%) repeat scroll 0 0 #599BB3;*/
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-radius: 5px 5px 5px 5px;
            color: #FFFFFF;
            display: inline-block;
            font-family: arial;
            font-size: 11px;
            font-weight: bold;
            padding: 10px 15px;
            text-decoration: none;
            text-shadow: 0 1px 0 #3D768A;
            width: 150px;
        }
        .UPloadButton:hover
        {
            background: linear-gradient(to bottom, #408C99 5%, #599BB3 100%) repeat scroll 0 0 #408C99;
        }
        .UPloadButton:active
        {
            position: relative;
            top: 1px;
        }
        
        .stylezI5kG1Ny7h
        {
            /*background: linear-gradient(to bottom, #599BB3 5%, #408C99 100%) repeat scroll 0 0 #599BB3;*/
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-radius: 5px 5px 5px 5px;
            box-shadow: 0 10px 14px -7px #276873;
            color: #FFFFFF;
            display: inline-block;
            font-family: arial;
            font-size: 14px;
            font-weight: bold;
            padding: 10px 15px;
            text-decoration: none;
            text-shadow: 0 1px 0 #3D768A;
        }
        .stylezI5kG1Ny7h:hover
        {
            background: linear-gradient(to bottom, #408C99 5%, #599BB3 100%) repeat scroll 0 0 #408C99;
        }
        .stylezI5kG1Ny7h:active
        {
            position: relative;
            top: 1px;
        }
        body
        {
            background: #fff url(../bootstrap/img/main-bg-2.png) repeat top left;
        }
        
        th
        {
            font-size: 13px;
        }
        table
        {
            border: 1px solid #DDDDDD;
        }
        .Apply
        {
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
        
        .uploadbutton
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
            width: 90px !important;
            height: 32px;
        }
        .btnsmall
        {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(to bottom, #599BB3 5%, #408C99 100%) repeat scroll 0 0 #599BB3;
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
        select, input, textarea
        {
            margin: 0 !important;
        }
        label
        {
            cursor: default !important;
        }
    </style>
    <script>
        (function (i, s, o, g, r, a, m) {
            i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
                (i[r].q = i[r].q || []).push(arguments)
            }, i[r].l = 1 * new Date(); a = s.createElement(o),
 m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
        })(window, document, 'script', '//www.google-analytics.com/analytics.js', 'ga');

        ga('create', 'UA-5596104-18', '112.196.3.243');
        ga('send', 'pageview');

</script>
</head>
<body>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 618px;">
            <img id="img1" src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
    </div>
    <div id="dvSaveloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 618px;">
            <img id="img2" src="bootstrap/img/processing.gif" />
            <strong>saving....</strong></div>
    </div>
    <form id="form1" runat="server">
    <div class="container-fluid">
        <div>
            <h1>
                <%--<img src="bootstrap/img/HVPNLOGO.jpg" style="height: 99px;" />--%>
                <span class="white" style="margin-left: 400px;">Haryana Bijli Vitran Nigam </span>
            </h1>
        </div>
    </div>
    <div class="container" style="background: #eee; margin: 20px auto;">
        <div id="container_demo">
            <div id="wrapper" style="min-height: 50px !important;">
                <div id="dvTitle">
                    <%--<div id="dvLogo" style="float: left; box-shadow: 0 0 4px -2px #555555;">
                        <img alt="" src="bootstrap/img/uhbvn.PNG" style="width: 120px;" />
                    </div>--%>
                    <div id="dvDescription" style="padding: 12px 0 0 29px; vertical-align: top; font-size: 14px;
                        line-height: 28px;">
                        <strong style="font-size: 16px;">
                            <h4>
                                <p style="color: #0094DE;">
                                    HARYANA BIJLI VITRAN NIGAM LTD APPLICATION & AGREEMENT FORM IN RESPECT OF CONSUMERS
                                    WITH INDUSTRIAL ANY LOAD AND OTHER CATEGORY ABOVE 20 KW</p>
                            </h4>
                        </strong>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div id="dvApply" class="container" style="background: #fff;">
        <section>
    <div id="dvFormDetail" style="width:100%;">
        <table width="100%" class="table table-striped" border="0">
         <tr>
            <th>
               Circle  <span style="color:Red;" class="error">*</span>
            </th>
            <td>
                <select tabindex="1" id="ddlCircle" style="width:215px;">
                    <option value="0">--- select some option ---</option>
                </select>
            </td>
            <th>
                SubDivision  <span style="color:Red;" class="error">*</span>
            </th>
            <td>
                 <select tabindex="2" id="ddlSubDivision" style="width:215px;">
                    <option value="0">--- select some option ---</option>
                </select>
            </td>
        </tr>
            <tr>
                <th>
                    Applicant's Name<span style="color:Red;" class="error">*</span>
                </th>
                <td>
                    <input type="text" id="inpApplicantName"  class="validname" onblur="return ValidateName(this);" tabindex="3" style="width:195px;" maxlength="99" />
                </td>
                 <th>
                    Father's Name / Husband's Name <span style="color:Red;" class="error">*</span> 
                </th>
                <td>
                    <input type="text" id="inpFathersName" class="validname" onblur="return ValidateName(this);" tabindex="4" maxlength="99"  style="width:195px;"/>
                </td>
            </tr>
            <tr>
                <th>
                    Email ID<span style="color:Red;" class="error">*</span>  
                    <div id="dvEmailLoader" style="display:none ; margin-left: -160px; position: absolute;">
                                        <img id="img3" style="margin-left: 350px;" src="bootstrap/img/Dashloader.gif" />
                                        <strong>processing....</strong>
                                    </div>
                </th>
                <td>
                     <input type="text" id="inpEmailID" maxlength="100" class="emailid" tabindex="5" maxlength="99"  style="width:195px;"/>
                </td>
                 <th>
                    Telephone No.<span style="color:Red;" class="error">*</span>
                </th>
                <td>
                    <input type="text" id="inpTelephoneNumer" onkeypress="return validatealphanumeric(event);" maxlength="10" tabindex="6" style="width:195px;"/>
                </td>
            </tr>
            <tr>
               <th>
               Identity <span style="color:Red;" class="error">*</span>
               <select tabindex="7" id="ddlIdentity" style="width:215px;">
                <option value="1">Voter Identity Card No</option>
                    <option value="2">Ration Card No</option>
                    <option value="3">Pan No</option>
                    <option value="4">Driving License No</option>
                </select>
               </th>
               <td>
                     <input type="text" id="inpUserID" maxlength="16" class="alphanumeric" tabindex="7"  style="width:195px;"/>
                </td>
               <th>
                    Bank Account No.<span style="color:Red;" class="error">*</span>
               </th>
               <td>
                    <input type="text" id="inpBankAccountNumber" onkeypress="return validatealphanumeric(event);" maxlength="16" tabindex="8" style="width:195px;"/>
               </td>
            </tr>
            <tr>
                 <td colspan="4">
                    <label style="line-height:15px; float:left; font-weight:bold; font-size:13px;">  Full address of the premises at which supply is required <span style="color:Red; float:right;" class="error">*</span></label> 
                    <textarea id="txtFullAddress" rows="2" cols="5" style="width: 750px; height: 45px; float:right;" class="alphanumeric" maxlength="2000" tabindex="9"></textarea>
                </td>
            </tr>
            <tr>
                 <td colspan="4">
                    <label style="line-height:15px; float:left; font-weight:bold; font-size:13px;">Permanent Address (Residential)  <span style="color:Red; float:right;" class="error">*</span></label>
                    <textarea id="txtPermanentAddress" rows="2" cols="5" style="width: 750px; height: 45px; float:right;" maxlength="2000" class="alphanumeric" tabindex="10" ></textarea>
                </td>
            </tr>
            <tr>
                 <td colspan="4">
                    <label style="line-height:15px; float:left; font-weight:bold; font-size:13px;"> Name of the Bank with address <span style="color:Red; float:right;" class="error">*</span></label>
                    <textarea id="txtBankAddress" rows="2" cols="5" style="width: 750px; height: 45px; float:right;" maxlength="200" class="alphanumeric" tabindex="11"></textarea>
                </td>
            </tr>
             <!-- Hide  -->
            <tr>
                <td colspan="4">
                    <label style="width:320px; line-height:15px; float:left; font-weight:bold; font-size:13px;">Details of any other connection in the same premises </label><%--<span style="color:Red; float:right;margin-right:250px;" class="error">*</span>--%>
                    <textarea id="inpDetailOtherConnection" rows="2" tabindex="12" cols="5" style="width: 752px; height: 45px; float:right;" maxlength="200" class="alphanumeric otherdetail"></textarea>
                    <%--<input type="text" id="inpDetailOtherConnection" class="alphanumeric otherdetail"  style="float:right; width:752px;" />--%>
                </td>
            </tr>
            <tr>
                 <td colspan="4">
                    <label style="line-height:15px; float:left; font-weight:bold; font-size:13px;">If Tenant, Landlords Name & Address</label><%--<span style="color:Red; float:right;" class="error">*</span>--%>
                    <textarea id="txtTenantNameAddress" rows="2" cols="5" style="width: 752px; height: 45px; float:right;" maxlength="200" class="alphanumeric otherdetail" tabindex="13"></textarea>
                </td>
            </tr>
            <tr>
                 <td>
               <label style="line-height:15px; float:left; font-weight:bold; font-size:13px;"> Apply For Connection</label>  &nbsp;&nbsp;<a title="Help" href="http://www.uhbvn.com/documents/circular/SC2013/SC_U_30_2013.pdf" style="text-decoration:none;" target="_blank"> <i class="icon-large icon-question-sign"></i></a></td>
                  <td><select id="ddlApplyForConnection" class="otherdetail" tabindex="14">
                    <option value="1">HT Above 50 KW </option>
                     <option value="2">LT Below 50 KW </option>
                 </select>
              </td>
                <td>
                       <label style="float:left; line-height:15px; font-weight:bold; font-size:13px;cursor:inherit;"> Category of Connection<span style="color:Red; float:right;" class="error">*</span></label>&nbsp;&nbsp;<a title="Help" href="http://www.uhbvn.com/documents/circular/SC2013/SC_U_30_2013.pdf" style="text-decoration:none;" target="_blank"> <i class="icon-large icon-question-sign"></i></a></td>
                        <td>
                        <select id="ddlCategoryOfConnection" class="otherdetail" tabindex="15">
                            <option value="0">--- Select some option ---</option>
                            <option value="1">H.T. Industrial & Steel Furnaces</option>
                            <option value="2">Bulk Supply</option>
                            <option value="3">Domestic above 50 KW</option>
                            <option value="4">Non Domestic above 50 KW</option>
                            <option value="5">Railways for Traction</option>
                            <option value="6">Public Water Works</option>
                        </select>
                 </td>
            </tr>
            <tr>
              
            </tr>
           <!-- Hide  -->
            </table>
            <table width="100%" class="table table-striped" border="0">
            <tr>
                <td colspan="4" style="background:#666; color:#fff;">
                     <strong>Details of any other connection in the name of applicant (If any)</strong><div style="margin-left:5px; float:right;"><span style="margin-left:10px;"><input id="chkNo" type="radio" name="detail" value="1" checked="checked" style="float:left;vertical-align:left;" />No</span><span style="margin-left:10px;"><input id="chkYes" type="radio" value="2" name="detail" style="margin-left:10px;" />Yes</span></div>
                </td>
            </tr>
            </table>
             <table width="100%" class="table table-striped" border="0" id="tblDetailOtherConnection" style="display:none;">
            <tr>
                     <th>
                    Category <span style="color:Red; display:none;" class="error">*</span>
                </th>
                <td>
                    <input type="text" id="inpCategory" class="alphabets otherdetail" tabindex="16" style="width:195px;" />
                </td>
                 <th>
                    Account Number <span style="color:Red;display:none;" class="error">*</span>
                </th>
                <td>
                    <input type="text" id="inpAccountNumber" class="otherdetail" onkeypress="return validatealphanumeric(event);" maxlength="16" tabindex="17" style="width:195px;" />
                </td>
                </tr>
            <tr>
                  <td colspan="4">
                    <label style="line-height:15px; float:left; font-weight:bold; font-size:13px;">Address</label>
                    <textarea id="inpAddress" maxlength="200" class="alphanumeric otherdetail" tabindex="18" rows="2" cols="5" style="width: 780px; height: 45px; float:right;"></textarea><span style="color:Red; float:right;display:none;" class="error">*</span>
                </td>
           </tr>
            </table>
            <table width="100%" class="table table-striped" border="0">
            <tr>
            <td colspan="4" style="background:#666; color:#fff;">
                 <strong>Type of Category Connection</strong>
            </td>
            </tr>
            <tr>
                 <th>
                     Seasonal / Non Seasonal <a title="Help" target="_blank" class="liveURL" style="text-decoration:none;"> <i class="icon-large icon-question-sign"></i></a><%-- <span style="color:Red;" class="error">*</span>--%>
                 </th>
                 <td>
                    <select id="ddlSeaNonSea" tabindex="19">
                        <option value="1">Seasonal</option>
                        <option value="2">Non Seasonal</option>
                    </select>
                 </td>
                 <th>
                      Polluting / Non Polluting &nbsp;&nbsp;<a title="Help" class="liveURL" target="_blank" style="text-decoration:none;" ><i class="icon-large icon-question-sign"></i></a><%-- <span style="color:Red;" class="error">*</span>--%>
                  </th>
                  <td>
                   <select id="ddlPollNonPoll" tabindex="20">
                        <option value="1">Polluting</option>
                        <option value="2">Non Polluting</option>
                    </select>
                  </td>
            </tr>
            <tr>
                <td colspan="2"> </td>
                <td colspan="2"><a id="lnklistDetail" style="text-decoration:none; cursor:pointer;">List of Polluting Industries</a></td>
            </tr>
            <tr>
                <th>
                    Type of Connection (Temporary or Permanent)&nbsp;&nbsp;<a href="http://www.uhbvn.com/documents/circular/SC2013/SC_U_30_2013.pdf" title"Help" style="text-decoration:none;" target="_blank"> <i class="icon-large icon-question-sign"></i></a><%-- <span style="color:Red;" class="error">*</span>--%>
                </th>
                <td colspan="3">
                <select id="ddlTypeOfConnection" tabindex="21">
                        <option value="1">Temporary</option>
                        <option value="2">Permanent</option>
                    </select>
                </td>
                
            </tr>
            <tr>
                 <th>
                    Connected Load
                    <span style="color:Red;" class="error">*</span>
                </th>
                <td>
                    <select id="ddlConnectedLoadType" tabindex="22" style="width:80px;">
                        <option value="KW">KW</option>
                        <option value="KVA">KVA</option>
                        </select> 
                    <input type="text" id="inpConnectionLoad" onkeypress="return validatealphanumeric(event);" maxlength="5" tabindex="23"  style="width:120px;" />
                </td>
                <th id="thKVA" style="display:none;">
                    Connected Load
                    <span style="color:Red;" class="error">*</span>
                </th>
                <td id="tdKVA" style="display:none;">
                    <select id="ddlConnectedLoadyTypeKWKVA" tabindex="28" style="width:80px;">
                        <option value="KVA">KVA</option>
                        </select> 
                    <input type="text" id="txtConnLoadKWKVA" onkeypress="return validatealphanumeric(event);" maxlength="5" tabindex="23"  style="width:122px;" />
                </td>
            </tr>
            <tr>
                <th>
                   Voltage at which supply required <span style="color:Red;" class="error">*</span> &nbsp;&nbsp;<a class="liveURL" title="Help" style="text-decoration:none;" target="_blank"> <i class="icon-large icon-question-sign"></i></a>
                </th>
                <td>
                    <select id="ddlVoltageSupplyReq" tabindex="24">
                    <option value="132">132 KV</option>
                        <option value="66">66 KV</option>
                        <option value="33">33 KV</option>
                        <option value="11">11 KV</option>
                    </select>
                </td>
                 <th>
                 <%--Whether new connection, reconnection or extension/reduction in load or change of name--%>
                   Connection <span style="color:Red;" class="error">*</span>
                </th>
                <td>
                 <select id="ddlNewConnReConn" tabindex="25">
                    <option value="1">New connection</option>
                        <option value="2">Reconnection</option>
                        <option value="3">Extension/Reduction</option>
                        <option value="4">Change of name</option>
                    </select>
                </td>
                
            </tr>
            <tr>
                 <th>
                   Existing Account No. (If any) (for reconnection, extension / reduction in load or change of name)
                </th>
                <td>
                    <input type="text" id="inpExistingAccountNum" maxlength="11" onkeypress="return validatealphanumeric(event);" disabled="disabled" tabindex="26" maxlength="16"  style="width:195px;" />
                </td>
                <th>
                   Date : <span style="color:Red;" class="error">*</span>
                </th>
                <td>
               <%-- <asp:TextBox ID="txtDate" ClientIDMode="Static" TabIndex="25" Width="195px" Enabled="false" runat="server"></asp:TextBox>--%>
                    <input type="text" id="txtDate" disabled="disabled" tabindex="27" value=""  style="width:195px;"/>
                </td>
            </tr>
        </table>
    </div>
    <div style="width:100%; margin:20px 0px;" align="center">
      <%--  <input type="button" id="btnApply" onclick="return ApplyForUHBVN();" tabindex="28" value="Apply" class="stylezI5kG1Ny7h" style="width:100px;" />--%>
        <a onclick="return ApplyForUHBVN();" style="text-decoration:none;cursor:pointer;width:80px;" tabindex="28" class="stylezI5kG1Ny7h"  >Apply</a> 
         <a href="ConsumerLogin.aspx" style="text-decoration:none;cursor:pointer;" class="stylezI5kG1Ny7h" >Back to Login</a> 
    </div> 
    <div style="clear:both;">
        
    </div>
      <div class="container-fluid" style="margin-bottom:10px;margin-right:-10px;" >
     
    </div>
    </section>
    </div>
    <!-- Upload Document Part -->
    <div id="dvSuccess" class="container" style="display: none; background: #fff;">
        <div>
            <div style="width: 100%; margin: 46px 10px 10px;">
                <h4>
                    You have applied successfully.</h4>
                <br />
                <strong><span>Your Registration Number is :</span> &nbsp;&nbsp;&nbsp;&nbsp;<span
                    id="spnRegistrationNumber"></span></strong><br />
                <strong><span>E-Form Number is : </span>&nbsp;&nbsp;&nbsp;&nbsp;<span id="spnApplicationNumber"></span></strong><br />
                <strong><span>Your username and password is send at your e-mail address. And application form will send to the S/Division for processing and S/Division will contact you.</span></strong>
            </div>
            <div class="clearfix">
            </div>
            <div style="margin: 10;">
                <p style="margin-left: 10px; font-family: Arial,Verdana,Sans-Serif; font-size: 12px;
                    color: Green; font-style: normal;">
                    <b>Do not press Back or Refresh button</b> when user are required to upload<br />
                    their photograph and Documents. And preferred extensions for uploading files are
                    .gif, .jpg, .jpeg, .png only.
                </p>
            </div>
            <div id="dvDocumentsUpload" style="margin: 46px 10px 10px; width: 98.3%;">
                <table width="100%" class="table table-bordered table-striped">
                    <tr id="trUserPic">
                        <td>
                            <label style="float: left;">
                                Upload Image</label>
                            &nbsp; <span style="color: Red; float: left;">*</span>
                        </td>
                        <td>
                            <input id="fileupd" style="vertical-align: top;" type="file" onchange="return GetImage(this)" /><br />
                            <span style="color: green; float: left; font-size: 12px;">File name does not contain
                                any special character.<br />
                                An example of file name is : image01.jpg</span>
                        </td>
                        <td colspan="2">
                            <img alt="" id="updPic" src="bootstrap/img/MaleUser.png" style="float: right; height: 120px;
                                width: 120px;" />
                        </td>
                        <td>
                            <input type="button" id="btnUserPicture" value="Upload" class="btnsmall" />
                            <div>
                                <strong>Image Size max:2 mb</strong></div>
                        </td>
                        <%--<td>
                            <label>
                                Remarks (Upload Image Size limit 50kb)</label>
                        </td>
                        <td>
                            <input type="file" id="updSignature" onchange="return GetSignature(this);" />
                            <img alt="" height="50" width="150" id="imageSignature" /><input type="button" id="btnUserRemarks"
                                value="Upload" class="btnsmall" />
                        </td>--%>
                    </tr>
                    <%--<tr id="trDocuments">
                        <td colspan="5">
                            <h5>
                                <span style='color: red;'>Please upload all the necessary documents. Otherwise application
                                    form will not send to the S/Division for processing untill all the seven documents
                                    are not uploaded. You can also upload documents later after login in the Consumer
                                    login section. </span>
                            </h5>
                        </td>
                    </tr>--%>
                    <tr id="trUploadDocuments">
                        <td>
                            <label>
                                Upload Documents</label>
                        </td>
                        <td>
                            <a id="btnUploadDocuments" href="javascript:void(0);" style="text-decoration: none;">
                                Upload Documents</a>
                        </td>
                        <td>
                            <label>
                                Instructions for Applicants:-</label>
                        </td>
                        <td>
                            <a id="seeInstruction" href="javascript:void(0);" style="text-decoration: none;">See
                                Instruction's</a><span style="color: Red;" class="error">*</span>
                        </td>
                        <td>
                        </td>
                    </tr>
                </table>
                <div id="dvUploadLater" style="width: 100%; display: none; padding-top: 20px;">
                    <div style="float: right;">
                        <%-- <input type="button" id="btnUploadLater" style="float: right;" value="Upload Later"
                            class="uploadbutton" />--%>
                        <input type="button" id="btnPrintForm" name="" style="float: right; margin-right: 20px;"
                            value="Print Detail" class="uploadbutton" />
                    </div>
                    <div style="float: left;" id="GotoLogin">
                        <a href="javascript:void(0);" id="lnkLoginForm" class="Apply" style="padding-top: 10px;
                            text-decoration: none;">Go to login page</a>
                    </div>
                    <div class="clearfix">
                    </div>
                </div>
            </div>
            <div id="dvPrintForm" style="width: 95%; padding-top: 10px; display: none; margin-left: 100px;
                margin: 40px;">
                <div style="float: right; margin-left: 20px;">
                    <%-- <input type="button" id="btnPrintForm" name="" style="float: right; margin-right: 20px;"
                        value="Print Detail" class="uploadbutton" />--%>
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
                    bond and resolution is available at SDO office)</p>
                <p>
                    1. Copy of registration deed/ Municipal or Panchayat Tax Assessment Notice/ Allotment
                    letter by HUDA/HSIDC/ Lease Deed / Rent Receipt.</p>
                <p>
                    2. Consent of landlord or Indemnity Bond if consent of landlord not available, in
                    case of tenant seeking connection.</p>
                <p>
                    3. General power of attorney in favor of signatory, in case of joint ownership &
                    partnership firms; Certified true copy of the resolution, authorizing the signatory
                    to deal with the HVPN, passed by the Board of Directors, in case of companies (as
                    applicable).</p>
                <p>
                    4. Self attested photocopy of the partnership deed in case of partnership firms
                    / Memorandum & Article of association in case of companies (as applicable).</p>
                <p>
                    5. Copy of the Lay Out Plan of the factory premises showing proposed location of
                    meter & metering equipments i.e. meter & metering equipments should be located in
                    a separate room at the main entrance of the factory premises having direct access
                    from the main road.</p>
                <p>
                    6. No objection certificate from Haryana Water & Air Pollution Control Board (if
                    applicable)</p>
                <p>
                    7. Attested copy of any one of documents Ration Card No./Voter Identity Card No.
                    / Pan No. /Driving License No (Any one).
                </p>
            </div>
        </div>
    </div>
    <!-- Show Detail -->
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
        <div id="dvUploadLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
            margin-top: 102px; position: absolute; z-index: 50">
            <img id="imgloader" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
            <strong>Saving....</strong>
        </div>
        <div class="modal-body" id="dvAppendChart">
            <div>
                <span style="color: Green; float: left; font-style: inherit; font-weight: bold; font-family: Times new Roman,verdana,Sans-serif;
                    font-size: 14px; margin-top: -10px;">Instruction for Uploading File:- File name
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
                    <thead>
                        <th>
                            Document
                        </th>
                        <th>
                            Option
                        </th>
                        <th>
                            Document Title
                        </th>
                        <th>
                            File
                        </th>
                        <th>
                            Image
                        </th>
                        <%--      <th>
                            Action
                        </th>--%>
                    </thead>
                    <tbody>
                        <tr>
                            <td>
                                1. Copy of registration deed/ Municipal or Panchayat Tax Assessment Notice/ Allotment
                                letter by HUDA/HSIDC/ Lease Deed / Rent Receipt.  <b>Or</b>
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
                            <%--      <td>
                                <input type="button" doctype="1" class="uploadbutton btnupd" style="width: 60px;"
                                    value="Upload" id="inpBtnUpload1" />
                            </td>--%>
                        </tr>
                        <tr>
                            <td>
                                2. Consent of landlord or Indemnity Bond if consent of landlord not available, in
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
                            <%--     <td>
                                <input type="button" doctype="2" class="uploadbutton btnupd" value="Upload" id="inpBtnUpload2" />
                            </td>--%>
                        </tr>
                        <tr>
                            <td>
                                3. Certified true copy of the resolution, authorizing the signatory to deal with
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
                            <%--  <td>
                                <input type="button" doctype="3" class="uploadbutton btnupd" value="Upload" id="inpBtnUpload3" />
                            </td>--%>
                        </tr>
                        <tr>
                            <td>
                                4. Self attested photocopy of the partnership deed in case of partnership firms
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
                            <%--     <td>
                                <input type="button" doctype="4" class="uploadbutton btnupd" value="Upload" id="inpBtnUpload4" />
                            </td>--%>
                        </tr>
                        <tr>
                            <td>
                                5. Copy of the Lay Out Plan of the factory premises showing proposed location of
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
                            <%--        <td>
                                <input type="button" doctype="5" class="uploadbutton btnupd" value="Upload" id="inpBtnUpload5" />
                            </td>--%>
                        </tr>
                        <tr>
                            <td>
                                6. No objection certificate from Haryana Water & Air Pollution Control Board (if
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
                            <%--     <td>
                                <input type="button" doctype="6" class="uploadbutton btnupd" value="Upload" id="inpBtnUpload6" />
                            </td>--%>
                        </tr>
                        <tr>
                            <td>
                                7. Attested copy of any one of documents Ration Card No./Voter Identity Card No.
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
                            <%--      <td>
                                <input type="button" doctype="7" class="uploadbutton btnupd" value="Upload" id="inpBtnUpload7" />
                            </td>--%>
                        </tr>
                    </tbody>
                </table>
                <input type="hidden" id="hdnRegistrationNumber" /></div>
        </div>
    </div>
    <!--Start Apply Form Send when user apply for new connection -->
    <div style="margin: 0 auto; width: 800px; display: none;" id="DVPrintForNewUser"
        runat="server">
        <div>
            <%-- <img src="bootstrap/img/uhbvn.PNG" height="110" style="float: left;" />--%>
            <div style="float: right; font-size: 14px; line-height: 24px; padding: 15px 0 0;
                vertical-align: top; width: 590px;">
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
                        <th style="padding: 5px; border: 1px solid #CCC; text-align: left;">
                            Name Of the Sub-Division
                        </th>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label>
                                City</label>
                        </td>
                    </tr>
                    <tr>
                        <th style="padding: 5px; border: 1px solid #CCC; text-align: left;">
                            Aplication No.
                        </th>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblApplicationNo">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <th style="padding: 5px; border: 1px solid #CCC; text-align: left;">
                            Date of Receipt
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
                        <th style="padding: 5px; border: 1px solid #CCC; text-align: left; width: 10px;">
                            Sr. No.
                        </th>
                        <th colspan="2" style="padding: 5px; border: 1px solid #CCC; text-align: left;">
                            Applicant Full Detail
                        </th>
                    </tr>
                    <tr>
                        <td width="50" style="padding: 5px; border: 1px solid #CCC;">
                            1
                        </td>
                        <td width="506" style="padding: 5px; border: 1px solid #CCC;">
                            Applicant Name
                        </td>
                        <td width="172" style="padding: 5px; border: 1px solid #CCC;">
                            <label id="ApplicantName">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            2
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Father Name
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="FatherName">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            3
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Full Address of premises at which supply is required
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblFullAddress">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            4
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Telephone No. (If any)
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblTelephoneNo">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            5
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Permanent Address (Residential)
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblPermanentAddress">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            6
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Bank Account No. (If any)
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblBankAccountNo">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            7
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Name of Bank with Address
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblNameOFBankAddress">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            8
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Ration Card No./ Voter Card No./ Pan No./ Driving License No. (Any one)
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="RelationCardNo">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            9
                        </td>
                        <td colspan="2" style="padding: 5px; border: 1px solid #CCC;">
                            Details of any other connection in the name of applicant (If any)
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Category
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblCategory">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Account No.
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblAccountNo">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Address
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblAddress">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            10
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Details of any other connection in the in the same premises (If any)
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblDetailOfotherConnection">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            11
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            If Tenant, Landlord's Name & Address
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblTenate">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            12
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Category of connection [H.T. Industrial & Steel Furnaces/ Bulk Supply/ Bulk Supply
                            (Domestic & Non- Domestic above 70KW), Railways for traction, Public Water Works]
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblCategoryofConnection">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            13
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Type of Industry
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblTypeOFIndustry">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            A
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Seasonal / Non-Seasonal
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblSeasonalNon-Seasonal">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            B
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Polluting / Non-Polluting
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblPollutin">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            14
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Type of Connection (Temporary Or Permanent)
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblTypeOFConnection">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            15
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Connected Load/ Contract Demand, Applied For (in KW / KVA)
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblConnectedLoad">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            16
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Voltage at which supply required (11KV, 33KV, 66KV, 132KV)
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblVoltage">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            17
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Whether New Connection, Reconection or Extension/ Reduction in load or Change of
                            name
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            <label id="lblWhetherNewConnection">
                            </label>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            18
                        </td>
                        <td style="padding: 5px; border: 1px solid #CCC;">
                            Existing Account No. (If any) (For Reconection, Extension/ Reduction in load or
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
                    <th>
                        Date:
                    </th>
                    <td style="padding: 5px; border-bottom: 1px solid #CCC;">
                        12/10/2013
                    </td>
                </tr>
            </table>
            <div style="float: right;">
                <strong>Signature of Applicant</strong></div>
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
            <h4 class="smaller" style="text-align: left;color:White;">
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
                    <b>List Of Polluting Industries Regrading NOC/CONSENT To Establish And Consent To Operate :</b>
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
     <div id="dvHiddenArea">
        <input id="hdnCircleID" type="hidden" value="000" />
    </div>
    <!-- End Apply Form Send when user apply for new connection -->
    <script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
    <%--  <script defer="defer" src="Scripts/jquery-1.7.2.min.js" type="text/javascript"></script>--%>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <script defer="defer" src="Scripts/Dashboard/Apply.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script type="text/javascript">
        var SiteUrl = 'http://112.196.3.243/CirculaNon Pollutingind.pdf';
        $(document).ready(function () {
            window.location.hash = "no-back-button";
            window.location.hash = "Again-No-back-button"; //again because google chrome don't insert first hash into history
            window.onhashchange = function () { window.location.hash = "no-back-button"; }

            var d = new Date();
            var strDate = d.getDate() + "/" + (d.getMonth() + 1) + "/" + d.getFullYear();
            $('#txtDate').val(strDate);


            //href="http://112.196.3.243/HVPN/CirculaNon Pollutingind.pdf"
            $('a.liveURL').attr('href', '' + SiteUrl + '');
        });


        $('#seeInstruction').click(function () {
            $('#dvDocuments').slideToggle("Fast");
        });
        $('#lnkLoginForm').click(function () { window.location = 'ConsumerLogin.aspx'; });
        // Show List Of Polluting Industries
        $('#lnklistDetail').click(function () {
            $('#dvPollutingList').modal('show');
        });
    </script>
    </form>
</body>
</html>
