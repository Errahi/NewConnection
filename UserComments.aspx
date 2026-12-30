<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="UserComments.aspx.cs" Inherits="UserComments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <link href="bootstrap/css/dataTable.css" rel="stylesheet" type="text/css" />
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
    <div class="row-fluid" style="height: 100px;">
        <div class="widget-box transparent">
            <div class="widget-header widget-header-flat">
                <h5>
                    <i class="icon-signal"></i>User Comments
                </h5>
                <div class="widget-toolbar">
                </div>
                <div style="width: 100%; margin-top: 30px;">
                    <table id="tblLoginDetail" border="0" cellpadding="0" cellspacing="0" class="pretty">
                        <thead>
                            <tr>
                                <th>
                                    Sr. No.
                                </th>
                                <th>
                                    Name
                                </th>
                                <th>
                                    Father Name
                                </th>
                                <th>
                                    Email ID
                                </th>
                                <th>
                                    Mobile Numer
                                </th>
                                <th>
                                    Date
                                </th>
                                <th>
                                    User Comments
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
    <!-- Instructions for Applicants -->
    <div id="dvUserComment" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
        aria-hidden="true">
        <div class="modal-header">
            <button type="button" class="btn btn-minier btn-danger pull-right" data-dismiss="modal" aria-hidden="true">
                ×</button>
            <h4 class="smaller white" style="text-align: left;">
                <i class="icon-list"></i><span style="color: White;">User Comment</span>
            </h4>
        </div>
        <div class="modal-body">
            <div id="dvComment" style="text-align: justify;">
                
            </div>
        </div>
    </div>
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="Scripts/jquery.dataTables.min.js" type="text/javascript"></script>
    <script src="Scripts/Dashboard/BindMenu.js" type="text/javascript"></script>
    <script type="text/javascript">
        jQuery(function ($) {
            $('#tblLoginDetail').DataTable({
                "sPaginationType": "full_numbers",
                "bPaginate": true,
                "bLengthChange": true,
                "bFilter": true,
                "bSort": false,
                "bInfo": true
            });
        });

        // Toggle SideBar Menu
        function ToggleSlow(data) {
            $(data).next().toggle('fast');
        }

        // Show User Comments
        function SeeUserComment(data) {
            var UserComment = $(data).parent().find('label.userComment').html();
            $('#dvComment').html(UserComment);
            $('#dvUserComment').modal('show');
        }
    </script>
</asp:Content>
