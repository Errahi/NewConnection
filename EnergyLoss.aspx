<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="EnergyLoss.aspx.cs" Inherits="EneryLoss" %>

    <%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<%@ Register Assembly="Anthem" Namespace="Anthem" TagPrefix="anthem" %>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

<asp:Content ID="CntPageContent" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
  <at:SessionKeepAlive ID="SessionKeepAlive1" runat="server" />
    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <span id="lblTile">Energy Loss Report</span>
        </div>
        <div class="space-6">
        </div>
        <div style="height: 45px;" class="alert alert-block alert-success">
            <table id="tblFilter" class="row-fluid">
                <tr>
                    <td>
                        <span class="LabelClass" style="vertical-align: top;">From Date</span>
                    </td>
                    <td>
                        <asp:TextBox ID="txtStartDate" autocomplete="off" Width="150px" MaxLength="10" ClientIDMode="Static"
                            CssClass="datepicker" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <span style="vertical-align: top;" class="LabelClass">To Date</span>
                    </td>
                    <td>
                        <asp:TextBox ID="txtEndDate" autocomplete="off" Width="150px" MaxLength="10" ClientIDMode="Static" CssClass="datepicker"
                            runat="server"></asp:TextBox>
                    </td>                    
                    <td>                   
                             <asp:Button ID="btnShowReport" runat="server" CssClass="btn btn-success showreport"
                        Text="Show Report" ClientIDMode="Static" OnClick="btnShowReport_Click" OnClientClick="return CheckValidation();"
                        Width="117px" />
                    </td>
                </tr>
            </table>
            <div id="divRankingDetailReport" class="row-fluid">
                <div class="pull-right">
                    <asp:Label ID="lblmsg" runat="server" ForeColor="Black"></asp:Label>
                </div>
            </div>
        </div>
        <div class="row-fluid">
            <center>
                <asp:Panel ID="pnk" runat="server" ScrollBars="Auto">
                    <rsweb:ReportViewer ID="rptEnergyLossReport" runat="server" Style="min-height: 450px; min-width: 980px;"
                        ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt">
                    </rsweb:ReportViewer>
                </asp:Panel>
            </center>
        </div>
    </div>
    <div id="dvHiddenValues">
    </div>
    
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>   
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/RankingDetail.js" type="text/javascript"></script>
    <script type="text/javascript">
        jQuery(function ($) {

            $("#txtStartDate").keypress(function (e) {
                return false;
            });

            $("#txtEndDate").keypress(function (e) {
                return false;
            });

            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();

            $("#txtStartDate").datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            $("#txtEndDate").datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            var lihtmlMD = '<li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li id="lblSubDivisionWiseReceiveUnit"><a class="reports" href="SubdivisionReceiveUnit.aspx"><i class=" icon-user"></i>SubDivision Wise Receive Unit</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlDivision = '<li id="FeederWiseRibTarget"><a class="reports" href="FeederWiseRibTarget.aspx"><i class="icon-hand-right"></i>Feeder Wise Rib Target Beta </a></li><li id="SubStationReading"><a class="reports" href="SubStationReading.aspx"><i class="icon-hand-right"></i>Sub-Station Reading</a></li><li id="ReceiveUnit"><a class="reports" href="FederReading.aspx"><i class="icon-tint"></i>Receive Unit </a></li><li id="FeederMaster"><a class="reports" href="Feeder.aspx"><i class=" icon-user"></i>Feeder</a></li><li id="RIBTarget"><a class="reports" href="RibTarget.aspx"><i class="icon-book"></i> RIB Target</a></li><li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li><li id="lblSubDivisionWiseReceiveUnit"><a class="reports" href="SubdivisionReceiveUnit.aspx"><i class=" icon-user"></i>SubDivision Wise Receive Unit</a></li><li><li id="lnkEnergyLoss"><a class="reports" href="EnergyLoss.aspx"><i class=" icon-user"></i>Energy Loss Report</a></li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            //var lihtmlSubDivision = '<li id="SubStationReading"><a class="reports" href="SubStationReading.aspx"><i class="icon-hand-right"></i>Sub-Station Reading</a></li><li id="LedgerMaster"><a class="reports" href="Ledger.aspx"><i class="icon-shopping-cart"></i>Ledger</a></li><li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlSubDivision = '<li id="FeederWiseRibTarget"><a class="reports" href="FeederWiseRibTarget.aspx"><i class="icon-hand-right"></i>Feeder Wise Rib Target Beta </a></li>        <li id="SubStationReading"><a class="reports" href="SubStationReading.aspx"><i class="icon-hand-right"></i>Sub-Station Reading</a></li>       <li id="ReceiveUnit"><a class="reports" href="FederReading.aspx"><i class="icon-tint"></i>Receive Unit </a></li>            <li id="LedgerMaster"><a class="reports" href="Ledger.aspx"><i class="icon-shopping-cart"></i>Ledger</a></li>            <li id="FeederMaster"><a class="reports" href="Feeder.aspx"><i class=" icon-user"></i>Feeder</a></li>            <li id="lblPendingdataReport"><a class="reports" href="PendingDataReport.aspx"><i class=" icon-user"></i>Pending Data Report</a></li>            <li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';

            // Remove Welcome Links Based on Roles
            if ($('#hdnType').val() == "3") {
                $('ul#user_menu').html(lihtmlSubDivision);
            }
            else if ($('#hdnType').val() == "2") {
                $('ul#user_menu').html(lihtmlMD);
            }
            else if ($('#hdnType').val() == "4" || $('#hdnType').val() == "5") {
                $('ul#user_menu').html(lihtmlDivision);
            }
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

            var StartDate = $('#txtStartDate').val();
            var EndDate = $('#txtEndDate').val();

            var splitstartdate = $('#txtStartDate').val().split('/');
            var splitEnddate = $('#txtEndDate').val().split('/');

            if ($('#txtStartDate').val() == "") {
                alert('Select From date first.');
                $('#txtStartDate').focus();
            }
            else if ($('#txtEndDate').val() == "") {
                alert('Select To date first.');
                $('#txtEndDate').focus();
            }

            else if (StartDate != "" && validate_date(StartDate) == false) {
                alert('Please enter a valid start date.');
                $('#txtStartDate').val('');
                $('#txtStartDate').focus();
            }
            else if (EndDate != "" && validate_date(EndDate) == false) {
                alert('Please enter a valid end date.');
                $('#txtEndDate').val('');
                $('#txtEndDate').focus();
            }
            //|| parseInt(splitstartdate[1].toString()) > parseInt(splitEnddate[1].toString()) || parseInt(splitstartdate[2].toString()) > parseInt(splitEnddate[2].toString())
            else if (parseInt(splitstartdate[2].toString()) > parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
                alert('Please enter a small date to End Date.');
                $('#txtStartDate').val('');
                $('#txtStartDate').focus();
            }
            else if (parseInt(splitstartdate[1].toString()) > parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {

                alert('Please enter a small date to End Date.');
                $('#txtStartDate').val('');
                $('#txtStartDate').focus();


            }
            else if (parseInt(splitstartdate[0].toString()) > parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) == parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
                alert('Please enter a small date to End Date.');
                $('#txtStartDate').val('');
                $('#txtStartDate').focus();
            }
            else if (parseInt(splitstartdate[2].toString()) < parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                status = true;            
            }
            else if (parseInt(splitstartdate[0].toString()) <= parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) <= parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                status = true;               
            }
            else {
                status = true;              
            }
            return status;


        }


        // Toggle SideBar Menu
        function ToggleSlow(data) {
            $(data).next().toggle('fast');
        }
    </script>
</asp:Content>
