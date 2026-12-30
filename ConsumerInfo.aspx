<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="ConsumerInfo.aspx.cs" Inherits="ShowReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <span id="lblTile">Export Consumer Info</span>          
        </div>
        <div class="space-6">
        </div>
        <div class="alert alert-block alert-success">
             <div id="DivMain" class="row-fluid">
            <div>
                <span>Circle :</span>
                <asp:DropDownList ID="ddDistrict" ClientIDMode="Static" runat="server"  style="margin-left:20px;"  AutoUpdateAfterCallBack="true"
                    AutoPostBack="true" OnSelectedIndexChanged="ddDistrict_SelectedIndexChanged"
                    Width="140px" CssClass="combo">
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rqDistrict" runat="server" ControlToValidate="ddDistrict"
                    Display="Dynamic" ErrorMessage="Required Circle" ValidationGroup="Submit"></asp:RequiredFieldValidator>
              
                  <span style="margin-left:20px;" >Sub Div :</span>
                <asp:DropDownList ID="ddSubDivison" ClientIDMode="Static" runat="server"  style="margin-left:7px;"  Width="140px" CssClass="combo">
                </asp:DropDownList>
                
                <span style="margin-left:22px;" >Month :</span>
                <asp:TextBox ID="txtStartDate" autocomplete="off" ClientIDMode="Static" data-calendar="false"  style="margin-left:34px;"  placeholder="mm/yyyy"
                    CssClass="datepicker startdate nav-search-input" Width="100px" MaxLength="10"
                    runat="server"></asp:TextBox>
                      
                      <span style="margin-left:37px;" >Category :</span>
                <asp:DropDownList ID="ddlcategory" runat="server" Width="100px"  style="margin-left:20px;"  ClientIDMode="Static">
                </asp:DropDownList>
                <span style="margin-left:37px;">Tariff :</span>
                <asp:DropDownList ID="ddlTariff" runat="server" Width="100px"  ClientIDMode="Static">
                </asp:DropDownList>
                    </div>
                    <div>
                
               
                
                <span >Benift :</span>
                <asp:DropDownList ID="ddlBenift" runat="server" Width="140px"  style="margin-left:20px;"  ClientIDMode="Static">
                <asp:ListItem Value="0">ALL</asp:ListItem>
                    <asp:ListItem Value="1">Female Benifit</asp:ListItem>
                    <asp:ListItem Value="2">Employee Benift</asp:ListItem>
                </asp:DropDownList>

                
                <span style="margin-left:20px;" >Area Type:</span>
                <asp:DropDownList ID="ddlAreaType" runat="server"    Width="140px">
                    <asp:ListItem Value="0">ALL</asp:ListItem>
                    <asp:ListItem Value="R">Rural</asp:ListItem>
                    <asp:ListItem Value="U">Urban</asp:ListItem>
                </asp:DropDownList>
                <span style="margin-left:20px;">From Load</span>
                <asp:TextBox ID="txtfromLoad" runat="server" onkeypress="return validatealphanumeric(event);" CssClass="startdate nav-search-input" style="margin-left:20px;" Width="100px" ></asp:TextBox>
                <span style="margin-left:20px;">To Load</span>
                <asp:TextBox ID="txtToLoad" runat="server" onkeypress="return validatealphanumeric(event);" CssClass="startdate nav-search-input" style="margin-left:20px;" Width="100px" ></asp:TextBox>
                <input type="hidden" id="hdnMonth" runat="server" clientidmode="Static" />
                <input type="hidden" id="hdnYear" runat="server" clientidmode="Static" />
                 <asp:Button ID="btnShowReport" runat="server" CssClass="btn btn-success showreport" style="margin-left:40px;"
                        Text="Export To Excel" OnClientClick="return ShowLoader();" ClientIDMode="Static" OnClick="btnShowReport_Click" ValidationGroup="Submit"
                        Width="117px" />
                        <asp:Label ID="lblMsg" runat="server"></asp:Label>

                </div>
                <div style="float:right;color:Red;" >* From Load and To Load are not Compulsory to fill.</div>
            </div>
        </div>


        <div class="row-fluid">

           <asp:GridView ID="grdConsumerDetail" runat="server" AutoGenerateColumns="false" CellPadding="4"
                ForeColor="#333333" GridLines="None" Width="100%" ShowHeader="true">
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <EditRowStyle BackColor="#999999" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                <Columns>
                    <asp:BoundField DataField="fsRecKey" HeaderText="Rec Key" />
                    <asp:BoundField DataField="fsName" HeaderText="Name" />
                    <asp:BoundField DataField="fsFatherName" HeaderText="Father Name" />
                    <asp:BoundField DataField="fsaddress" HeaderText="Address" />
                    <asp:BoundField DataField="fnBillUnits" HeaderText="Bill Unit" />
                    <asp:BoundField DataField="fnBillStatus" HeaderText="Bill Status" />
                    <asp:BoundField DataField="fsCurrMtrStatus" HeaderText="Meter Status" />
                    <asp:BoundField DataField="Category" HeaderText="Category" />
                    <asp:BoundField DataField="fnConnLoad" HeaderText="Connection Load" />
                    <asp:BoundField DataField="fnPaidTotal" HeaderText="Pail Amount" />
                    <%--<asp:BoundField DataField="fnFixCharges" HeaderText="Fix Charges" />--%>
                    <asp:BoundField DataField="fsAreatype" HeaderText="Rural/Urban" />
                    <asp:BoundField DataField="fnNetTotal" HeaderText="Net Amout" />
                </Columns>
            </asp:GridView>
           
        </div>
    </div>
  
    <style>
        .hide-calendar .ui-datepicker-calendar
        {
            display: none;
        }
    </style>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        function validatealphanumeric(key) {
            var keycode = (key.which) ? key.which : key.keyCode
            if (!(keycode == 8 || keycode == 46) && (keycode < 48 || keycode > 57) || (keycode < 97 && keycode > 122)) {
                return false;
            }
            else {
                return true;
            }
        }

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
            if ($(".startdate").is(":visible") && $(".EndDate").is(":visible")) {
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
                else if (parseInt(splitstartdate[2].toString()) < parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                    status = true;
                  //  $('#dvloading').show();
                }
                else if (parseInt(splitstartdate[0].toString()) <= parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) <= parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
                    status = true;
                   // $('#dvloading').show();
                }
                else {
                    alert('From Date should be less then ToDate');
                }
                return status;
            }
            else {
                status = true;
              
            }
        }






        $(document).ready(function () {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            //$(".datepicker").datepicker({ dateFormat: 'dd/mm/yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            $(".datepicker").datepicker({ beforeShow: function (input, inst) {
                $('#ui-datepicker-div')[$(input).is('[data-calendar="false"]') ? 'addClass' : 'removeClass']('hide-calendar');
            }, changeMonth: true,
                changeYear: true,
                showButtonPanel: true,
                dateFormat: 'MM yy'
            }).focus(function () {
                var thisCalendar = $(this);
                $('.ui-datepicker-calendar').detach();
                $('.ui-datepicker-close').click(function () {
                    var month = $("#ui-datepicker-div .ui-datepicker-month :selected").val();
                    var year = $("#ui-datepicker-div .ui-datepicker-year :selected").val();
                    thisCalendar.datepicker('setDate', new Date(year, month, 1));
                    $("#hdnMonth").val(parseInt($("#ui-datepicker-div .ui-datepicker-month :selected").val()) + 1);
                    $("#hdnYear").val(parseInt($("#ui-datepicker-div .ui-datepicker-year :selected").val()));
                });
            });


            $("#btnShowReport").click(function () {

                if ($("#ddDistrict").val() == 0) {
                    alert("Please Select Circle");
                    return false;
                }
                else {

                    return true;
                }

            });

            $(".datepicker").keypress(function (e) {
                return false;
            });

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

        function ShowLoader() {
            var status = true;
            if ($('#txtStartDate').val() == "") {
                alert('Please select month.');
                $('#txtStartDate').focus();
                status = false;
            }
            else {
               // $('#dvloading').show();
                status = true;
            }
            return status;
        }

        function HideLoader() {
            alert("File Created Successfully");
            $("#dvloading").hide();
        }

    </script>
</asp:Content>
