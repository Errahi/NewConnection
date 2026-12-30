<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ReportPending.aspx.cs" Inherits="ReportPending" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
       <div>
            <asp:TextBox ID="txtFromDate" runat="server" placeholder="dd/MM/yyyy"></asp:TextBox>
            <asp:TextBox ID="txtToDate" runat="server" placeholder="dd/MM/yyyy"></asp:TextBox>
           <asp:Button ID="btnsubmit" runat="server" Text="submit" OnClick="btnsubmit_Click" />
           <asp:Button ID="btnexportexcel" runat="server" Text="Export" OnClick="btnexportexcel_Click" />
        </div>
        <div>
            <asp:GridView ID="grdView" runat="server">
                <%--<Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>
                           
                             <asp:Label ID="lblcirclrname1" runat="server">Circle Name</asp:Label>
                           <asp:Label ID="lblcirclrcode1" runat="server">Circle Code</asp:Label>
                           <asp:Label ID="lblfirstdate1" runat="server">firstDate Of FromDate</asp:Label>
                           <asp:Label ID="lblfirstdatefrom1" runat="server">Pending AsOn FirstDate Of FromDate</asp:Label>
                           <asp:Label ID="lbltotalapp1" runat="server">Total Applications Received After FirstDate Of FromDate</asp:Label>
                           <asp:Label ID="lbltotalpending1" runat="server">Total Pending</asp:Label>
                           <asp:Label ID="lblpendingwith301" runat="server">Pending Within 30Days</asp:Label>
                           <asp:Label ID="lblpendingoutside301" runat="server">Pending Outside 30Days</asp:Label>
                           <asp:Label ID="lblpendingconn1" runat="server">Pending Connection Initial Payment</asp:Label>
                        </HeaderTemplate>
                       <ItemTemplate>
                           <asp:Label ID="lblcirclrname" runat="server"><%#Eval("fsCircleName") %></asp:Label>
                           <asp:Label ID="lblcirclrcode" runat="server"><%#Eval("CircleCode") %></asp:Label>
                           <asp:Label ID="lblfirstdate" runat="server"><%#Eval("firstDateOfFromDate") %></asp:Label>
                           <asp:Label ID="lblfirstdatefrom" runat="server"><%#Eval("PendingAsOnFirstDateOfFromDate") %></asp:Label>
                           <asp:Label ID="lbltotalapp" runat="server"><%#Eval("TotalApplicationsReceivedAfterFirstDateOfFromDate") %></asp:Label>
                           <asp:Label ID="lbltotalpending" runat="server"><%#Eval("TotalPending") %></asp:Label>
                           <asp:Label ID="lblpendingwith30" runat="server"><%#Eval("PendingWithin30Days") %></asp:Label>
                           <asp:Label ID="lblpendingoutside30" runat="server"><%#Eval("PendingOutside30Days") %></asp:Label>
                           <asp:Label ID="lblpendingconn" runat="server"><%#Eval("PendingConnectionInitialPayment") %></asp:Label>
                       </ItemTemplate>
                    </asp:TemplateField>
                </Columns>--%>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
