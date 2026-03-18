Imports System.Data.SqlClient
Imports System.Net.Mail
Imports wagRegister

Public Class _Default
    Inherits System.Web.UI.Page

    Private xc As New cls_vms
    Private regVal As New wagRegister.RegisterF

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        lblErrMsg.Text = ""

        If Trim(lblErrMsg.Text) = "" Then
            lblErrMsg.Visible = False
        Else
            lblErrMsg.Visible = True
        End If

        ' Must start with the below.
        ' Establish a new connection.
        xc.ConnectTo_vms()
    End Sub

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs) Handles btnLogin.Click
        Try
            Session("UserID") = ""
            Session("EmpID") = ""

            If Trim(txtEmpID.Value) = "" Or Trim(txtPassword1.Value) = "" Then
                xc.PromptMessage("User ID and Password cannot be blank.")
                Exit Sub
            End If

            ' Check whether this user has access right?
            If xc.IsEmpExist(txtEmpID.Value, txtPassword1.Value) = False Then
                xc.PromptMessage("The User ID and Password you entered does not match! Please try again.")
                Exit Sub
            Else

                ' After successful validate, set FormsAuthenticationTicket.
                Dim tkt As FormsAuthenticationTicket
                Dim cookiestr As String
                Dim ck As HttpCookie

                tkt = New FormsAuthenticationTicket(1, txtEmpID.Value, DateTime.Now, DateTime.Now.AddMinutes(cls_vms.GLB_EXPIRED_MINS), False, txtEmpID.Value)
                cookiestr = FormsAuthentication.Encrypt(tkt)
                ck = New HttpCookie(FormsAuthentication.FormsCookieName, cookiestr)
                ck.Expires = tkt.Expiration
                ck.Path = FormsAuthentication.FormsCookiePath
                Response.Cookies.Add(ck)

                Session("Expiration") = tkt.Expiration.ToString("o")
            End If

            Session("UserID") = ""
            Session("EmpID") = txtEmpID.Value.ToUpper
            Response.Redirect(Me.ResolveClientUrl("~\VSTR\Visitor_Reg.aspx"))

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnLogin_Click - " & ex.Message
        End Try
    End Sub


#Region "Send"

    Public Shared s_SmtpHost As String
    Public Shared s_SmtpLogin As String
    Public Shared s_SmtpPassword As String
    Public Shared s_SmtpPort As String
    Public Shared s_SmtpEnableSSL As Boolean

    Public Sub GetSmtpSetting(p_type As String)
        Try
            xc.ConnectTo_vms()
            xc.SetConnOpen_vms()
            Dim sql As String = "Select * From sysdb.dbo.SA_Notify_Smtp Where MsgType = '" & p_type & "'"
            Dim dt As New DataTable
            Dim da As New SqlDataAdapter(sql, xc.cn_vms)
            da.Fill(dt)

            If dt.Rows.Count > 0 Then
                s_SmtpHost = dt.Rows.Item(0).Item("SmtpHost")
                s_SmtpLogin = dt.Rows.Item(0).Item("SmtpLogin")
                s_SmtpPassword = dt.Rows.Item(0).Item("SmtpPassword")
                s_SmtpPort = dt.Rows.Item(0).Item("SmtpPort")
                s_SmtpEnableSSL = dt.Rows.Item(0).Item("EnableSSL")
            Else
                s_SmtpHost = ""
                s_SmtpLogin = ""
                s_SmtpPassword = ""
                s_SmtpPort = ""
                s_SmtpEnableSSL = False
            End If
        Catch ex As Exception
        Finally
            xc.SetConnClose_vms()
        End Try
    End Sub

    Public Sub SMTPSend(p_subject As String, p_body As String, p_email As String)
        Dim MailMsg As New MailMessage

        With MailMsg
            .From = New MailAddress("no-reply@nutracor.com")
            .To.Add(p_email)
            .Subject = p_subject
            .Body = p_body
            .Priority = MailPriority.High
            .IsBodyHtml = True
        End With

        GetSmtpSetting("General")
        Dim SmtpMail As New SmtpClient
        SmtpMail.UseDefaultCredentials = False
        SmtpMail.Host = s_SmtpHost
        SmtpMail.Port = s_SmtpPort
        SmtpMail.EnableSsl = s_SmtpEnableSSL
        SmtpMail.Credentials = New Net.NetworkCredential(s_SmtpLogin, s_SmtpPassword)
        SmtpMail.DeliveryMethod = SmtpDeliveryMethod.Network
        SmtpMail.Send(MailMsg)
    End Sub

    Public Function GetPswdEncryptVersion() As String
        Try
            xc.ConnectTo_vms()
            xc.SetConnOpen_vms()
            Dim sql As String = "Select PswdEncryptVersion From sysdb.dbo.SA_Setup"
            Dim sqlcmd As New SqlCommand(sql, xc.cn_vms)
            Dim Ver As String = sqlcmd.ExecuteScalar
            Return Ver
        Catch ex As Exception
            Return ""
        End Try
    End Function

