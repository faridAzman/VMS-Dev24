Imports DevExpress.Web
Imports System.Data
Imports System.Data.SqlClient
Imports DevExpress.Data.Filtering
Imports System.Net.Mail

Public Class Visitor_CheckIn
    Inherits System.Web.UI.Page

    Private xc As New cls_vms
    Private daPV_NoID As SqlDataAdapter
    Private dtPV_NoID As DataTable
    Private dtRecords As DataTable
    Private dtSelect As New DataTable
    Private btnCheckInClicked As Boolean = False

    Private Sub Visitor_List_Init(sender As Object, e As EventArgs) Handles Me.Init
        Dim id As FormsIdentity = CType(User.Identity, FormsIdentity)
        Dim ticket As FormsAuthenticationTicket = id.Ticket
        SqlDataSource1.ConnectionString = cls_vms.cs_vms
        SqlDataSource2.ConnectionString = cls_vms.cs_vms
        SqlDataSource_Transport.ConnectionString = cls_vms.cs_vms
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
        LoadPV_NoID()

    End Sub

    Protected Sub LoadRecord()
        Try
            Dim sql As String = ""
            sql = "SELECT * FROM cv_VS_Visitor_CheckInOut_TEST WHERE CheckOutTime IS NULL ORDER BY ID DESC"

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

        lblPageMsg.Text = ""
        LoadRecord_Page()
    End Sub

    'Protected Sub popup_EditData_WindowCallback(source As Object, e As PopupWindowCallbackArgs)
    '    Dim popupControl As ASPxPopupControl = CType(source, ASPxPopupControl)
    '    Dim selectedID As String = e.Parameter  ' This should be the actual ID value

    '    lblPageMsg.Text = ""

    '    ' Check if ID is valid and proceed
    '    If Not String.IsNullOrEmpty(selectedID) And txtAction.Text = "" Then
    '        txtDocNo_ShowText.Text = selectedID
    '        txtAction.Text = "EDIT"
    '        LoadRecord_Page(selectedID)
    '    Else
    '        ' Handle cases where ID is empty
    '        lblPageMsg.Text = "ID is not valid."
    '    End If
    'End Sub

    Protected Sub LoadRecord_Page()
        Try
            If Trim(lblUserID.Text) = "" Then
                xc.PromptMessage(cls_vms.msg_UserNotFound)
                Exit Sub
            End If

            If txtAction.Text = "NEW" Then
                Generate_DocNo()

                'Clear fields
                cboTypeID.Text = ""
                txtVisitorName.Text = ""
                txtCompany.Text = ""
                txtPhoneNo.Text = ""
                cboGender.Text = ""
                cboCategory.Text = ""
                cboSubCategory.Text = ""
                cboVehicleType.Text = ""
                txtVehicleNo.Text = ""
                cboLocation.Text = ""
                txtPersonToMeet.Text = ""
                txtRegisterNo.Text = ""
                txtContainerNo_IN.Text = ""
                timeArrival.Text = ""
                txtStatus.Text = ""
                checkDelivery.Checked = False
                txtDocNo.Text = ""
                memoRemark.Text = ""
                txtIsotankNo_IN.Text = ""
                cboTransporter.Text = ""
                txtTrailerNo.Text = ""
                txtSealNo_IN.Text = ""
            Else
                'Readonly ID No during edit
                cboNoID.ClientReadOnly = True

                Dim query As String = "SELECT * FROM [VS_Visitor_CheckInOut_TEST] WHERE ID = @ID"
                SqlDataSource2.SelectCommand = query
                SqlDataSource2.SelectParameters.Clear()
                SqlDataSource2.SelectParameters.Add("ID", txtDocNo_ShowText.Text)
                'SqlDataSource2.SelectParameters.Add("ID", ID)
                SqlDataSource2.DataBind()
            End If

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "LoadRecord_Page - " & ex.Message
        End Try

    End Sub

    Protected Sub Generate_DocNo()
        Try
            xc.SetConnOpen_vms()

            Dim m_newnbr As String = ""

            xc.SetConnOpen_vms()
            Dim sql As String = "sp_Visitor_CheckInOut_GetNewID"
            Dim sqlcmd As New SqlCommand(sql, xc.cn_vms)
            With sqlcmd
                .CommandType = CommandType.StoredProcedure
                m_newnbr = .ExecuteScalar
            End With

            txtDocNo_ShowText.Text = m_newnbr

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
            Dim resultStatus As String = ""

            'If Trim(txtDocNo.Text) = "" Then
            '    resultOK = "NO"
            '    errColumn = errColumn & "DocNo, "
            'End If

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

            If Trim(cboLocation.Text) = "" Then
                resultOK = "NO"
                errColumn = errColumn & "Location,"
            End If

            If Trim(cboTransporter.Text) = "" Then
                resultOK = "NO"
                errColumn = errColumn & "Transporter,"
            End If

            If Trim(txtTrailerNo.Text) = "" Then
                resultOK = "NO"
                errColumn = errColumn & "TrailerNo,"
            End If

            'If btnCheckInClicked = False Then
            '    resultOK = "NO CLICK"
            '    errColumn = errColumn & "Please click Check In button!"
            'End If

            'If resultOK = "NO" Then
            '    Return "NO|" & "Below field(s) cannot be blank:" & vbNewLine & errColumn.Substring(0, errColumn.Length)
            'ElseIf resultOK = "NO CLICK" Then
            '    Return "NO|" & errColumn.Substring(0, errColumn.Length - 1)
            'Else
            '    Return "YES|YES"
            'End If

            If Trim(txtStatus.Text) = "IN" Then
                resultStatus = "NO"
                'errColumn = errColumn & "Status"
            End If

            If Trim(cboSubCategory.Text) = "Tanker" And resultOK = "NO" Then
                Return "NO|" & "Msg: Below field(s) cannot be blank:" & vbNewLine & errColumn.Substring(0, errColumn.Length)
            Else
                Return "YES|YES"
            End If

            If resultStatus = "NO" Then
                Return "NO|" & "Msg: This ID already check in"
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
            xc.ConnectTo_vms()
            xc.SetConnOpen_vms()

            Dim action As String = e.Parameter.ToString

            If action = "EDIT" Then

                ' Edit currenct record.
                'Try

                Dim run_ok As String = ""
                Dim run_msg As String = ""

                Dim val As String() = Precheck_Save_OK.ToString.Split("|")
                If val.Length > 0 Then
                    run_ok = val(0)
                    run_msg = val(1)
                End If

                If run_ok = "YES" Then

                    Dim sql1 As String = "UPDATE [VS_Visitor_CheckInOut_TEST] SET [NoID] = @NoID, [TypeID] = @TypeID, [VisitorName] = @VisitorName, [Company] = @Company, [PhoneNo] = @PhoneNo, [Gender] = @Gender, " &
                                         "[Category] = @Category, [SubCategory] = @SubCategory, [VehicleType] = @VehicleType, [VehicleNo] = @VehicleNo, [Location] = @Location, [PersonToMeet] = @PersonToMeet, " &
                                         "[RegisterNo] = @RegisterNo, [ContainerNo_IN] = @ContainerNo_IN, [ArrivalTime] = @ArrivalTime, [Upd_User] = @Upd_User, [Upd_DateTime] = @Upd_DateTime, [Delivery] = @Delivery, [DocNo] = @DocNo, [Remark] = @Remark, [IsotankNo_IN] = @IsotankNo_IN, [Transporter] = @Transporter, [TrailerNo] = @TrailerNo, [SealNo_IN] = @SealNo_IN WHERE [ID] = @ID"
                    Dim sqlcmd1 As New SqlCommand(sql1, xc.cn_vms)
                    With sqlcmd1
                        .Parameters.AddWithValue("@ID", txtDocNo_ShowText.Text)
                        .Parameters.AddWithValue("@NoID", cboNoID.Text)
                        .Parameters.AddWithValue("@TypeID", cboTypeID.Text)
                        .Parameters.AddWithValue("@VisitorName", txtVisitorName.Text)
                        .Parameters.AddWithValue("@Company", txtCompany.Text)
                        .Parameters.AddWithValue("@PhoneNo", txtPhoneNo.Text)
                        .Parameters.AddWithValue("@Gender", cboGender.Text)
                        .Parameters.AddWithValue("@Category", cboCategory.Text)
                        .Parameters.AddWithValue("@SubCategory", cboSubCategory.Text)
                        .Parameters.AddWithValue("@VehicleType", cboVehicleType.Text)
                        .Parameters.AddWithValue("@VehicleNo", txtVehicleNo.Text)
                        .Parameters.AddWithValue("@Location", cboLocation.Text)
                        .Parameters.AddWithValue("@PersonToMeet", txtPersonToMeet.Text)
                        .Parameters.AddWithValue("@RegisterNo", txtRegisterNo.Text)
                        .Parameters.AddWithValue("@ContainerNo_IN", txtContainerNo_IN.Text)
                        .Parameters.AddWithValue("@ArrivalTime", timeArrival.Text)
                        .Parameters.AddWithValue("@Upd_User", lblUserID.Text)
                        .Parameters.AddWithValue("@Upd_DateTime", DateTime.Now)
                        .Parameters.AddWithValue("@CheckInTime", DateTime.Now)
                        .Parameters.AddWithValue("@Delivery", checkDelivery.Checked)
                        .Parameters.AddWithValue("@DocNo", txtDocNo.Text)
                        .Parameters.AddWithValue("@Remark", memoRemark.Text)
                        .Parameters.AddWithValue("@IsotankNo_IN", txtIsotankNo_IN.Text)
                        .Parameters.AddWithValue("@Transporter", If(cboTransporter.Value Is Nothing, "", cboTransporter.Value))
                        .Parameters.AddWithValue("@TrailerNo", txtTrailerNo.Text)
                        .Parameters.AddWithValue("@SealNo_IN", txtSealNo_IN.Text)

                        xc.SetConnOpen_vms()
                        .ExecuteNonQuery()
                    End With

                    'SqlDataSource2.UpdateParameters("ID").DefaultValue = txtDocNo_ShowText.Text
                    'SqlDataSource2.UpdateParameters("Upd_User").DefaultValue = lblUserID.Text
                    'SqlDataSource2.UpdateParameters("Upd_DateTime").DefaultValue = Now
                    'SqlDataSource2.Update()

                    ' If no error.
                    e.Result = "0|"
                Else
                    e.Result = "1|" & run_msg
                End If

            ElseIf action = "NEW" And IsAlreadyCheckedIn(ID) Then

                Dim run_ok As String = ""
                Dim run_msg As String = ""

                Dim val As String() = Precheck_Save_OK.ToString.Split("|")
                If val.Length > 0 Then
                    run_ok = val(0)
                    run_msg = val(1)
                End If

                If run_ok = "YES" Then

                    Dim sql1 As String = "UPDATE [VS_Visitor_CheckInOut_TEST] SET [NoID] = @NoID, [TypeID] = @TypeID, [VisitorName] = @VisitorName, [Company] = @Company, [PhoneNo] = @PhoneNo, [Gender] = @Gender, " &
                                         "[Category] = @Category, [SubCategory] = @SubCategory, [VehicleType] = @VehicleType, [VehicleNo] = @VehicleNo, [Location] = @Location, [PersonToMeet] = @PersonToMeet, " &
                                         "[RegisterNo] = @RegisterNo, [ContainerNo_IN] = @ContainerNo_IN, [ArrivalTime] = @ArrivalTime, [Upd_User] = @Upd_User, [Upd_DateTime] = @Upd_DateTime, [Delivery] = @Delivery, [DocNo] = @DocNo, [Remark] = @Remark, [IsotankNo_IN] = @IsotankNo_IN, [Transporter] = @Transporter, [TrailerNo] = @TrailerNo, [SealNo_IN] = @SealNo_IN WHERE [ID] = @ID"
                    Dim sqlcmd1 As New SqlCommand(sql1, xc.cn_vms)
                    With sqlcmd1
                        .Parameters.AddWithValue("@ID", txtDocNo_ShowText.Text)
                        .Parameters.AddWithValue("@NoID", cboNoID.Text)
                        .Parameters.AddWithValue("@TypeID", cboTypeID.Text)
                        .Parameters.AddWithValue("@VisitorName", txtVisitorName.Text)
                        .Parameters.AddWithValue("@Company", txtCompany.Text)
                        .Parameters.AddWithValue("@PhoneNo", txtPhoneNo.Text)
                        .Parameters.AddWithValue("@Gender", cboGender.Text)
                        .Parameters.AddWithValue("@Category", cboCategory.Text)
                        .Parameters.AddWithValue("@SubCategory", cboSubCategory.Text)
                        .Parameters.AddWithValue("@VehicleType", cboVehicleType.Text)
                        .Parameters.AddWithValue("@VehicleNo", txtVehicleNo.Text)
                        .Parameters.AddWithValue("@Location", cboLocation.Text)
                        .Parameters.AddWithValue("@PersonToMeet", txtPersonToMeet.Text)
                        .Parameters.AddWithValue("@RegisterNo", txtRegisterNo.Text)
                        .Parameters.AddWithValue("@ContainerNo_IN", txtContainerNo_IN.Text)
                        .Parameters.AddWithValue("@ArrivalTime", timeArrival.Text)
                        .Parameters.AddWithValue("@Upd_User", lblUserID.Text)
                        .Parameters.AddWithValue("@Upd_DateTime", DateTime.Now)
                        .Parameters.AddWithValue("@CheckInTime", DateTime.Now)
                        .Parameters.AddWithValue("@Delivery", checkDelivery.Checked)
                        .Parameters.AddWithValue("@DocNo", txtDocNo.Text)
                        .Parameters.AddWithValue("@Remark", memoRemark.Text)
                        .Parameters.AddWithValue("@IsotankNo_IN", txtIsotankNo_IN.Text)
                        .Parameters.AddWithValue("@Transporter", If(cboTransporter.Value Is Nothing, "", cboTransporter.Value))
                        .Parameters.AddWithValue("@TrailerNo", txtTrailerNo.Text)
                        .Parameters.AddWithValue("@SealNo_IN", txtSealNo_IN.Text)

                        xc.SetConnOpen_vms()
                        .ExecuteNonQuery()
                    End With

                    'SqlDataSource2.UpdateParameters("ID").DefaultValue = txtDocNo_ShowText.Text
                    'SqlDataSource2.UpdateParameters("Upd_User").DefaultValue = lblUserID.Text
                    'SqlDataSource2.UpdateParameters("Upd_DateTime").DefaultValue = Now
                    'SqlDataSource2.Update()

                    ' If no error.
                    e.Result = "0|"
                Else
                    e.Result = "1|" & run_msg
                End If

            Else

                Dim run_ok As String = ""
                Dim run_msg As String = ""
                Dim val As String() = Precheck_Save_OK.ToString.Split("|")
                If val.Length > 0 Then
                    run_ok = val(0)
                    run_msg = val(1)
                End If

                If run_ok = "YES" Then

                    Dim sql1 As String = "INSERT INTO VS_Visitor_CheckInOut_TEST (ID, NoID, TypeID, VisitorName, Company, PhoneNo, Gender, Category, SubCategory, VehicleType, VehicleNo, Location, " &
                                         "PersonToMeet, RegisterNo, ContainerNo_IN, ArrivalTime, Upd_User, Upd_DateTime, Delivery, DocNo, Remark, IsotankNo_IN, Transporter, TrailerNo, SealNo_IN) " &
                                         "VALUES (@ID, @NoID, @TypeID, @VisitorName, @Company, @PhoneNo, @Gender, @Category, @SubCategory, @VehicleType, @VehicleNo, @Location, " &
                                         "@PersonToMeet, @RegisterNo, @ContainerNo_IN, @ArrivalTime, @Upd_User, @Upd_DateTime, @Delivery, @DocNo, @Remark, @IsotankNo_IN, @Transporter, @TrailerNo, @SealNo_IN) "

                    Dim sqlcmd1 As New SqlCommand(sql1, xc.cn_vms)
                    With sqlcmd1
                        .Parameters.AddWithValue("@ID", txtDocNo_ShowText.Text)
                        .Parameters.AddWithValue("@NoID", cboNoID.Text)
                        .Parameters.AddWithValue("@TypeID", cboTypeID.Text)
                        .Parameters.AddWithValue("@VisitorName", txtVisitorName.Text)
                        .Parameters.AddWithValue("@Company", txtCompany.Text)
                        .Parameters.AddWithValue("@PhoneNo", txtPhoneNo.Text)
                        .Parameters.AddWithValue("@Gender", cboGender.Text)
                        .Parameters.AddWithValue("@Category", cboCategory.Text)
                        .Parameters.AddWithValue("@SubCategory", cboSubCategory.Text)
                        .Parameters.AddWithValue("@VehicleType", cboVehicleType.Text)
                        .Parameters.AddWithValue("@VehicleNo", txtVehicleNo.Text)
                        .Parameters.AddWithValue("@Location", cboLocation.Text)
                        .Parameters.AddWithValue("@PersonToMeet", txtPersonToMeet.Text)
                        .Parameters.AddWithValue("@RegisterNo", txtRegisterNo.Text)
                        .Parameters.AddWithValue("@ContainerNo_IN", txtContainerNo_IN.Text)
                        .Parameters.AddWithValue("@ArrivalTime", timeArrival.Text)
                        .Parameters.AddWithValue("@Upd_User", lblUserID.Text)
                        .Parameters.AddWithValue("@Upd_DateTime", DateTime.Now)
                        .Parameters.AddWithValue("@CheckInTime", DateTime.Now)
                        .Parameters.AddWithValue("@Delivery", checkDelivery.Checked)
                        .Parameters.AddWithValue("@DocNo", txtDocNo.Text)
                        .Parameters.AddWithValue("@Remark", memoRemark.Text)
                        .Parameters.AddWithValue("@IsotankNo_IN", txtIsotankNo_IN.Text)
                        .Parameters.AddWithValue("@Transporter", If(cboTransporter.Value Is Nothing, "", cboTransporter.Value))
                        .Parameters.AddWithValue("@TrailerNo", txtTrailerNo.Text)
                        .Parameters.AddWithValue("@SealNo_IN", txtSealNo_IN.Text)

                        xc.SetConnOpen_vms()
                        .ExecuteNonQuery()
                    End With

                    'SqlDataSource2.InsertParameters("ID").DefaultValue = txtDocNo_ShowText.Text
                    'SqlDataSource2.InsertParameters("Upd_User").DefaultValue = lblUserID.Text
                    'SqlDataSource2.InsertParameters("Upd_DateTime").DefaultValue = Now
                    'SqlDataSource2.Insert()

                    ' If no error.
                    e.Result = "0|"
                Else
                    e.Result = "1|" & run_msg
                End If

            End If

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "cp_Update_Callback - " & ex.Message
            e.Result = "1|" & ex.Message
        Finally
            xc.SetConnClose_vms()
        End Try
    End Sub

