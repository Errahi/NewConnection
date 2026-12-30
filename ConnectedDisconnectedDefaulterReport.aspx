<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="ConnectedDisconnectedDefaulterReport.aspx.cs" Inherits="ConnectedDisconnectedDefaulterReport" %>

<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<%@ Register Assembly="Anthem" Namespace="Anthem" TagPrefix="anthem" %>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <at:SessionKeepAlive ID="SessionKeepAlive1" runat="server" />
    <style type="text/css">
        /*For Popup Message box Start*/
        .web_dialog_overlay
        {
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
        }
        .web_dialog
        {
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
        }
        .web_dialog_title
        {
            border-bottom: solid 2px #336699;
            background-color: #336699;
            padding: 4px;
            color: White;
            font-weight: bold;
        }
        .web_dialog_title a
        {
            color: White;
            text-decoration: none;
        }
        .align_right
        {
            text-align: right;
        }
        
        
        
        /*Pop Up End*/
        
        
        
        .LabelClass
        {
            font-family: Bookman Old Style;
            color: #000000;
            font-size: 16px;
            font-weight: normal;
        }
        .datepicker
        {
            font-family: Bookman Old Style;
            color: #000000;
            font-size: 13px;
            font-weight: normal;
            border: 1px solid #000;
            border-radius: 6px 6px 6px 6px;
        }
    </style>
    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <span id="lblTile">Connected and Disconnected Defaulter Report</span>
            <%--<asp:Label ID="lblReport" Text="Show Report" runat="server"></asp:Label>--%>
        </div>
        <div class="space-6">
        </div>
        <div class="alert alert-block alert-success">
            <div id="DivMain" class="row-fluid">
                <div id="check" class="span12">
                    <div class="span1" id="lblCircleid">
                        <span class="LabelClass">Circle</span>
                    </div>
                    <div class="span2" id="Circleid">
                        <anthem:DropDownList ID="ddDistrict" ClientIDMode="Static" runat="server" AutoUpdateAfterCallBack="true"
                            AutoPostBack="true" OnSelectedIndexChanged="ddDistrict_SelectedIndexChanged"
                            Width="90px" CssClass="combo">
                        </anthem:DropDownList>
                        <asp:RequiredFieldValidator ID="rqDistrict" runat="server" ControlToValidate="ddDistrict"
                            Display="Dynamic" ErrorMessage="Required Circle" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                    </div>
                    <div id="divSubdivision1" class="span1">
                        <span class="LabelClass subdiv">SubDiv</span>
                    </div>
                    <div class="span2" id="Div1">
                        <anthem:DropDownList ID="ddSubDivison" ClientIDMode="Static" runat="server" Width="90px" CssClass="combo" AutoPostBack="true">
                        </anthem:DropDownList>
                    </div>
                    
                    <div class="span1" >
                       
                        <asp:Button ID="btnShowReport" runat="server" CssClass="btn btn-success showreport"
                            Text="Show Report" ClientIDMode="Static" OnClick="btnShowReport_Click" ValidationGroup="Submit"
                            Width="110px" Height="40px" />
                    </div>
                </div>
                <div style="clear:both;" >
                 <anthem:Label ID="lblMsg" runat="server"></anthem:Label>
                </div>
            </div>
        </div>

        <div>
            <asp:GridView ID="grdConnectedDissconnectedDefaulter" runat="server" AutoGenerateColumns="false" Width="100%" ShowHeaderWhenEmpty="true"
            EmptyDataText="No records Found to Display!" HeaderStyle-HorizontalAlign="Center"
            EmptyDataRowStyle-HorizontalAlign="Center" EmptyDataRowStyle-Font-Bold="true"
             BorderColor="Tan" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" >
             <HeaderStyle BackColor="#438EB9" ForeColor="white" />
            <AlternatingRowStyle BackColor="LightGoldenrodYellow" />
            <Columns>
            <asp:BoundField DataField="NameofCategory" HeaderText="Name of Category" />
            <asp:BoundField DataField="DisconnectedNoOfDefaulter" HeaderText="Disconnected No Of Defaulter" />
            <asp:BoundField DataField="DisconnectedNoOfDefaulterAmount" HeaderText="Disconnected Defaulter Amount" />
            <asp:BoundField DataField="ConnectedNoOfDefaulter" HeaderText="Connected No Of Defauter" />
            <asp:BoundField DataField="ConnectedNoOfDefaulterAmount" HeaderText="Connected Defauter Amount" />
            <asp:BoundField DataField="TotalNoOfDefaulter" HeaderText="Total no Of Defaulter" />
            <asp:BoundField DataField="TotalDefaulterAmount" HeaderText="Total Defaulter Amount" />
            
            </Columns>
            </asp:GridView>
        </div>
        <div style="clear:both;margin-top:10px;"></div>
        <div style="float:right;" >
        <asp:Button ID="btnPrint" Visible="false" CssClass="btn btn-success showreport" runat="server" Text="Export to Excel" onclick="btnPrint_Click" />
        </div>
      <%--  <div class="row-fluid">
            <center>
                <asp:Panel ID="pnk" runat="server" ScrollBars="Auto">
                    <rsweb:ReportViewer ID="ReportViewer1" runat="server" Style="min-height: 450px; min-width: 980px;"
                        ZoomMode="PageWidth" ShowBackButton="true" SizeToReportContent="True" Font-Size="8pt">
                    </rsweb:ReportViewer>
                </asp:Panel>
            </center>
        </div>--%>
    </div>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <link href="texteditor/jquery-te-1.4.0.css" rel="stylesheet" type="text/css" />
    <script defer="defer" defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script type="text/javascript">
        ////////////////        /*
        ////////////////        Start Validation for text box enter only interger value
        ////////////////        */

        ////////////////        function validatealphanumeric(key) {
        ////////////////            var keycode = (key.which) ? key.which : key.keyCode
        ////////////////            if (!(keycode == 8 || keycode == 46) && (keycode < 48 || keycode > 57) || (keycode < 97 && keycode > 122)) {
        ////////////////                return false;
        ////////////////            }
        ////////////////            else {
        ////////////////                return true;
        ////////////////            }
        ////////////////        }
        ////////////////        /*End Interger value validation*/

        ////////////////        /*Script For Pop Up Start*/
        ////////////////        function show() {

        ////////////////            ShowDialog(false);
        ////////////////            e.preventDefault();
        ////////////////        }

        ////////////////        function ShowDialog(modal) {
        ////////////////            $("#overlay").show();
        ////////////////            $("#dialog").fadeIn(0);

        ////////////////            if (modal) {
        ////////////////                $("#overlay").unbind("click");
        ////////////////            }
        ////////////////            else {
        ////////////////                $("#overlay").click(function (e) {
        ////////////////                    HideDialog();
        ////////////////                });
        ////////////////            }
        ////////////////            return false;
        ////////////////        }

        ////////////////        function HideDialog() {
        ////////////////            $("#overlay").hide();
        ////////////////            $("#dialog").fadeOut(300);
        ////////////////        }


        ////////////////        /*Script for Pop Up End*/

        ////////////////        //        $(".datepicker").keypress(function (event) {
        ////////////////        //            event.preventDefault();
        ////////////////        //        });





        ////////////////        function validate_date(txtDate) {
        ////////////////            var currVal = txtDate;
        ////////////////            if (currVal == '')
        ////////////////                return false;

        ////////////////            var rxDatePattern = /^(\d{1,2})(\/|-)(\d{1,2})(\/|-)(\d{4})$/; //Declare Regex
        ////////////////            var dtArray = currVal.match(rxDatePattern); // is format OK?

        ////////////////            if (dtArray == null)
        ////////////////                return false;

        ////////////////            //Checks for mm/dd/yyyy format.
        ////////////////            dtMonth = dtArray[3];
        ////////////////            dtDay = dtArray[1];
        ////////////////            dtYear = dtArray[5];

        ////////////////            if (dtMonth < 1 || dtMonth > 12)
        ////////////////                return false;
        ////////////////            else if ((dtDay < 1 || dtDay > 31 || dtArray[1].length != 2))
        ////////////////                return false;
        ////////////////            else if ((dtMonth == 4 || dtMonth == 6 || dtMonth == 9 || dtMonth == 11) && dtDay == 31)
        ////////////////                return false;
        ////////////////            else if (dtMonth == 2) {
        ////////////////                var isleap = (dtYear % 4 == 0 && (dtYear % 100 != 0 || dtYear % 400 == 0));
        ////////////////                if (dtDay > 29 || (dtDay == 29 && !isleap))
        ////////////////                    return false;
        ////////////////            }
        ////////////////            return true;
        ////////////////        }

        ////////////////        function CheckValidation() {
        ////////////////            var status = false;
        ////////////////            if ($(".startdate").is(":visible") && $(".EndDate").is(":visible")) {
        ////////////////                var StartDate = $('.startdate').val();
        ////////////////                var EndDate = $('.EndDate').val();

        ////////////////                var splitstartdate = $('.startdate').val().split('/');
        ////////////////                var splitEnddate = $('.EndDate').val().split('/');

        ////////////////                if ($('.startdate').val() == "" && $(".startdate").is(":visible")) {
        ////////////////                    alert('Select From date first.');
        ////////////////                    $('.startdate').focus();
        ////////////////                }
        ////////////////                else if ($('.EndDate').val() == "" && $(".EndDate").is(":visible")) {
        ////////////////                    alert('Select To date first.');
        ////////////////                    $('.EndDate').focus();
        ////////////////                }

        ////////////////                else if (StartDate != "" && validate_date(StartDate) == false) {
        ////////////////                    alert('Please enter a valid start date.');
        ////////////////                    $('.startdate').val('');
        ////////////////                    $('.startdate').focus();
        ////////////////                }
        ////////////////                else if (EndDate != "" && validate_date(EndDate) == false) {
        ////////////////                    alert('Please enter a valid end date.');
        ////////////////                    $('.EndDate').val('');
        ////////////////                    $('.EndDate').focus();
        ////////////////                }
        ////////////////                else if (parseInt(splitstartdate[2].toString()) < parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
        ////////////////                    status = true;
        ////////////////                    $('#dvloading').show();
        ////////////////                }
        ////////////////                else if (parseInt(splitstartdate[0].toString()) <= parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) <= parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
        ////////////////                    status = true;
        ////////////////                    $('#dvloading').show();
        ////////////////                }
        ////////////////                else {
        ////////////////                    alert('From Date should be less then ToDate');
        ////////////////                }
        ////////////////                return status;
        ////////////////            }
        ////////////////            else {
        ////////////////                status = true;
        ////////////////                $('#dvloading').show();
        ////////////////            }
        ////////////////        }






        $(document).ready(function () {
                     
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $(".datepicker").datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });


            $("#btnShowReport").click(function () {

                if ($("#ddDistrict").val() = 0) {
                    alert("Please Select Circle");
                    return false;
                }
                else {

                    return true;
                }

            });

            ////////////////            $("#btnClose").click(function (e) {
            ////////////////                HideDialog();
            ////////////////                e.preventDefault();
            ////////////////            });
            ////////////////            $("#btnCloseOK").click(function (e) {
            ////////////////                HideDialog();
            ////////////////                e.preventDefault();
            ////////////////            });

            ////////////////            $("#btnok").click(function (e) {
            ////////////////                HideDialog();
            ////////////////                e.preventDefault();
            ////////////////            });

        });


        var qs = (function (a) {
            if (a == "") return {};
            var b = {};
            for (var i = 0; i < a.length; ++i) {
                var p = a[i].split('=');
                if (p.length != 2) continue;
                b[p[0]] = decodeURIComponent(p[1].replace(/\+/g, " "));
            }
            return b;
        })(window.location.search.substr(1).split('&'));

        function ToggleSlow() {

        }


    </script>
</asp:Content>
