<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="EditApplicationFormNew.aspx.cs" Inherits="EditApplicationFormNew" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
        <div id="dvFormDetail" style="width: 100%;">
            <table width="100%" class="table table-striped" border="0">
                <tr>
                    <th>
                        Circle :
                    </th>
                    <td>
                        <select disabled tabindex="1" id="ddlCircle" style="width: 215px;">
                            <option value="0">--- select some option ---</option>
                        </select>
                    </td>
                    <th>
                        SubDivision :
                    </th>
                    <td>
                        <select tabindex="2" id="ddlSubDivision" style="width: 215px;">
                            <option value="0">--- select some option ---</option>
                        </select>
                    </td>
                </tr>
            </table>
            <table id="tblConnectionDetail" class="table table-bordered table-condensed table-hover"
                border="0">
                <tr class="alert-info">
                    <td colspan="4">
                        <b>Applicant's Details</b>
                    </td>
                </tr>
                <tr>
                    <td>
                        Applicant's Name (In Capital)<span style="color: Red;" class="error">*</span>
                    </td>
                    <td>
                        <select id="ddlNameType" tabindex="3" class="input-mini">
                            <option value="Mr">Mr</option>
                            <option value="Ms">Ms</option>
                        </select>
                        <input type="text" id="inpApplicantName" class="validname UserName" onblur="return ValidateName(this);"
                            tabindex="4" style="width: 130px;" maxlength="99" />
                    </td>
                    <td>
                        Father's Name / Husband's Name <span style="color: Red;" class="error">*</span>
                    </td>
                    <td>
                        <input type="text" id="inpFathersName" class="validname UserName" onblur="return ValidateName(this);"
                            tabindex="5" maxlength="99" style="width: 195px;" />
                    </td>
                </tr>
                <tr>
                    <td>
                        Email ID<span style="color: Red;" class="error">*</span>
                        <div id="dvEmailLoader" style="display: none; margin-left: -239px; position: absolute;">
                            <img id="img3" style="margin-left: 350px;" src="bootstrap/img/Dashloader.gif" />
                            <strong>processing....</strong>
                        </div>
                    </td>
                    <td>
                        <input type="text" id="inpEmailID" maxlength="100" class="emailid" tabindex="6" maxlength="99"
                            style="width: 195px;" />
                    </td>
                    <td>
                        ID Proof (Any One) <span style="color: Red;" class="error">*</span>
                        <select tabindex="7" id="ddlIdentity" style="width: 150px;">
                            <option value="Voter Identity Card No">Voter Identity Card No</option>
                            <option value="Ration Card No">Ration Card No</option>
                            <option value="Receipt of House Tax No">Receipt of House Tax</option>
                            <option value="Driving License No">Driving License No</option>
                            <option value="Chulla Tax No">Chulla Tax</option>
                            <option value="Aadhar Card">Aadhar Card No</option>
                        </select>
                    </td>
                    <td>
                        <input type="text" id="inpUserID" maxlength="16" class="alphanumeric" tabindex="8"
                            style="width: 195px;" />
                    </td>
                </tr>
                <tr class="alert-info">
                    <td colspan="4">
                        <label style="line-height: 15px; float: left; font-weight: bold; font-size: 13px;">
                            Full address of the premises at which supply is required <span style="color: Red;
                                float: right;" class="error">*</span></label>
                    </td>
                </tr>
                <tr>
                    <td>
                        House/Flat/Floor No.
                    </td>
                    <td>
                        <textarea id="txtFullAddress" rows="2" cols="5" style="width: 195px; height: 45px;"
                            class="alphanumeric" maxlength="2000" tabindex="9"></textarea>
                    </td>
                    <td>
                        Street Name
                    </td>
                    <td>
                        <input type="text" id="txtStreetName" class="alphanumeric" maxlength="150" tabindex="10"
                            style="width: 195px;" />
                    </td>
                </tr>
                <tr>
                    <td>
                        Colony/Locality
                    </td>
                    <td>
                        <input type="text" id="txtColony" class="alphanumeric" maxlength="150" tabindex="11"
                            style="width: 195px;" />
                    </td>
                    <td>
                        City
                    </td>
                    <td>
                        <input type="text" id="txtCity" class="alphanumeric" maxlength="150" tabindex="12"
                            style="width: 195px;" />
                    </td>
                </tr>
                <tr>
                    <td>
                        Pin Code No.
                    </td>
                    <td>
                        <input type="text" id="txtPinCode" class="OnlyNumbers" maxlength="6" tabindex="13"
                            style="width: 195px;" />
                    </td>
                    <td>
                        Telephone No (With STD Code)
                    </td>
                    <td>
                        <input type="text" id="txtStd" maxlength="3" readonly="readonly" value="+ 91" style="width: 30px;" /><input
                            type="text" id="txtTelephoneNumber" maxlength="10" tabindex="14" class="input-medium OnlyNumbers" />
                    </td>
                </tr>
                <tr class="alert-info">
                    <td colspan="4">
                        <b>Permanent Address</b>
                        <div class="pull-right" style="margin-right: 20px;">
                            <b>Same as Above</b>
                            <input type="checkbox" onchange="return GetAddress();" id="chkSameAsBove" tabindex="15" /></div>
                    </td>
                </tr>
                <tr>
                    <td>
                        House/Flat/Floor No.
                    </td>
                    <td>
                        <textarea id="txtHousePermanent" rows="2" cols="5" style="width: 195px; height: 45px;"
                            class="alphanumeric" maxlength="2000" tabindex="16"></textarea>
                    </td>
                    <td>
                        Street Name
                    </td>
                    <td>
                        <input type="text" id="txtStreetPermanent" class="alphanumeric" maxlength="150" tabindex="17"
                            style="width: 195px;" />
                    </td>
                </tr>
                <tr>
                    <td>
                        Colony/Locality
                    </td>
                    <td>
                        <input type="text" id="txtColonyPermanent" class="alphanumeric" maxlength="150" tabindex="18"
                            style="width: 195px;" />
                    </td>
                    <td>
                        City
                    </td>
                    <td>
                        <input type="text" id="txtCityPermanent" class="alphanumeric" maxlength="150" tabindex="19"
                            style="width: 195px;" />
                    </td>
                </tr>
                <tr>
                    <td>
                        Pin Code No.
                    </td>
                    <td>
                        <input type="text" id="txtPinCodePermanent" class="OnlyNumbers" tabindex="20" maxlength="6"
                            style="width: 195px;" />
                    </td>
                    <td>
                        Telephone No (With STD Code)
                    </td>
                    <td>
                        <input type="text" id="txtCodePermanent" maxlength="3" readonly="readonly" value="+ 91"
                            style="width: 30px;" /><input type="text" id="txtTelephonePermanent" tabindex="21"
                                maxlength="10" class="input-medium OnlyNumbers" />
                    </td>
                </tr>
                <tr class="alert-info">
                    <td colspan="4">
                        <b>Profession</b> <span style="color: Red;" class="error">*</span>
                    </td>
                </tr>
                <tr>
                    <td>
                        Select Profession
                    </td>
                    <td>
                        <select id="ddlProfession" onchange="return FillProfession();" tabindex="21">
                            <option value="0">--- Select some option ---</option>
                            <option value="Government Employee">Government Employee</option>
                            <option value="Other">Other</option>
                        </select>
                    </td>
                    <td>
                        <label id="lblDepartmentName" style="display: none;">
                            Department Name</label>
                        <input type="text" id="txtDepartmentName" class="alphabets" placeholder="Enter Department Name."
                            style="display: none;" />
                    </td>
                    <td>
                        <label id="lblConnectionInName" style="display: none;">
                            Connection in the Name</label>
                        <select id="ddlProfessionInNameOf" style="display: none;">
                            <option value="0">--- Select some option ---</option>
                            <option value="Self">Self</option>
                            <option value="Wife">Wife</option>
                            <option value="Guardian">Guardian</option>
                            <option value="Son">Son</option>
                            <option value="Daughter">Daughter</option>
                        </select>
                    </td>
                </tr>
                <tr class="alert-info">
                    <td colspan="4">
                        <b>Bank Account No.(if Any) With Name IFSC Code & Address of Bank</b>
                    </td>
                </tr>
                <tr>
                    <td>
                        <textarea id="txtBankAddress" rows="2" cols="5" style="width: 195px; height: 45px;"
                            class="alphanumeric" maxlength="2000" placeholder="Enter Bank Address" tabindex="23"></textarea>
                    </td>
                    <td>
                        <input type="text" id="txtBankAccNumber" class="OnlyNumbers" placeholder="Enter Account Number"
                            maxlength="150" tabindex="24" style="width: 195px;" />
                    </td>
                    <td>
                        IFSC Code
                    </td>
                    <td>
                        <input type="text" id="txtBankIFSCCode" class="alphanumeric" placeholder=" Enter IFSC Code"
                            maxlength="20" tabindex="25" style="width: 195px;" />
                    </td>
                </tr>
            </table>
            <table id="tblOtherConnection" class="table table-bordered table-condensed table-hover"
                border="0">
                <tr class="alert-info">
                    <td colspan="4">
                        <b>if any other connection in the same premises</b>
                    </td>
                </tr>
                <tr>
                    <td>
                        Category
                    </td>
                    <td>
                        <input type="text" id="txtCategorySamePremises" class="alphabets" placeholder="Enter category"
                            maxlength="150" tabindex="29" style="width: 195px;" />
                    </td>
                    <td>
                        Account No.
                    </td>
                    <td>
                        <input type="text" id="txtAccNumberSamePremises" class="OnlyNumbers" placeholder=" Enter account number"
                            maxlength="20" tabindex="30" style="width: 195px;" />
                    </td>
                </tr>
                <tr class="alert-info">
                    <td colspan="4">
                        <b>if Tenant,Landlord's Name & Address</b>
                    </td>
                </tr>
                <tr>
                    <td>
                        Name
                    </td>
                    <td>
                        <input type="text" id="txtTenantName" class="alphabets" maxlength="150" tabindex="31"
                            style="width: 195px;" />
                    </td>
                    <td>
                        Telephone No (With STD Code)
                    </td>
                    <td>
                        <input type="text" id="txtTenantCode" maxlength="3" readonly="readonly" value="+ 91"
                            style="width: 30px;" /><input type="text" id="txtTenantTelephone" maxlength="150"
                                tabindex="32" class="input-medium OnlyNumbers" />
                    </td>
                </tr>
                <tr>
                    <td>
                        House/Flat/Floor No.
                    </td>
                    <td>
                        <textarea id="txtTenantHouse" rows="2" cols="5" style="width: 195px; height: 45px;"
                            class="alphanumeric" maxlength="2000" tabindex="33"></textarea>
                    </td>
                    <td>
                        Street Name
                    </td>
                    <td>
                        <input type="text" id="txtTenantStreet" class="alphanumeric" maxlength="150" tabindex="34"
                            style="width: 195px;" />
                    </td>
                </tr>
                <tr>
                    <td>
                        Colony/Locality
                    </td>
                    <td>
                        <input type="text" id="txtTenantColony" class="alphanumeric" maxlength="150" tabindex="35"
                            style="width: 195px;" />
                    </td>
                    <td>
                        City
                    </td>
                    <td>
                        <input type="text" id="txtTenantCity" class="alphanumeric" maxlength="150" tabindex="836"
                            style="width: 195px;" />
                    </td>
                </tr>
                <tr>
                    <td>
                        Pin Code No.
                    </td>
                    <td>
                        <input type="text" id="txtTenantPinCode" class="OnlyNumbers" maxlength="6" tabindex="37"
                            style="width: 195px;" />
                    </td>
                    <td colspan="2">
                    </td>
                </tr>
                <tr class="alert-info">
                    <td>
                        <b>Category of Connection</b> <span style="color: Red;" class="error">*</span>
                    </td>
                    <td colspan="3">
                        <b>Sub-Category , in case of HT, LT and other sub-category, Name of category is compulsory</b><span style="color: Red;" class="error">*</span>
                    </td>
                </tr>
                <tr>
                    <td>
                        <select id="ddlCategoryOfConnection" onchange="return GetCategoryOfConnection();"
                            tabindex="38">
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
                            <option value="IHDL">Independent Hording or Decorative
                                Light</option>
                            <option value="SL">Street Light</option>
                            <option value="PWH">Public Water Wrok</option>
                        </select><a href="http://www.uhbvn.com/documents/circular/SC2013/SC_U_30_2013.pdf"
                            title="Help" style="text-decoration: none;" target="_blank"> <i class="icon-large icon-question-sign">
                            </i></a>
                    </td>
                    <td>
                        <select id="ddlChangeOfConnection" onclick="return GetChangeOfConnection()" tabindex="39"
                            class="input-large" style="display: none;">
                        </select>
                    </td>
                    <td>
                        <select id="ddlBulkSupply" class="input-small" tabindex="40" style="float: left;
                            display: none;">
                        </select><label id="lblInfo" style="display: none;">
                        </label>
                    </td>
                    <td>
                        <input type="text" id="txtOtherConnectionName" class="alphanumeric" tabindex="41"
                            style="display: none;" />
                    </td>
                </tr>
                <tr class="alert-info">
                    <td colspan="4">
                        <b>Type of Connection</b>
                    </td>
                </tr>
                <tr>
                    <td>
                        Type of Connection (Temporary or Permanent)<a href="http://www.uhbvn.com/documents/circular/SC2013/SC_U_30_2013.pdf"
                            title="Help" style="text-decoration: none;" target="_blank"> <i class="icon-large icon-question-sign">
                            </i></a>
                    </td>
                    <td>
                        <select id="ddlTypeOfConnection" tabindex="42">
                            <option value="1">Temporary</option>
                            <option value="2">Permanent</option>
                        </select>
                    </td>
                    <td>
                        Connection <span style="color: Red;" class="error">*</span>
                    </td>
                    <td>
                        <select id="ddlNewConnReConn" tabindex="43">
                            <option value="1">New connection</option>
                            <option value="2">Reconnection</option>
                            <option value="3">Extension of Load</option>
                            <option value="3">Reduction of Load</option>
                            <option value="4">Change of name</option>
                        </select>
                    </td>
                </tr>
                <tr class="alert-info">
                    <td colspan="4">
                        <b>Connected Load / Contract Demand , applied for (in KW/ KVA) (BHP in case of AP)</b>
                    </td>
                </tr>
                <tr>
                    <td>
                        Load declared by Consumer <span style="color: Red;" class="error">*</span>
                    </td>
                    <td>
                        <select id="ddlConnectedLoadType" tabindex="44" style="width: 80px;">
                            <option value="KW">KW</option>
                            <option value="KVA">KVA</option>
                        </select>
                        <input type="text" id="txtConnectionLoad" onkeypress="return validatealphanumeric(event);"
                            maxlength="5" tabindex="45" style="width: 120px;" />
                    </td>
                    <td id="thKVA">
                        Load found at the time of site Verification <span style="color: Red;" class="error">
                            *</span>
                    </td>
                    <td id="tdKVA">
                        <select id="ddlConnectedLoadyTypeKWKVA" tabindex="46" style="width: 70px;">
                            <option value="KVA">KVA</option>
                            <option value="KW">KW</option>
                        </select>
                        <input type="text" id="txtConnLoadKWKVA" onkeypress="return validatealphanumeric(event);"
                            maxlength="5" tabindex="47" style="width: 122px;" />
                    </td>
                </tr>
                <tr class="alert-info">
                    <td>
                        <b>Voltage at which supply required </b><span style="color: Red;" class="error">*</span>
                    </td>
                    <td colspan="2">
                        <select id="ddlVoltageSupplyReq" tabindex="48">
                            <option value="0">-- select voltage ---</option>
                            <option value="440">440 V</option>
                            <option value="132">132 KV</option>
                            <option value="66">66 KV</option>
                            <option value="33">33 KV</option>
                            <option value="11">11 KV</option>
                        </select>
                    </td>
                    <td>
                    </td>
                </tr>
                <tr class="alert-info">
                    <td colspan="4">
                        <b>Existing Account No. (if any)</b>
                    </td>
                </tr>
                <tr>
                    <td>
                        Category
                    </td>
                    <td>
                        <input type="text" id="txtExistingCategory" class="alphabets" placeholder="Enter category"
                            maxlength="150" tabindex="48" style="width: 195px;" />
                    </td>
                    <td>
                        Account No.
                    </td>
                    <td>
                        <input type="text" id="txtExistingAccountNo" class="OnlyNumbers" placeholder=" Enter account number"
                            maxlength="20" tabindex="49" style="width: 195px;" />
                    </td>
                </tr>
                <tr class="alert-info">
                    <td colspan="4">
                        <b>Select Details</b>
                    </td>
                </tr>
                <tr>
                    <td>
                        Select the relevant category <span style="color: Red;" class="error">*</span>
                    </td>
                    <td>
                        <select id="ddlApplicantCategory" tabindex="50">
                            <option value="0">--- Select some option ---</option>
                            <option value="GENERAL">GENERAL</option>
                            <option value="SBC">SBC</option>
                            <option value="BC">BC</option>
                            <option value="OBC">OBC</option>
                            <option value="SC">SC</option>
                            <option value="ST">ST</option>
                        </select>
                    </td>
                    <td>
                        In Case of BPL (Below Poverty Line). Copy of Ration Card Attached <span style="color: Red;"
                            class="error">*</span>
                    </td>
                    <td>
                        <select id="ddlBPL" tabindex="51">
                            <option value="0">--- Select some option ---</option>
                            <option value="YES">YES</option>
                            <option value="NO">NO</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>
                        Installation test report issued by Lincensed Electrical wiring contractor is required
                        to be attached except DS & NDS connection having load less than 20 KW. Attached
                        <span style="color: Red;" class="error">*</span>
                    </td>
                    <td>
                        <select id="ddlInstTestReport" tabindex="52">
                            <option value="0">--- Select some option ---</option>
                            <option value="YES">YES</option>
                            <option value="NO">NO</option>
                        </select>
                    </td>
                    <td>
                        Date : <span style="color: Red;" class="error">*</span>
                    </td>
                    <td>
                        <input type="text" id="txtDate" disabled="disabled" tabindex="53" value="" style="width: 195px;" />
                    </td>
                </tr>
            </table>
        </div>
        <div class="clearfix">
        </div>
        <div id="dvParticulars">
            <h4 class="alert-info">
                DETAILS OF CALCULATION OF LOAD TO BE FILLED BY APPLICANT (Norms liable to revise
                from time to time)</h4>
            <br />
            <table id="tblCalculationLoad" class="table table-bordered table-condensed">
                <thead>
                    <tr>
                        <th>
                            Sr.No.
                        </th>
                        <th>
                            Particulars
                        </th>
                        <th>
                            No. of points
                        </th>
                        <th>
                            Total Load (In KW)
                        </th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>
                            1.
                            <input class="particularID" type="hidden" id="1" />
                        </td>
                        <td>
                            Light Point (40 watt each)
                        </td>
                        <td>
                            <input type="text" maxlength="3" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly nop" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly tload" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            2.<input class="particularID" type="hidden" id="2" />
                        </td>
                        <td>
                            Fan Point (60 watt each)
                        </td>
                        <td>
                            <input type="text" maxlength="3" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly nop" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly tload" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            3.<input class="particularID" type="hidden" id="3" />
                        </td>
                        <td>
                            Wall socket (5 Amp) (6 sockets or part thereof=40 watts)
                        </td>
                        <td>
                            <input type="text" maxlength="3" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly nop" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly tload" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            4.<input class="particularID" type="hidden" id="4" />
                        </td>
                        <td>
                            Wall Socket (15 A) (6 sockets or part thereof= 1KW)
                        </td>
                        <td>
                            <input type="text" maxlength="3" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly nop" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly tload" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            5.<input class="particularID" type="hidden" id="5" />
                        </td>
                        <td>
                            Rose Outlets for light Point<br />
                            <ol type="i">
                                <li>For DS :- 1 to 5 rose outlets (40 watts), 6 to 10 rose outlets (2*40 watts)</li>
                                <li>For NDS: 40 watt fro each rose outlet</li>
                            </ol>
                        </td>
                        <td>
                            <input type="text" maxlength="3" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly nop" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly tload" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            6.<input class="particularID" type="hidden" id="6" />
                        </td>
                        <td>
                            Air Conditioners through wall socket (take actual load as per capacity)
                        </td>
                        <td>
                            <input type="text" maxlength="3" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly nop" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly tload" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            7.<input class="particularID" type="hidden" id="7" />
                        </td>
                        <td>
                            Geysers through wall socket (take actual load as per capacity)
                        </td>
                        <td>
                            <input type="text" maxlength="3" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly nop" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly tload" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            8.<input class="particularID" type="hidden" id="8" />
                        </td>
                        <td>
                            Any other load of fractional H.P. (Not required)
                        </td>
                        <td>
                            <input type="text" maxlength="3" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly nop" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly tload" />
                        </td>
                    </tr>
                </tbody>
            </table>
            <h4 class="alert-info">
                DETAILS OF ANY OTHER LOAD, i.e. Industrial/AP/Bulk/PWW etc.
            </h4>
            <table id="tblOtherLoad" class="table table-bordered table-condensed">
                <thead>
                    <tr>
                        <th>
                            Sr.No.
                        </th>
                        <th>
                            Detail Of Moters / Equipment
                        </th>
                        <th>
                            BHP
                        </th>
                        <th>
                            Load (In KW)
                        </th>
                        <th>
                            Remarks, if any
                        </th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>
                            1.
                        </td>
                        <td>
                            <input type="text" maxlength="200" class="alphanumeric detailMEntOL" otherid="1" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly bhpOL" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly loadinKWOL" />
                        </td>
                        <td>
                            <input type="text" maxlength="100" class="alphanumeric remarksOL" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            2.
                        </td>
                        <td>
                            <input type="text" maxlength="200" class="alphanumeric detailMEntOL" otherid="2" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly bhpOL" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly loadinKWOL" />
                        </td>
                        <td>
                            <input type="text" maxlength="100" class="alphanumeric remarksOL" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            3.
                        </td>
                        <td>
                            <input type="text" maxlength="200" class="alphanumeric detailMEntOL" otherid="3" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly bhpOL" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly loadinKWOL" />
                        </td>
                        <td>
                            <input type="text" maxlength="100" class="alphanumeric remarksOL" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            4.
                        </td>
                        <td>
                            <input type="text" maxlength="200" class="alphanumeric detailMEntOL" otherid="4" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly bhpOL" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly loadinKWOL" />
                        </td>
                        <td>
                            <input type="text" maxlength="100" class="alphanumeric remarksOL" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            5.
                        </td>
                        <td>
                            <input type="text" maxlength="200" class="alphanumeric detailMEntOL" otherid="5" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly bhpOL" />
                        </td>
                        <td>
                            <input type="text" maxlength="10" onkeypress="return validatealphanumeric(event);"
                                class="numbersOnly loadinKWOL" />
                        </td>
                        <td>
                            <input type="text" maxlength="100" class="alphanumeric remarksOL" />
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div style="width: 100%; margin: 20px 0px;" align="center">
            <%--  <input type="button" id="btnApply" onclick="return ApplyForUHBVN();" tabindex="28" value="Apply" class="stylezI5kG1Ny7h" style="width:100px;" />--%>
            <a onclick="return ApplyForUHBVN();" style="text-decoration: none; cursor: pointer;
                width: 80px;" tabindex="28" class="stylezI5kG1Ny7h">Update</a> &nbsp; <a onclick="return BackToPage();"
                    style="text-decoration: none; cursor: pointer; width: 80px;" tabindex="28" class="stylezI5kG1Ny7h">
                    Back</a>
        </div>
        <div style="clear: both;">
        </div>
        <div class="container-fluid" style="margin-bottom: 10px; margin-right: -10px;">
        </div>
    </div>
    <script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/bootstrap.min.js"></script>
    <script defer="defer" src="Scripts/Dashboard/EditApplyNew.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
    <script type="text/javascript">
        function CaptionTooltip() {

        }


    </script>
</asp:Content>
