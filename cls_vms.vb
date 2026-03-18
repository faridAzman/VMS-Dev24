' ###############################################
' Change log:
' 
' 01 Jul 2020.
'    1. Add in QC Inspection for Container (MBQC002).
' ###############################################

Imports System.Data.SqlClient

Public Class cls_vms

    Public Const GLB_Version = "VMS 1.0.1 © All right reserved."
    Public Const GLB_EXPIRED_MINS = 60 * 8
    Public Shared GLB_xtraReportPath As String = "C:\Program Files (x86)\nAG\RPT\"


#Region "vms Connection"

    Public Shared cs_vms As String = "Data Source=192.168.1.50;Initial Catalog=CommonDB;" &
        "Persist Security Info=False;User ID=ahmad.farid;Password=af0148**"

    'Public Shared cs_vms_DEMO As String = "Data Source=NB-WASB11\SQLEXPRESS;Initial Catalog=DEMO;" &
    '    "Persist Security Info=False;User ID=sa;Password=abc123$$"

    Public cn_vms As New SqlConnection

    Public Sub ConnectTo_vms()
        ' Just create new connection. Don't open the connection first.
        cn_vms = New SqlConnection(cs_vms)
    End Sub

    Public Sub SetConnOpen_vms()
        If cn_vms.State = ConnectionState.Closed Then
            cn_vms.Open()
        End If
    End Sub

    Public Sub SetConnClose_vms()
        If cn_vms.State = ConnectionState.Open Then
            cn_vms.Close()
        End If
    End Sub

#End Region


