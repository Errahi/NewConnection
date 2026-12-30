<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="SearchConsumer.aspx.cs" Inherits="SearchConsumer" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnUserCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleId" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionId" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionId" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>
    <!--/.page-header-->
    <div class="row-fluid">
        <!--PAGE CONTENT BEGINS HERE-->
        <div class="container-fluid">
            <div class="accordion-group" id="accordion2">
                <div class="accordion-heading">
                    <a style="text-decoration:none; margin-bottom:5px;margin-left:5px;margin-top:5px;" class="btn btn-small alert-success no-radius" id="lnkAccordion"><h5>Advanced Search</h5></a>
                    <div class="alert alert-block alert-success accordion-body" style="font-family:Arial Verdana Sans-Serif;color:Black;font-size:12px;height:auto;display:none;" id="collapseOne"> <div>
                            <table style="width: 100%"  >
                                <tr >
                                    <td style="vertical-align:top;" >
                                        <asp:Label ID="lblDistrict" runat="server" Text="Circle Office" Font-Names="Verdana" ></asp:Label>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:DropDownList ID="ddDistrict" ClientIDMode="Static" runat="server" Style="border: solid 1px gray"
                                            AutoUpdateAfterCallBack="True" OnSelectedIndexChanged="ddDistrict_SelectedIndexChanged"
                                            Width="170px" AutoPostBack="True" CssClass="combo">
                                        </asp:DropDownList>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblSubdivision" runat="server" CssClass="lbl" Text="Sub Division"></asp:Label>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:DropDownList ID="ddSubDivision" ClientIDMode="Static" runat="server" CssClass="combo" TabIndex="1" Width="147px" Style="border: solid 1px gray">
                                        <asp:ListItem Value="0" >-</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblGroup" runat="server" CssClass="lbl" Text="Group"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="ddGroup" ClientIDMode="Static" runat="server" Style="border: solid 1px gray"
                                            CssClass="combo" TabIndex="1" Width="144px">
                                            <asp:ListItem Text="-" Value="0"></asp:ListItem>
                                            <asp:ListItem Text="01" Value="101"></asp:ListItem>
                                            <asp:ListItem Text="02" Value="102"></asp:ListItem>
                                            <asp:ListItem Text="03" Value="103"></asp:ListItem>
                                            <asp:ListItem Text="04" Value="104"></asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblCycle" runat="server" CssClass="lbl" Text="Cycle"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="ddCycle" ClientIDMode="Static" Style="border: solid 1px gray"
                                            runat="server" CssClass="combo" TabIndex="1" Width="135px">
                                            <asp:ListItem Text="-" Value="0"></asp:ListItem>
                                            <asp:ListItem Text="1" Value="1"></asp:ListItem>
                                            <asp:ListItem Text="2" Value="2"></asp:ListItem>
                                            <asp:ListItem Text="3" Value="3"></asp:ListItem>
                                            <asp:ListItem Text="4" Value="4"></asp:ListItem>
                                            <asp:ListItem Text="5" Value="5"></asp:ListItem>
                                            <asp:ListItem Text="6" Value="6"></asp:ListItem>
                                            <asp:ListItem Text="7" Value="7"></asp:ListItem>
                                            <asp:ListItem Text="8" Value="8"></asp:ListItem>
                                            <asp:ListItem Text="9" Value="0"></asp:ListItem>
                                            <asp:ListItem Text="10" Value="10"></asp:ListItem>
                                            <asp:ListItem Text="11" Value="11"></asp:ListItem>
                                            <asp:ListItem Text="12" Value="12"></asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblBillCategory" runat="server" CssClass="lbl" Text="Bill Category"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="ddBillCategory" ClientIDMode="Static" Style="border: solid 1px gray"
                                            runat="server" CssClass="combo" TabIndex="1" Width="170px">
                                        </asp:DropDownList>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblledger" runat="server" CssClass="lbl" Text="Ledger"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtledger" ClientIDMode="Static" runat="server" CharAccept="Numeric"
                                            Width="136px" Style="border: solid 1px gray"></asp:TextBox>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblaccno" runat="server" CssClass="lbl" Text="Account No."></asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtaccno" Style="border: solid 1px gray" runat="server" characcept="Numeric"
                                            ClientIDMode="Static" MaxLength="4" Width="132px"></asp:TextBox>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblmobileno" runat="server" CssClass="lbl" Text="Mobile No."></asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtmob" runat="server" CharAccept="Numeric" Width="122px" ClientIDMode="Static"
                                            Style="border: solid 1px gray"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblConsumername" runat="server" CssClass="lbl" Text="Consumer Name"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtname" runat="server" Width="158px" ClientIDMode="Static" Style="border: solid 1px gray"></asp:TextBox>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblAddress" runat="server" CssClass="lbl" Text="Address"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtaddress" runat="server" Width="136px" ClientIDMode="Static" Style="border: solid 1px gray"></asp:TextBox>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblKNo"  runat="server" CssClass="lbl" Text="K.No."></asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtkno" runat="server" CharAccept="Numeric" ClientIDMode="Static"
                                            Width="135px" Style="border: solid 1px gray"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblBillStatus" runat="server" CssClass="lbl" Text="Bill Status"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="ddBillstatus" runat="server" ClientIDMode="Static" CssClass="combo"
                                            Height="28px" TabIndex="1" Width="175px">
                                        </asp:DropDownList>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblloadFrom" runat="server" CssClass="lbl" Text="Conn Load"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtloadFrom" runat="server" ClientIDMode="Static" CharAccept="Numeric"
                                            MaxLength="4" onkeydown="return  isNumeric2(event.keyCode,value);" Width="50px"
                                            Style="border: solid 1px gray"></asp:TextBox>
                                        To
                                        <asp:TextBox ID="txtloadTo" runat="server" ClientIDMode="Static" CharAccept="Numeric"
                                            MaxLength="4" onkeydown="return  isNumeric2(event.keyCode,value);" Width="50px"
                                            Style="border: solid 1px gray"></asp:TextBox>
                                    </td>
                                    <td style="vertical-align:top;">
                                        <asp:Label ID="lblCurrsop" runat="server" CssClass="lbl" Text="Curr. SOP"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtamountFrom" runat="server" ClientIDMode="Static" CharAccept="Numeric"
                                            MaxLength="4" onkeydown="return  isNumeric2(event.keyCode,value);" Width="50px"
                                            Style="border: solid 1px gray"></asp:TextBox>
                                        To
                                        <asp:TextBox ID="txtamountTo" runat="server" ClientIDMode="Static" CharAccept="Numeric"
                                            MaxLength="4" onkeydown="return  isNumeric2(event.keyCode,value);" Width="50px"
                                            Style="border: solid 1px gray"></asp:TextBox>
                                    </td>
                                     <td align="ri" >
                                        <button id="btnSearch" type="button" class="btn btn-small btn-danger no-radius" >
                                            <i class="icon-share-alt"></i><span class="hidden-phone">Search</span>
                                        </button>
                                    </td>
                                </tr>
                               
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div id="ShowContent" style="margin-top: 20px;">
            <div id="dvloader" style="display: none; margin-top: 2px; margin-left: 164px;">
                <img id="imgLoader" style="margin-left: 350px;" src="bootstrap/img/Excloading.png" />
                <strong>loading....</strong>
            </div>
            <div id="dvConsumerDetail" style="width: 100%; height: 500px; margin-top: 10px; overflow-y: auto;">
            </div>
        </div>
        <!---------SHow Bill Details----------------------------------->
        <div id="divBillDetails" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h3 id="H4">
                    <span style="color: #fff;">Bill Details</span>
                </h3>
            </div>
            <div class="modal-body">
                <div id="dvPopupLoader" style="display: none; margin-top: 2px; margin-bottom: 5px;
                    margin-left: 94px;">
                    <img id="img1" style="margin-left: 350px;" src="bootstrap/img/Excloading.png" />
                    <strong>loading....</strong>
                </div>
                <h4 style="text-align: center;" class="smaller lighter green">
                    <i class="icon-list alert-success"></i><span style="color: Green;">Bill Details</span>
                </h4>
                <table class="table table-bordered table-striped">
                    <thead>
                        <tr>
                            <th>
                                Cycle
                            </th>
                            <th>
                                Prev. Reading
                            </th>
                            <th>
                                Reading
                            </th>
                            <th>
                                Unit
                            </th>
                            <th>
                                Meter Status
                            </th>
                            <th>
                                Bill Status
                            </th>
                            <th>
                                Conn Load
                            </th>
                            <th>
                                Amount
                            </th>
                        </tr>
                    </thead>
                    <tbody id="tbbodydivBillDetails">
                    </tbody>
                </table>
                <div style="margin-top: 50px;">
                    <iframe id="frame" height="500px" width="717px" style="margin-left: 105px; border: none;">
                    </iframe>
                </div>
            </div>
            <div class="modal-footer">
                <a href="#" class="btn" data-dismiss="modal">Close</a>
            </div>
        </div>
    </div>
    <link href="bootstrap/css/table.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/ConsumerSearch.js" type="text/javascript"></script>
    
    <script type="text/javascript">
        $('#lnkAccordion').click(function () {
            $('#collapseOne').slideToggle("Fast");
        });

        function isNumeric2(keyCode, val) {
            return ((keyCode >= 48 && keyCode <= 57 || keyCode == 8 || keyCode == 13 || keyCode == 9 || keyCode == 37 || keyCode == 39 ||
            (keyCode >= 96 && keyCode <= 105)) || keyCode == 36 || keyCode == 35 || keyCode == 46 || keyCode == 8 || ((keyCode == 110 || keyCode == 190) && val.indexOf('.') == -1));
        }
        function isNumeric(keyCode) {
            return ((keyCode >= 48 && keyCode <= 57 || keyCode == 8 || keyCode == 13 || keyCode == 9 || keyCode == 37 || keyCode == 39 ||
            keyCode == 46 || (keyCode >= 96 && keyCode <= 105)) || keyCode == 36 || keyCode == 35 || keyCode == 46 || keyCode == 8);
        }
    </script>
</asp:Content>