#End Region


#Region "Update Check In / Out DateTime"

    Protected Sub btnCheckIn_Click(sender As Object, e As EventArgs)
        Dim ID As String = txtDocNo_ShowText.Text
        btnCheckInClicked = True
        If Not IsAlreadyCheckedIn(ID) Then
            CheckIn(ID)
            lblPageMsg.Text = "Checked in successfully at " & DateTime.Now.ToString()
        Else
            lblPageMsg.Text = "You have already checked in."
        End If
    End Sub

    Private Function IsAlreadyCheckedIn(ID As String) As Boolean
        ' Check if the user has already checked in for the day
        ' Replace with actual database check
        xc.ConnectTo_vms()
        Try
            Dim sql As String = "SELECT COUNT(*) FROM VS_Visitor_CheckInOut_TEST WHERE ID = '" & txtDocNo_ShowText.Text & "' and CheckInTime IS NOT NULL "
            Dim sqlcmd As New SqlCommand(sql, xc.cn_vms)
            'sqlcmd.Parameters.AddWithValue("@DocNo", DocNo)
            xc.SetConnOpen_vms()
            Dim record As Integer = sqlcmd.ExecuteScalar
            Return record > 0

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "IsAlreadyCheckedIn - " & ex.Message
        End Try
    End Function

    Private Sub CheckIn(ID As String)
        ' Insert check-in time into database
        xc.ConnectTo_vms()
        Try
            xc.SetConnOpen_vms()

            If txtAction.Text = "NEW" Then
                Dim sql1 As String = "INSERT INTO VS_Visitor_CheckInOut_TEST (ID, NoID, TypeID, VisitorName, Company, PhoneNo, Gender, Category, SubCategory, VehicleType, VehicleNo, Location, " &
                                         "PersonToMeet, RegisterNo, ContainerNo_IN, ArrivalTime, Status, CheckInTime, Upd_User, Upd_DateTime, Delivery, DocNo, Remark, IsotankNo_IN, Transporter, TrailerNo, SealNo_IN) " &
                                         "VALUES (@ID, @NoID, @TypeID, @VisitorName, @Company, @PhoneNo, @Gender, @Category, @SubCategory, @VehicleType, @VehicleNo, @Location, " &
                                         "@PersonToMeet, @RegisterNo, @ContainerNo_IN, @ArrivalTime, @Status, @CheckInTime, @Upd_User, @Upd_DateTime, @Delivery, @DocNo, @Remark, @IsotankNo_IN, @Transporter, @TrailerNo, @SealNo_IN) "
                Dim sqlcmd1 As New SqlCommand(sql1, xc.cn_vms)
                With sqlcmd1
                    .Parameters.AddWithValue("@ID", txtDocNo_ShowText.Text)
                    .Parameters.AddWithValue("@NoID", cboNoID.Text)
                    .Parameters.AddWithValue("@TypeID", cboTypeID.Text)
                    .Parameters.AddWithValue("@VisitorName", txtVisitorName.Text)
                    .Parameters.AddWithValue("@Company", txtCompany.Text)
                    .Parameters.AddWithValue("@PhoneNo", txtPhoneNo.Text)
                    .Parameters.AddWithValue("@Gender", cboGender.Text)
                    .Parameters.AddWithValue("@Category", cboCategory.Text)
                    .Parameters.AddWithValue("@SubCategory", cboSubCategory.Text)
                    .Parameters.AddWithValue("@VehicleType", cboVehicleType.Text)
                    .Parameters.AddWithValue("@VehicleNo", txtVehicleNo.Text)
                    .Parameters.AddWithValue("@Location", cboLocation.Text)
                    .Parameters.AddWithValue("@PersonToMeet", txtPersonToMeet.Text)
                    .Parameters.AddWithValue("@RegisterNo", txtRegisterNo.Text)
                    .Parameters.AddWithValue("@ContainerNo_IN", txtContainerNo_IN.Text)
                    .Parameters.AddWithValue("@ArrivalTime", timeArrival.Text)
                    .Parameters.AddWithValue("@Status", "IN")
                    .Parameters.AddWithValue("@CheckInTime", DateTime.Now)
                    .Parameters.AddWithValue("@Upd_User", lblUserID.Text)
                    .Parameters.AddWithValue("@Upd_DateTime", DateTime.Now)
                    .Parameters.AddWithValue("@Delivery", checkDelivery.Checked)
                    .Parameters.AddWithValue("@DocNo", txtDocNo.Text)
                    .Parameters.AddWithValue("@Remark", memoRemark.Text)
                    .Parameters.AddWithValue("@IsotankNo_IN", txtIsotankNo_IN.Text)
                    .Parameters.AddWithValue("@Transporter", cboTransporter.Text)
                    .Parameters.AddWithValue("@TrailerNo", txtTrailerNo.Text)
                    .Parameters.AddWithValue("@SealNo_IN", txtSealNo_IN.Text)

                    xc.SetConnOpen_vms()
                    .ExecuteNonQuery()
                End With
            Else
                Dim sql1 As String = "UPDATE [VS_Visitor_CheckInOut_TEST] SET [NoID] = @NoID, [TypeID] = @TypeID, [VisitorName] = @VisitorName, [Company] = @Company, [PhoneNo] = @PhoneNo, [Gender] = @Gender, " &
                                         "[Category] = @Category, [SubCategory] = @SubCategory, [VehicleType] = @VehicleType, [VehicleNo] = @VehicleNo, [Location] = @Location, [PersonToMeet] = @PersonToMeet, " &
                                         "[RegisterNo] = @RegisterNo, [ContainerNo_IN] = @ContainerNo_IN, [ArrivalTime] = @ArrivalTime, Status = @Status, CheckInTime = @CheckInTime, [Upd_User] = @Upd_User, [Upd_DateTime] = @Upd_DateTime, [Delivery] = @Delivery, [DocNo] = @DocNo, [Remark] = @Remark, [IsotankNo_IN] = @IsotankNo_IN, [Transporter] = @Transporter, [TrailerNo] = @TrailerNo, [SealNo_IN] = @SealNo_IN WHERE [ID] = @ID"
                Dim sqlcmd1 As New SqlCommand(sql1, xc.cn_vms)
                With sqlcmd1
                    .Parameters.AddWithValue("@ID", txtDocNo_ShowText.Text)
                    .Parameters.AddWithValue("@NoID", cboNoID.Text)
                    .Parameters.AddWithValue("@TypeID", cboTypeID.Text)
                    .Parameters.AddWithValue("@VisitorName", txtVisitorName.Text)
                    .Parameters.AddWithValue("@Company", txtCompany.Text)
                    .Parameters.AddWithValue("@PhoneNo", txtPhoneNo.Text)
                    .Parameters.AddWithValue("@Gender", cboGender.Text)
                    .Parameters.AddWithValue("@Category", cboCategory.Text)
                    .Parameters.AddWithValue("@SubCategory", cboSubCategory.Text)
                    .Parameters.AddWithValue("@VehicleType", cboVehicleType.Text)
                    .Parameters.AddWithValue("@VehicleNo", txtVehicleNo.Text)
                    .Parameters.AddWithValue("@Location", cboLocation.Text)
                    .Parameters.AddWithValue("@PersonToMeet", txtPersonToMeet.Text)
                    .Parameters.AddWithValue("@RegisterNo", txtRegisterNo.Text)
                    .Parameters.AddWithValue("@ContainerNo_IN", txtContainerNo_IN.Text)
                    .Parameters.AddWithValue("@ArrivalTime", timeArrival.Text)
                    .Parameters.AddWithValue("@Status", "IN")
                    .Parameters.AddWithValue("@Upd_User", lblUserID.Text)
                    .Parameters.AddWithValue("@CheckInTime", DateTime.Now)
                    .Parameters.AddWithValue("@Upd_DateTime", DateTime.Now)
                    .Parameters.AddWithValue("@Delivery", checkDelivery.Checked)
                    .Parameters.AddWithValue("@DocNo", txtDocNo.Text)
                    .Parameters.AddWithValue("@Remark", memoRemark.Text)
                    .Parameters.AddWithValue("@IsotankNo_IN", txtIsotankNo_IN.Text)
                    .Parameters.AddWithValue("@Transporter", cboTransporter.Text)
                    .Parameters.AddWithValue("@TrailerNo", txtTrailerNo.Text)
                    .Parameters.AddWithValue("@SealNo_IN", txtSealNo_IN.Text)

                    xc.SetConnOpen_vms()
                    .ExecuteNonQuery()
                End With
            End If

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "CheckIn - " & ex.Message
        Finally
            xc.SetConnClose_vms()
        End Try
    End Sub

