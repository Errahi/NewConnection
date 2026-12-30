<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Report.aspx.cs" Inherits="ViewReport" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
        <title>Income Tax Declaration - Dakshin Haryana Bijli Vitran Nigam</title>  
    <meta name="viewport" content="width=device-width, initial-scale=1"/> 
    <link rel="shortcut icon" href="\bootstrap\img\DHBVNLOGO.jpg" type="image/x-icon"/>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="assets/css/style.css" rel="stylesheet" />
      <meta name="viewport" content="width=device-width, initial-scale=1"/>
   <link rel="shortcut icon" href="\bootstrap\img\DHBVNLOGO.jpg" type="image/x-icon"/>
    <script src="assets/plugins/jquery-1.10.2.js"></script>
    <script src="assets/plugins/bootstrap/bootstrap.min.js"></script>
    <script src="assets/plugins/metisMenu/jquery.metisMenu.js"></script>  
      <link href="assets/plugins/bootstrap/bootstrap.css" rel="stylesheet" />
    <link href="assets/font-awesome/css/font-awesome.css" rel="stylesheet" />
    <link href="assets/plugins/pace/pace-theme-big-counter.css" rel="stylesheet" />
    <link href="assets/css/main-style.css" rel="stylesheet" />

 <style type="text/css">

     #file {
     
         background-color:#F00;
         padding-top:30px;
         height:100px;
         
         }

 </style>

</head>

<body class="body-Login-back" runat="server">

  <form  id="form1" runat="server" class="form-group" method="post">

 <div class="container">   

     <div class="header" style="border:#00ffff solid 3px;">

  <a href="ConnectionDashBoard.aspx"> <img  class="brand-logo" alt="DHBVN" src="bootstrap/img/DHBVNLOGO.png" style="width: 160px; height: 70px;padding-left:20px;"/> </a>
         <div align-items: center>  
         <a href="ConnectionDashBoard.aspx" text-align: left;>Home</a>
            
             </div>
<%--  <div class="header-right">
   <ul>
   <li> <a href="UploadFile.aspx">Upload File</a></li>
   <li> <a href="Report.aspx">Report</a></li>
   <li>  <a href="ChangePassword.aspx">ChangePassword</a> </li>   
   <li>  <a href="ConnectionDashBoard.aspx">`Home</a> </li>
   </ul>
</div>--%>
</div>
     <div id="dvHiddenValues">
            <!-- Hidden Area -->
            <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnCompCode" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnAreaType" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hdnDBConID" ClientIDMode="Static" runat="server" />
            <asp:HiddenField ID="hndSessionCode" ClientIDMode="Static" runat="server" />
            <!-- End Hidden Area -->
        </div>
 <div class="row" >
     <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false" CssClass="table" style="margin-top:50px;padding-top:0px;border:#000000 solid 2px; background-color:azure">  
   
         <Columns> 

         <asp:BoundField DataField="AccountNo" HeaderText="Account No" > 
             <HeaderStyle Font-Names="Tahoma" Font-Size="10pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" CssClass="BorderRight"/>
         </asp:BoundField>  

         <asp:BoundField DataField="ChallanNo" HeaderText="Challan No" >   
             <HeaderStyle Font-Names="Tahoma" Font-Size="10pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" CssClass="BorderRight"/>
         </asp:BoundField> 

         <asp:BoundField DataField="ChallanAmount" HeaderText="Total Challan Amount" >  <HeaderStyle Font-Names="Tahoma" Font-Size="10pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" CssClass="BorderRight"/>
</asp:BoundField>  
             
              <asp:BoundField DataField="ChallanDHBVN" HeaderText="Challan Amount(DHBVN Share)" >  <HeaderStyle Font-Names="Tahoma" Font-Size="9pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" Width="10%"  CssClass="BorderRight"/>
</asp:BoundField>  
               
              <asp:BoundField DataField="PaymentMode" HeaderText="Mode Of Payment" >  <HeaderStyle Font-Names="Tahoma" Font-Size="10pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" CssClass="BorderRight"/>
</asp:BoundField>  

              <asp:BoundField DataField="BankName" HeaderText="Bank Name" >  <HeaderStyle Font-Names="Tahoma" Font-Size="10pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" CssClass="BorderRight"/>
</asp:BoundField> 

             <asp:BoundField DataField="BranchName" HeaderText="Branch Name" >  <HeaderStyle Font-Names="Tahoma" Font-Size="10pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" CssClass="BorderRight"/>
</asp:BoundField>  

             <asp:BoundField DataField="IFSCCode" HeaderText="IFSC Code" >  <HeaderStyle Font-Names="Tahoma" Font-Size="10pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" CssClass="BorderRight"/>

</asp:BoundField>  

         <asp:BoundField DataField="UTRNo" HeaderText="UTR No" >    <HeaderStyle Font-Names="Tahoma" Font-Size="10pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" CssClass="BorderRight"/>
</asp:BoundField> 

         <asp:BoundField DataField="ChallanMonth" HeaderText="Challan Month" >    <HeaderStyle Font-Names="Tahoma" Font-Size="10pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" CssClass="BorderRight"/>
</asp:BoundField> 

              <asp:BoundField DataField="SubmittedDate" HeaderText="Submitted Date(DD/MM/YY)" >    <HeaderStyle Font-Names="Tahoma" Font-Size="10pt" />
            <ItemStyle Font-Names="Tahoma" Font-Size="8pt" CssClass="BorderRight"/>
</asp:BoundField> 
       
            <asp:TemplateField ItemStyle-HorizontalAlign="Center">  
                <ItemTemplate>  
                <a href="https://itdeclaration.dhbvn.org.in/Files/<%# Eval("FileName") %>" target="_blank">Download</a>
                    <%--<asp:LinkButton ID="lnkDownload" runat="server" Text="Download" OnClick="DownloadFile"  
                        CommandArgument='<%# Eval("FileName") %>'></asp:LinkButton> --%> 
                </ItemTemplate>  
            </asp:TemplateField>  

        </Columns>  
</asp:GridView>
  </div>   
        

  </div>
        
</form>
</body>
</html>

