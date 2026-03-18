Public Class Visitor
    Inherits System.Web.UI.MasterPage

    Private xc As New cls_vms

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        txtVersion.Text = cls_vms.GLB_Version
        txtScreenNbr.Text = Session("PageNbr")
        txtIPAddress.Text = "[" & xc.GetIPAddr & "]"
        txtEmpID.Text = Session("EmpID")
        Session("IP") = txtIPAddress.Text
        txtTicketExpiration.Text = cls_vms.GLB_EXPIRED_MINS

        'If Not IsPostBack Then
        '    lblDateTime.Text = DateTime.Now.ToString("dddd, d MMMM yyyy hh:mm:ss tt")
        'End If

        btnDashboard.CssClass = "hoverButton"
        btnRegister.CssClass = "hoverButton"
        btnCheckedIn.CssClass = "hoverButton"
        btnCheckedOut.CssClass = "hoverButton"
    End Sub

    'Protected Sub Timer1_Tick(sender As Object, e As EventArgs)
    '    lblDateTime.Text = DateTime.Now.ToString("dddd, d MMMM yyyy hh:mm:ss tt")
    'End Sub

    Protected Sub btnDashboard_Click(sender As Object, e As EventArgs)
        Try

            Response.Redirect(Me.ResolveClientUrl("~\VSTR\Dashboard.aspx"))
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnDashboard_Click - " & ex.Message
        End Try
    End Sub

    Protected Sub btnRegister_Click(sender As Object, e As EventArgs)
        Try
            Session("ActiveButton") = "Register"
            Response.Redirect(Me.ResolveClientUrl("~\VSTR\Visitor_Reg.aspx"))
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnRegister_Click - " & ex.Message
        End Try
    End Sub

    Protected Sub btnCheckedIn_Click(sender As Object, e As EventArgs)
        Try
            Session("ActiveButton") = "CheckedIn"
            Response.Redirect(Me.ResolveClientUrl("~\VSTR\Visitor_CheckIn.aspx"))
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnCheckedIn_Click - " & ex.Message
        End Try
    End Sub

    Protected Sub btnCheckedOut_Click(sender As Object, e As EventArgs)
        Try
            Session("ActiveButton") = "CheckedOut"
            Response.Redirect(Me.ResolveClientUrl("~\VSTR\Visitor_CheckOut.aspx"))
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnCheckedOut_Click - " & ex.Message
        End Try
    End Sub

    Protected Sub btnHistory_Click(sender As Object, e As EventArgs)
        Try
            Session("ActiveButton") = "History"
            Response.Redirect(Me.ResolveClientUrl("~\VSTR\Visitor_History.aspx"))
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnHistory_Click - " & ex.Message
        End Try
    End Sub

#Region "Display Value"

    Public Property Version() As String
        Get
            Return txtVersion.Text
        End Get

        Set(ByVal value As String)
            txtVersion.Text = value
        End Set
    End Property

    Public Property ScreenNbr() As String
        Get
            Return txtScreenNbr.Text
        End Get

        Set(ByVal value As String)
            txtScreenNbr.Text = value
        End Set
    End Property

    Public Property CurrentEmpID() As String
        Get
            Return txtEmpID.Text
        End Get

        Set(ByVal value As String)
            txtEmpID.Text = value
        End Set
    End Property

    Public Property IPAddress() As String
        Get
            Return txtIPAddress.Text
        End Get

        Set(ByVal value As String)
            txtIPAddress.Text = value
        End Set
    End Property

    Public Property TicketExpiration() As String
        Get
            Return txtTicketExpiration.Text
        End Get

        Set(ByVal value As String)
            txtTicketExpiration.Text = value
        End Set
    End Property

#End Region



End Class