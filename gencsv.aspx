<%@ Page Language="C#" AutoEventWireup="true"  CodeFile="gencsv.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
	 <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
     <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
   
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
	<div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
    </div>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand"><a id="lnkHome" href="ConnectionDashboard.aspx" class="white" style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    
                   <li><a href="ConnectionDashboard.aspx" class="success" id="A1">Back To New Connection</a> </li>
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
        <!-- End Hidden Area -->
    </div>
    <!--/.page-header-->
	
    <div>
	<asp:Label ID="Label2" runat="server" Text=""></asp:Label>
	<asp:Label ID="Lblcount" runat="server" Text=""></asp:Label>
       <table>
	   <tr>
		<td>
        AP Offline (Missing)
	    </td>
		<td>
		 <asp:FileUpload ID="FileUpload2" runat="server" />
		 <asp:Button ID="btnImport1" runat="server" Text="Import" OnClick="ImportExcel2" />&nbsp;
		</td>
		<td>
		<asp:Button ID="btnImport2" runat="server" Text="Verify Data" OnClick="ValidateofflineAP" />&nbsp;
		<asp:Button ID="btnImport3" runat="server" Text="Validate and Generate Missing CSV" OnClick="GenerateCSV" />
		</td>
		 
	   </tr>
	     <tr>
		<td>
        AP Cancelled Application
	    </td>
		<td>
		<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
		 </td>
		<td>
		 <asp:Button ID="btnImport4" runat="server" Text="Search" OnClick="APcancelled" />&nbsp;
        </td>
		</tr>
	    <tr>
		<td>
        Change of Name (Missing)
	    </td>
		<td rowspan="2">
		 <asp:FileUpload ID="FileUpload1" runat="server" />
		 <asp:Button ID="btnImport11" runat="server" Text="Import" OnClick="ImportExcel1" />&nbsp;
		</td>
		<td>
		<asp:Button ID="btnImport5" runat="server" Text="Verify Data" OnClick="ValidateChangeName" />&nbsp;
		<asp:Button ID="btnImport6" runat="server" Text="Validate and Generate Missing CSV" OnClick="GenerateChangeNameCSV" />
		</td>
		</tr>
	    <tr>
		<td>
        New Connection (Missing)
	    </td>
		
		<td>
		<asp:Button ID="btnImport7" runat="server" Text="Verify Data" OnClick="ValidateNew" />&nbsp;
		<asp:Button ID="btnImport8" runat="server" Text="Validate and Generate Missing CSV" OnClick="GenerateNewCSV" />
		</td>
		
		</tr>
	    </table>
		</br>
		<asp:Button ID="btndown" runat="server" Text="Download" OnClick="ExportToExcel" /> 
		
		<div runat="server" id="d">
        <asp:GridView ID="GridView1" runat="server"  >
           
        <Columns>
      
		
		
		</Columns>
           
        </asp:GridView>
        </div>
    </div>
    </form>
	 
</body>
</html>