#End Region


#Region "Callback Data"

    Protected Sub cboNoID_CustomFiltering(sender As Object, e As ListEditCustomFilteringEventArgs)
        Dim words() As String = e.Filter.Split(New Char() {" "c}, StringSplitOptions.RemoveEmptyEntries)
        Dim columns() As String = {"NoID", "TypeID", "VisitorName", "Company", "PhoneNo", "Gender", "Category", "SubCategory", "VehicleType", "VehicleNo"}
        e.FilterExpression = GroupOperator.And(words.Select(Function(w) GroupOperator.Or(columns.Select(Function(c) New FunctionOperator(FunctionOperatorType.Contains, New OperandProperty(c), w))))).ToString()
        e.CustomHighlighting = columns.ToDictionary(Function(c) c, Function(c) words)
    End Sub

    Protected Sub cb_NoID_Callback(source As Object, e As CallbackEventArgs)
        Try
            ' To get other column value from combobox drop down list.
            Dim val As String = e.Parameter.ToString
            Dim foundRows() As DataRow
            foundRows = dtPV_NoID.Select("NoID = '" & cboNoID.Text & "'")

            If foundRows.Length > 0 Then
                Dim columnValue1 = foundRows(0)("TypeID").ToString
                Dim columnValue2 = foundRows(0)("VisitorName").ToString
                Dim columnValue3 = foundRows(0)("Company").ToString
                Dim columnValue4 = foundRows(0)("PhoneNo").ToString
                Dim columnValue5 = foundRows(0)("Gender").ToString
                Dim columnValue6 = foundRows(0)("Category").ToString
                Dim columnValue7 = foundRows(0)("SubCategory").ToString
                Dim columnValue8 = foundRows(0)("VehicleType").ToString
                Dim columnValue9 = foundRows(0)("VehicleNo").ToString



                Dim separator = "|"
                Dim resultString = String.Format("{0}{1}{2}{3}{4}{5}{6}{7}{8}{9}{10}{11}{12}{13}{14}{15}{16}", columnValue1, separator, columnValue2, separator, columnValue3, separator, columnValue4, separator, columnValue5, separator, columnValue6, separator, columnValue7, separator, columnValue8, separator, columnValue9, separator)

                e.Result = resultString
            Else
                e.Result = ""
            End If

        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "cb_NoID_Callback - " & ex.Message
        End Try
    End Sub

    Protected Sub LoadPV_NoID()
        Try
            xc.SetConnOpen_vms()
            Dim sql As String = "Select NoID, TypeID, VisitorName, Company, PhoneNo, Gender, Category, SubCategory, VehicleNo, VehicleType From VS_Visitor_Info_TEST"
            daPV_NoID = New SqlDataAdapter(sql, xc.cn_vms)
            dtPV_NoID = New DataTable
            daPV_NoID.Fill(dtPV_NoID)
            cboNoID.DataSource = dtPV_NoID
            cboNoID.DataBind()
        Catch ex As Exception
            lblErrMsg.Visible = True
            lblErrMsg.Text = "LoadPV_NoID - " & ex.Message
        Finally
            xc.SetConnClose_vms()
        End Try
    End Sub

#End Region


End Class