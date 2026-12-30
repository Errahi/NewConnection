<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ATCLossReportBySubdivision.aspx.cs" Inherits="ATCLossReportBySubdivision" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
       <asp:GridView ID="grdDefaulterListReport" runat="server" AutoGenerateColumns="false" CellPadding="4" onrowdatabound="grdDefaulterListReport_RowDataBound"
                ForeColor="#333333" GridLines="None" Width="100%" ShowHeader="true" ShowFooter="True">
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <EditRowStyle BackColor="#999999" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                <Columns>
                    <asp:BoundField DataField="FeederCode" HeaderText="Feeder Code" FooterText="Total" />
                    <asp:BoundField DataField="UR" HeaderText="Unit Received (In LU)" />
                    <asp:BoundField DataField="UB" HeaderText="Unit Billed (In LU)" />
                    <asp:BoundField DataField="UL" HeaderText="Unit Lost (In LU)" />
                    <asp:BoundField DataField="DistribuLose" HeaderText="% Lossess" />
                    <asp:BoundField DataField="ASS" HeaderText="Revenue Assessed (In Lakhs)" />
                    <asp:BoundField DataField="RL" HeaderText="Revenue Realised(In Lakhs)" />
                    <asp:BoundField DataField="CollectionEff" HeaderText="% Collection Efficiency" />
                    <asp:BoundField DataField="BillingEff" HeaderText="% AT & C Lossess" />

                    <asp:BoundField DataField="Assessment ROR On Unit Received" HeaderText="Assessment ROR On Unit Received" />
                    <asp:BoundField DataField="Realization ROR on Unit Received" HeaderText="Realization ROR on Unit Received" />
                    <asp:BoundField DataField="Assessment ROR On Unit Billed" HeaderText="Assessment ROR On Unit Billed" />
                    <asp:BoundField DataField="Realization ROR on Unit Billed" HeaderText="Realization ROR on Unit Billed" />                    
                </Columns>
            </asp:GridView>
    </div>
    </form>
</body>
</html>
