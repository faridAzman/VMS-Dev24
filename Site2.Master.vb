Public Class Site2
    Inherits System.Web.UI.MasterPage

    Private xc As New cls_vms

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        txtVersion.Text = cls_vms.GLB_Version
        lblUserID.Text = Session("UserID")
        lblIPAddress.Text = "[" & xc.GetIPAddr & "]"
        Session("IP") = lblIPAddress.Text
    End Sub

End Class