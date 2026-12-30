<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="ExportReport.aspx.cs" Inherits="ExportReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <link href="bootstrap/css/dataTable.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.8.3.min.js" type="text/javascript"></script>
    <script src="Scripts/jquery.dataTables.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        jQuery(function ($) {
            $('#tblExportReport').DataTable({
                "sPaginationType": "full_numbers",
                "bPaginate": true,
                "bLengthChange": true,
                "bFilter": true,
                "bSort": false,
                "bInfo": true
            });
        });
    </script>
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
    <div class="row-fluid" style="height: 500px;">
        <div class="widget-box transparent">
            <div class="widget-header widget-header-flat">
                <h5>
                    <i class="icon-signal"></i>Export Report
                </h5>
                <div class="widget-toolbar">
                </div>
                <div id="dvExportReport" style="width: 100%; margin-top: 30px;">
                    <table id="tblExportReport" border="0" cellpadding="0" cellspacing="0" class="pretty">
                        <thead>
                            <tr>
                                <th>
                                    Sr. No.
                                </th>
                                <th>
                                    Agency Name
                                </th>
                                <th>
                                    Export Date
                                </th>
                                <th>
                                    Group
                                </th>
                                <th>
                                    Cycle
                                </th>
                                <th>
                                    Category
                                </th>
                                <th>
                                    Division
                                </th>
                                <th>
                                    SubDivision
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
</asp:Content>
