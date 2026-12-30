<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MIS_APConsumerCertification.aspx.cs" Inherits="ApplicantTracking" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>Micro Irrigation System -
        <%=ApplicationName %>
        Uttar Haryana Bijli Vitran Nigam</title>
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
        rect {
            width: 120px !important;
            height: 90px !important;
        }

        g {
            width: 120px !important;
            height: 90px !important;
        }

        /*input, textarea, .uneditable-input {
            width: 415px;
        }*/
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
        <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;">
            <div style="margin: 175px 0 0 705px;">
                <img src="bootstrap/img/processing.gif" />
                <strong>loading....</strong>
            </div>
        </div>
        <div class="navbar navbar-inverse">
            <div class="navbar-inner">
                <div class="container-fluid">
                    <small class="brand"><a id="lnkHome" href="Login.aspx" class="white"
                        style="text-decoration: none;">
                        <img src="bootstrap/img/uhbvn_small.png" alt="" />
                        <%=ApplicationName%>
                    Uttar Haryana Bijli Vitran Nigam </a></small>
                    <!--/.brand-->
                    <ul class="nav ace-nav pull-right">
                        <li><a href="Login.aspx" class="success" id="A1" title="click here to go home.">Back To New Connection</a>
                        </li>
                        <%--<li><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px;
                        text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
                    </li>--%>
                        <li class="light-blue user-profile" style="display: none;"><a data-toggle="dropdown" href="javascript:void(0);"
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
            <asp:HiddenField ID="hdnId" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnIsOTPVerified" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnApplicationID" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnAlreadyRefundID" ClientIDMode="Static" runat="server" />
            <!-- End Hidden Area -->
        </div>
        <!--/.page-header-->
        <div class="row-fluid">
            <div id="dvWholeDetail" style="padding: 10px 20px 0px 20px;">
                <table id="Table1" class="table table-bordered table-condensed">
                    <tbody>
                        <tr class="success">
                            <td colspan="5">
                                <h1 style="text-align: center;">Certification of Micro Irrigation System</h1>
                            </td>
                        </tr>
                        <tr>
                        </tr>
                        <tr class="success">
                            <td class="bolder" id="td_lblRegisterApplicationNo">
                                <span style="font-size: 16px; font-weight: bold; padding-left: 40px;">Enter Application Number</span>
                            </td>
                            <td id="td_txtRegisterApplicationNo">
                                <input type="text" runat="server" style="width: 40%; height: 40px" maxlength="15"
                                    class="inp_field" id="txtApplicationNumber" clientidmode="Static" />
                            </td>
                            <td>
                                <input type="button" id="btnSearch" class="btn btn-success" title="click here to search consumer."
                                    style="font-size: 16px; font-weight: bold;" value="Search" onclick="return SearchConsumer();" />
                            </td>
                            <td>
                                <%-- <asp:Button type="button" runat="server" id="btnDownload" class="btn btn-success" title="click here to download certtificate."
                                    style="font-size: 16px; font-weight: bold;" value="Download" ></asp:Button>--%>
                                </td>
                        </tr>
                    </tbody>
                </table>

                <%--Edit Form--%>
                <table class="table table-bordered table-condensed" style="padding: 10px 20px 0px 20px; display:none;" id="tblMISDetail">
                    <tr class="success">
                        <td class="bolder" style="padding-top: 10px;">Type of Applicant</td>
                        <td>
                            <select id="ddlTypeOfApplicant">
                                <option value="0">--Select--</option>
                                <option value="1">Individual</option>
                                <option value="2">Firm</option>
                            </select></td>
                        <td class="bolder" style="padding-top: 10px;">Applicant Name</td>
                        <td>
                            <input type="text" id="txtApplicantName" maxlength="100" /></td>
                        <td class="bolder" style="padding-top: 10px;">Father's Name</td>
                        <td>
                            <input type="text" id="txtfatherName" /></td>
                    </tr>
                    <tr class="success">
                        <td class="bolder" style="padding-top: 10px;">Mother's Name</td>
                        <td>
                            <input type="text" id="txtMotherName" maxlength="100" />
                        </td>
                        <td class="bolder" style="padding-top: 10px;">Correspondance address with Pin Code</td>
                        <td>
                            <textarea id="txtAddress" style="height: 60px; word-wrap: break-word; line-height: 17px;" maxlength="500"></textarea>
                        </td>
                        <td class="bolder" style="padding-top: 10px;">District</td>
                        <td>
                            <select id="ddlDistrict">
                            </select>
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder" style="padding-top: 10px;">Block</td>
                        <td>
                            <select id="ddlBlock">
                            </select>
                        </td>
                        <td class="bolder" style="padding-top: 10px;">Village</td>
                        <td>
                            <select id="ddlVillage">
                            </select>
                        </td>
                        <td class="bolder" style="padding-top: 10px;">MobileNo.</td>
                        <td>
                            <input type="text" id="txtMobileNo" maxlength="10" class="OnlyNumbers" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="6" class="bolder">
                            <h4 style="text-align: center; font-weight: bold;">Land Detail</h4>
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder" style="padding-top: 10px;">EmailID</td>
                        <td>
                            <input type="text" id="txtEmailiD" maxlength="50" />
                        </td>
                        <td class="bolder" style="padding-top: 10px;">Moraba No.</td>
                        <td>
                            <input type="text" id="txtMorabaNo" title="Farm on which MI will be Installed" maxlength="10" />
                        </td>
                        <td class="bolder" style="padding-top: 10px;">Kila No.</td>
                        <td>
                            <input type="text" id="txtKilaNo" title="Farm on which MI will be Installed" maxlength="10" />
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder" colspan="6"><span style="padding-top: 5px;">Total land holding in -- Acre</span><input type="text" id="landholdinginAcre" style="margin-left: 10px;" maxlength="10" />
                            <span style="margin-left: 10px; padding-top: 5px;">Kanal</span><input type="text" id="landholdinginKanal" style="margin-left: 10px;" maxlength="10" /><span style="margin-left: 10px; padding-top: 5px;">Marla</span><input type="text" id="landholdinginmarla" maxlength="10" style="margin-left: 10px;" />
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder" colspan="6"><span style="padding-top: 5px;">Area on which MI Installed / to be installed in -- Acre</span><input type="text" id="txtAreaMIInstalledinAcre" style="margin-left: 10px;" maxlength="10" />
                            <span style="margin-left: 5px; padding-top: 10px;">Kanal</span><input type="text" id="txtAreaMIInstalledinKanal" style="margin-left: 10px;" maxlength="10" /><span style="margin-left: 10px; padding-top: 5px;">Marla</span><input type="text" id="txtAreaMIInstalledinMarla" style="margin-left: 10px;" maxlength="10" />
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder" style="padding-top: 10px;">Aadhaar No</td>
                        <td>
                            <input type="text" id="txtAadhaarNo" maxlength="12" />
                        </td>
                        <td class="bolder" style="padding-top: 10px;">Parivar ID</td>
                        <td>
                            <input type="text" id="txtParivarID" maxlength="15" />
                        </td>
                        <td class="bolder" style="padding-top: 10px;">Latitude</td>
                        <td>
                            <input type="text" id="txtLatitude" maxlength="10" />
                        </td>
                    </tr>
                    <tr class="success">
                        <td class="bolder" style="padding-top: 10px;">Logitude</td>
                        <td>
                            <input type="text" id="txtlongitude" maxlength="10" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3" style="border:none;"></td>
                        <td colspan="3" style="border:none;">
                            <input type="button" id="btnSave" class="btn btn-success" title="click here to save mis data."
                                style="font-size: 16px; font-weight: bold;" value="Save" onclick="return SaveMISDetail();" />
                            <input type="button" id="btnUpdate"  class="btn btn-success" title="click here to Get NOC Document."
                                style="font-size: 16px; font-weight: bold; display:none;" value="Get Document" onclick="return UpdateMISDetail();" />
                          
                        </td>
                    </tr>
                </table>

                <%--Read only information--%>
                <table class="table table-bordered table-condensed" style="padding: 10px 20px 0px 20px; display:none;" id="tblMISReadOnly">
    <tr class="success">
        <td class="bolder" style="padding-top: 10px;">Type of Applicant</td>
        <td><label id="lblTypeOfApplicant"></label></td>
        <td class="bolder" style="padding-top: 10px;">Applicant Name</td>
        <td><label id="lblApplicantName"></label></td>
        <td class="bolder" style="padding-top: 10px;">Father's Name</td>
        <td><label id="lblFatherName"></label></td>
    </tr>
    <tr class="success">
        <td class="bolder" style="padding-top: 10px;">Mother's Name</td>
        <td><label id="lblMotherName"></label></td>
        <td class="bolder" style="padding-top: 10px;">Address</td>
        <td><label id="lblAddress"></label></td>
        <td class="bolder" style="padding-top: 10px;">District</td>
        <td><label id="lblDistrict"></label></td>
    </tr>
    <tr class="success">
        <td class="bolder" style="padding-top: 10px;">Block</td>
        <td><label id="lblBlock"></label></td>
        <td class="bolder" style="padding-top: 10px;">Village</td>
        <td><label id="lblVillage"></label></td>
        <td class="bolder" style="padding-top: 10px;">Mobile No.</td>
        <td><label id="lblMobileNo"></label></td>
    </tr>
    <tr class="success">
        <td class="bolder" style="padding-top: 10px;">Email ID</td>
        <td><label id="lblEmailID"></label></td>
        <td class="bolder" style="padding-top: 10px;">Moraba No.</td>
        <td><label id="lblMorabaNo"></label></td>
        <td class="bolder" style="padding-top: 10px;">Kila No.</td>
        <td><label id="lblKilaNo"></label></td>
    </tr>
    <tr class="success">
        <td class="bolder" style="padding-top: 10px;">Land Holding (Acre)</td>
        <td><label id="lblLandHoldingAcre"></label></td>
        <td class="bolder" style="padding-top: 10px;">Land Holding (Kanal)</td>
        <td><label id="lblLandHoldingKanal"></label></td>
        <td class="bolder" style="padding-top: 10px;">Land Holding (Marla)</td>
        <td><label id="lblLandHoldingMarla"></label></td>
    </tr>
    <tr class="success">
        <td class="bolder" style="padding-top: 10px;">MI Installed (Acre)</td>
        <td><label id="lblMIInstalledAcre"></label></td>
        <td class="bolder" style="padding-top: 10px;">MI Installed (Kanal)</td>
        <td><label id="lblMIInstalledKanal"></label></td>
        <td class="bolder" style="padding-top: 10px;">MI Installed (Marla)</td>
        <td><label id="lblMIInstalledMarla"></label></td>
    </tr>
    <tr class="success">
        <td class="bolder" style="padding-top: 10px;">Aadhaar No</td>
        <td><label id="lblAadhaarNo"></label></td>
        <td class="bolder" style="padding-top: 10px;">Parivar ID</td>
        <td><label id="lblParivarID"></label></td>
        <td class="bolder" style="padding-top: 10px;">Latitude</td>
        <td><label id="lblLatitude"></label></td>
    </tr>
    <tr class="success">
        <td class="bolder" style="padding-top: 10px;">Longitude</td>
        <td><label id="lblLongitude"></label></td>
        <td colspan="4" style="border:none;"></td>
    </tr>
                    <tr class="success">
    <td class="bolder" style="padding-top: 10px;">Application Number</td>
    <td><label id="lblApplicationNumber"></label></td>
    <td class="bolder" style="padding-top: 10px;">Date</td>
    <td><label id="lblDate"></label></td>
    <td class="bolder" style="padding-top: 10px;">Last Response Date</td>
    <td><label id="lblLastResponseDate"></label></td>
