<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="AuditReport.aspx.cs" Inherits="AuditReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <%-- <link href="bootstrap/css/dataTable.css" rel="stylesheet" type="text/css" />--%>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div class="space-6">
    </div>
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnUserCode" ClientIDMode="Static" runat="server" />
    </div>
    <div class="row-fluid">
        <div style="text-align: center;" class="alert-block alert-Msg">
            <span id="lblTile">Audit Report</span>
        </div>
    </div>
    <div class="modal-body">
        <table id="tableFilter" class="table table-bordered table-condensed table-hover"
            style="width: 100%">
            <tr class="success">
                <td>
                    Circle :
                </td>
                <td>
                    <asp:DropDownList ID="ddlCircle" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlCircle_SelectedIndexChanged">
                    </asp:DropDownList>
                </td>
                <td>
                    Division :
                </td>
                <td>
                    <asp:DropDownList ID="ddlDivision" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    Filter By :
                </td>
                <td>
                    <asp:DropDownList ID="ddlFilteredBy" runat="server">
                        <asp:ListItem Value="0"> --- No Filter --- </asp:ListItem>
                        <asp:ListItem Value="7"> Not Login In 1 Week </asp:ListItem>
                        <asp:ListItem Value="14"> Not Login In 2 Week </asp:ListItem>
                        <asp:ListItem Value="30"> Not Login In 1 Month </asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr class="success">
                <td colspan="6">
                    <asp:Button CssClass="btn btn-small btn-danger no-radius pull-right" ID="btnSearch"
                        Text="Search" runat="server" OnClick="btnSearch_Click" />
                </td>
            </tr>
        </table>
    </div>
    <div class="row-fluid">
        <div class="widget-box transparent">
            <div class="widget-header widget-header-flat">
                <h5>
                    <i class="icon-signal"></i>Audit Report
                </h5>
                <div class="widget-toolbar">
                </div>
                <%--class="pretty"--%>
                <div style="width: 100%; margin-top: 30px; height: 500px; overflow-y: auto;">
                    <table id="tblLoginDetail" border="0" class="table table-bordered table-condensed table-hover"
                        style="height: 50px; overflow-y: auto;" cellpadding="0" cellspacing="0">
                        <thead>
                            <tr>
                                <th>
                                    Sr. No.
                                </th>
                                <th>
                                    User Name
                                </th>
                                <th>
                                    Last Login
                                </th>
                                <th>
                                    Office Type
                                </th>
                                <th>
                                    Name
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <%=strData %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <%-- <script src="Scripts/jquery.dataTables.min.js" type="text/javascript"></script>--%>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
    <script type="text/javascript">
        //        jQuery(function ($) {
        //            $('#tblLoginDetail').DataTable({
        //                "sPaginationType": "full_numbers",
        //                "bPaginate": true,
        //                "bLengthChange": true,
        //                "bFilter": true,
        //                "bSort": false,
        //                "bInfo": true,
        //                "order": [[ 3, "desc" ]],
        //                "iDisplayLength": 100,
        //                "aLengthMenu": [100,200,300,400,500]
        //            });
        //        });

        // Toggle SideBar Menu
        function ToggleSlow(data) {
            $(data).next().toggle('fast');
        }
    </script>
</asp:Content>
