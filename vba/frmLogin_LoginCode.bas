' VBA code for frmLogin (Arabic). Paste into the Click event of the cmdLogin button on frmLogin
Private Sub cmdLogin_Click()
    On Error GoTo ErrHandler
    Dim db As DAO.Database
    Dim rs As DAO.Recordset
    Dim sUser As String, sPass As String
    sUser = Trim(Me.txtUsername & "")
    sPass = Trim(Me.txtPassword & "")
    If sUser = "" Or sPass = "" Then
        MsgBox "الرجاء إدخال اسم المستخدم وكلمة المرور", vbExclamation, "تسجيل الدخول"
        Exit Sub
    End If
    Set db = CurrentDb()
    Set rs = db.OpenRecordset("SELECT UserID, FullName, [Role] FROM Users WHERE Username = '" & Replace(sUser, "'", "''") & "' AND [Password] = '" & Replace(sPass, "'", "''") & "' AND IsActive=True;")
    If Not rs.EOF Then
        On Error Resume Next
        TempVars.Remove "CurrentUserID"
        TempVars.Remove "CurrentUserName"
        TempVars.Remove "CurrentUserFullName"
        TempVars.Remove "CurrentUserRole"
        On Error GoTo ErrHandler
        TempVars.Add "CurrentUserID", rs!UserID
        TempVars.Add "CurrentUserName", sUser
        TempVars.Add "CurrentUserFullName", rs!FullName
        TempVars.Add "CurrentUserRole", rs!Role
        DoCmd.OpenForm "frmMain"
        DoCmd.Close acForm, Me.Name
    Else
        MsgBox "اسم المستخدم أو كلمة المرور غير صحيح", vbExclamation, "تسجيل الدخول"
        Me.txtPassword = ""
        Me.txtPassword.SetFocus
    End If

CleanUp:
    On Error Resume Next
    If Not rs Is Nothing Then rs.Close
    Set rs = Nothing
    Set db = Nothing
    Exit Sub

ErrHandler:
    MsgBox "حدث خطأ: " & Err.Description, vbCritical, "خطأ"
    Resume CleanUp
End Sub
