<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="BillConspSearch.aspx.cs" Inherits="BillConspSearch" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnUserCode" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>
    <!--/.page-header-->
    <div class="row-fluid">
        <!--PAGE CONTENT BEGINS HERE-->
        <div style="height: 70px;" class="alert alert-block alert-success">
            <div class="row-fluid">
                <div class="span12">
                    <div class="span1">
                        <!-------------------------Circle DropDown ---------------------------------->
                        <label style="display: none;" id="lblddlCircle" class="inline visible-circle">
                            <span class="lbl">Circle: </span>
                        </label>
                    </div>
                    <div class="span2">
                        <asp:DropDownList ID="ddlCircle" onchange="return BindDivisionByCircleID();" ClientIDMode="Static"
                            Style="width: 130px; margin: 0 !important;" runat="server">
                        </asp:DropDownList>
                    </div>
                    <div class="span1">
                        <!------------------------Division DropDown List----------------------------------->
                        <label style="display: none;" id="lblddlDivision" class="inline visible-circle">
                            <span class="lbl">Division: </span>
                        </label>
                    </div>
                    <div class="span3">
                        <asp:DropDownList ID="ddlDivision" onchange="return BindSubDivisionByDivisionID();"
                            ClientIDMode="Static" Style="width: 150px; margin: 0 !important;" runat="server">
                        </asp:DropDownList>
                    </div>
                    <div class="span2">
                        <!------------------------------Sub Division DropDown List-------------------------------------->
                        <label id="lblddlSubDivision" class="inline visible-circle">
                            <span class="lbl">Sub Division: </span>
                        </label>
                    </div>
                    <div class=" span3">
                        <asp:DropDownList ID="ddlSubDivision" ClientIDMode="Static" Style="width: 150px;
                            margin: 0 !important;" runat="server">
                        </asp:DropDownList>
                        <!------------------------------Cycle DropDown List-------------------------------------->
                    </div>
                </div>
            </div>
            <div class="space-6">
            </div>
            <div class="row-fluid">
                <div class="span12">
                    <div class="span1">
                        <label id="LabelCycle" class="inline visible-circle">
                            <span class="lbl">Cycle: </span>
                        </label>
                    </div>
                    <div class="span2">
                        <asp:DropDownList ID="ddlCycle" ClientIDMode="Static" Style="width: 120px; margin: 0 !important;"
                            runat="server">
                            <asp:ListItem Text="Current Cycle" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Previous Cycle" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Last Previous Cycle" Value="3"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="span1">
                        <!------------------------------Group DropDown List-------------------------------------->
                        <label id="Label1" class="inline visible-circle">
                            <span class="lbl">Group: </span>
                        </label>
                    </div>
                    <div class="span3">
                        <asp:DropDownList ID="ddlGroupMain" ClientIDMode="Static" Style="width: 150px; margin: 0 !important;"
                            runat="server">
                            <asp:ListItem Value="0" Text="All"></asp:ListItem>
                            <asp:ListItem Value="101" Text="1"></asp:ListItem>
                            <asp:ListItem Value="102" Text="2"></asp:ListItem>
                            <asp:ListItem Value="103" Text="3"></asp:ListItem>
                            <asp:ListItem Value="104" Text="4"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="span2">
                        <!------------------------------Category DropDown List-------------------------------------->
                        <label id="Label2" class="inline visible-circle">
                            <span class="lbl">Category: </span>
                        </label>
                    </div>
                    <div class="span2">
                        <asp:DropDownList ID="ddlCategoryMain" ClientIDMode="Static" Style="width: 130px;
                            margin: 0 !important;" runat="server">
                            <asp:ListItem Text="All" Value="0"></asp:ListItem>
                            <asp:ListItem Text="DS" Value="1"></asp:ListItem>
                            <asp:ListItem Text="NDS" Value="2"></asp:ListItem>
                            <asp:ListItem Text="AP" Value="3"></asp:ListItem>
                            <asp:ListItem Text="LT" Value="4"></asp:ListItem>
                            <asp:ListItem Text="WW/SL" Value="5"></asp:ListItem>
                            <asp:ListItem Text="HT" Value="6"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="pull-right span2">
                        <!------------------------------------------------------------------------>
                        <a id="btnViewDetail" onclick="BindDefaulterList()" class="btn btn-danger no-radius icon-share-alt hidden-phone">
                            View</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="space-6">
        </div>
        <div class="hr hr32 hr-dotted">
        </div>
        <div class="row-fluid">
            <div class="span12">
                <div class="widget-box" id="recent-box">
                    <div class="widget-header">
                        <h4 class="lighter smaller">
                            <i class="icon-rss orange"></i>Meter Consumption List
                        </h4>
                        <%-- <div class="widget-toolbar no-border">
                            <a style="width: 30px;" onclick="SettingPopup()" class="btn btn-mini btn-warning"><i
                                class="icon-cog"></i></a>
                        </div>--%>
                        <div class="widget-toolbar no-border">
                            <ul class="nav nav-tabs" id="recent-tab">
                                <li class="active"><a data-toggle="tab" onclick="BindDefaulterList(1)" href="#task-tab">
                                    0-100</a> </li>
                                <li><a data-toggle="tab" onclick="BindDefaulterList(2)" href="#member-tab">100-200</a>
                                </li>
                                <li><a data-toggle="tab" onclick="BindDefaulterList(3)" href="#comment-tab">200-300</a>
                                </li>
                                <li><a data-toggle="tab" onclick="BindDefaulterList(4)" href="#comment-tab">300-400</a>
                                </li>
                            </ul>
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="widget-main padding-4">
                            <div class="tab-content padding-8">
                                <div id="task-tab" class="tab-pane active">
                                    <table style="display: none;" id="sortablelist" class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="8%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <%--<th width="19%">
                                                    <i class="icon-caret-right blue"></i>Bill Amount
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Paid Date
                                                </th>--%>
                                            </tr>
                                        </thead>
                                        <tbody id="DefaulterDt">
                                        </tbody>
                                    </table>
                                    <%--  <div class="hr hr-double hr8">
                                    </div>--%>
                                </div>
                                <div id="member-tab" class="tab-pane">
                                    <table class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="8%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <%--<th width="19%">
                                                    <i class="icon-caret-right blue"></i>Bill Amount
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Paid Date
                                                </th>--%>
                                            </tr>
                                        </thead>
                                        <tbody id="DefaulterDtAP">
                                        </tbody>
                                    </table>
                                    <%-- <div class="hr hr-double hr8">
                                    </div>--%>
                                </div>
                                <!--member-tab-->
                                <div id="comment-tab" class="tab-pane">
                                    <table class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="8%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <%--<th width="19%">
                                                    <i class="icon-caret-right blue"></i>Bill Amount
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Paid Date
                                                </th>--%>
                                            </tr>
                                        </thead>
                                        <tbody id="DefaulterDtLT">
                                        </tbody>
                                    </table>
                                    <%--  <div class="hr hr-double hr8">
                                    </div>--%>
                                </div>
                                <div id="member-tab" class="tab-pane">
                                    <table class="table table-bordered table-striped">
                                        <thead>
                                            <tr>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="8%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <th width="7%">
                                                    <i class="icon-caret-right blue"></i>Ledger
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Category
                                                </th>
                                                <th width="9%">
                                                    <i class="icon-caret-right blue"></i>Consumers
                                                </th>
                                                <th width="8%" class="hidden-phone">
                                                    <i class="icon-caret-right blue"></i>Units
                                                </th>
                                                <%--<th width="19%">
                                                    <i class="icon-caret-right blue"></i>Bill Amount
                                                </th>
                                                <th width="25%">
                                                    <i class="icon-caret-right blue"></i>Paid Date
                                                </th>--%>
                                            </tr>
                                        </thead>
                                        <tbody id="DefaulterDtSL">
                                        </tbody>
                                    </table>
                                    <%--  <div class="hr hr-double hr8">
                                    </div>--%>
                                </div>
                                <%-- <div class="hr hr-double hr8">
                                </div>--%>
                            </div>
                        </div>
                        <!--/widget-main-->
                    </div>
                    <!--/widget-body-->
                </div>
                <!--/widget-box-->
            </div>
            <!--/span-->
            <!--/row-->
            <!--PAGE CONTENT ENDS HERE-->
        </div>
        <!-- Meter Wise Detail -->
        <div id="myModal" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
            aria-hidden="true">
            <div class="modal-header">
                <button type="button" style="color: Red;" class="btn btn-minier btn-danger pull-right"
                    data-dismiss="modal" aria-hidden="true">
                    ×</button>
                <h4 id="myModalLabel" class="smaller white" style="text-align: left;">
                    <i class="icon-edit"></i><span style="color: #fff;">Consumer Detail</span>
                </h4>
            </div>
            <div class="modal-body">
                <table style="width: 100%">
                    <tr>
                        <td align="right" colspan="10">
                            &nbsp;&nbsp;
                            <button id="btnExport" onclick="return tableToExcel();" class="btn btn-small btn-success no-radius"
                                type="button">
                                <i class="icon-share-alt"></i><span class="hidden-phone">Export</span>
                            </button>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="10">
                            <div id="dvBillingLoader" style="display: none; margin-top: 5px; margin-left: 94px;">
                                <img id="img1" style="margin-left: 350px;" src="bootstrap/img/Excloading.png" />
                                <strong>loading....</strong>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="10" id="tblModalDetail">
                            <table id="tblNewMerterDt" class="table table-bordered table-striped">
                                <thead>
                                    <tr>
                                        <th>
                                            Sr. No.
                                        </th>
                                        <th>
                                            Rec Key.
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Address
                                        </th>
                                        <th>
                                            Load
                                        </th>
                                        <th>
                                            Amount
                                        </th>
                                        <th>
                                            Units
                                        </th>
                                        <th>
                                            Meter No
                                        </th>
                                        <th>
                                            M.F
                                        </th>
                                        <th>
                                            Status
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="tbbodyNewMeter">
                                </tbody>
                            </table>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <!---------SHow Bill Details----------------------------------->
        <%--<div id="dvConsumerBillDetail" class="modal hide fade" tabindex="-1" role="dialog"
            aria-labelledby="myModalLabel" aria-hidden="true">
            <div class="modal-header">
                <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal"
                    aria-hidden="true">
                    ×</button>
                <h3 id="H9">
                    <span style="color: #fff;">Bill Details</span>
                </h3>
            </div>
            <div id="Div1" style="display: none; margin-left: 110px; margin-bottom: 10px; margin-top: 85px;
                position: absolute; z-index: 50px;">
                <img id="img7" style="margin-left: 350px;" src="bootstrap/img/loading.png" />
                <strong>Loading....</strong>
            </div>
            <div class="modal-body" style="height: 490px;">
                <div class="widget-toolbar no-border">
                    <ul id="NavigationBar" class="nav nav-tabs">
                        <li class="active"><a id="lnkBillingDetail" onclick="return ShowConsumerDetailByTab(this);"
                            href="#Billing-Tab" data-toggle="tab">Billing Detail</a> </li>
                        <li class="" style="display: none;"><a id="lnkAmountDetail" onclick="return ShowConsumerDetailByTab(this);"
                            href="#Amount-tab" data-toggle="tab">Amount Detail</a> </li>
                    </ul>
                </div>
                <div id="dvConsumerBillGraphDetail" style="margin-top: 10px;">
                    <div id="dvHeaderDetail">
                    </div>
                    <div style="margin-top: 50px;">
                        <iframe id="frameBillDetail" height="500px" width="717px" style="margin-left: 105px;
                            border: none;"></iframe>
                    </div>
                </div>
                <div id="dvOtherDetail" style="margin-top: 30px; display: none;">
                    <div id="dvAmountPaid">
                    </div>
                </div>
            </div>
        </div>--%>
        <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
        <script src="Scripts/Dashboard/BillConspBind.js" type="text/javascript"></script>
        <script type="text/javascript">
            // Toggle SideBar Menu
            function ToggleSlow(data) {
                $(data).next().toggle('fast');
            }
        </script>
    </div>
</asp:Content>
