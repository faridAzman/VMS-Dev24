Public Class MainMenu
    Inherits System.Web.UI.Page

    Private xc As New cls_vms

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        lblScreenNbr.Text = "" 'not using here.
        lblUserID.Text = Session("UserID")
        lblIP.Text = Session("IP")
        lblErrMsg.Text = ""

        If Trim(lblErrMsg.Text) = "" Then
            lblErrMsg.Visible = False
        Else
            lblErrMsg.Visible = True
        End If

        xc.ConnectTo_vms()
    End Sub

    Protected Sub btnVisitor_Click(sender As Object, e As EventArgs) Handles btnVisitor.Click
        Try
            '    If xc.IsUserAllowAccessModule(lblUserID.Text, cls_vms.nbr_XLB_MOD) = False Then
            '        xc.PromptMessage("You have no access to this screen! Please try again.")
            '        Exit Sub
            '    End If

            Response.Redirect(Me.ResolveClientUrl("~\MainMenu_Visitor.aspx"))
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnVisitor_Click - " & ex.Message
        End Try
    End Sub

    Protected Sub btnAdmin_Click(sender As Object, e As EventArgs) Handles btnAdmin.Click
        Try
            'If xc.IsUserAllowAccessModule(lblUserID.Text, cls_vms.nbr_XLB_MOD) = False Then
            '    xc.PromptMessage("You have no access to this screen! Please try again.")
            '    Exit Sub
            'End If

            Response.Redirect(Me.ResolveClientUrl("~\MainMenu_Admin.aspx"))
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnAdmin_Click - " & ex.Message
        End Try
    End Sub
End Class