<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.master" AutoEventWireup="true"
    CodeFile="VerifyDocument.aspx.cs" Inherits="VerifyDocument" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script type="text/javascript" src="js/jquery.js"></script>
    <script type="text/javascript" src="js/jquery.lightbox-0.5.js"></script>
    <link rel="stylesheet" type="text/css" href="css/jquery.lightbox-0.5.css" media="screen" />
    <script type="text/javascript">
        $(function () {
            $('#ContentPlaceHolder1_rptVerify a').lightBox();
        });
    </script>
    <style type="text/css">
        /* jQuery lightBox plugin - Gallery style */
        #gallery
        {
            background-color: #444;
            padding: 10px;
            width: 520px;
        }
        #gallery ul
        {
            list-style: none;
        }
        #gallery ul li
        {
            display: inline;
        }
        #gallery ul img
        {
            border: 5px solid #3e3e3e;
            border-width: 5px 5px 20px;
        }
        #gallery ul a:hover img
        {
            border: 5px solid #fff;
            border-width: 5px 5px 20px;
            color: #fff;
        }
        #gallery ul a:hover
        {
            color: #fff;
        }
    </style>
    <h1>
        Verify Document
    </h1>
    <div>
        <asp:DataList ID="rptVerify" runat="server" RepeatDirection="Horizontal" RepeatColumns="3">
            <ItemTemplate>
                <a href="<%# Eval("Filepath").ToString().TrimStart('/') %>">
                    <img src='<%# Eval("Filepath").ToString().TrimStart('/') %>' alt="" width="200" height="200" />
                </a>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>
