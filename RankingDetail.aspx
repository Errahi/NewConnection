<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="RankingDetail.aspx.cs" Inherits="RankingDetail" %>

<asp:Content ID="CntPageContent" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <span id="lblTile">HT Connection Ranking</span>
        </div>
        <div class="space-6">
        </div>
        <div style="height: 103px;" class="alert alert-block alert-success">
            <table id="tblFilter" class="row-fluid">
                <tr>
                    <td>
                        <span class="LabelClass" style="vertical-align: top;">From Date</span>
                    </td>
                    <td>
                        <asp:TextBox ID="txtStartDate" Width="100px" ClientIDMode="Static" CssClass="datepicker startdate nav-search-input"
                            runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <span style="vertical-align: top;" class="LabelClass">To Date</span>
                    </td>
                    <td>
                        <asp:TextBox ID="txtEndDate" Width="100px" ClientIDMode="Static" CssClass="datepicker EndDate nav-search-input"
                            runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <span style="vertical-align: top;" class="LabelClass">Filter</span>
                    </td>
                    <td>
                        <select id="ddlFilterBy" style="width: 210px;">
                            <option value="0">--- Select some option ---</option>
                            <%--<option value="1">Circle Wise</option>
                            <option value="2">Division Wise</option>--%>
                            <option value="3">Sub Division Wise</option>
                        </select>
                    </td>
                    <td>
                        <input type="button" id="btnRankingDetail" class="btn btn-success" value="Show Ranking"
                            style="width: 117px;" onclick="return CheckValidation();" />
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
            <div id="dvRankingDetail" style="overflow-y: scroll; height: 900px;">
            </div>
        </div>
    </div>
    <div id="dvHiddenValues">
    </div>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/RankingDetail.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
   
</asp:Content>
