
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PerformanceReportNewConnection.aspx.cs" Inherits="PerformanceReportNewConnection" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a" Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
      <title>Dakshin Haryana Bijli Vitran Nigam</title>
    <link href="css/bootstrap-3.1.1.min.css" rel="stylesheet" />
    <style>
        .text {
        font-size:15px;
        padding:5px;
        margin:2px;
        max-width:200px;
        width:100%;
        min-height:35px;
        }
        table {
        border-collapse:collapse;
        }
        table td,table th{
            padding:5px;
        }
    </style>
    </head>
    
    <body>
    <form id="form1" runat="server">

         <div class="navbar navbar-inverse" style="background-color:#438eb9;">
            <div class="navbar-inner">
                <div class="container-fluid">
                    <small class="brand" style="font-size: 17px !important;"><a href="javascript:void(0);" style="text-decoration:none;color: white; margin-top: 10px;display: inline-block;">
                        <img alt="" style="height: 26px; width: 26px; margin-right: 5px;" src="../bootstrap/img/dhbvn_small.png">
                        DAKSHIN Haryana Bijli Vitran Nigam </a></small>
                    <!--/.brand-->
                    <ul class="nav ace-nav pull-right" style="background-color:white;">
                        <li><a href="ConnectionDashBoard.aspx">Dashboard</a></li>
                    </ul>
                    <!--/.w8-nav-->
                </div>
                <!--/.container-fluid-->
            </div>
            <!--/.navbar-inner-->
        </div>
        
            
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="dbType" runat="server" Value="dh" ClientIDMode="Static" />
        <asp:HiddenField ID="hdnUserName" ClientIDMode="Static" runat="server" />
    <div style="padding:0px;">
       
    <table border="1" style="margin-left:15px;">
        <tr>            
            <th>Circle</th>
            <td>
                <asp:DropDownList ID="ddlCircleNew" runat="server" ClientIDMode="Static" AutoPostBack="true" class="text btn-mini btn-info Circle" OnSelectedIndexChanged="ddlCircleNew_SelectedIndexChanged"></asp:DropDownList>
            </td>
            <th>Division</th>
            <td>
                <asp:DropDownList ID="ddlDivisionNew" ClientIDMode="Static" AutoPostBack="true" runat="server" class="text btn-mini btn-info Circle" OnSelectedIndexChanged="ddlDivisionNew_SelectedIndexChanged"></asp:DropDownList>
            </td>
            <th>Sub-Division</th>
            <td>
                 <asp:DropDownList ID="ddlSubDivisionNew" runat="server" class="text SubDivision btn-mini btn-info Circle" ></asp:DropDownList>
            </td>
            <th>Application Type</th>
            <td>
                <asp:DropDownList ID="ddlNewConnReConn" ClientIDMode="Static" runat="server" class="text btn-mini btn-info Circle">
                            <asp:ListItem Text="ALL" Value="0"></asp:ListItem>
                            <asp:ListItem Text="New connection" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Reconnection" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Extension of Load" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Reduction of Load" Value="4"></asp:ListItem>
                            <asp:ListItem Text="Change of Name" Value="5"></asp:ListItem>
                            <asp:ListItem Text="Extension of Load + Change of Name" Value="6"></asp:ListItem>
                            <asp:ListItem Text="NC + RC + EL + ELCN" Value="7"></asp:ListItem>
                            <asp:ListItem Text="ROL + Change of Name" Value="8"></asp:ListItem>
                        </asp:DropDownList>
            </td>
             <th>Category</th>
            <td>
                <asp:DropDownList ID="ddlCategory" ClientIDMode="Static" runat="server" class="text btn-mini btn-info Circle">
                            <asp:ListItem Text="ALL" Value="ALL" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Domestic (DS)" Value="DS"></asp:ListItem>
                            <asp:ListItem Text="Non-Domestic (NDS)" Value="NDS"></asp:ListItem>
                            <asp:ListItem Text="Agriculture Pump (AP)" Value="AP"></asp:ListItem>
                            <asp:ListItem Text="HT Industry" Value="HT Industry"></asp:ListItem>
                            <asp:ListItem Text="LT Industry" Value="LT Industry"></asp:ListItem>
                            <asp:ListItem Text="Bulk Supply" Value="BS"></asp:ListItem>
                            <asp:ListItem Text="Railway Traction" Value="RT"></asp:ListItem>
                            <asp:ListItem Text="DMRC" Value="DMRC"></asp:ListItem>
                            <asp:ListItem Text="Independent Hording or Decorative Light" Value="IHDL"></asp:ListItem>
                            <asp:ListItem Text="Street Light" Value="SL"></asp:ListItem>
                            <asp:ListItem Text="Public Water Work" Value="PWW"></asp:ListItem>
                            <asp:ListItem Text="Lift Irrigation" Value="LI"></asp:ListItem>
                            <asp:ListItem Text="Bulk Supply Domestic" Value="BDS"></asp:ListItem>
                             <asp:ListItem Text="Saubhagya" Value="Saubhagya"></asp:ListItem>
                            <%--<asp:ListItem Text="INDUSTRIAL(HT + LT)" Value="INDUSTRIAL"></asp:ListItem>--%>
                        </asp:DropDownList>
            </td>
        </tr>
        <tr>           
            <th>Type</th>
            <td>
                <asp:DropDownList ID="ddlType" ClientIDMode="Static" runat="server" class="text btn-mini btn-info Circle">
                            <asp:ListItem Text="Circle Wise" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Division Wise" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Sub Divison Wise" Value="3"></asp:ListItem>
                        </asp:DropDownList>
            </td>
            <th>Category Filter</th>
            <td>
                <asp:DropDownList ID="ddlCatFilter" ClientIDMode="Static" runat="server" class="text btn-mini btn-info Circle">
                            <asp:ListItem Text="With AP" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Without AP" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Without AP and Without HEPC" Value="3"></asp:ListItem>
                        </asp:DropDownList>
            </td>
            <th>From</th>
            <td>
                <input type="text" id="txtConnFromDate" runat="server" placeholder="dd-mm-yyyy" readonly="readonly" class="datepicker startdate text btn-mini btn-info Circle" />
            </td>
            <th>To</th>
            <td>
                <input type="text" id="txtConnToDate" runat="server" placeholder="dd-mm-yyyy" readonly="readonly" class="datepicker EndDate text btn-mini btn-info Circle" />
            </td>
            <td></td>
            <td>
                <asp:Button ID="btnSearchSummary" runat="server" title="click here to show report." CssClass="btn btn-success btn-mini pull-right btn-mini btn-info Circle" Text="Show Report" ClientIDMode="Static" OnClientClick="return CheckValidation();" OnClick="btn_search_Click" />
            </td>
        </tr>
    </table>

    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
     <asp:Panel ID="pnk" runat="server" ScrollBars="Auto" Width="1190px" style="margin:auto;">
    <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%" AsyncRendering="false"
                            ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt" WaitControlDisplayAfter="10000">
                        </rsweb:ReportViewer>
         </asp:Panel>
    </div>

      <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
        <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
        <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
        <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>

     <script type="text/javascript">
         $(document).ready(function () {
             var date = new Date();
             var currentMonth = date.getMonth();
             var currentDate = date.getDate();
             var currentYear = date.getFullYear();
             $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
         });

         function validate_date(txtDate) {
             var currVal = txtDate;
             if (currVal == '')
                 return false;

             var rxDatePattern = /^(\d{1,2})(\/|-)(\d{1,2})(\/|-)(\d{4})$/; //Declare Regex
             var dtArray = currVal.match(rxDatePattern); // is format OK?

             if (dtArray == null)
                 return false;

             //Checks for mm/dd/yyyy format.
             dtMonth = dtArray[3];
             dtDay = dtArray[1];
             dtYear = dtArray[5];

             if (dtMonth < 1 || dtMonth > 12)
                 return false;
             else if ((dtDay < 1 || dtDay > 31 || dtArray[1].length != 2))
                 return false;
             else if ((dtMonth == 4 || dtMonth == 6 || dtMonth == 9 || dtMonth == 11) && dtDay == 31)
                 return false;
             else if (dtMonth == 2) {
                 var isleap = (dtYear % 4 == 0 && (dtYear % 100 != 0 || dtYear % 400 == 0));
                 if (dtDay > 29 || (dtDay == 29 && !isleap))
                     return false;
             }
             return true;
         }

         function CheckValidation() {
             var status = false;
             if ($("#txtConnFromDate").val() == "") {
                 alert('Please select start date.');
                 $('#txtConnToDate').focus();
             }
             else if ($("#txtConnToDate").val() == "") {
                 alert('Please select end date.');
                 $('#txtConnToDate').focus();
             }
             else if ($("#txtConnFromDate").val() != "" && $("#txtConnToDate").val() != "") {
                 status = true;
             }
             return status;
         }
         function btnFilter_onclick() {

         }
     </script>
        </form>
        </body>
    </html>
