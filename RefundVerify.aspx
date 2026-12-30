<%@ Page Language="C#" AutoEventWireup="true"  CodeFile="RefundVerify.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        body
        {
            font-family: Arial;
            font-size: 10pt;
        }
        table
        {
            border: 1px solid #ccc;
            border-collapse: collapse;
            background-color: #fff;
        }
        table th
        {
            background-color: #B8DBFD;
            color: #333;
            font-weight: bold;
        }
        table th, table td
        {
            padding: 5px;
            border: 1px solid #ccc;
        }
        table, table table td
        {
            border: 0px solid #ccc;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
	<asp:Label ID="Label2" runat="server" Text=""></asp:Label>
	<asp:Label ID="Lblcount" runat="server" Text=""></asp:Label>
       <table>
	   <tr>
	   <td>
        Verify Pending Refund Cases
	    </td>
	   <td>
	    <asp:Button ID="btnchk2" runat="server" Text="Less than 6 months" OnClick="searchportal3" />&nbsp;&nbsp;&nbsp;&nbsp;
		<asp:Button ID="btnport" runat="server" Text="More than 6 Months" OnClick="searchportal" />&nbsp;&nbsp;&nbsp;&nbsp;
		<asp:Button ID="btnref2" runat="server" Text="Only AP Cases" OnClick="searchportal4" /> 
	     </td>
		<td>
		 <asp:Button ID="btnport1" runat="server" Text="Manual Refund Before 09 Sep 19" OnClick="searchportal2" />
	   </td>
	    </tr>
	  <%--
	  <tr>
	  <td>
        Verify Mannual ExcelSheet Refund
	    </td>
		<td>
		<asp:FileUpload ID="FileUpload1" runat="server" />
        <asp:Button ID="btnImport" runat="server" Text="Import" OnClick="ImportExcel" />&nbsp;&nbsp;&nbsp;&nbsp;
		<asp:Button ID="btnref" runat="server" Text="Initiate Refund" OnClick="RefundPrag" />&nbsp;&nbsp;&nbsp;&nbsp;
		<asp:Button ID="btnchk" runat="server" Text="Check Refund" OnClick="CheckRefundPrag" /> 
		
		 </td>
		<td>
		
		</td>
		</tr>--%>
		
	    <tr>
		<td>
        Verify Payment Received / Pending
	    </td>
		<td>
		<asp:FileUpload ID="FileUpload2" runat="server" />
		  <asp:Button ID="btnImport2" runat="server" Text="Import" OnClick="ImportExcel2" />&nbsp;
        <asp:Button ID="btnImport3" runat="server" Text="Verify Mismatch" OnClick="ValidatePayment" />&nbsp;
		 <asp:Button ID="btnImport4" runat="server" Text="Verify ALL" OnClick="ValidatePayment2" />&nbsp;
		 <asp:Button ID="btnImport5" runat="server" Text="Missing Payment" OnClick="ValidatePayment3" />
		</td>
		<td>
		<asp:Button ID="btnport22" runat="server" Text="Under Payment" OnClick="collectionMismatch1" />&nbsp;&nbsp;
		<asp:Button ID="btnport23" runat="server" Text="Over Payment" OnClick="collectionMismatch2" />&nbsp;&nbsp;
		<asp:Button ID="btnport2" runat="server" Text="Billdesk Payment Pending" OnClick="Billdeskpayment" />&nbsp;&nbsp;
		 <asp:Button ID="btnport3" runat="server" Text="CSC Payment Pending" OnClick="CSCpayment" />
		</td>
		 
	   </tr>
	  
		</table>
		</br>
		<asp:Button ID="btndown" runat="server" Text="Download" OnClick="ExportToExcel" /> 
		
		
		
		
		
        <hr />
         <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePartialRendering="true" />
         <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
         <ContentTemplate>
		 <asp:Label ID="lblresult" runat="server" Text=""></asp:Label>
		 </ContentTemplate>
        </asp:UpdatePanel>
		
		<div runat="server" id="d">
        <asp:GridView ID="GridView1" runat="server"  >
           
        <Columns>
      
		
		
		</Columns>
           
        </asp:GridView>
        </div>
    </div>
    </form>
	 <!-- <asp:BoundField DataField="Customer ID" HeaderText="Customer ID" SortExpression="Customer ID" > </asp:BoundField>
        <asp:BoundField DataField="Registration No" HeaderText="Registration No" SortExpression="Registration No" ></asp:BoundField>
        <asp:BoundField DataField="TXN ID" HeaderText="TXN ID" SortExpression="TXN ID" > </asp:BoundField>
        <asp:BoundField DataField="Actual Amount" HeaderText="Actual Amount" SortExpression="Actual Amount" ></asp:BoundField>
		<asp:BoundField DataField="Refund Amount" HeaderText="Refund Amount" SortExpression="Refund Amount" > </asp:BoundField>
        <asp:BoundField DataField="refid" HeaderText="refid" SortExpression="refid" ></asp:BoundField>
		<asp:BoundField DataField="Refund No" HeaderText="Refund No" SortExpression="Refund No" ><ItemStyle Width="160px" /></asp:BoundField>
       
		 
		<asp:BoundField DataField="API Response" HeaderText="API Response" SortExpression="API Response" ><ItemStyle Width="160px" />
		 </asp:BoundField>
        -->
</body>
</html>
