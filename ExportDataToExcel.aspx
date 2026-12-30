<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ExportDataToExcel.aspx.cs" Inherits="ExportDataToExcel" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <asp:GridView runat="server" ID="GridView_Result"  AutoGenerateColumns="false">
    <columns>
    <asp:BoundField HeaderText="Subdivision" DataField="fsSubDivName" />
    <asp:BoundField HeaderText="Account No" DataField="fsRecKey" />
    <asp:BoundField HeaderText="Name" DataField="fsName" />
    <asp:BoundField HeaderText="Address" DataField="fsAddress" />
    <asp:BoundField HeaderText="Connection Load" DataField="fnConnLoad" />
    <asp:BoundField HeaderText="Area Type" DataField="fsAreaType" />
    <asp:BoundField HeaderText="Tariff" DataField="fanTarDesc" />
    <asp:BoundField HeaderText="Month Of Defect" DataField="Month" />
    <asp:BoundField HeaderText="Date Of Defect" DataField="fdDateOfDEFECT" />
   
    </columns>
    </asp:GridView>
    </div>
    </form>
</body>
</html>
