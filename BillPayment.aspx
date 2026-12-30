<%@ Page Title="" Language="C#" MasterPageFile="~/ReportMaster.master" AutoEventWireup="true" CodeFile="BillPayment.aspx.cs" Inherits="BillPayment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
  <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdAgency" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>
    <!--/.page-header-->
    <div class="row-fluid">
        <!--PAGE CONTENT BEGINS HERE-->
        <div style="text-align: center; padding-bottom: 7px; padding-top: 2px;" class="alert-block alert-Msg">
            <span id="lblTile">Upload File</span>
        </div>
         <div id="dvdocLoader" style="display: none; margin-left: 110px; margin-bottom: 10px;
                margin-top: 102px; position: absolute;">
                <img id="imgloader" style="margin-left: 350px;" src="bootstrap/img/loading.gif" />
                <strong>Uploading....</strong>
            </div>
        <div class="">
            <div class="">
                <table align="center" class="alert alert-block alert-success table" style="margin-top: 10px;
                    width: 100%; font-family: Arial, Verdana, Sans-Serif; font-size: 13px; font-style: normal;
                    color: Black;">
                    <tr>
                        <td style="width:150px;">
                            <asp:Label ID="lblDistrict" runat="server" Text="Circle Office:" Font-Names="Verdana"
                                Width="100px"></asp:Label>
                        </td>
                        <td style="width:150px;" >
                            <asp:DropDownList ID="ddlCircle" ClientIDMode="Static" Style="width: 110px; margin: 0 !important;"
                                runat="server" OnSelectedIndexChanged="ddlCircle_SelectedIndexChanged" AutoPostBack="true">
                            </asp:DropDownList>
                        </td>       
                        <td>
                            <asp:Label ID="Label1" runat="server" Text="Sub Division:" Font-Names="Verdana" Width="100px"></asp:Label>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlSubDivision" ClientIDMode="Static" Style="width: 110px;
                                margin: 0 !important;" runat="server">
                            </asp:DropDownList>
                        </td>
                    
                    </tr>
                    <tr>
                               <td>
                               Bill Payment File:
                               </td>     
                        <td><asp:FileUpload runat="server" ID="fileUpload" ClientIDMode="Static" /></td>
                          <td align="left">
                                                    
                            <asp:Button ID="btnPaymentFile" ClientIDMode="Static" CssClass="btn btn-success showreport"
                                runat="server" Text="Upload Payment File" OnClientClick="return checkextenstion();" OnClick="btnPaymentFile_Click">
                            </asp:Button>
                        </td>                    
                      
                    </tr>
                </table>
            </div>
            <div class="clearfix"></div>
            <div style="margin-top:20px;">
             <center>  <strong><h3><asp:Label ID="lblMsg" style="color:Red;" runat="server"></asp:Label></h3> </strong></center>
            </div>
        </div>
        <script type="text/javascript">


            function Show() {
                $("#dvdocLoader").show();
            }

            function HideLoader() {
                alert("Data saved successfully");
                $("#dvdocLoader").hide();


            }

            function checkextenstion() {
                var filename = $("#fileUpload").val();
                var extension = filename.replace(/^.*\./, '');
                if (extension == filename) {
                    extension = '';
                } else {
                    extension = extension.toLowerCase();
                }

                switch (extension) {
                    case 'txt':
                        Show();
                        return true;
                    default:
                        alert('Please Select text File.');
                        return false;
                }
            }
        </script>
        <style type="text/css">
            .table th, .table td
            {
                border: none !important;
            }
        </style>
</asp:Content>