</tr>
<tr class="success">
    <td class="bolder" style="padding-top: 10px;">First API Response Date</td>
    <td><label id="lblFirstApiResponseDate"></label></td>
    <td class="bolder" style="padding-top: 10px;">Cada ID</td>
    <td><label id="lblCadaID"></label></td>
    <td class="bolder" style="padding-top: 10px;">App ID</td>
    <td><label id="lblAppId"></label></td>
</tr>
<tr class="success">
    <td class="bolder" style="padding-top: 10px;">Full Name</td>
    <td><label id="lblFullName"></label></td>
    <td class="bolder" style="padding-top: 10px;">Status Code</td>
    <td><label id="lblStatusCode"></label></td>
    <td class="bolder" style="padding-top: 10px;">Status Description</td>
    <td><label id="lblStatusDesc"></label></td>
</tr>
<tr class="success">
    <td class="bolder" style="padding-top: 10px;">NOC Document Path</td>
    <td><label id="lblNOCDocPath"></label></td>
    <td class="bolder" style="padding-top: 10px;">Created Date</td>
    <td><label id="lblCreatedDate"></label></td>
    <td class="bolder" style="padding-top: 10px;">Modified Date</td>
    <td><label id="lblModifiedDate"></label></td>
</tr>
<tr class="success">
    <td class="bolder" style="padding-top: 10px;">Edit Mode</td>
    <td><label id="lblEditMode"></label></td>
    <td colspan="4"></td>
