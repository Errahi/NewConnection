<%@ Page Language="C#" AutoEventWireup="true" CodeFile="NPRApplications.aspx.cs"
    Inherits="NdcApplications" MaintainScrollPositionOnPostback="true"  %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>NPR Applications -
        <%=ApplicationName %>
        Haryana Bijli Vitran Nigam</title>
    <meta name="description" content="This is page-header (.page-header &gt; h1)" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <!--basic styles-->
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="themes/font-awesome/css/font-awesome.min.css" />
    <!--[if IE 7]>
		  <link rel="stylesheet" href="themes/font-awesome/css/font-awesome-ie7.min.css" />
		<![endif]-->
    <!--page specific plugin styles-->
    <link rel="stylesheet" href="themes/css/prettify.css" />
    <!--fonts-->
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    <script type="text/javascript">
        function confirmSubmission()

        {
           


            var selectedValue = document.getElementById('<%= ddlstatusaction.ClientID %>').value;
            if (selectedValue==1)
                return confirm("Are you sure you want to Approve Application?");
            else if (selectedValue == 3)
                return confirm("Are you sure you want to Reject Application?");
            else
                return confirm("Are you sure you want to Save Application Details?");
        }
        function showAlert(message) {
            alert(message);
        }

        function validateDecimalInput(input) {
            let value = input.value;

            // Regular expression to allow only numbers and a single decimal point
            const regex = /^-?\d*\.?\d*$/;

            // If input does not match regex, remove the invalid character
            if (!regex.test(value)) {
                input.value = value.substring(0, value.length - 1);  // Remove the last character
            }
        }

    </script>
    <script type="text/javascript">
        (function (i, s, o, g, r, a, m) {
            i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
                (i[r].q = i[r].q || []).push(arguments)
            }, i[r].l = 1 * new Date(); a = s.createElement(o),
 m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
        })(window, document, 'script', '//www.google-analytics.com/analytics.js', 'ga');

        ga('create', 'UA-5596104-18', '112.196.3.243');
        ga('send', 'pageview');

    </script>
    <style type="text/css">
        rect
        {
            width: 120px !important;
            height: 90px !important;
        }
        g
        {
            width: 120px !important;
            height: 90px !important;
        }
        .modal-overlay {
            display: none; /* Hidden by default */
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5); /* Semi-transparent background */
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        /* Modal content styling */
        .modal-content {
            background-color: #F4F4F4;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
            width: 500px;
            text-align: center;
        }

        /* Button styling */
        button {
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
        }

    </style>
     <style>        .user_menuNew:after {left: 20px;right:auto;}
        .user_menuNew li {border-bottom: 1px solid;padding-top: 2px;padding-bottom: 2px;}


        /* Basic styles for the panel and table */

    </style>
