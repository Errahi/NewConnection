<%@ Page Title="" Language="C#" MasterPageFile="~/ReportMaster.master" AutoEventWireup="true"
    CodeFile="ConsumerOneYearReport.aspx.cs" Inherits="ConsumerOneYearReport" %>

<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <at:SessionKeepAlive ID="SessionKeepAlive1" runat="server" />
    <style type="text/css">
        /* For Report Viewer Full Page Rendering*/        
        div#content { width: 100%; }
        div#content span div table { width: 100%; }
        div#content span div table tr { width: 100% !important; }
        div#content span div table tr:nth-child(2) { width: 100% !important; }
        div#content span div table td[id*='oReportCell'] table  { width: 100% !important; }
    </style>
    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <asp:Label ID="lblTile" Text="Consumer Detail" runat="server"></asp:Label>
        </div>
        <div class="space-6">
        </div>
        <div style="padding-bottom: 25px;" class="alert alert-block alert-success">
            <div id="DivMain" class="row-fluid">
                <table id="tblFilter" width="1100px">
                    <tr>
                        <td>
                            <span class="LabelClass">Circle</span>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlCircle" ClientIDMode="Static" runat="server" OnSelectedIndexChanged="ddlCircle_SelectedIndexChanged" AutoPostBack="true" Width="90px" CssClass="combo">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <span class="LabelClass">Sub Division:</span>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlSubdivision" ClientIDMode="Static" Style="width: 110px;
                                margin: 0 !important;" runat="server">
                            </asp:DropDownList>
                        </td>
                        <td>
                            Reckey :
                        </td>
                        <td>
                            <asp:TextBox ID="txtReckey" autocomplete="off"  ClientIDMode="Static" CssClass="nav-search-input" Width="100px" MaxLength="15" runat="server"></asp:TextBox>
                        </td>
                        <td>
                            From Date :
                        </td>
                        <td>
                            <asp:TextBox ID="txtStartDate" autocomplete="off"  ClientIDMode="Static" placeholder="dd/mm/yyyy" CssClass="datepicker startdate nav-search-input" Width="100px" MaxLength="10" runat="server"></asp:TextBox>
                        </td>
                        <td>
                            To Date :
                        </td>
                        <td>
                            <asp:TextBox ID="txtEndDate" autocomplete="off" ClientIDMode="Static" CssClass="datepicker EndDate nav-search-input" placeholder="dd/mm/yyyy" MaxLength="10" Width="82px" runat="server"></asp:TextBox>
                        </td>
                             <td>
                            <asp:Button ID="btnShowReport" runat="server" CssClass="btn btn-success showreport pull-right"
                                Text="Show Report" OnClientClick="return CheckValidation();" OnClick="btnShowReport_Click"
                                ClientIDMode="Static" Width="100px" />&nbsp;&nbsp;
                        </td>                  
                    </tr>
                  
                 
                </table>
            </div>
            <div style="clear:both;" ></div>
            <div style="float:right;" >
             <asp:Label ID="lblMessage" runat="server" style="color:Red;"></asp:Label>
            </div>
        </div>
        <div class="row-fluid">
        <div>
        <asp:Button ID="btnExport" runat="server" 
                CssClass="btn btn-success showreport pull-right" Text="Export To Excel" 
                ClientIDMode="Static" Width="100px" Visible="false" onclick="btnExport_Click" />
        </div>
        <div style="clear:both;margin-bottom:10px;margin-right:10px;"></div>
            <div id="content">                             
                <asp:GridView ID="grdOneYearReport" runat="server" AutoGenerateColumns="false" Width="100%"
                    ShowHeaderWhenEmpty="true" EmptyDataText="No records Found to Display!" HeaderStyle-HorizontalAlign="Center"
                    EmptyDataRowStyle-HorizontalAlign="Center" EmptyDataRowStyle-Font-Bold="true"
                    BorderColor="Tan" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical">
                    <HeaderStyle BackColor="#438EB9" ForeColor="white" />
                    <AlternatingRowStyle BackColor="LightGoldenrodYellow" />
                    <Columns>
                        <asp:BoundField HeaderText="SDCODE" DataField="SDCODE" />
                        <asp:BoundField HeaderText="LEDCODE" DataField="LEDCODE" />
                        <asp:BoundField HeaderText="ACCOUNT NO" DataField="AccNo" />
                        <asp:BoundField HeaderText="NAME" DataField="Name" />
                        <asp:BoundField HeaderText="DATE OF ISSUE " DataField="DateOFIssue" DataFormatString="{0:dd-MMM-yyyy}" />
                        <asp:BoundField HeaderText="ADDRESS" DataField="Address" />
                        <asp:BoundField HeaderText="CONN LOAD" DataField="ConnLoad" />
                        <asp:BoundField HeaderText="Bill Units" DataField="BillUnits" />                        
                        <asp:BoundField HeaderText="ARREAR AMOUNT" DataField="Arrear Amount" />
                        <asp:BoundField HeaderText="CURRENT TOTAL" DataField="Current Total" />
                        <asp:BoundField HeaderText="TOTAL" DataField="fnNetTotal" />
                        <asp:BoundField HeaderText="METER STATUS" DataField="Meter Status" />
                        <asp:BoundField HeaderText="Category" DataField="Category" />
                        <asp:BoundField HeaderText="Paid Total" DataField="PaidTotal" />
                        <asp:BoundField HeaderText="Paid Date" DataField="PaidDate" DataFormatString="{0:dd-MMM-yyyy}" />
                    </Columns>
                </asp:GridView>
            
        
            </div>
        </div>
    </div>
    <!-- Date Picker js -->
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('#txtStartDate').datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            $('#txtEndDate').datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            $("#txtStartDate").keypress(function (e) {
                return false;
            });
            $("#txtEndDate").keypress(function (e) {
                return false;
            });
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
            if ($("#txtReckey").val() == "") {
                alert("Please Enter Rec Key");
                $('#txtReckey').focus();
                return false;         
            }

            else if ($(".startdate").is(":visible") && $(".EndDate").is(":visible")) {
                var StartDate = $('.startdate').val();
                var EndDate = $('.EndDate').val();

                var splitstartdate = $('.startdate').val().split('/');
                var splitEnddate = $('.EndDate').val().split('/');

                if ($('.startdate').val() == "" && $(".startdate").is(":visible")) {
                    alert('Select From date first.');
                    $('.startdate').focus();
                }
                else if ($('.EndDate').val() == "" && $(".EndDate").is(":visible")) {
                    alert('Select To date first.');
                    $('.EndDate').focus();
                }

                else if (StartDate != "" && validate_date(StartDate) == false) {
                    alert('Please enter a valid start date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
                else if (EndDate != "" && validate_date(EndDate) == false) {
                    alert('Please enter a valid end date.');
                    $('.EndDate').val('');
                    $('.EndDate').focus();
                }
                else if (parseInt(splitstartdate[2].toString()) > parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
                    alert('Please enter a small date to End Date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
                else if (parseInt(splitstartdate[1].toString()) > parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {

                    alert('Please enter a small date to End Date.');
                    $('.startdate').val('');
                    $('.startdate').focus();


                }
                else if (parseInt(splitstartdate[0].toString()) > parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) == parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
                    alert('Please enter a small date to End Date.');
                    $('.startdate').val('');
                    $('.startdate').focus();
                }
//                else if (parseInt(splitstartdate[0].toString()) > parseInt(splitEnddate[0].toString()) || parseInt(splitstartdate[1].toString()) > parseInt(splitEnddate[1].toString()) || parseInt(splitstartdate[2].toString()) > parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
//                    alert('Please enter a small date to End Date.');
//                    $('.startdate').val('');
//                    $('.startdate').focus();
//                }
                else if (parseInt(splitstartdate[2].toString()) < parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                    status = true;
                    $('#dvloading').show();
                }
                else if (parseInt(splitstartdate[0].toString()) <= parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) <= parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                    status = true;
                    $('#dvloading').show();
                }
                else {
                    status = true;
                    $('#dvloading').show();
                }
                return status;
            }
            else {
                status = true;
                $('#dvloading').show();
            }
        }
    </script>
</asp:Content>