</tr>

</table>



<%--                   <table class="table table-bordered table-condensed" style="padding: 10px 20px 0px 20px;">
                    <tr >
                        <td colspan="3" style="border:none;"></td>
                        <td colspan="3" style="border:none;text-align:center;" >
                              <span id="spnNocDocPathLink"></span>
                        </td>
                        </tr>
                       </table> --%>

                 
            </div>
            <br />
            <br />
        </div>
        <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
        <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
        <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
        <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
        <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
        <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>
        <%--    <script defer="defer" type="text/javascript" src="themes/js/jquery-ui-1.10.3.custom.min.js"></script>--%>
        <%--    <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="themes/js/jquery.ui.touch-punch.min.js"></script>--%>
        <!--w8 scripts-->
        <%--    <script defer="defer" type="text/javascript" src="themes/js/w8-elements.min.js"></script>
    <script defer="defer" type="text/javascript" src="themes/js/w8.min.js"></script>--%>
        <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
        <script type="text/javascript" src="https://www.google.com/jsapi"></script>
        <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
        <script src="Scripts/aes.js" type="text/javascript"></script>
        <script src="Scripts/Dashboard/MISCertification.js?v=1.0" type="text/javascript"></script>
        <script type="text/javascript">
            $(document).ready(function () {

                $('#txtApplicationNumber').on('keypress', function (event) {
                    var regex = new RegExp("^[\a-zA-Z0-9\-]+$");
                    var key = String.fromCharCode(!event.charCode ? event.which : event.charCode);
                    if (!regex.test(key)) {
                        event.preventDefault();
                        return false;
                    }
                });



                var lihtml = '<li><a href="login.aspx?t"><i class="icon-off"></i>Logout </a></li>';
                var lihtmlMD = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
                var lihtmlDivision = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
                var lihtmlSubDivision = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';

                if ($('#hdnType').val() == "3" || $('#hdnType').val() == "5") {
                    $('ul#user_menu').html(lihtmlDivision);
                }

                $(".modalclose").click(function () {
                    $("#dvAlreadyRefundedHeader").hide();
                });

                $(".modalclose1").click(function () {
                    $("#dvRefundProcess").hide();
                });
            });

        </script>
    </form>
</body>
</html>