</head>
<body>
    
        <form id="form1" runat="server" style="font-family: Calibri !important;font-size:14px;">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>

   <asp:Panel ID="pnlModal" runat="server" CssClass="modal-overlay" Style="display:none;">
            <div class="modal-content">
                
                <h2>

                      <asp:Label ID="lblAlertInfo" ForeColor="Red" Font-Size="12" runat="server"  Font-Bold="true"></asp:Label>
                </h2>
                <asp:Button ID="btnCloseModal" runat="server" CssClass="btn btn-primary" Text="Close" OnClick="btnCloseModal_Click" />

                 <asp:Button ID="btnClosemeonly" runat="server" CssClass="btn btn-primary"  Text="Close" OnClick="btnClosemeonly_Click" />
            </div>
        </asp:Panel>
    <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
    </div>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand"><a id="lnkHome" href="ConnectionDashboard.aspx" class="white"
                    runat="server" style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    <li><a href="ConnectionDashBoard.aspx">Dashboard</a></li>
                    
                        <li class=" user-profile"><a data-toggle="dropdown" href="javascript:void(0);" class="user-menu dropdown-toggle">
                            <span id="">Performance Report</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" style="right:auto;">
                                <li id="li_Performance" style="display: none;"><a class="success" id="APerformance" href='PerformanceReportNewConnection.aspx'>Performance Report</a></li>
                                <li><a href="RptHEPCPerformanceReportNewConnection.aspx" class="success" id="ancRptScoreHEPC">HEPC Performance Report</a></li>
                                <li><a href="RptSaralStatus.aspx" class="success" id="ancRptSARALScore">Saral Score </a></li>
                                <li style="display:none;"><a href="RptPerformanceScoreNewConnection.aspx" class="success" id="ancRptScore">Performance Score Report</a></li>
                                <li id="li_ACRReport" runat="server"><a href="PendingconnectionCategoryandAgewise.aspx" >Category & Age Wise Pendency <span id="Span10" runat="server"></span></a></li>
                                <li><a href="RptCategoryWisePendingConnection.aspx" >Category Wise Pending Connection</a></li>
                                <li><a href="RptAgeWiseNewConnection.aspx" class="success"  id="ancRptAgeWise">Age Wise Pendency Report</a></li>
                                <li><a href="RptStageWiseNewConnection.aspx" class="success" id="ancRptStageWise">Stage Wise Pendency Report</a></li>
                                <li  id="li_PendingConnMonthWise"><a id="RptCategoryWiseReport" href="PendingconnectionMonthwise.aspx" >Month Wise Pendency Report<span id="Span12" runat="server"> </span></a></li>
                                <li><a href="RptReleasedLoad.aspx" class="success"  id="ancRptReleasedLoad">Released Load Report</a></li>
                                <li ><a id="RptRTS" href="RptrtsStatus.aspx" >RTS Report<span id="Span14" runat="server"></span></a></li>
                            </ul>
                        </li>
                        <li class=" user-profile"><a data-toggle="dropdown" href="javascript:void(0);"
                            class="user-menu dropdown-toggle">
                            
                            <span id="">Payment Report</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" style="right:auto;">
                                <li><a href="RptOnlinePaymentNewConnection.aspx" class="success" id="a1">Online Payment Report</a></li>
                                <li id="DayWisePayment"><a id="a1" href="RptOnlinePaymentDayWise.aspx" class="success"  runat="server" clientidmode ="Static">Day Wise consolidate Payment</a></li>
                            </ul>
                        </li>
                        <li class=" user-profile"><a data-toggle="dropdown" href="javascript:void(0);" class="user-menu dropdown-toggle">
                            <span id="">Detail Report</span><i class="icon-caret-down"></i></a>
                            <ul class=" dropdown-menu dropdown-yellow dropdown-caret dropdown-closer user_menuNew" id="" style="right:auto;">
                                <li id="li_ApplicationDetailReport" runat="server"><a class="success" id="" href='RptTotalApplicationDetailNewConnection.aspx'>Application Wise</a></li>
                                <li id="ApplicationWisePaymentDetail"><a href="RptApplicationWiseOnlinePayment.aspx" class="success"  runat="server" id="ApplicationWisePaymentDetailA" clientidmode ="Static" > Payment Report</a></li>
                                <li id="li_HEPCReport"><a href="RptTotalApplicationDetailWithRtsTimeline.aspx">RTS Detail Report<span id="Span3"></span></a></li>
                            </ul>
                        </li>
                        

                    <%--<li><a href="ConnectionDashboard.aspx" class="success" id="A1" runat="server">Back To New Connection</a>
                    </li>--%>
                   <%-- <li><a href="RptCSCOnlinePaymentNewConnection.aspx" class="success" id="A2" runat="server">
                        Online CSC Payment Report</a> </li>--%>
                    
                    <%--<li><a href="ITConDetails.aspx" class="success" id="a1">IT Declaration Report</a></li>
                    <li><a href="ITCHDetails.aspx" class="success" id="a2">Challan Details Report</a></li>--%>
                    <li><a href="RptOnlinePaymentPDCOConsumers.aspx" class="success" id="a2">PDCO Consumers Payment Report</a></li>
                     <li id="liNDC" runat="server">
                          
                              <a href="NPRApplications.aspx">NPR Applications <span id="Span18" runat="server"></span></a>
                        </li>
                     <li><a href="ConnectionDashboard.aspx" class="success" id="a3">Home</a></li>
                    <li><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px;
                        text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
                    </li>
                    <li class="light-blue user-profile"><a data-toggle="dropdown" href="javascript:void(0);"
                        class="user-menu dropdown-toggle">
                        <img class="nav-user-photo" src="themes/images/user.png" alt="Jason's Photo" />
                        <span id="user_info"><small>Welcome,</small>
                            <%=UserName%>
                        </span><i class="icon-caret-down"></i></a>
                        <ul class="pull-right dropdown-menu dropdown-yellow dropdown-caret dropdown-closer"
                            id="user_menu">
                        </ul>
                    </li>
                </ul>
                <!--/.w8-nav-->
            </div>
            <!--/.container-fluid-->
        </div>
        <!--/.navbar-inner-->
    </div>
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="dbType" runat="server" Value="dh" ClientIDMode="Static" />
        <!-- End Hidden Area -->
    </div>
    <!--/.page-header-->
    <div class="row-fluid">
        <div id="dvWholeDetail" style="padding: 10px 20px 0px 20px;">
            <table id="Table1" class="table table-bordered table-condensed" width="70%">
                <tr class="success">
                    <td colspan="7">
                        <h1 style="text-align: center;">
                            NDC/PDCO/Refund of Security Applications</h1>
                    </td>
                </tr>
                <tr>
                    <td colspan="7">
                       
 <asp:Label ID="lblmessae" Font-Bold="true" ForeColor="Red" Font-Size="16" runat="server"></asp:Label>
                    </td>

                </tr>

              <tr>
                  
                  <td align="center" colspan="7">
                 

                  <asp:Panel ID="pnlList" runat="server">

                        <table  align=center width="70%" style="background-color:#D6DBE0; border:solid 1px #27A0E6;" >
                                                 <tr>
                                            
                                                     <td style="vertical-align: middle;">
                                                         <asp:Label ID="Label2" Font-Bold="true" runat="server" Text="Application Type"></asp:Label> 
                                                           </td>
                                                         <td style="vertical-align: middle;">
                                                             <asp:DropDownList ID="ddltype" runat="server">
                                                             <asp:ListItem Value="10">All</asp:ListItem>
                                                               <asp:ListItem Value="1">NDC</asp:ListItem>
                                                               <asp:ListItem Value="2">PDCO</asp:ListItem>
                                                               <asp:ListItem Value="3">REFUND OF SECURITY</asp:ListItem>
                                                                 </asp:DropDownList>

                                                        </td>
                                                    
                                                       <td style="vertical-align: middle;">
                                                         <asp:Label ID="Label1"  Font-Bold="true" runat="server" Text="Status"></asp:Label>
                                                           </td>
                                                        <td style="vertical-align: middle;">
                                                             <asp:DropDownList ID="ddlStatus" runat="server">
                                                             <asp:ListItem Value="10">All</asp:ListItem>
                                                               <asp:ListItem Value="0">Pending</asp:ListItem>
                                                               <asp:ListItem Value="1">Approved</asp:ListItem>
                                                               <asp:ListItem Value="3">Rejected</asp:ListItem>
                                                                 </asp:DropDownList>

                                                        </td>
                                                         
                                                            
                                                              <td style="vertical-align: middle;">
                                                                 <asp:Button ID="Button3" ValidationGroup="ser" runat="server" 
                                                                   CssClass="btn btn-primary" 
                                                                     onclick="btnsearch_Click" Text="SEARCH" />
                                                             </td>
                                                         
                                                    </tr> 
                                                   </table>
                        <table class="bordertable" cellspacing="2" cellpadding="3" width="72%" align="center">
                            <tbody>
                             
                                <tr>
                                    <td width="70%" align="center">
                                        <asp:GridView ID="GridView1"  AllowSorting="True"
                                            runat="server" Width="100%" GridLines="Horizontal"
                                            ForeColor="#333333" CellPadding="4"  ShowFooter="True"
                                            OnPageIndexChanging="GridView1_PageIndexChanging" OnRowEditing="GridView1_RowEditing"
                                             DataKeyNames="id" AutoGenerateColumns="False"
                                            PageSize="20" AllowPaging="True">
                                            <Columns>
                                                 
                                                   <asp:TemplateField HeaderText="Application Number" >
                                                    <ItemTemplate>
                                                           <asp:Label Font-Bold="true" ID="lblappnum" runat="server" Text='<%# Bind("ApplicationNumber") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                 <asp:TemplateField HeaderText="Application Date" >
                                                    <ItemTemplate>
                        <asp:Label ID="lblDate" runat="server" Text='<%# Eval("dateApplication", "{0:dd-MM-yyyy}") %>' ></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>


                                                <asp:TemplateField HeaderText="Electricity Account No" >
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblAccountNumber" runat="server" Text='<%# Bind("AccountNumber") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Applicant Name" >
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblName" runat="server" Text='<%# Bind("Name") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Application Status" >
                                                    <ItemTemplate>
                                                           <asp:Label Font-Bold="true" ID="lblStatusName" runat="server" Text='<%# Bind("StatusName") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                

                                                <asp:TemplateField ItemStyle-HorizontalAlign="Center">
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <HeaderTemplate >
                                                        <asp:Label ID="lblaction"  Text="Action" runat="server"></asp:Label>
                                                    </HeaderTemplate>
                                                    <ItemStyle HorizontalAlign="Center"  Width="12%"   />
                                                    <ItemTemplate >

                                      <img src="images/edit.png" width="15px" />                 <asp:LinkButton  Font-Size="11" Font-Names="sans-serif" ForeColor="#27A0E6" Font-Bold="true"  CommandName="Edit"  CommandArgument="id" Text="Action"   ID="btnedit" runat="server" ></asp:LinkButton>
                                                                      </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                            <FooterStyle BackColor="#D6DBE0" Font-Bold="True" ForeColor="#2262A4" />
                                            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                            <PagerSettings Position="TopAndBottom" />
                                            <PagerStyle CssClass="gvPagerCss" />
                                            <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                                            <HeaderStyle BackColor="#27A0E6" Font-Bold="True" ForeColor="#ffffff" />
                                            <EditRowStyle BackColor="#999999" />
                                            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                                        </asp:GridView>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </asp:Panel>



                   <asp:Panel ID="pnladd" runat="server" Visible="false">
                        <div style="width: 100%" align="center">
                            <asp:LinkButton ID="LinkButton2" OnClick="LinkButton2_Click1" runat="server" CssClass="links"
                                CausesValidation="false">BACK TO APPLICATION LIST</asp:LinkButton></div>
                        <table class="bordertable" cellspacing="2" cellpadding="2"   width="90%" align="center">
                            <tbody>

                                <tr>
                                    <td width="50%">
                                        <table border="1" width="100%" style="border-color:#eeeeee;">
                                       
                                   <tr id="tablehead">
                                    <td align="left" colspan="2" style="background-color:#DFF0D8;font-size:18PX;font-weight:bold;">
                                        Consumer Details
                                    </td>
                                </tr>
                                             <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                        Application Number :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                      
                                        <asp:Label ID="lblAppnumber" Font-Bold="true" Enabled="false" ReadOnly="true" runat="server" Width="250px"  CssClass="inputtext"></asp:Label>
                                       
                                    </td>
                                </tr>
                                <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                       Electricity Account No :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                      
                                        <asp:Label ID="txtaccountno" Enabled="false" ReadOnly="true" runat="server" Width="250px"  CssClass="inputtext"></asp:Label>
                                       
                                    </td>
                                </tr>
                                <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                        Date Of Application :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                        <asp:Label ID="txtdate" ReadOnly="true" runat="server" Width="150px"  CssClass="inputtext"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                        Name :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                         <asp:Label ID="txtname" ReadOnly="true" runat="server" Width="150px"  CssClass="inputtext"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                         Mobile :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                       <asp:Label ID="txtCustomerMobile" ReadOnly="true" runat="server" Width="150px"  CssClass="inputtext"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                         Email :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                        <asp:Label ID="txtemail" ReadOnly="true" runat="server" Width="150px"  CssClass="inputtext"></asp:Label>
                                    </td>
                                </tr>
                                
                                        </table>

                                    </td>
                                    <td>
                                         <table border="1" width="100%" style="border-color:#eeeeee;">
                                             <tr id="tablehead">
                                    <td align="left" colspan="2" style="background-color:#DFF0D8;font-size:18PX;font-weight:bold;">
                                        Applicant Details
                                    </td>
                                </tr>