#Region "Access Right"

    ' Screen number set in WAG System.
    Public Const nbr_PCK_MOD = "vmsP001"    ' Packing module.
    Public Const nbr_LAB_MOD = "vmsB001"    ' Lab module.


    '' Production screen.
    'Public Const nbr_PRD_MOD = "MBPR001"    ' Production module.
    'Public Const nbr_PRD_SolidMix = "MBPR002"
    'Public Const nbr_PRD_Remelt = "MBPR003"
    'Public Const nbr_PRD_Repack = "MBPR004"
    'Public Const nbr_PRD_CaoTopup = "MBPR005"
    'Public Const nbr_PRD_Reprocess = "MBPR006"
    'Public Const nbr_PRD_CaoIssueSM = "MBPR007"


    '' Operation screen.
    'Public Const nbr_OPR_MOD = "MBOP001"



    '' Loading Bay screen.
    'Public Const nbr_XLB_MOD = "mbsL001"    ' Loading Bay module.
    'Public Const nbr_XLB_ContIncoming = "mbsL002"
    'Public Const nbr_XLB_ContStuffing = "mbsL003"
    Public Const nbr_XLB_EDOC1 = "mbsL004"

    '' Warehouse screen.
    'Public Const nbr_WHS_MOD = "vmsW001"    ' Warehouse module.
    'Public Const nbr_WHS_RecFromProd = "vmsW002"
    'Public Const nbr_WHS_WhTransfer = "vmsW003"
    'Public Const nbr_WHS_ResForPacking = "vmsW004"
    'Public Const nbr_WHS_ResForLB = "vmsW005"
    'Public Const nbr_WHS_WhIssue = "vmsW006"
    'Public Const nbr_WHS_RetFromWIP = "vmsW007"
    'Public Const nbr_WHS_CaoTransfer = "vmsW008"

    '' QC screen.
    'Public Const nbr_XQC_MOD = "MBQC001"    ' QC module.
    'Public Const nbr_XQC_InspContainer = "MBQC002"
    'Public Const nbr_XQC_InspStuffing = "MBQC003"
    'Public Const nbr_XQC_ContStatusInq = "MBQC004"


    Public Function IsEmpExist(p_empid As String, p_password As String) As Boolean
        Dim val As Boolean = False

        Try
            SetConnOpen_vms()
            Dim encoded_val As String = EncodePass(p_password)
            Dim sqlstring As String = "Select Count(*) From VS_Login_Info_TEST Where EmpID = '" & p_empid & "' and EncPasswd = '" & encoded_val & "'"
            Dim sqlcmd As New SqlCommand(sqlstring, cn_vms)
            Dim m_exist As Integer = 0
            m_exist = sqlcmd.ExecuteScalar

            If m_exist = 0 Then
                val = False
            Else
                val = True
            End If
        Catch ex As Exception
        Finally
            SetConnClose_vms()
        End Try

        Return val
    End Function

    'Public Function IsUserExist(p_user As String, p_password As String) As Boolean
    '    Dim val As Boolean = False

    '    Try
    '        SetConnOpen_vms()
    '        Dim encoded_val As String = EncodePass(p_password)
    '        Dim sqlstring As String = "Select Count(*) From sysdb.dbo.SA_UserRecord Where UserID = '" & p_user & "' and EncPasswd = '" & encoded_val & "'"
    '        Dim sqlcmd As New SqlCommand(sqlstring, cn_vms)
    '        Dim m_exist As Integer = 0
    '        m_exist = sqlcmd.ExecuteScalar

    '        If m_exist = 0 Then
    '            val = False
    '        Else
    '            val = True
    '        End If
    '    Catch ex As Exception
    '    Finally
    '        SetConnClose_vms()
    '    End Try

    '    Return val
    'End Function

    Public Function IsUserAllowAccess(p_user As String, p_password As String) As Boolean
        Dim val As Boolean = False

        Try
            If p_user.ToUpper = "ADMIN" Then
                Return True
            End If

            SetConnOpen_vms()
            Dim encoded_val As String = EncodePass(p_password)
            Dim sqlstring As String = "Select Count(*) From sysdb.dbo.SA_UserRecord Where Loginmbs = 1 and UserID = '" & p_user & "' and EncPasswd = '" & encoded_val & "'"
            Dim sqlcmd As New SqlCommand(sqlstring, cn_vms)
            Dim m_exist As Integer = 0
            m_exist = sqlcmd.ExecuteScalar

            If m_exist = 0 Then
                val = False
            Else
                val = True
            End If
        Catch ex As Exception
        Finally
            SetConnClose_vms()
        End Try

        Return val
    End Function

    Public Sub InsertEventLog(p_nbr As String, p_action As String, p_descr As String, p_whologin As String, p_screen As String)
        Try
            Dim sql As String = "Insert EventLog_vms (DocNbr, Action, Description, Upd_User, Upd_DateTime, ScreenNbr) " &
            "Values (@DocNbr, @Action, @Description, @Upd_User, @Upd_DateTime, @ScreenNbr)"

            SetConnOpen_vms()
            Dim sqlCmd As New SqlCommand(sql, cn_vms)
            With sqlCmd
                .CommandType = CommandType.Text
                .Parameters.AddWithValue("@DocNbr", p_nbr)
                .Parameters.AddWithValue("@Action", p_action)
                .Parameters.AddWithValue("@Description", p_descr)
                .Parameters.AddWithValue("@Upd_User", p_whologin)
                .Parameters.AddWithValue("@Upd_DateTime", DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"))
                .Parameters.AddWithValue("@ScreenNbr", p_screen)
                .ExecuteNonQuery()
            End With
        Catch ex As Exception
        Finally
            SetConnClose_vms()
        End Try
    End Sub

    ' In vms, just need to set user allow to access the page.
    ' No need to tick AllowUpdate. User who allow to access the page, meaning to do update.
    Public Function IsUserAllowAccessModule(p_user As String, p_screennbr As String) As Boolean
        Dim val As Boolean = False

        Try
            If p_user.ToUpper = "ADMIN" Then
                Return True
            End If

            SetConnOpen_vms()
            Dim sqlString As String = "Select Count(*) From WTSDB.dbo.SA_UserAccess Where ScreenNbr = '" & p_screennbr & "' and UserID = '" & p_user & "'"
            Dim sqlcmd As New SqlCommand(sqlString, cn_vms)
            Dim m_exist As Integer = 0
            m_exist = sqlcmd.ExecuteScalar

            If m_exist = 0 Then
                val = False
            Else
                val = True
            End If
        Catch ex As Exception
        Finally
            SetConnClose_vms()
        End Try

        Return val
    End Function

    Public Function IsUserAllowUnfreeze(p_user As String, p_screennbr As String) As Boolean
        Dim val As Boolean = False

        Try
            If p_user.ToUpper = "ADMIN" Then
                Return True
            End If

            SetConnOpen_vms()
            If p_user.ToString.ToUpper = "ADMIN" Then
                Return True
            End If

            Dim sqlString As String =
                "Select retVal = isnull( " &
                    "Case When FullControl = 0 Then " &
                        "Case When AllowReversal = 0 Then " &
                            "0 " &
                        "Else " &
                            "AllowReversal " &
                        "End " &
                    "Else " &
                        "FullControl " &
                    "End, 0) " &
                "From sysdb.dbo.SA_UserRecord r " &
                "Left Join WTSDB.dbo.SA_UserAccess a on r.UserID = a.UserID and a.ScreenNbr = '" & p_screennbr & "' " &
                "Where r.UserID = '" & p_user & "' "

            Dim sqlCmd As New SqlCommand(sqlString, cn_vms)
            Dim retVal As Integer = 0
            retVal = sqlCmd.ExecuteScalar

            ' If user no right to unfreeze.
            If retVal = 0 Then
                ' check group access - future development
                Return False
            Else
                Return True
            End If

        Catch ex As Exception
        Finally
            SetConnClose_vms()
        End Try

    End Function

    Public Function IsUserAllowUpdate(p_user As String, p_screennbr As String) As Boolean
        Dim val As Boolean = False

        Try
            If p_user.ToString.ToUpper = "ADMIN" Then
                Return True
            End If

            SetConnOpen_vms()
            Dim sqlString As String =
                "Select retVal = isnull( " &
                    "Case When FullControl = 0 Then " &
                        "Case When AllowUpdate = 0 Then " &
                            "0 " &
                        "Else " &
                            "AllowUpdate " &
                        "End " &
                    "Else " &
                        "FullControl " &
                    "End, 0) " &
                "From sysdb.dbo.SA_UserRecord r " &
                "Left Join WTSDB.dbo.SA_UserAccess a on r.UserID = a.UserID and a.ScreenNbr = '" & p_screennbr & "' " &
                "Where r.UserID = '" & p_user & "' "

            Dim sqlCmd As New SqlCommand(sqlString, cn_vms)
            Dim retVal As Integer = 0
            retVal = sqlCmd.ExecuteScalar

            ' If user no right to unfreeze.
            If retVal = 0 Then
                ' check group access - future development
                Return False
            Else
                Return True
            End If

        Catch ex As Exception
        Finally
            SetConnClose_vms()
        End Try

    End Function

    Public Function IsUserAllowCancel(p_user As String, p_screennbr As String) As Boolean
        Dim val As Boolean = False

        Try
            If p_user.ToString.ToUpper = "ADMIN" Then
                Return True
            End If

            SetConnOpen_vms()
            Dim sqlString As String =
                "Select retVal = isnull( " &
                    "Case When FullControl = 0 Then " &
                        "Case When AllowCancel = 0 Then " &
                            "0 " &
                        "Else " &
                            "AllowCancel " &
                        "End " &
                    "Else " &
                        "FullControl " &
                    "End, 0) " &
                "From sysdb.dbo.SA_UserRecord r " &
                "Left Join WTSDB.dbo.SA_UserAccess a on r.UserID = a.UserID and a.ScreenNbr = '" & p_screennbr & "' " &
                "Where r.UserID = '" & p_user & "' "

            Dim sqlCmd As New SqlCommand(sqlString, cn_vms)
            Dim retVal As Integer = 0
            retVal = sqlCmd.ExecuteScalar

            ' If user no right to unfreeze.
            If retVal = 0 Then
                ' check group access - future development
                Return False
            Else
                Return True
            End If

        Catch ex As Exception
        Finally
            SetConnClose_vms()
        End Try
    End Function

    Public Function YearClose_Yes(p_yr As Integer) As Boolean
        Try
            SetConnOpen_vms()
            Dim sql As String = "Select * From APR_Year Where DocYear = " & p_yr
            Dim da As New SqlDataAdapter(sql, cn_vms)
            Dim dt As New DataTable
            da.Fill(dt)
            If dt.Rows.Count > 0 Then
                Return CBool(dt.Rows.Item(0).Item("Closed"))
            Else
                ' Purposely set it true so that lock the record.
                Return True
            End If
        Catch ex As Exception
            ' Purposely set it true so that lock the record.
            Return True
        Finally
            SetConnClose_vms()
        End Try
    End Function


#End Region


#Region "Admin Module"

    Public Function isUserAdmin(p_user As String) As Boolean
        'Try
        '    ConnectTo_custdb("WTSB")
        '    SetConnOpen_custdb()
        '    Dim sql33 As String = "Select * From Cust_UserRecord Where UserID = '" & p_user & "'"
        '    Dim da33 As New SqlDataAdapter(sql33, cn_custdb)
        '    Dim dt33 As New DataTable
        '    da33.Fill(dt33)

        '    Dim isAdmin As Boolean = False
        '    If dt33.Rows.Count > 0 Then
        '        isAdmin = dt33.Rows.Item(0).Item("FlgAdmin")
        '    End If

        '    Return isAdmin

        'Catch ex As Exception
        '    Return False
        'Finally
        '    SetConnClose_custdb()
        'End Try
    End Function


    Public Function IsUserAllowUpdate(ByVal p_screennbr As String, ByVal p_user As String, p_company As String) As Boolean
        'Dim val As Boolean = False
        'Try
        '    ConnectTo_custdb(p_company)
        '    SetConnOpen_custdb()
        '    Dim sql12 As String = "Select Count(*) From Cust_UserRecord Where FlgAdmin = 1 and UserID = '" & p_user & "'"
        '    Dim sqlcmd12 As New SqlCommand(sql12, cn_custdb)
        '    Dim count12 As Integer = sqlcmd12.ExecuteScalar

        '    If count12 > 0 Then
        '        Return True
        '    End If


        '    If p_user.ToString.ToUpper = "ADMIN" Then
        '        Return True
        '    End If

        '    SetConnOpen_custdb()
        '    Dim sqlString As String =
        '        "Select retVal = isnull( " &
        '            "Case When FullControl = 0 Then " &
        '                "Case When AllowUpdate = 0 Then " &
        '                    "0 " &
        '                "Else " &
        '                    "AllowUpdate " &
        '                "End " &
        '            "Else " &
        '                "FullControl " &
        '            "End, 0) " &
        '        "From Cust_UserRecord r " &
        '        "Left Join Cust_UserAccess a on r.UserID = a.UserID and a.ScreenNbr = '" & p_screennbr & "' " &
        '        "Where r.UserID = '" & p_user & "' "

        '    Dim sqlCmd As New SqlCommand(sqlString, cn_custdb)
        '    Dim retVal As Integer = 0
        '    retVal = sqlCmd.ExecuteScalar

        '    ' If user no right to update.
        '    If retVal = 0 Then
        '        ' check group access - future development
        '        Return False
        '    Else
        '        Return True
        '    End If

        'Catch ex As Exception
        'Finally
        '    SetConnClose_custdb()
        'End Try
    End Function


    'Public Function GetScreenNumber(p_name As String, Optional p_company As String = "") As String
    'Try
    '    ConnectTo_custdb(p_company)
    '    Dim retVal As String = ""
    '    Dim sqlString As String = "Select ScreenNbr From Cust_Screen Where ScreenName = '" & p_name & "'"
    '    Dim sqlCmd As New SqlCommand(sqlString, cn_custdb)
    '    retVal = sqlCmd.ExecuteScalar
    '    Return retVal
    'Catch ex As Exception
    '    Return ""
    'Finally
    '    SetConnClose_custdb()
    'End Try
    'End Function

    'Public Function GetWebLink(p_name As String, Optional p_company As String = "") As String
    'Try
    '    ConnectTo_custdb(p_company)
    '    Dim retVal As String = ""
    '    Dim sqlString As String = "Select WebLink From Cust_Screen Where WebLink <> '' and ScreenName = '" & p_name & "'"
    '    Dim sqlCmd As New SqlCommand(sqlString, cn_custdb)
    '    retVal = sqlCmd.ExecuteScalar
    '    Return retVal
    'Catch ex As Exception
    '    Return ""
    'Finally
    '    SetConnClose_custdb()
    'End Try
    'End Function

#End Region


#Region "Encrypt & Decrypt Word"

    Public Shared dtEncrypt As New DataTable

    Public Sub GetEncryptTable()
        Try
            dtEncrypt = New DataTable

            dtEncrypt.Columns.Add("NormChar", GetType(String))
            dtEncrypt.Columns.Add("DarkChar", GetType(String))

            dtEncrypt.Rows.Add("a", "5")
            dtEncrypt.Rows.Add("b", "*")
            dtEncrypt.Rows.Add("c", "8")
            dtEncrypt.Rows.Add("d", "c")
            dtEncrypt.Rows.Add("e", "g")
            dtEncrypt.Rows.Add("f", "1")
            dtEncrypt.Rows.Add("g", "9")
            dtEncrypt.Rows.Add("h", "z")
            dtEncrypt.Rows.Add("i", "a")
            dtEncrypt.Rows.Add("j", "$")
            dtEncrypt.Rows.Add("k", "@")
            dtEncrypt.Rows.Add("l", "s")
            dtEncrypt.Rows.Add("m", "y")
            dtEncrypt.Rows.Add("n", "S")
            dtEncrypt.Rows.Add("o", "W")
            dtEncrypt.Rows.Add("p", "I")
            dtEncrypt.Rows.Add("q", "T")
            dtEncrypt.Rows.Add("r", "b")
            dtEncrypt.Rows.Add("s", "d")
            dtEncrypt.Rows.Add("t", "#")
            dtEncrypt.Rows.Add("u", "e")
            dtEncrypt.Rows.Add("v", "X")
            dtEncrypt.Rows.Add("w", "f")
            dtEncrypt.Rows.Add("x", "U")
            dtEncrypt.Rows.Add("y", "~")
            dtEncrypt.Rows.Add("z", "!")
            dtEncrypt.Rows.Add("0", "H")
            dtEncrypt.Rows.Add("1", "h")
            dtEncrypt.Rows.Add("2", "o")
            dtEncrypt.Rows.Add("3", "7")
            dtEncrypt.Rows.Add("4", "x")
            dtEncrypt.Rows.Add("5", "0")
            dtEncrypt.Rows.Add("6", "t")
            dtEncrypt.Rows.Add("7", "v")
            dtEncrypt.Rows.Add("8", "2")
            dtEncrypt.Rows.Add("9", "G")
            dtEncrypt.Rows.Add("~", "6")
            dtEncrypt.Rows.Add("!", "u")
            dtEncrypt.Rows.Add("@", "i")
            dtEncrypt.Rows.Add("#", "j")
            dtEncrypt.Rows.Add("$", "w")
            dtEncrypt.Rows.Add("%", "m")
            dtEncrypt.Rows.Add("^", "4")
            dtEncrypt.Rows.Add("&", "k")
            dtEncrypt.Rows.Add("*", "3")
            dtEncrypt.Rows.Add("(", "A")
            dtEncrypt.Rows.Add(")", "E")
            dtEncrypt.Rows.Add("?", "C")
            dtEncrypt.Rows.Add("A", "&")
            dtEncrypt.Rows.Add("B", "P")
            dtEncrypt.Rows.Add("C", "F")
            dtEncrypt.Rows.Add("D", "M")
            dtEncrypt.Rows.Add("E", "K")
            dtEncrypt.Rows.Add("F", "N")
            dtEncrypt.Rows.Add("G", "Y")
            dtEncrypt.Rows.Add("H", "(")
            dtEncrypt.Rows.Add("I", "V")
            dtEncrypt.Rows.Add("J", "Q")
            dtEncrypt.Rows.Add("K", "p")
            dtEncrypt.Rows.Add("L", "D")
            dtEncrypt.Rows.Add("M", "O")
            dtEncrypt.Rows.Add("N", "B")
            dtEncrypt.Rows.Add("O", "Z")
            dtEncrypt.Rows.Add("P", "q")
            dtEncrypt.Rows.Add("Q", "%")
            dtEncrypt.Rows.Add("R", "R")
            dtEncrypt.Rows.Add("S", "l")
            dtEncrypt.Rows.Add("T", "r")
            dtEncrypt.Rows.Add("U", "^")
            dtEncrypt.Rows.Add("V", ")")
            dtEncrypt.Rows.Add("W", "n")
            dtEncrypt.Rows.Add("X", "?")
            dtEncrypt.Rows.Add("Y", "L")
            dtEncrypt.Rows.Add("Z", "J")

        Catch ex As Exception
        End Try
    End Sub

    Public Function GetDarkChar(p_normval As String) As String
        Dim darkval As String = ""
        Try
            GetEncryptTable()

            Dim m_found As Boolean = False
            Dim m_row As DataRow

            For Each m_row In dtEncrypt.Rows
                If m_row("NormChar") = p_normval Then
                    darkval = m_row("DarkChar")
                    m_found = True
                End If
            Next

            If m_found = False Then
                darkval = p_normval
            End If

        Catch ex As Exception
        End Try

        Return darkval
    End Function

    Public Function GetNormChar(p_darkval As String) As String
        Dim normval As String = ""
        Try
            GetEncryptTable()

            Dim m_found As Boolean = False
            Dim m_row As DataRow

            For Each m_row In dtEncrypt.Rows
                If m_row("DarkChar") = p_darkval Then
                    normval = m_row("NormChar")
                    m_found = True
                End If
            Next

            If m_found = False Then
                normval = p_darkval
            End If

        Catch ex As Exception
        End Try

        Return normval
    End Function

    Public Function EncodePass(p_normpass As String) As String
        Dim encodedPass As String = ""
        Try
            If Trim(p_normpass) <> "" Then
                Dim len As Integer = p_normpass.Length

                For i As Integer = 0 To len - 1
                    Dim norm As String = p_normpass.Substring(i, 1)
                    Dim dark As String = GetDarkChar(norm)
                    encodedPass = encodedPass & dark
                Next

            End If
        Catch ex As Exception
        End Try

        Return encodedPass
    End Function

    Public Function DecodePass(p_darkpass As String) As String
        Dim decodedPass As String = ""
        Try
            If Trim(p_darkpass) <> "" Then
                Dim len As Integer = p_darkpass.Length

                For i As Integer = 0 To len - 1
                    Dim dark As String = p_darkpass.Substring(i, 1)
                    Dim norm As String = GetNormChar(dark)
                    decodedPass = decodedPass & norm
                Next

            End If
        Catch ex As Exception
        End Try

        Return decodedPass
    End Function

#End Region


#Region "Other Sub/Function"

    Public Function GetRandomNumber(p_key As String, p_length As Integer) As String
        Dim val As String = ""
        Try
            Dim rdm As New Random()
            Dim allowCvms() As Char = p_key.ToCharArray()
            Dim sResult As String = ""

            For i As Integer = 0 To p_length - 1
                sResult += allowCvms(rdm.Next(0, allowCvms.Length))
            Next

            val = sResult
        Catch ex As Exception
        End Try

        Return val
    End Function

    Public Sub PromptMessage(message As String)
        Dim cleanMessage As String = message.Replace("'", "\'")
        Dim page As Page = HttpContext.Current.CurrentHandler
        Dim script As String = String.Format("alert('{0}');", cleanMessage)
        If (page IsNot Nothing And Not page.ClientScript.IsClientScriptBlockRegistered("alert")) Then
            page.ClientScript.RegisterClientScriptBlock(page.GetType(), "alert", script, True) ' /* addScriptTags */
        End If
    End Sub

    Public Sub PromptMessage_Redirect(msg As String, url As String)
        Dim script As String = "window.onload = function(){ alert('"
        script += msg
        script += "');"
        script += "window.location = '"
        script += url
        script += "'; }"

        Dim page As Page = HttpContext.Current.CurrentHandler
        If (page IsNot Nothing And Not page.ClientScript.IsClientScriptBlockRegistered("Redirect")) Then
            page.ClientScript.RegisterStartupScript(Me.GetType(), "Redirect", script, True)
        End If
    End Sub

    Public Function GetIPAddr() As String
        Dim ipAdd As String = HttpContext.Current.Request.ServerVariables("HTTP_X_FORWARDED_FOR")

        If (String.IsNullOrEmpty(ipAdd)) Then
            ipAdd = HttpContext.Current.Request.ServerVariables("REMOTE_ADDR")
        End If

        Return ipAdd
    End Function

    Public Function GetLoginID() As String
        Dim usrid As String = System.Web.HttpContext.Current.User.Identity.Name

        If System.Web.HttpContext.Current.User.Identity.IsAuthenticated = True Then
            Return usrid
        Else
            Return ""
        End If
    End Function

    Public Function ContainsSpaceInBetweenString(s As String) As Boolean
        If s Is Nothing Then
            Return True
        Else
            If s.Contains(" ") Then
                Return True
            Else
                Return False
            End If
        End If
    End Function

    Public Function ContainsSpecialChars(s As String) As Boolean
        ' allow symbol "-", "/", "(" and ")" - not anymore.
        ' only allow "-".
        Return s.IndexOfAny("[~`!@#$%^&*+=|{}':;.,<>\?()/]".ToCharArray) <> -1
    End Function

    Public Function GetDateIn8to8() As Date
        Dim retDate As Date
        Try
            ' Get hour only.
            Dim hr As Integer = Now.ToString("HH")
            If hr < 8 Then
                retDate = Now.AddDays(-1)
            Else
                retDate = Now
            End If
        Catch ex As Exception
        End Try

        Return retDate
    End Function

    Public Function GetEmpName(empid As String) As String
        Try
            SetConnOpen_vms()
            Dim sql22 As String = "Select * From HR_EmpMaster Where EmpID = '" & empid & "'"
            Dim da22 As New SqlDataAdapter(sql22, cn_vms)
            Dim dt22 As New DataTable
            da22.Fill(dt22)
            If dt22.Rows.Count > 0 Then
                Return dt22.Rows.Item(0).Item("EmpName")
            Else
                Return ""
            End If
        Catch ex As Exception
            Return ""
        Finally
            SetConnClose_vms()
        End Try
    End Function

#End Region


#Region "Common Message"

    Public Const msg_UserNotFound = "User ID not found or Session Expired! Please re-login."
    Public Const msg_UserNoAccessRight = "You have no right to access this page/feature."
    Public Const msg_UserNoUpdateRight = "You have no right to update the record!"

    Public Const msg_UserNoEditRight = "You have no right to edit the record!"
    Public Const msg_UserNoPrintRight = "You have no right to print the record!"

    Public Const msg_UserNoVSTRoveRight = "You have no right to VSTRove the record!"
    Public Const msg_UserNoUndoVSTRoveRight = "You have no right to undo VSTRove the record!"
    Public Const msg_UserNoVerifyRight = "You have no right to Verify the record!"
    Public Const msg_UserNoReversalRight = "You have no right to reverse the record!"
    Public Const msg_UserNoChangeContractRight = "You have no right to Change Contract/Shipment#!"

    Public Const msg_ActionDocSaveOK = "Record save successfully."
    Public Const msg_ActionDocCloseOK = "Record close successfully."
    Public Const msg_ActionDocCancelOK = "Record cancel successfully."

    Public Const msg_DataSymbolAllow = "Only -/() is allow. No other symbol is allow."
    Public Const msg_DataNoSpaceAllow = "No space in between is allow."
    Public Const msg_DataNoBlankValue = "No blank value allow. Please key in the value."
    Public Const msg_ActionSelOneRecord = "No Record is selected. Please select one record only."
    Public Const msg_ActionSelRecords = "Record selected more than one. Please select one record only."

#End Region



End Class
