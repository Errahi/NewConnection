<%@ Page Language="C#" AutoEventWireup="true" CodeFile="testpayDisconnectedConsumers.aspx.cs" Inherits="testpayDisconnectedConsumers" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form runat="server" name="frm1" method="post" >
        <div>
            <input type='hidden' name='txtCustomerID' value='1073234' />

            <input type='hidden' name='txtTxnAmount' value='2400.30' />

            <input type='hidden' name=' txtAdditionalInfo1' value='Identity of Merchant website with Billdesk ' />

            <input type='hidden' name=' txtAdditionalInfo2' value='USD' />

            <input type='hidden' name=' txtAdditionalInfo3' value='Kerala Backwaters' />

            <input type='hidden' name=' txtAdditionalInfo4' value='25-Sep-08' />

            <input type='hidden' name=' txtAdditionalInfo5' value='28-Sep-08' />

            <input type='hidden' name=' txtAdditionalInfo6' value='2' />

            <input type='hidden' name=' txtAdditionalInfo7' value='1' />
             <asp:HiddenField ID="REGNO" runat="server" Value="" />
            <input type='hidden' name='RU' value='https://payment.merchant.com' />
           <asp:Button runat="server" Text="pay" ID="btn" OnClick="btn_Click" />
            <asp:HiddenField runat="server" ID="hdn" />
        </div>
    </form>
</body>
</html>