<tr>
                                    <td style="background-color: #EDEDED" align="right">
                                        Name :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                         <asp:Label ID="lblAppName" ReadOnly="true" runat="server" Width="150px"  CssClass="inputtext"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                         Mobile :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                       <asp:Label ID="lblAppMobile" ReadOnly="true" runat="server" Width="150px"  CssClass="inputtext"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                         Email :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                        <asp:Label ID="lblAppEmail" ReadOnly="true" runat="server" Width="150px"  CssClass="inputtext"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                         Address :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                        <asp:Label ID="lblappaddress" ReadOnly="true" runat="server" Width="150px"  CssClass="inputtext"></asp:Label>
                                    </td>
                                </tr>
                                 <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                        Relation With Consumer :&nbsp;<br />
                                    </td>
                                    <td align="left">
                                        <asp:Label ID="AppRelation" ReadOnly="true" runat="server" Width="150px"  CssClass="inputtext"></asp:Label>
                                    </td>
                                </tr>
                              <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                         Application Submitted By &nbsp;
                                    </td>
                                    <td align="left">
                                       <asp:Label ID="lblappBy" ReadOnly="true" runat="server" Width="150px"  CssClass="inputtext"></asp:Label>
                                    </td>
                                </tr>
                                                
                                        </table>

                                    </td>

                                </tr>
                                <tr><td colspan="2" style="background-color:#EDEDED;">

                    <asp:Label ID="lblappform" runat="server" ></asp:Label>  <asp:Label ID="lbldoc" ReadOnly="true" runat="server"   CssClass="inputtext"></asp:Label>
                                    </td></tr>


                                <tr>
                                    <td colspan="2">
                                        <table  id="tblpdco"  runat="server" visible="false">
                                           <tr id="tablehead">
                                    <td align="left" colspan="3" style="background-color:#DFF0D8;font-size:18PX;font-weight:bold;">
                                       Security Amount Choice	</td>
                                               </tr>
                                            <tr><td  style='background-color:#EDEDED;' >Deposit Security Amount To Another Electricity Account?</td>
                                                <td><asp:Label ID="sec_Ch" Font-Bold="true" runat="server"></asp:Label></td>
                                                <td></td>
                                            </tr>
                                             <tr><td colspan="3">
                                                 <asp:Label ID="lblpdcoDetails" runat="server" ></asp:Label>

                                                 </td>
                                            </tr>
                                        </table>

                                    </td>

                                </tr>
                                
                                  
                               
                               
                                
                                <tr>
                                 <td align="left" colspan="2" style="background-color:#DFF0D8;font-size:18PX;font-weight:bold;">
                                        Action 
                                    </td>
                                   
                                </tr>
                                <tr><td colspan="2">
                                    <asp:Panel ID="action1" runat="server" Width="100%">
                                        <table width="100%" border="0">

                                            <tr><td>
                               <asp:Label ID="lbltread" ForeColor="Red"  runat="server"></asp:Label>

                                </td></tr>
                                            <tr>
                                                <td>
                                                    <asp:Panel ID="panel1" runat="server" CssClass="styled-panel">
                        <table class="styled-table">
                            <tr style="background-color:#438EB9;color:#ffffff;"><td></td><td>Yes</td><td>No</td><td>
                                <asp:Label ID="lblhead" Text="Amount Due" runat="server"></asp:Label>
                                </td><td></td></tr>
                            <tr>
                                <td >
                                    <asp:Label ID="lblbillhead" runat="server" Font-Bold="true" Text="If Any Amount Pending at Consumer End"  />
                                </td>
                                <td class="checkbox-cell">
                                     <asp:RadioButton ID="rdoYes" runat="server" GroupName="Agreement" Text="" CssClass="radiobutton" AutoPostBack="True" OnCheckedChanged="rdoYes_CheckedChanged" />
               
                                </td>
                                <td>
                                   <asp:RadioButton ID="rdoNo" runat="server" GroupName="Agreement" Text="" CssClass="radiobutton" AutoPostBack="True" OnCheckedChanged="rdoNo_CheckedChanged" />

                                </td>
                                <td >
                                 <asp:TextBox   ID="txtOutstandingAmt" oninput="validateDecimalInput(this)" runat="server" Width="70" Visible="false" ></asp:TextBox>
                                </td>
                                <td> <asp:Button ID="btnSMS" BackColor="#438EB9" ForeColor="White"  Height="24"  OnClick="btnSMS_Click" runat="server" Text="SUBMIT & SEND ALERT TO APPLICANT"  /></td>
                            </tr>
                            
                        </table>
                    </asp:Panel>


                                                </td>

                                            </tr>
                                        
                                    <tr><td>&nbsp;</td></tr>
                                 


                                        </table>


                                    </asp:Panel>
                                    
                                    
                                    <asp:Panel ID="action2" runat="server" Visible="false">
                                <table> 
                                      <tr style="background-color:#438EB9;color:#ffffff;"><td>The Following Have been Verified</td><td></td></tr>
                                    <tr>
                                  <td style="background-color: #EDEDED" align="right">No MCO Overhauling Pending</td>
                                    <td align="left"  >
                                        <table width="100%"  cellspacing="2" cellpadding="2">
                                            <tr>
                                                 <td style="vertical-align:top;">
                                                     <asp:CheckBox ID="chkMCO" runat="server" />
                                               <br />
                                                 
                                                </td>
                                             </tr>

                                        </table>
                                       

                                    </td>
                                </tr>
                                    <tr>
                                  <td style="background-color: #EDEDED" align="right">No Half Margin Pending</td>
                                    <td align="left">
                                       <table width="100%"  cellspacing="2" cellpadding="2">
                                            <tr>
                                                 <td style="vertical-align:top;">
                                                <asp:CheckBox ID="chkhalfmargin" runat="server" />
                                               <br />
                                                 
                                                </td>
                                              </tr>

                                        </table>
                                       

                                    </td>
                                </tr>
                                    <tr>
                                  <td style="background-color: #EDEDED" align="right">No Court Case Pending</td>
                                    <td align="left">
                                          <table width="100%"  cellspacing="2" cellpadding="2">
                                            <tr>
                                                 <td style="vertical-align:top;">
                                                  <asp:CheckBox ID="chkcourtcase" runat="server" />
                                                 
                                                </td>
                                             </tr>

                                        </table>
                                       

                                    </td>
                                </tr>
                                    <tr>
                                  <td style="background-color: #EDEDED" align="right">No Liability</td>
                                    <td align="left">
                                          <table width="100%"  cellspacing="2" cellpadding="2">
                                            <tr>
                                                 <td style="vertical-align:top;">
                                                  <asp:CheckBox ID="chkLia" runat="server" /><br />
                                                 
                                                </td>
                                              </tr>

                                        </table>
                                       

                                    </td>
                                </tr>
                                    <tr>
                                  <td style="background-color: #EDEDED" align="right">No Theft Amount Pending</td>
                                    <td align="left">
                                        <table width="100%"  cellspacing="2" cellpadding="2">
                                            <tr>
                                                 <td style="vertical-align:top;">
                                                 <asp:CheckBox ID="chktheft" runat="server" /><br /></td></tr>

                                        </table>
                                       

                                    </td>
                                </tr>
                                     <tr>
                                  <td style="background-color: #EDEDED" align="right">No M&P(LOR case) Pending</td>
                                    <td align="left">
                                        <table width="100%"  cellspacing="2" cellpadding="2">
                                            <tr>
                                                 <td style="vertical-align:top;">
                                                 <asp:CheckBox ID="chklor" runat="server" /><br /></td></tr>

                                        </table>
                                       

                                    </td>
                                </tr>
                                    <tr>
                                 <td style="background-color: #EDEDED" align="right">Status Of Application</td>
                                    <td align="left">
                                        <table width="100%"  cellspacing="2" cellpadding="2">
                                            <tr><td valign="middle">
                                               <asp:Label ID="lblstatus" runat="server" ></asp:Label>
                                            <asp:DropDownList ID="ddlstatusaction" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlstatusaction_SelectedIndexChanged">
                                                             
                                                               <asp:ListItem Value="0">Pending</asp:ListItem>
                                                               <asp:ListItem Value="1">Approve</asp:ListItem>
                                                               <asp:ListItem Value="3">Reject</asp:ListItem>
                                                                 </asp:DropDownList>

                                               


                                            </td>
                                                <td>
                                                    <asp:Panel ID="pnlPDCO" runat="server" Visible="false">
                                                        <table width="100%">
                                                            <tr>
                                     <td><asp:Label ID="lblPDCOno" Text="PDCO No" runat="server" ></asp:Label> 
                                         <span style="color:red;">*</span>

                                     </td>
                                                <td><asp:TextBox ID="txtpdcono" Width="100" runat="server" ></asp:TextBox > </td>
                                                  <td><asp:Label ID="lblPDCODate" Text="PDCO Date" runat="server"></asp:Label>  <span style="color:red;">*</span></td>
                                                <td><asp:TextBox ID="txtPDCODate" Width="100"  CssClass="datepicker" runat="server" ></asp:TextBox> </td>


                                                            </tr>

                                                        </table>

                                                    </asp:Panel>

                                                <asp:Panel ID="pnlROS_electricity" runat="server" Visible="false">
                                                        <table width="100%">
                                                            <tr>
                                     <td><asp:Label ID="Label3" Text="Electricity Account No" runat="server" ></asp:Label>  <span style="color:red;">*</span></td>
                                                <td><asp:TextBox ID="txtROS_El_AccNo" MaxLength="10" onkeypress="return isNumeric(event)"  Width="100" runat="server" ></asp:TextBox > </td>
                                                  <td><asp:Label ID="Label4" Text="Amount" runat="server"></asp:Label>  <span style="color:red;">*</span></td>
                                                <td><asp:TextBox ID="txtROS_El_Amount" Width="100"   runat="server" ></asp:TextBox> </td>
                                             <td><asp:Label ID="Label7" Text="Sundry No" runat="server"></asp:Label> <span style="color:red;">*</span> </td>
                                                <td><asp:TextBox ID="txtROS_El_sanno" Width="100"   runat="server" ></asp:TextBox> </td>

                                                            </tr>

                                                        </table>

                                                    </asp:Panel>
                                                      <asp:Panel ID="pnlROS_Bank" runat="server" Visible="false">
                                                        <table width="100%" border="0">
                                                            <tr>
                                     <td><asp:Label ID="Label5" Text="Cheque No" Visible="false" onkeypress="return isNumeric(event)"   runat="server" ></asp:Label> </td>
                                                <td><asp:TextBox ID="txtROS_Bank_Ch"  Visible="false" MaxLength="8" Width="100" runat="server" ></asp:TextBox > </td>
                                                  <td><asp:Label ID="Label6" Text="Amount" runat="server"></asp:Label> </td>
                                                <td><asp:TextBox ID="txtROS_Bank_Amount" Width="100"   runat="server" ></asp:TextBox> </td>


                                                            </tr>

                                                        </table>

                                                    </asp:Panel>

                                                </td>

                                             
                                            </tr>

                                        </table>
                                       

                                    </td>
                                </tr>
                                      <tr>
                                        <td colspan="2" width="100%">
                                            <asp:Panel ID="pnlNDC" runat="server" Visible="false" Width="100%">
                                                <table width="100%" >
                                                    <tr>
                                                   <td style="background-color: #EDEDED" align="right" width="44%">
                                                        &nbsp;
                                                    </td>
                                                    <td align="left">
                                     
                                        
                                                        &nbsp;   &nbsp;<asp:Label ID="lblviewCer" runat="server" ></asp:Label> 

                                                    </td>
                                                </tr>
                                                    <tr>
                                    <td style="background-color: #EDEDED" align="right" width="44%">
                                        <asp:Label ID="lbluploadsign" runat="server" Text="Upload Signed Copy of NDC"></asp:Label>
                                       
                                    </td>
                                    <td align="left">
                                     
                                           <asp:FileUpload ID="fileNDC" runat="server" Width="100%"  />
                                     

                                    </td>
                                </tr>


                                                </table>

                                            </asp:Panel>


                                        </td>

                                    </tr>
                                     
                                   <tr>
                                  <td style="background-color: #EDEDED" align="right">
                                      <asp:Label ID="lblrem" runat="server" ></asp:Label>                                    
                                      </td>
                                    <td align="left">
                                        <table width="100%"  cellspacing="2" cellpadding="2">
                                            <tr><td valign="middle">
                                             <asp:TextBox TextMode="MultiLine"  Rows="5" Columns="20" style="border: 1px solid #ccc; font-family: Arial, sans-serif; padding: 5px; line-height: 1.6;" ID="txtrem" runat="server" ></asp:TextBox>
                                               </td></tr>

                                        </table>
                                       

                                    </td>
                                </tr>
                                 
                               
                                    <tr>
                                    <td style="background-color: #EDEDED" align="right">
                                        &nbsp;
                                    </td>
                                    <td align="left">
                                        <asp:Button ID="btnSave" OnClientClick="return confirmSubmission();"   OnClick="btnSave_Click" runat="server" Text="SUBMIT" CssClass="btn btn-primary">

                                        
                                        </asp:Button>

                                    </td>
                                </tr>
                               </table>
                               </asp:Panel>
                   </td></tr>

                                <tr><td>&nbsp;</td></tr>
                                
                                <tr>
                                    <td colspan="2" style="background-color: #D6DBE0;">
                                        &nbsp;
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </asp:Panel>
                  </td></tr>
            </table>
        </div>
      
    </div>

            <script src="https://code.jquery.com/jquery-3.6.0.min.js" type="text/javascript"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.min.js" type="text/javascript"></script>
