<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Rpt_RevisedApplicationRollBack.aspx.cs" Inherits="Rpt_RevisedApplicationRollBack"%>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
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
                <asp:Literal ID="lbl_message" runat="server"></asp:Literal>
           </div>
            
         <h3 class="success" style="text-align:center">Revised Application Mis Reports</h3>
         <table id="Table1" class="table table-bordered table-condensed">
             <tr>
                 <td>
                     <table id="Table1" class="table table-bordered table-condensed">
             <tr>
                 <td width="200px">
                     From Date
                     <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txt_from_date" ValidationGroup="a" SetFocusOnError="true" ForeColor="Red" ErrorMessage="Required"></asp:RequiredFieldValidator>
                     
                     <asp:TextBox ID="txt_from_date" runat="server" placeholder="dd-mm-yyyy" class="datepicker startdate nav-search-input-1"></asp:TextBox>                     
                 </td>
                 <td width="200px">
                     To Date
                     <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txt_to_date" ValidationGroup="a" SetFocusOnError="true" ForeColor="Red" ErrorMessage="Required"></asp:RequiredFieldValidator>
                     <br />
                     <asp:TextBox ID="txt_to_date" runat="server" placeholder="dd-mm-yyyy" class="datepicker enddate nav-search-input-1" ></asp:TextBox>
                 </td>
                 <td>
                     <asp:Button ID="Button1" runat="server" Text="Search" CssClass="btn btn-success" OnClick="btn_submit_Click" ValidationGroup="a" OnClientClick="return validation()" />
                     &nbsp;&nbsp;&nbsp;<asp:Button ID="btn_Print" OnClientClick="printPanelContent();"  runat="server" Text="Print" CssClass="btn btn-success"   />
                        &nbsp;&nbsp;
                   <asp:Button ID="butExcel" OnClick="btn_export_Click"   runat="server" Text="Excel" CssClass="btn btn-success"   />
                 </td>
            </tr>
             <tr>
                 <td colspan="4" >
                     <asp:Panel ID="printPanel" runat="server">
                     <asp:GridView AutoGenerateColumns="false" Width="100%" runat="server" ID="grdRpt" >
                         <Columns>
                             <asp:BoundField HeaderText="ApplicationNo" DataField="ApplicationNumber"  />
                             <asp:BoundField HeaderText="From Step" DataField="FromStep"  />
                             <asp:BoundField HeaderText="ToStep" DataField="ToStep"  />
                             <asp:BoundField HeaderText="Rollback Date" DataField="RollbackDate"  />
                             <asp:BoundField HeaderText="Type" DataField="Type"  />

                         </Columns>


                     </asp:GridView>
                         </asp:Panel>
                 </td>

             </tr>

           <%-- <tr>
                <td colspan="4" class="bolder">
                  <div style="padding: 10px 20px 0px 20px;">
                <center>
                    <asp:Panel ID="Panel1" runat="server"  Width="1190px">
                        <div class="row-fluid">
                            <rsweb:ReportViewer ID="ReportViewer2" runat="server" Width="100%" Height="100%"
                                ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt">
                            </rsweb:ReportViewer>
                        </div>
                    </asp:Panel>
                </center>
            </div>
                </td>
            </tr>--%>
        </table>
                 </td>
             </tr>


            <tr>
                <td class="bolder">
                  <div style="padding: 10px 20px 0px 20px;">
                <center>
                    <asp:Panel ID="pnk" runat="server" ScrollBars="Auto" Width="1190px">
                        <div class="row-fluid">
                            <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%"
                                ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt">
                            </rsweb:ReportViewer>
                        </div>
                    </asp:Panel>
                </center>
            </div>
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
        $(document).ready(function () {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
        });

        function validation()
        {   
            var application_no = $('#txt_application_no');
            if ($(application_no).val().trim() == "") {
                alert("Please Enter Application No");
                $(application_no).focus();
                return false;
            }
            return true;
        }

    </script>
    </form>
</body>
</html>
