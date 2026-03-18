Imports DevExpress.Web
Imports System.Data
Imports System.Data.SqlClient
Imports DevExpress.Data.Filtering
Imports System.Net.Mail

Public Class Dashboard
    Inherits System.Web.UI.Page

    Private xc As New cls_vms
    Private dtSelect As New DataTable
    Private btnCheckInClicked As Boolean = False

    Private Sub Visitor_List_Init(sender As Object, e As EventArgs) Handles Me.Init
        Dim id As FormsIdentity = CType(User.Identity, FormsIdentity)
        Dim ticket As FormsAuthenticationTicket = id.Ticket
    End Sub

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Dim id As FormsIdentity = CType(User.Identity, FormsIdentity)
        Dim ticket As FormsAuthenticationTicket = id.Ticket

        Master.CurrentEmpID = ticket.Name
        Master.Version = cls_vms.GLB_Version
        Master.TicketExpiration = "Session expire: " & ticket.Expiration.ToString
        Master.ScreenNbr = ""
        lblUserID.Text = ticket.Name
        lblIP.Text = xc.GetIPAddr
        lblErrMsg.Text = ""

        If Trim(lblErrMsg.Text) = "" Then
            lblErrMsg.Visible = False
        Else
            lblErrMsg.Visible = True
        End If

        xc.ConnectTo_vms()
        LoadRecord()

    End Sub

    Protected Sub LoadRecord()
        Try

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "LoadRecord - " & ex.Message
        Finally
            xc.SetConnClose_vms()
        End Try
    End Sub

    Protected Sub ASPxGridView1_ToolbarItemClick(ByVal source As Object, ByVal e As ASPxGridToolbarItemClickEventArgs)
        If e.Item.Name = "customQuery" Then
            LoadRecord()
        End If
    End Sub


End Class