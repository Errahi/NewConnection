<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="EditApplicationForm.aspx.cs" Inherits="EditApplicationForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
    <%--  <script defer="defer" src="Scripts/jquery-1.7.2.min.js" type="text/javascript"></script>--%>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <script defer="defer" src="Scripts/Dashboard/EditApply.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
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
    <div id="dvCERLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
        margin-top: 300px; position: absolute; z-index: 50;">
        <img id="img20" style="margin-left: 350px;" src="../bootstrap/img/loading.png" />
        <span id="loading" style="color: Black; font-size: 14px; font-weight: bold;">Loading....</span>
    </div>
    <div class="container" style="background: #eee; margin: 20px auto; width: 100%;">
        <div id="container_demo">
            <div id="wrapper" style="min-height: 50px !important;">
                <div id="dvTitle">
                    <div id="dvLogo" style="float: left; box-shadow: 0 0 4px -2px #555555;">
                        <img alt="" src="bootstrap/img/uhbvn.PNG" style="width: 120px;" />
                    </div>
                    <div id="dvDescription" style="padding: 30px 0 0 142px; vertical-align: top; font-size: 14px;
                        line-height: 28px;">
                        <p>
                            HARYANA BIJLI VITRAN NIGAM LTD <strong style="font-size: 16px;">APPLICATION & AGREEMENT
                                FORM</strong> IN RESPECT OF CONSUMERS WITH INDUSTRIAL ANY LOAD AND OTHER CATEGORY
                            ABOVE 20 KW</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div id="dvApply" class="container" style="background: #fff; width: 100%;">
        <section>
    <div id="dvFormDetail" style="width:100%;">
        <table width="100%" class="table table-striped" border="0">
         <tr>
            <th>
               Circle :
            </th>
            <td>
                <select disabled="disabled" tabindex="1" id="ddlCircle" style="width:215px;">
                    <option value="0">--- select some option ---</option>
                </select>
            </td>
            <th>
                SubDivision :
            </th>
            <td>
                 <select disabled="disabled" tabindex="2" id="ddlSubDivision" style="width:215px;">
                    <option value="0">--- select some option ---</option>
                </select>
            </td>
        </tr>
            <tr>
                <th>
                    Applicant's Name<span style="color:Red;" class="error">*</span>
                </th>
                <td>
                    <input type="text" id="inpApplicantName"  class="alphabets" tabindex="3" style="width:195px;" maxlength="99" />
                </td>
                 <th>
                    Father's Name / Husband's Name <span style="color:Red;" class="error">*</span> 
                </th>
                <td>
                    <input type="text" id="inpFathersName" class="alphabets" tabindex="4" maxlength="99"  style="width:195px;"/>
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
                    Telephone No. (If any)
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
                    <textarea id="txtFullAddress" rows="2" cols="5" style="width: 750px; height: 45px; float:right;" class="alphanumeric" maxlength="200" tabindex="9"></textarea>
                </td>
            </tr>
            <tr>
                 <td colspan="4">
                    <label style="line-height:15px; float:left; font-weight:bold; font-size:13px;">Permanent Address (Residential)  <span style="color:Red; float:right;" class="error">*</span></label>
                    <textarea id="txtPermanentAddress" rows="2" cols="5" style="width: 750px; height: 45px; float:right;" maxlength="200" class="alphanumeric" tabindex="10" ></textarea>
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
                    <label style="width:320px; line-height:15px; float:left; font-weight:bold; font-size:13px;">Details of any other connection in the same premises <span style="color:Red; float:right;margin-right:250px;" class="error">*</span></label>
                    <textarea id="inpDetailOtherConnection" rows="2" tabindex="12" cols="5" style="width: 752px; height: 45px; float:right;" maxlength="200" class="alphanumeric otherdetail"></textarea>
                    <%--<input type="text" id="inpDetailOtherConnection" class="alphanumeric otherdetail"  style="float:right; width:752px;" />--%>
                </td>
            </tr>
            <tr>
                 <td colspan="4">
                    <label style="line-height:15px; float:left; font-weight:bold; font-size:13px;">If Tenant, Landlords Name & Address<span style="color:Red; float:right;" class="error">*</span></label>
                    <textarea id="txtTenantNameAddress" rows="2" cols="5" style="width: 752px; height: 45px; float:right;" maxlength="200" class="alphanumeric otherdetail" tabindex="13"></textarea>
                </td>
            </tr>
            <tr>
                 <td>
               <label style="line-height:15px; float:left; font-weight:bold; font-size:13px;"> Apply For Connection</label>  &nbsp;&nbsp;<a title="Help" target="_blank" class="liveURL" style="text-decoration:none;"> <i class="icon-large icon-question-sign"></i></a></td>
                  <td><select id="ddlApplyForConnection" class="otherdetail" tabindex="14">
                    <option value="1">HT Above 50 KW </option>
                     <option value="2">LT Below 50 KW </option>
                 </select>
              </td>
                <td>
                       <label style="float:left; line-height:15px; font-weight:bold; font-size:13px;cursor:inherit;"> Category of Connection<span style="color:Red; float:right;" class="error">*</span></label>&nbsp;&nbsp;<a title="Help" target="_blank" class="liveURL" style="text-decoration:none;"> <i class="icon-large icon-question-sign"></i></a></td>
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
                      Polluting / Non Polluting &nbsp;&nbsp;<a title="Help" target="_blank" class="liveURL" style="text-decoration:none;" ><i class="icon-large icon-question-sign"></i></a><%-- <span style="color:Red;" class="error">*</span>--%>
                  </th>
                  <td>
                   <select id="ddlPollNonPoll" tabindex="20">
                        <option value="1">Polluting</option>
                        <option value="2">Non Polluting</option>
                    </select>
                  </td>
            </tr>
            <tr>
                <th>
                    Type of Connection (Temporary or Permanent)&nbsp;&nbsp;<a title="Help" target="_blank" class="liveURL" style="text-decoration:none;"> <i class="icon-large icon-question-sign"></i></a><%-- <span style="color:Red;" class="error">*</span>--%>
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
                    <input type="text" id="inpConnectionLoad" onkeypress="return validatealphanumeric(event);" maxlength="5" tabindex="23"  style="width:122px;" />
                </td>
                <th id="thKVA">
                    Connected Load
                    <span style="color:Red;" class="error">*</span>
                </th>
                <td id="tdKVA">
                    <select id="ddlConnectedLoadyTypeKWKVA" tabindex="28" style="width:80px;">
                        <option value="KVA">KVA</option>
                        </select> 
                    <input type="text" id="txtConnLoadKWKVA" onkeypress="return validatealphanumeric(event);" maxlength="5" tabindex="23"  style="width:122px;" />
                </td>
            </tr>
            <tr>
                <th>
                   Voltage at which supply required <span style="color:Red;" class="error">*</span> &nbsp;&nbsp;<a title="Help" target="_blank" class="liveURL" style="text-decoration:none;"> <i class="icon-large icon-question-sign"></i></a>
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
           
        </table>
    </div>
    <div style="width:100%; margin:20px 0px;" align="center">
      <%--  <input type="button" id="btnApply" onclick="return ApplyForUHBVN();" tabindex="28" value="Apply" class="stylezI5kG1Ny7h" style="width:100px;" />--%>
        <a onclick="return ApplyForUHBVN();" style="text-decoration:none;cursor:pointer;width:80px;" tabindex="28" class="stylezI5kG1Ny7h"  >Update</a> &nbsp;
        <a href="NewConnections.aspx" style="text-decoration:none;cursor:pointer;width:80px;" tabindex="28" class="stylezI5kG1Ny7h">Back</a> 
    </div> 
    <div style="clear:both;">
        
    </div>
      <div class="container-fluid" style="margin-bottom:10px;margin-right:-10px;" >
     
    </div>
    </section>
    </div>
    <script type="text/javascript">
        
    </script>
</asp:Content>
