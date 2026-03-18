Imports DevExpress.Web
Imports System.Data
Imports System.Data.SqlClient
Imports DevExpress.Data.Filtering
Imports System.Net.Mail

Public Class Visitor_Reg
    Inherits System.Web.UI.Page

    Private xc As New cls_vms
    Private dtSelect As New DataTable
    Private btnCheckInClicked As Boolean = False

    Private Sub Visitor_List_Init(sender As Object, e As EventArgs) Handles Me.Init
        Dim id As FormsIdentity = CType(User.Identity, FormsIdentity)
        Dim ticket As FormsAuthenticationTicket = id.Ticket
        SqlDataSource1.ConnectionString = cls_vms.cs_vms
        SqlDataSource2.ConnectionString = cls_vms.cs_vms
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
            Dim sql As String = ""
            sql = "SELECT * FROM VS_Visitor_Info_TEST ORDER BY VisitorID DESC"

            SqlDataSource1.SelectCommand = sql
            ASPxGridView1.DataBind()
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


#Region "Popup Edit Visitor"

    Protected Sub popup_EditData_WindowCallback(source As Object, e As PopupWindowCallbackArgs)
        Dim popupControl As ASPxPopupControl = CType(source, ASPxPopupControl)

        If txtAction.Text = "EDIT" Then
            txtIDNo.Enabled = False
            txtIDNo.BackColor = System.Drawing.SystemColors.Control
            txtIDNo.ForeColor = System.Drawing.Color.Black
        Else
            txtIDNo.BackColor = System.Drawing.Color.Transparent
        End If

        lblPageMsg.Text = ""

        LoadRecord_Page()
    End Sub

    Protected Sub LoadRecord_Page()
        If Trim(lblUserID.Text) = "" Then
            xc.PromptMessage(cls_vms.msg_UserNotFound)
            Exit Sub
        End If

        If txtAction.Text = "NEW" Then
            Generate_DocNo_NEW()

            txtIDNo.Text = ""
            cboTypeID.Text = ""
            txtVisitorName.Text = ""
            txtCompany.Text = ""
            txtPhoneNo.Text = ""
            cboGender.Text = ""
            cboCategory.Text = ""
            cboSubCategory.Text = ""
            cboVehicleType.Text = ""
            txtVehicleNo.Text = ""
            'cboDuration.Text = ""
            'cboLocation.Text = ""
        Else
            SqlDataSource2.SelectCommand = "SELECT * FROM [VS_Visitor_Info_TEST] WHERE VisitorID = '" & txtVisitorID_ShowText.Text & "'"
            SqlDataSource2.DataBind()
        End If

    End Sub

    Protected Sub Generate_DocNo_NEW()
        Try
            xc.SetConnOpen_vms()

            Dim m_newnbr As String = ""

            xc.SetConnOpen_vms()
            Dim sql As String = "sp_Visitor_GetNewID_NEW"
            Dim sqlcmd As New SqlCommand(sql, xc.cn_vms)
            With sqlcmd
                .CommandType = CommandType.StoredProcedure
                m_newnbr = .ExecuteScalar
            End With

            txtVisitorID_ShowText.Text = m_newnbr

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "Generate_DocNo - " & ex.Message
        Finally
            xc.SetConnClose_vms()
        End Try

    End Sub

#End Region


