

<%@ Page Title="Consumer Tracking" Language="C#" MasterPageFile="Tracking.master" AutoEventWireup="true"
    CodeFile="ConsumerTracking.aspx.cs" Inherits="ConsumerTracking" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <at:SessionKeepAlive ID="SessionKeepAlive1" runat="server" />
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="dvPageContent">

   
      <div class="row-fluid">
            <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="100%" Font-Size="8pt">
            </rsweb:ReportViewer>
        </div>
 
    </asp:Content>