#End Region


#Region "Password"

    Protected Sub btnResetPasswd_Click(sender As Object, e As EventArgs)
        Try
            If Trim(txtEmpID.Value) = "" Then
                xc.PromptMessage("Please key in User ID first.")
                Exit Sub
            End If

            ' Call the popup control.
            lblSendRandom.Text = ""
            ASPxPopupControl1.ShowOnPageLoad = True
            txtEmpID_popup.Text = txtEmpID.Value

            xc.SetConnOpen_vms()
            Dim sql As String = "Select * From VS_Login_Info_TEST Where EmpID = '" & txtEmpID_popup.Text & "'"
            Dim da As New SqlDataAdapter(sql, xc.cn_vms)
            Dim dt As New DataTable
            da.Fill(dt)

            If dt.Rows.Count > 0 Then
                txtEmpName_popup.Text = dt.Rows.Item(0).Item("EmpName")
                txtEmailAddress_popup.Text = dt.Rows.Item(0).Item("Email")
            End If
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnSetPasswd_Click - " & ex.Message
        Finally
            xc.SetConnClose_vms()
        End Try
    End Sub

    Protected Sub btnSendRandom_Click(sender As Object, e As EventArgs)
        Try

            If Trim(txtEmpID_popup.Text) = "" Then
                xc.PromptMessage("User ID cannot be blank.")
                Exit Sub
            End If

            Dim m_VSTRoveKey As String = ""
            Dim rdm As New Random()
            Dim allowCvms() As Char = "abcdefgmnopqr01234ABCDEFGH56789stuvwxyzIJKLOMNOPQRShijklTUVWXYZ".ToCharArray()
            Dim sResult As String = ""

            For i As Integer = 0 To 4 - 1
                sResult += allowCvms(rdm.Next(0, allowCvms.Length))
            Next

            ' This is clear text.
            m_VSTRoveKey = txtEmpID_popup.Text & sResult

            ' This is encoded text.
            Dim enc_passw As String = regVal.EncodePass(m_VSTRoveKey, GetPswdEncryptVersion)

            Dim upd_ok As Boolean = UpdatePasswd_OK(txtEmpID_popup.Text, enc_passw)

            If upd_ok = True Then
                Send_Email(m_VSTRoveKey)
                lblSendRandom.Text = "Password is successfully generated. Please check your email."
                lblSendRandom.ForeColor = System.Drawing.Color.Blue
            Else
                lblSendRandom.Text = "Password is fail to generated. Please contact IT Support."
                lblSendRandom.ForeColor = System.Drawing.Color.Red
            End If

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnSetPasswd_Click - " & ex.Message
        End Try
    End Sub

    Protected Sub btnSendSetOwnPass_Click(sender As Object, e As EventArgs)
        Try
            If Trim(txtPasswd_Current.Text) = "" Then
                lblSendSetOwnPass.Text = "Please key in your current password."
                lblSendSetOwnPass.ForeColor = System.Drawing.Color.Red
                Exit Sub
            End If

            Dim enc_pasw As String = regVal.EncodePass(txtPasswd_Current.Text, GetPswdEncryptVersion)

            xc.SetConnOpen_vms()
            Dim sql As String = "Select * From VS_Login_Info_TEST Where EmpID = '" & txtEmpID_popup.Text & "'"
            Dim da As New SqlDataAdapter(sql, xc.cn_vms)
            Dim dt As New DataTable
            da.Fill(dt)

            If dt.Rows.Count > 0 Then
                If enc_pasw <> dt.Rows.Item(0).Item("EncPasswd") Then
                    lblSendSetOwnPass.Text = "The current password that you entered is not correct. Please try again."
                    lblSendSetOwnPass.ForeColor = System.Drawing.Color.Red
                    Exit Sub
                End If
            End If


            If Trim(txtPasswd_New.Text) = "" Then
                lblSendSetOwnPass.Text = "Please key in your new password."
                lblSendSetOwnPass.ForeColor = System.Drawing.Color.Red
                Exit Sub
            End If

            If Trim(txtPasswd_Reenter.Text) = "" Then
                lblSendSetOwnPass.Text = "Please re-enter your new password."
                lblSendSetOwnPass.ForeColor = System.Drawing.Color.Red
                Exit Sub
            End If


            If txtPasswd_New.Text = txtPasswd_Current.Text Then
                lblSendSetOwnPass.Text = "Please key in password that is not same with the current password."
                lblSendSetOwnPass.ForeColor = System.Drawing.Color.Red
                Exit Sub
            End If



            If txtPasswd_New.Text <> txtPasswd_Reenter.Text Then
                lblSendSetOwnPass.Text = "The password that you re-enter is not match with the new password."
                lblSendSetOwnPass.ForeColor = System.Drawing.Color.Red
                Exit Sub
            End If

            Dim enc_pasw_new As String = regVal.EncodePass(txtPasswd_New.Text, GetPswdEncryptVersion)
            Dim upd_ok As Boolean = UpdatePasswd_OK(txtEmpID_popup.Text, enc_pasw_new)

            If upd_ok = True Then
                Send_Email(txtPasswd_New.Text)
                lblSendSetOwnPass.Text = "Password is successfully updated."
                lblSendSetOwnPass.ForeColor = System.Drawing.Color.Blue
            Else
                lblSendSetOwnPass.Text = "Password is fail to update. Please contact IT Support."
                lblSendSetOwnPass.ForeColor = System.Drawing.Color.Red
            End If


            txtPasswd_Current.Text = ""
            txtPasswd_New.Text = ""
            txtPasswd_Reenter.Text = ""

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "btnSendSetOwnPass_Click - " & ex.Message
        End Try
    End Sub


    Protected Function UpdatePasswd_OK(p_empid As String, p_encpasswd As String) As Boolean
        Try
            xc.SetConnOpen_vms()
            Dim sql3 As String = "Update VS_Login_Info_TEST Set EncPasswd = '" & p_encpasswd & "' Where EmpID = '" & p_empid & "'"
            Dim sqlcmd3 As New SqlCommand(sql3, xc.cn_vms)
            sqlcmd3.ExecuteNonQuery()
            Return True
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "UpdatePasswd_OK - " & ex.Message
            Return False
        Finally
            xc.SetConnClose_vms()
        End Try
    End Function

    Protected Sub Send_Email(p_cleartext As String)
        Try
            Dim eml_body As String = "<html><body>" &
                "Please find your E-Visitor Login as below.<br /><br />" &
                "<p><b>" & txtEmpID_popup.Text & ", " & txtEmpName_popup.Text & "<br />" &
                "Password is " & p_cleartext & "</b></p>" &
                "E-Visitor link as below.<br />" &
                "Link (Internal): <a href=""http://192.168.1.47:8099/"">E-Visitor</a><br />" &
                "Link (External): <a href=""http://app.nutracor.com:8099/"">E-Visitor</a><br />"

            SMTPSend("e-Visitor Login (" & txtEmpID_popup.Text & ")", eml_body, txtEmailAddress_popup.Text)
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "Send_Email - " & ex.Message
        End Try
    End Sub

#End Region



End Class