#Region "Insert / Update Visitor"

    Private Function Precheck_Save_OK() As String
        Try
            Dim resultOK As String = ""
            Dim errColumn As String = ""

            If Trim(txtIDNo.Text) = "" Then
                resultOK = "NO"
                errColumn = errColumn & "NoID, "
            End If

            If Trim(cboTypeID.Text) = "" Then
                resultOK = "NO"
                errColumn = errColumn & "TypeID, "
            End If

            If Trim(txtVisitorName.Text) = "" Then
                resultOK = "NO"
                errColumn = errColumn & "VisitorName, "
            End If

            If Trim(txtCompany.Text) = "" Then
                resultOK = "NO"
                errColumn = errColumn & "Company, "
            End If

            If Trim(txtPhoneNo.Text) = "" Then
                resultOK = "NO"
                errColumn = errColumn & "PhoneNo, "
            End If

            If Trim(cboGender.Text) = "" Then
                resultOK = "NO"
                errColumn = errColumn & "Gender, "
            End If

            If Trim(cboCategory.Text) = "" Then
                resultOK = "NO"
                errColumn = errColumn & "Category, "
            End If

            If resultOK = "NO" Then
                Return "NO|" & "Below field(s) cannot be blank:" & vbNewLine & errColumn.Substring(0, errColumn.Length)
            Else
                Return "YES|YES"
            End If

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "Precheck_Save_OK - " & ex.Message
            Return "NO|" & ex.Message
        End Try
    End Function

    Protected Sub cp_Update_Callback(source As Object, e As DevExpress.Web.CallbackEventArgs)
        Try
            Dim action As String = e.Parameter.ToString
            Dim idLengthLimit As Integer = 0
            Dim errorMessage As String = ""

            ' Determine the length limit based on TypeID selection
            Select Case cboTypeID.SelectedItem.Text
                Case "IC"
                    idLengthLimit = 12
                Case "Passport"
                    idLengthLimit = 8
                Case "Driving License"
                    idLengthLimit = 10
                Case "Vehicle License"
                    idLengthLimit = 8
                Case Else
                    idLengthLimit = 0 ' No limit for unknown TypeID
            End Select

            ' Check if IDNo exceeds the limit
            If txtIDNo.Text.Length > idLengthLimit Then
                errorMessage = txtIDNo.Text & " has exceeded the length limit of " & idLengthLimit & " characters."
                e.Result = "1|" & errorMessage
                Return
            End If

            If action = "EDIT" Then
                ' Edit current record.
                Try
                    Dim run_ok As String = ""
                    Dim run_msg As String = ""
                    Dim val As String() = Precheck_Save_OK.ToString.Split("|")
                    If val.Length > 0 Then
                        run_ok = val(0)
                        run_msg = val(1)
                    End If

                    If run_ok = "YES" Then
                        SqlDataSource2.UpdateParameters("VisitorID").DefaultValue = txtVisitorID_ShowText.Text
                        SqlDataSource2.UpdateParameters("Upd_User").DefaultValue = lblUserID.Text
                        SqlDataSource2.UpdateParameters("Upd_DateTime").DefaultValue = Now
                        SqlDataSource2.Update()

                        ' If no error.
                        e.Result = "0|"
                    Else
                        e.Result = "1|" & run_msg
                    End If
                Catch ex As Exception
                    e.Result = "1|" & ex.Message
                End Try
            Else
                ' Add new record.
                Try
                    Dim run_ok As String = ""
                    Dim run_msg As String = ""
                    Dim val As String() = Precheck_Save_OK.ToString.Split("|")
                    If val.Length > 0 Then
                        run_ok = val(0)
                        run_msg = val(1)
                    End If

                    If run_ok = "YES" Then
                        xc.SetConnOpen_vms()
                        Dim sql As String = "Select Count(*) From VS_Visitor_Info_TEST Where NoID = '" & txtIDNo.Text & "'"
                        Dim exists As Integer = 0
                        Dim sqlcmd As New SqlCommand(sql, xc.cn_vms)
                        exists = sqlcmd.ExecuteScalar

                        If exists = 0 Then
                            ' Save data.
                            SqlDataSource2.InsertParameters("VisitorID").DefaultValue = txtVisitorID_ShowText.Text
                            SqlDataSource2.InsertParameters("Upd_User").DefaultValue = lblUserID.Text
                            SqlDataSource2.InsertParameters("Upd_DateTime").DefaultValue = Now
                            SqlDataSource2.Insert()

                            e.Result = "0|"
                        Else
                            ' IDNo already exists in system.
                            e.Result = "1|" & txtIDNo.Text.ToString & " already exists in the system."
                        End If
                    Else
                        e.Result = "1|" & run_msg
                    End If
                Catch ex As Exception
                    e.Result = "1|" & ex.Message
                End Try
            End If

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "cp_Update_Callback - " & ex.Message
            e.Result = "1|" & ex.Message
        Finally
            xc.SetConnClose_vms()
        End Try
    End Sub


    Protected Sub Update_Data()
        Try

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "Update_Data - " & ex.Message
        End Try
    End Sub

#End Region


End Class