<link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css"  type="text/css" />
<script type="text/javascript">
    $(document).ready(function () {
        // Initialize the datepicker on the asp.net TextBox (which has the 'datepicker' class)
        $(".datepicker").datepicker({
            maxDate: 0,
            dateFormat: 'dd-mm-yy' // Optional: Change the date format as needed
        });
    });
</script>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://www.google.com/jsapi"></script>
    <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
    
    <script type="text/javascript">
        $(document).ready(function () {
            var date = new Date();
            var currentMonth = date.getMonth();
            var currentDate = date.getDate();
            var currentYear = date.getFullYear();
            $('#txtConnFromDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            $('#txtConnToDate').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });

            var lihtml = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            var lihtmlMD = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            var lihtmlDivision = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";
            var lihtmlSubDivision = "<li><a onclick='ShowPasswordPopup();' href='javascript:void(0);'><i class='icon-lock'></i>Change Password </a></li><li><a href='login.aspx?t=" + $('#dbType').val() + "&Logo=0'><i class='icon-off'></i>Logout </a></li>";

            // Remove Welcome Links Based on Roles
            if ($('#hdnType').val() == "3") {
                $('ul#user_menu').html(lihtmlSubDivision);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#btnSearchConnection').hide();
            }
            else if ($('#hdnType').val() == "2" || $('#hdnType').val() == "15" || $('#hdnType').val() == "25" || $('#hdnType').val() == "26") {
                $('ul#user_menu').html(lihtmlMD);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }
            else if ($('#hdnType').val() == "4") {
                $('ul#user_menu').html(lihtml);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }
            else if ($('#hdnType').val() == "20") {
                $('ul#user_menu').html(lihtml);


                $('#lnkHome').prop('href', 'HEPCConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }

            //hdnCompCode.Value = Session["CmpCode"].ToString();
            else if ($('#hdnType').val() == "5") {
                $('ul#user_menu').html(lihtmlDivision);
                $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
                $('#lnkApplyConnection').removeAttr('onclick');
                $('#lnkApplyConnection').prop('style', 'cursor:no-drop');
                //$('#lnkApplyConnection').attr('data-original-title', 'Apply offline new connection only for SDO.');
                $('#lnkUpdateForm').removeAttr('onclick');
                $('#lnkUpdateForm').prop('style', 'cursor:no-drop');
                //$('#lnkUpdateForm').attr('data-original-title', 'Update existing connection only for SDO.');
                $('#btnSearchConnection').show();
            }
        });

        function validate_date(txtDate) {
            var currVal = txtDate;
            if (currVal == '')
                return false;

            var rxDatePattern = /^(\d{1,2})(\/|-)(\d{1,2})(\/|-)(\d{4})$/; //Declare Regex
            var dtArray = currVal.match(rxDatePattern); // is format OK?

            if (dtArray == null)
                return false;

            //Checks for mm/dd/yyyy format.
            dtMonth = dtArray[3];
            dtDay = dtArray[1];
            dtYear = dtArray[5];

            if (dtMonth < 1 || dtMonth > 12)
                return false;
            else if ((dtDay < 1 || dtDay > 31 || dtArray[1].length != 2))
                return false;
            else if ((dtMonth == 4 || dtMonth == 6 || dtMonth == 9 || dtMonth == 11) && dtDay == 31)
                return false;
            else if (dtMonth == 2) {
                var isleap = (dtYear % 4 == 0 && (dtYear % 100 != 0 || dtYear % 400 == 0));
                if (dtDay > 29 || (dtDay == 29 && !isleap))
                    return false;
            }
            return true;
        }

        function CheckValidation() {
            var status = false;

            if ($("#txtConnFromDate").val().trim() == '') {
                alert('Please select start date.');
                $('#txtConnFromDate').focus();
            }

            else if ($("#txtConnToDate").val().trim() == '') {
                alert('Please select end date.');
                $('#txtConnToDate').focus();
            }

            else if ($("#txtConnFromDate").val().trim() != '' && $("#txtConnToDate").val().trim() != '') {
                status = true;
            }






            //            var StartDate = $('.startdate').val();
            //            var EndDate = $('.enddate').val();

            //            var splitstartdate = $('.startdate').val().split('/');
            //            var splitEnddate = $('.enddate').val().split('/');

            //            if ($('.startdate').val() == "" && $(".startdate").is(":visible")) {
            //                alert('Select From date first.');
            //                $('.startdate').focus();
            //            }
            //            else if ($('.enddate').val() == "" && $(".enddate").is(":visible")) {
            //                alert('Select To date first.');
            //                $('.enddate').focus();
            //            }

            //            else if (StartDate != "" && validate_date(StartDate) == false) {
            //                alert('Please enter a valid start date.');
            //                $('.startdate').val('');
            //                $('.startdate').focus();
            //            }
            //            else if (EndDate != "" && validate_date(EndDate) == false) {
            //                alert('Please enter a valid end date.');
            //                $('.enddate').val('');
            //                $('.enddate').focus();
            //            }
            //            else if (parseInt(splitstartdate[0].toString()) > parseInt(splitEnddate[0].toString()) || parseInt(splitstartdate[1].toString()) > parseInt(splitEnddate[1].toString()) || parseInt(splitstartdate[2].toString()) > parseInt(splitEnddate[2].toString()) && (StartDate != "" && EndDate != "")) {
            //                alert('From Date can not be greater then To Date.');
            //                $('.startdate').val('');
            //                $('.startdate').focus();
            //            }
            //            else if (parseInt(splitstartdate[2].toString()) < parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
            //                status = true;
            //                $('#dvloading').show();
            //            }
            //            else if (parseInt(splitstartdate[0].toString()) <= parseInt(splitEnddate[0].toString()) && parseInt(splitstartdate[1].toString()) <= parseInt(splitEnddate[1].toString()) && parseInt(splitstartdate[2].toString()) == parseInt(splitEnddate[2].toString()) && StartDate != "" && EndDate != "") {
            //                status = true;
            //                $('#dvloading').show();
            //            }
            //            else {
            //                status = true;
            //                $('#dvloading').show();
            //            }
            return status;
        }
        function btnFilter_onclick() {

        }

    </script>
            
<script type="text/javascript">
    document.getElementById('<%= txtROS_El_Amount.ClientID %>').addEventListener('input', function (event) {
        var input = event.target.value;

        // Regular expression to allow a negative sign and digits with one decimal point
        var validDecimal = /^-?\d*\.?\d*$/;

        if (!validDecimal.test(input)) {
            event.target.value = input.slice(0, -1);  // Remove the last character if invalid
        }
    });
</script>

            <script type="text/javascript">
                document.getElementById('<%= txtROS_Bank_Amount.ClientID %>').addEventListener('input', function (event) {
                    var input = event.target.value;

                    // Regular expression to allow a negative sign and digits with one decimal point
                    var validDecimal = /^-?\d*\.?\d*$/;

                    if (!validDecimal.test(input)) {
                        event.target.value = input.slice(0, -1);  // Remove the last character if invalid
                    }
                });
</script>
<script type="text/javascript">
    function isNumeric(event) {
        var keyCode = event.which ? event.which : event.keyCode;

        // Allow only numeric keys (48-57 are numbers 0-9, 8 is backspace, 46 is delete, and 9 is tab)
        if ((keyCode >= 48 && keyCode <= 57) || keyCode == 8 || keyCode == 46 || keyCode == 9) {
            return true;
        }
        return false;
    }




</script>

    </form>
</body>
</html>
