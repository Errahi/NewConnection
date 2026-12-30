' Copyright © 2008 for Adam Tibi , www.AdamTibi.NET . All Rights Reserved
<%@ WebHandler Language="VB" Class="session_keep_alive_vb" %>

Imports System.Web
Imports System.Web.SessionState

Public Class session_keep_alive_vb : Implements IHttpHandler, IRequiresSessionState
    
    Private Shared gif = New Byte() {&h47,&h49,&h46,&h38,&h39,&h61,&h01,&h00,&h01,&h00,&h91,&h00,&h00,&h00,&h00, _
                        &h00,&h00,&h00,&h00,&h00,&h00,&h00,&h00,&h00,&h00,&h21,&hf9,&h04,&h09,&h00, _
                        &h00,&h00,&h00,&h2c,&h00,&h00,&h00,&h00,&h01,&h00,&h01,&h00,&h00,&h08,&h04, _
                        &h00,&h01,&h04,&h04,&h00,&h3b,&h00 }
    
    Public Sub ProcessRequest(ByVal context As HttpContext) Implements IHttpHandler.ProcessRequest
        context.Response.ContentType = "image/gif"
        context.Response.Cache.SetCacheability(HttpCacheability.NoCache)
        context.Response.BinaryWrite(gif)
        context.Response.End()
    End Sub
 
    Public ReadOnly Property IsReusable() As Boolean Implements IHttpHandler.IsReusable
        Get
            Return True
        End Get
    End Property

End Class