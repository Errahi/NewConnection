<%@ Page Title="" Language="C#" MasterPageFile="~/ReportMaster.master" AutoEventWireup="true"
    CodeFile="TopDefaulterList.aspx.cs" Inherits="TopDefaulterList" %>

<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <at:SessionKeepAlive ID="SessionKeepAlive1" runat="server" />
    <style type="text/css">
        /* For Report Viewer Full Page Rendering*/
        div#content
        {
            width: 100%;
        }
        div#content span div table
        {
            width: 100%;
        }
        div#content span div table tr
        {
            width: 100% !important;
        }
        div#content span div table tr:nth-child(2)
        {
            width: 100% !important;
        }
        div#content span div table td[id*='oReportCell'] table
        {
            width: 100% !important;
        }
    </style>
    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <asp:Label ID="lblTile" Text="Top 100 & 10 Defaulter Report" runat="server"></asp:Label>
        </div>
        <div class="space-6">
        </div>
        <div class="alert alert-block alert-success">
            <div id="DivMain" class="row-fluid">
                <table id="tblFilter" width="1100px">
                    <tr>
                        <td>
                            <span class="LabelClass">Circle</span>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlCircle" ClientIDMode="Static" runat="server" OnSelectedIndexChanged="ddlCircle_SelectedIndexChanged"
                                AutoPostBack="true" Width="90px" CssClass="combo">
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
                            <asp:DropDownList ID="ddlType" runat="server" ClientIDMode="Static">
                                <asp:ListItem Value="1">Top 100</asp:ListItem>
                                <asp:ListItem Value="2">Top 10</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>
                            Category
                        </td>
                        <td>
                            <asp:DropDownList runat="server" ID="ddlCategory" ClientIDMode="Static">
                             <asp:ListItem Value="0">All</asp:ListItem>
                                <asp:ListItem Value="1">DS</asp:ListItem>
                                <asp:ListItem Value="2">NDS</asp:ListItem>
                                <asp:ListItem Value="3">AP</asp:ListItem>
                                <asp:ListItem Value="4">LT</asp:ListItem>
                                <asp:ListItem Value="5">WW/SL</asp:ListItem>
                                <asp:ListItem Value="6">HT</asp:ListItem>
                                <asp:ListItem Value="9">Temp</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                       
                        <td>
                            <asp:Button ID="btnShowReport" runat="server" CssClass="btn btn-success showreport pull-right"
                                Text="Show Report" OnClick="btnShowReport_Click" ClientIDMode="Static" Width="100px" />&nbsp;&nbsp;
                        </td>
                    </tr>
                </table>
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
                <asp:GridView ID="grdDefaulter" runat="server" AutoGenerateColumns="false" Width="100%"
                    ShowHeaderWhenEmpty="true" EmptyDataText="No records Found to Display!" HeaderStyle-HorizontalAlign="Center"
                    EmptyDataRowStyle-HorizontalAlign="Center" EmptyDataRowStyle-Font-Bold="true"
                    BorderColor="Tan" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical">
                    <HeaderStyle BackColor="#438EB9" ForeColor="white" />
                    <AlternatingRowStyle BackColor="LightGoldenrodYellow" />
                    <Columns>
                        <asp:BoundField HeaderText="SDCODE" DataField="SDCODE" />
                        <asp:BoundField HeaderText="LEDCODE" DataField="LedCode" />
                        <asp:BoundField HeaderText="ACCOUNT NO" DataField="AccountNo" />
                        <asp:BoundField HeaderText="NAME" DataField="Name" />
                        <asp:BoundField HeaderText="DATE OF ISSUE " DataField="DateOfIssue" DataFormatString="{0:dd-MMM-yyyy}" />
                        <asp:BoundField HeaderText="ADDRESS" DataField="Address" />
                        <asp:BoundField HeaderText="CONN LOAD" DataField="Connload" />
                        <asp:BoundField HeaderText="ARREAR AMOUNT" DataField="ArrerAmount" />
                        <asp:BoundField HeaderText="CURRENT TOTAL" DataField="CurrentTotal" />
                        <asp:BoundField HeaderText="TOTAL" DataField="Total" />
                        <asp:BoundField HeaderText="METER STATUS" DataField="MeterStatus" />
                        <asp:BoundField HeaderText="Category" DataField="Category" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
        <div id="divAbstractReport" visible="false" runat="server">
        <div>
        <asp:Button ID="btnExportTopTen" runat="server" CssClass="btn btn-success showreport pull-right" Text="Export To Excel" 
                ClientIDMode="Static" Width="100px" onclick="btnExportTopTen_Click" />
        </div>
        <div style="clear:both;margin-bottom:10px;margin-right:10px;"></div>

            <asp:GridView ID="grdAbstractReport" runat="server" AutoGenerateColumns="false" Width="100%"
                ShowHeaderWhenEmpty="true" EmptyDataText="No records Found to Display!" HeaderStyle-HorizontalAlign="Center"
                EmptyDataRowStyle-HorizontalAlign="Center" EmptyDataRowStyle-Font-Bold="true"
                BorderColor="Tan" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical">
                <HeaderStyle BackColor="#438EB9" ForeColor="white" />
                <AlternatingRowStyle BackColor="LightGoldenrodYellow" />
                <Columns>
                    <asp:BoundField HeaderText="SDCODE" DataField="SDCODE" />
                    <asp:BoundField HeaderText="Count" DataField="Count" />
                    <asp:BoundField HeaderText="ARREAR AMOUNT" DataField="ArrerAmount" />
                    <asp:BoundField HeaderText="CURRENT TOTAL" DataField="CurrentTotal" />
                    <asp:BoundField HeaderText="TOTAL" DataField="Total" />
                    <asp:BoundField HeaderText="Category" DataField="Category" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
    <!-- Date Picker js -->
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
   <script type="text/javascript">
       $(document).ready(function () {

           $("#btnShowReport").click(function () {
               var status = false;
               if ($("#ddlType").val() == "2" && $("#ddlCategory").val() == "0") {
                   alert("Please Select Category");
                   status = false;
               }
               else {
                   status = true;
               }
               return status;
           });
       });
           
    </script>
</asp:Content>
