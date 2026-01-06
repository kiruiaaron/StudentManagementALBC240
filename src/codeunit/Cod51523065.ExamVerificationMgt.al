codeunit 51523065 "Exam Verification Mgt"
{

    trigger OnRun()
    var
        StudentInfo: BigText;
    begin
        //GetStudentDetails('24/06312',StudentInfo);
        //MESSAGE('%1',StudentInfo);
        //ConvertPictureToBase64('24/00258');
    end;

    var
        ApplicationSetup: Record "Application Setup";
       //TODO JsonString: DotNet String;
        JObject: JsonObject;
        ArrayString: Text;
        JsonArray: JsonArray;
        JToken: JsonToken;
        TempJObject: JsonObject;
      //todo  JsonTextWriter: Dotnet JsonTextWriter;
        //todo StringBuilder: DotNet StringBuilder;
        //todo StringWriter: DotNet StringWriter;
        //todo JsonFormatting: DotNet Formatting;
        GlobalNULL: Variant;
        ExamVerificationSetup: Record "Exam Verification Setup";

    //todo local procedure GenerateQRCodeInfo(StudentNo: Code[20];var ReferenceNoBigText: BigText;var StudentInfoBase64Text: BigText;var TempBlob: Record "99008535")
    // var
    //     StudentInfo: BigText;
    //     HttpUtility: DotNet HttpUtility;
    //     QRCodeURLInputText: BigText;
    //     FormattedGUID: Text;
    // begin
    //     ExamVerificationSetup.GET;
    //     ExamVerificationSetup.TESTFIELD("QR Code App. URL");

    //     CLEAR(StudentInfo);
    //     CLEAR(StudentInfoBase64Text);
    //     //GetStudentDetails(StudentNo,StudentInfo);
    //     //StudentInfoBase64Text.ADDTEXT(EncodeTextToBase64(FORMAT(StudentInfo)));

    //     FormattedGUID:=DELCHR(FORMAT(CREATEGUID), '<>', '{}');
    //     CLEAR(ReferenceNoBigText);
    //     ReferenceNoBigText.ADDTEXT(FormattedGUID);

    //     CLEAR(QRCodeURLInputText);
    //     QRCodeURLInputText.ADDTEXT(ExamVerificationSetup."QR Code App. URL"+FormattedGUID);
    //     GenerateQRCode(QRCodeURLInputText,TempBlob);
    // end;

    //TODO local procedure GenerateQRCode(InputText: BigText;var TempBlob: Record "99008535")
    // var
    //     HttpClient: HttpClient;
    //     HttpResponseMessage: HttpResponseMessage;
    //     HttpContent:  HttpContent;
    //     IStream: InStream;
    //     OStream: OutStream;
    //     APIURL: Text;
    //   //TODO  MemoryStream: DotNet Stream;
    //     QRCode: Record "Exam Verification Student";
    //     EncodedText: Text;
    //     QRCodeURL: Label 'https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=';
    // begin
    //     ExamVerificationSetup.GET;
    //     ExamVerificationSetup.TESTFIELD("QR Code App. URL");

    //    //todo HttpClient := HttpClient.HttpClient();
    //     EncodedText := UrlEncodeBigText(InputText);

    //     APIURL := ExamVerificationSetup."QR Code API URL" +EncodedText;
    //    //todo HttpResponseMessage := HttpClient.GetAsync(APIURL).Result;

    //     IF NOT HttpResponseMessage.IsSuccessStatusCode THEN
    //     //TODO  ERROR('Failed to generate QR code. Status code: %1', HttpResponseMessage.StatusCode);

    //     HttpContent := HttpResponseMessage.Content;

    //     //todo IF ISNULL(HttpContent) THEN
    //     //   ERROR('No content received from QR API.');

    //    //todo MemoryStream := HttpContent.ReadAsStreamAsync().Result;

    //     //todo IF ISNULL(MemoryStream) THEN
    //     //   ERROR('Failed to read QR code image stream.');

    //     TempBlob.Blob.CREATEOUTSTREAM(OStream);
    //    //todo COPYSTREAM(OStream, MemoryStream);
    // end;

    local procedure UrlEncodeBigText(InputBigText: BigText): Text
    var
        TextBuffer: Text;
        EncodedText: Text;
        Character: Text;
        CharacterCode: Integer;
        Position: Integer;
    begin
        InputBigText.GETSUBTEXT(TextBuffer, 1, 2000);
        EncodedText := '';

        WHILE STRLEN(TextBuffer) > 0 DO BEGIN
          Character := COPYSTR(TextBuffer, 1, 1);
          TextBuffer := COPYSTR(TextBuffer, 2);
          CASE TRUE OF
            IsUrlSafeCharacter(Character):
            EncodedText += Character;

            Character = '\':EncodedText += '%0D%0A';
            Character = ' ':EncodedText += '%20';
            ELSE BEGIN
              CharacterCode := Character[1];
              EncodedText += '%' + ConvertToHex(CharacterCode);
            END;
          END;
        END;
        EXIT(EncodedText);
    end;

    local procedure ConvertToHex(Value: Integer): Text[2]
    var
        HexDigits: Text;
    begin
        HexDigits := '0123456789ABCDEF';
        EXIT(COPYSTR(HexDigits, (Value DIV 16) + 1, 1) + COPYSTR(HexDigits, (Value MOD 16) + 1, 1));
    end;

    local procedure IsUrlSafeCharacter(Char: Text[1]): Boolean
    begin
        EXIT(Char IN ['a'..'z', 'A'..'Z', '0'..'9', '-', '_', '.', '~']);
    end;

    local procedure EncodeTextToBase64(InputText: Text): Text
    var
      //TODO  TempBlob: Record "99008535";
        InStream: InStream;
        OutStream: OutStream;
        Result: Text;
    begin
        IF InputText='' THEN
          EXIT;

        //todo TempBlob.INIT;
        // TempBlob.Blob.CREATEOUTSTREAM(OutStream);
        OutStream.WRITETEXT(InputText);

        //todo TempBlob.Blob.CREATEINSTREAM(InStream);
        // Result:=TempBlob.ToBase64String();

        EXIT(Result);
    end;

    local procedure Initialize()
    begin
        //TODO StringBuilder := StringBuilder.StringBuilder;
        // StringWriter := StringWriter.StringWriter(StringBuilder);
        // JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);
        // JsonTextWriter.Formatting := JsonFormatting.Indented;

        CLEAR(GlobalNULL);
    end;

    procedure GetJSon() JSon: Text
    begin
      //TODO  JSon := StringBuilder.ToString;
        Initialize;
    end;

    local procedure GetStudentDetails(StudentNo: Code[20];var StudentInfo: BigText)
    var
        Customer: Record Customer;
        StudentUnit: Record "Student Units";
        UnitName: Text[100];
        ApplicationSetup: Record "Application Setup";
        StageCode: Code[20];
        RegistrationNo: Code[20];
        RegistrationDate: Date;
        TotalBilled: Decimal;
        TotalPaid: Decimal;
        LecturersUnits: Record "Lecturers Units";
        HREmployee: Record "HR Employee";
        LecturersUnitsPrev: Record "Lecturers Units";
        PictureText: Text;
    begin
        //todo IF ISNULL(StringBuilder) THEN
        //   Initialize;

        // ApplicationSetup.GET;

        // Customer.SETRANGE("Customer Type",Customer."Customer Type"::Student);
        // Customer.SETFILTER("No.",StudentNo);
        // IF Customer.FINDFIRST THEN
        //    BEGIN
        //     Customer.CALCFIELDS("Balance (LCY)");
        //     PictureText:=ConvertPictureToBase64(Customer."No.");

        //     JsonTextWriter.WritePropertyName('student');
        //     JsonTextWriter.WriteStartObject;
        //     JsonTextWriter.WritePropertyName('no');
        //     JsonTextWriter.WriteValue(Customer."No.");
        //     JsonTextWriter.WritePropertyName('name');
        //     JsonTextWriter.WriteValue(Customer.Name);
        //     JsonTextWriter.WritePropertyName('nationalID');
        //     JsonTextWriter.WriteValue(Customer."ID No");
        //     JsonTextWriter.WritePropertyName('gender');
        //     JsonTextWriter.WriteValue(FORMAT(Customer.Gender));
        //     JsonTextWriter.WritePropertyName('phoneNo');
        //     JsonTextWriter.WriteValue(Customer."Phone No.");
        //     JsonTextWriter.WritePropertyName('emailAddress');
        //     JsonTextWriter.WriteValue(Customer."KCA Email");
        //     JsonTextWriter.WritePropertyName('campusCode');
        //     JsonTextWriter.WriteValue(Customer."Global Dimension 1 Code");
        //     JsonTextWriter.WritePropertyName('programmeCode');
        //     JsonTextWriter.WriteValue(Customer."Global Dimension 2 Code");
        //     JsonTextWriter.WritePropertyName('intakePeriod');
        //     JsonTextWriter.WriteValue(Customer."Intake Period");
        //     JsonTextWriter.WritePropertyName('registrationDate');
        //     JsonTextWriter.WriteValue(Customer."Date Registered");
        //     JsonTextWriter.WritePropertyName('status');
        //     JsonTextWriter.WriteValue(FORMAT(Customer.Status));
        //     JsonTextWriter.WritePropertyName('allowPrintExamCard');
        //     JsonTextWriter.WriteValue(Customer."Allow Print Exam Card");
        //     JsonTextWriter.WritePropertyName('currentAcademicYear');
        //     JsonTextWriter.WriteValue(ApplicationSetup."Current Academic Year");
        //     JsonTextWriter.WritePropertyName('currentSemester');
        //     JsonTextWriter.WriteValue(ApplicationSetup."Current Semester");
        //     JsonTextWriter.WritePropertyName('balance');
        //     JsonTextWriter.WriteValue(Customer."Balance (LCY)");
        //     JsonTextWriter.WritePropertyName('password');
        //     JsonTextWriter.WriteValue(Customer.Password);
        //     JsonTextWriter.WritePropertyName('pictureText');
        //     JsonTextWriter.WriteValue(PictureText);

        //     GetCurrentCourseRegistrationDetails(Customer."No.",Customer."Global Dimension 1 Code",Customer."Global Dimension 2 Code",ApplicationSetup."Current Semester",
        //                                         StageCode,RegistrationNo,RegistrationDate,TotalBilled,TotalPaid);

        //     JsonTextWriter.WritePropertyName('courseRegistration');
        //     JsonTextWriter.WriteStartObject;
        //     JsonTextWriter.WritePropertyName('stageCode');
        //     JsonTextWriter.WriteValue(StageCode);
        //     JsonTextWriter.WritePropertyName('registrationNo');
        //     JsonTextWriter.WriteValue(RegistrationNo);
        //     JsonTextWriter.WritePropertyName('registrationDate');
        //     JsonTextWriter.WriteValue(FORMAT(RegistrationDate));
        //     JsonTextWriter.WritePropertyName('totalBilled');
        //     JsonTextWriter.WriteValue(FORMAT(TotalBilled));
        //     JsonTextWriter.WritePropertyName('totalPaid');
        //     JsonTextWriter.WriteValue(FORMAT(TotalPaid));
        //     JsonTextWriter.WriteEndObject;

        //     //Create Array of Units
        //     JsonTextWriter.WritePropertyName('units');
        //     JsonTextWriter.WriteStartArray;

        //     StudentUnit.RESET;
        //     //StudentUnit.SETRANGE("Reg. Transacton ID",RegistrationNo);
        //     StudentUnit.SETRANGE("Student No.",Customer."No.");
        //     StudentUnit.SETRANGE(Programme,Customer."Global Dimension 2 Code");
        //     StudentUnit.SETRANGE(Semester,ApplicationSetup."Current Semester");
        //     //StudentUnit.SETFILTER(Stage,'<>%1&<>%2','SPECIAL','SUPPLEMENTARY');
        //     IF StudentUnit.FINDSET THEN BEGIN
        //       REPEAT
        //         UnitName:=GetUnitName(StudentUnit.Programme,StudentUnit.Stage,StudentUnit.Unit);

        //         JsonTextWriter.WriteStartObject;
        //         JsonTextWriter.WritePropertyName('code');
        //         JsonTextWriter.WriteValue(StudentUnit.Unit);
        //         JsonTextWriter.WritePropertyName('name');
        //         JsonTextWriter.WriteValue(UnitName);
        //         JsonTextWriter.WritePropertyName('verified');
        //         JsonTextWriter.WriteValue(GetUnitVerificationStatus(StudentUnit."Student No.",StudentUnit.Unit));
        //         JsonTextWriter.WriteEndObject;
        //       UNTIL StudentUnit.NEXT =0;
        //     END;
        //     JsonTextWriter.WriteEndArray;

        //     JsonTextWriter.WriteEndObject;
        // END;
        // JsonTextWriter.Flush;
        // JsonString:=GetJSon;
        // StudentInfo.ADDTEXT('{'+JsonString.ToString+'}');
    end;

    local procedure GetCurrentCourseRegistrationDetails(StudentNo: Code[20];CampusCode: Code[20];ProgrammeCode: Code[20];SemesterCode: Code[20];var StageCode: Code[20];var RegistrationNo: Code[20];var RegistrationDate: Date;var TotalBilled: Decimal;var TotalPaid: Decimal)
    var
        CourseRegistration: Record "Course Registration";
    begin
        CourseRegistration.RESET;
        CourseRegistration.SETRANGE("Student No.",StudentNo);
        CourseRegistration.SETRANGE(Campus,CampusCode);
        CourseRegistration.SETRANGE(Programme,ProgrammeCode);
        CourseRegistration.SETRANGE(Semester,SemesterCode);
        CourseRegistration.SETRANGE(Reversed,FALSE);
        CourseRegistration.SETFILTER(Stage,'<>%1&<>%2','SPECIAL','SUPPLEMENTARY');
        IF CourseRegistration.FINDLAST THEN BEGIN
          CourseRegistration.CALCFIELDS("Total Billed");

          StageCode:=CourseRegistration.Stage;
          RegistrationNo:=CourseRegistration."Reg. Transacton ID";
          RegistrationDate:=CourseRegistration."Registration Date";
          TotalBilled:=CourseRegistration."Total Billed";
          TotalPaid:=CourseRegistration."Total Paid";
        END;
    end;

    local procedure GetUnitName(ProgrammeCode: Code[20];StageCode: Code[20];UnitCode: Code[20]): Text
    var
        UnitSubject: Record "Units/Subjects.";
    begin
        UnitSubject.RESET;
        UnitSubject.SETRANGE("Programme Code",ProgrammeCode);
        UnitSubject.SETRANGE("Stage Code",StageCode);
        UnitSubject.SETRANGE(Code,UnitCode);
        IF UnitSubject.FINDFIRST THEN
          EXIT(UnitSubject.Desription);
    end;

    procedure BulkExtractExamVerificationStudents()
    var
        StudentUnits: Record "Student Units";
        StudentUnitsPrev: Record "Student Units";
        ExamVerificationStudent: Record "Exam Verification Student";
        Customer: Record Customer;
        Counter: Integer;
        StudentInfoBase64Text: BigText;
        OStream: OutStream;
        IStream: InStream;
      //todo  TempBlob: Record "99008535";
        OStream2: OutStream;
        ReferenceNoBigText: BigText;
    begin
        ApplicationSetup.GET;
        ApplicationSetup.TESTFIELD("Current Semester");
        Counter:=0;

        StudentUnits.RESET;
        StudentUnits.SETCURRENTKEY("Student No.");
        //StudentUnits.SETRANGE("Student No.",'22/00071');
        StudentUnits.SETRANGE(Semester,ApplicationSetup."Current Semester");
        StudentUnits.SETFILTER("Student No.",'<>%1','');
        StudentUnits.SETFILTER(Unit,'<>%1&<>%2','','0');
        IF StudentUnits.FINDSET THEN BEGIN
          REPEAT
            IF StudentUnitsPrev."Student No."<>StudentUnits."Student No." THEN BEGIN
              Counter+=1;
           //todo   GenerateQRCodeInfo(StudentUnits."Student No.",ReferenceNoBigText,StudentInfoBase64Text,TempBlob);
              IF Customer.GET(StudentUnits."Student No.") THEN;
              IF NOT ExamVerificationStudent.GET(StudentUnits.Semester,StudentUnits."Student No.") THEN BEGIN
                ExamVerificationStudent.INIT;
                ExamVerificationStudent."Semester Code":=StudentUnits.Semester;
                ExamVerificationStudent."Student No.":=StudentUnits."Student No.";
                ExamVerificationStudent."Student Name":=DELCHR(Customer.Name, '<>', ' ');
                ExamVerificationStudent."Reference No.":=FORMAT(ReferenceNoBigText);

               //todo TempBlob.Blob.CREATEINSTREAM(IStream);
                ExamVerificationStudent."QR Code".CREATEOUTSTREAM(OStream2);
                COPYSTREAM(OStream2, IStream);

                ExamVerificationStudent."Created DateTime":=CURRENTDATETIME;
                ExamVerificationStudent.INSERT;

                COMMIT;
              END;
            END;
            StudentUnitsPrev:=StudentUnits;
          UNTIL StudentUnits.NEXT=0;
        END;
    end;

    procedure GetStaffDetails(StaffNo: Code[20];var StaffInfo: BigText)
    var
        HREmployee: Record "HR Employee";
        UserSetup: Record "User Setup";
    begin
        //TODO IF ISNULL(StringBuilder) THEN
        //   Initialize;

        // IF HREmployee.GET(StaffNo) THEN
        //    BEGIN
        //      UserSetup.RESET;
        //      UserSetup.SETRANGE("Employee ID",HREmployee."No.");
        //      IF UserSetup.FINDFIRST THEN;

        //     JsonTextWriter.WritePropertyName('staff');
        //     JsonTextWriter.WriteStartObject;
        //     JsonTextWriter.WritePropertyName('no');
        //     JsonTextWriter.WriteValue(HREmployee."No.");
        //     JsonTextWriter.WritePropertyName('firstName');
        //     JsonTextWriter.WriteValue(HREmployee."First Name");
        //     JsonTextWriter.WritePropertyName('middleName');
        //     JsonTextWriter.WriteValue(HREmployee."Middle Name");
        //     JsonTextWriter.WritePropertyName('lastName');
        //     JsonTextWriter.WriteValue(HREmployee."Last Name");
        //     JsonTextWriter.WritePropertyName('nationalID');
        //     JsonTextWriter.WriteValue(HREmployee."ID Number");
        //     JsonTextWriter.WritePropertyName('isLecturer');
        //     JsonTextWriter.WriteValue(HREmployee.Lecturer);
        //     JsonTextWriter.WritePropertyName('isExamAdministrator');
        //     JsonTextWriter.WriteValue(UserSetup."Is Exam Administrator");
        //     JsonTextWriter.WritePropertyName('isExamInvigilator');
        //     JsonTextWriter.WriteValue(UserSetup."Is Exam Invigilator");
        //     JsonTextWriter.WritePropertyName('password');
        //     JsonTextWriter.WriteValue(HREmployee."Portal Password");
        //     JsonTextWriter.WriteEndObject;
        // END;
        // JsonTextWriter.Flush;
        // JsonString:=GetJSon;
        // StaffInfo.ADDTEXT('{'+JsonString.ToString+'}');
    end;

    procedure GetStudentDetailsAPI(ReferenceNo: Code[50];var StudentInfo: BigText)
    var
        ExamVerificationStudent: Record "Exam Verification Student";
        IStream: InStream;
        QRCodeDataText: Text;
    begin
        CLEAR(StudentInfo);
        CLEAR(QRCodeDataText);

        ExamVerificationStudent.RESET;
        ExamVerificationStudent.SETRANGE("Reference No.", ReferenceNo);
        IF ExamVerificationStudent.FINDFIRST THEN BEGIN
         GetStudentDetails(ExamVerificationStudent."Student No.",StudentInfo);
        END ELSE
          StudentInfo.ADDTEXT('');

        //MESSAGE('Student Info: %1', StudentInfo);
    end;

    procedure BulkExtractExamVerificationCourses()
    var
        StudentUnits: Record "Student Units";
        StudentUnitsPrev: Record "Student Units";
        UnitsSubjects: Record "Units/Subjects.";
        ExamVerificationCourse: Record "Exam Verification Course";
    begin
        ApplicationSetup.GET;
        ApplicationSetup.TESTFIELD("Current Semester");

        StudentUnits.RESET;
        StudentUnits.SETCURRENTKEY("Student No.",Unit);
        StudentUnits.SETRANGE(Semester,ApplicationSetup."Current Semester");
        StudentUnits.SETFILTER("Student No.",'<>%1','');
        //StudentUnits.SETRANGE("Student No.",'09/03108');
        StudentUnits.SETFILTER(Unit,'<>%1&<>%2','','0');
        IF StudentUnits.FINDSET THEN BEGIN
          REPEAT
            IF (StudentUnitsPrev."Student No."<>StudentUnits.Unit) AND (StudentUnitsPrev.Unit<>StudentUnits.Unit) THEN BEGIN
              UnitsSubjects.RESET;
              UnitsSubjects.SETRANGE(Code,StudentUnits.Unit);
              IF UnitsSubjects.FINDFIRST THEN;

              IF NOT ExamVerificationCourse.GET(StudentUnits.Semester,StudentUnits."Student No.",StudentUnits.Unit) THEN BEGIN
                ExamVerificationCourse.INIT;
                ExamVerificationCourse."Semester Code":=StudentUnits.Semester;
                ExamVerificationCourse."Student No.":=StudentUnits."Student No.";
                ExamVerificationCourse."Unit Code":=StudentUnits.Unit;
                ExamVerificationCourse."Unit Name":=UnitsSubjects.Desription;
                ExamVerificationCourse."Created DateTime":=CURRENTDATETIME;
                ExamVerificationCourse.INSERT;

                COMMIT;
              END;
            END;
            StudentUnitsPrev:=StudentUnits;
          UNTIL StudentUnits.NEXT=0;
        END;
    end;

    procedure VerifyUnitAPI(StudentNo: Code[20];UnitCode: Code[20];VerifiedBy: Code[20]): Boolean
    var
        ExamVerificationCourse: Record "Exam Verification Course";
    begin
        ApplicationSetup.GET;
        ApplicationSetup.TESTFIELD("Current Semester");

        IF ExamVerificationCourse.GET(ApplicationSetup."Current Semester",StudentNo,UnitCode) THEN BEGIN
          ExamVerificationCourse.Verified:=TRUE;
          ExamVerificationCourse."Verified By":=VerifiedBy;
          ExamVerificationCourse."Last Modified DateTime":=CURRENTDATETIME;
          EXIT(ExamVerificationCourse.MODIFY);
        END ELSE
          EXIT(FALSE);
    end;

    local procedure GetUnitVerificationStatus(StudentNo: Code[20];UnitCode: Code[20]): Boolean
    var
        ExamVerificationCourse: Record "Exam Verification Course";
    begin
        ApplicationSetup.GET;
        ApplicationSetup.TESTFIELD("Current Semester");
        IF ExamVerificationCourse.GET(ApplicationSetup."Current Semester",StudentNo,UnitCode) THEN
          EXIT(ExamVerificationCourse.Verified)
        ELSE
          EXIT(FALSE);
    end;

    procedure GetVerificationSummaryDetails(var VerificationSummaryInfo: BigText)
    var
        ExamVerificationCourse: Record "Exam Verification Course";
        ExamVerificationStudent: Record "Exam Verification Student";
        TotalStudents: Integer;
        TotalCourses: Integer;
        TotalVerifiedCourses: Integer;
        TotalUnverifiedCourses: Integer;
    begin
        ApplicationSetup.GET;
        ApplicationSetup.TESTFIELD("Current Semester");

        ExamVerificationStudent.RESET;
        ExamVerificationStudent.SETRANGE("Semester Code",ApplicationSetup."Current Semester");
        TotalStudents:=ExamVerificationStudent.COUNT;

        ExamVerificationCourse.RESET;
        ExamVerificationCourse.SETRANGE("Semester Code",ApplicationSetup."Current Semester");
        TotalCourses:=ExamVerificationCourse.COUNT;

        ExamVerificationCourse.SETRANGE(Verified,TRUE);
        TotalVerifiedCourses:=ExamVerificationCourse.COUNT;

        ExamVerificationCourse.SETRANGE(Verified,FALSE);
        TotalUnverifiedCourses:=ExamVerificationCourse.COUNT;

        //TODO IF ISNULL(StringBuilder) THEN
        //   Initialize;

        //   JsonTextWriter.WritePropertyName('summary');
        //   JsonTextWriter.WriteStartObject;
        //   JsonTextWriter.WritePropertyName('totalStudents');
        //   JsonTextWriter.WriteValue(TotalStudents);
        //   JsonTextWriter.WritePropertyName('totalCourses');
        //   JsonTextWriter.WriteValue(TotalCourses);
        //   JsonTextWriter.WritePropertyName('totalVerifiedCourses');
        //   JsonTextWriter.WriteValue(TotalVerifiedCourses);
        //   JsonTextWriter.WritePropertyName('totalUnverifiedCourses');
        //   JsonTextWriter.WriteValue(TotalUnverifiedCourses);
        //   JsonTextWriter.WriteEndObject;

        //   JsonTextWriter.Flush;
        //   JsonString:=GetJSon;
        //   VerificationSummaryInfo.ADDTEXT('{'+JsonString.ToString+'}');
    end;

    procedure GetVerificationCourseDetails(var VerificationCourseInfo: BigText)
    var
        ExamVerificationCourse: Record "Exam Verification Course";
    begin
        //TODO IF ISNULL(StringBuilder) THEN
        //   Initialize;

        // ApplicationSetup.GET;
        // ApplicationSetup.TESTFIELD("Current Semester");

        // //Create Array of Verification Courses
        // JsonTextWriter.WritePropertyName('course');
        // JsonTextWriter.WriteStartArray;

        // ExamVerificationCourse.RESET;
        // ExamVerificationCourse.SETRANGE("Semester Code",ApplicationSetup."Current Semester");
        // IF ExamVerificationCourse.FINDSET THEN BEGIN
        //   REPEAT
        //     JsonTextWriter.WriteStartObject;
        //     JsonTextWriter.WritePropertyName('unitCode');
        //     JsonTextWriter.WriteValue(ExamVerificationCourse."Unit Code");
        //     JsonTextWriter.WritePropertyName('unitName');
        //     JsonTextWriter.WriteValue(ExamVerificationCourse."Unit Name");
        //     JsonTextWriter.WritePropertyName('studentNo');
        //     JsonTextWriter.WriteValue(ExamVerificationCourse."Student No.");
        //     JsonTextWriter.WritePropertyName('semesterCode');
        //     JsonTextWriter.WriteValue(ExamVerificationCourse."Semester Code");
        //     JsonTextWriter.WritePropertyName('createdDateTime');
        //     JsonTextWriter.WriteValue(ExamVerificationCourse."Created DateTime");
        //     JsonTextWriter.WritePropertyName('lastModifiedDateTime');
        //     JsonTextWriter.WriteValue(ExamVerificationCourse."Last Modified DateTime");
        //     JsonTextWriter.WritePropertyName('verified');
        //     JsonTextWriter.WriteValue(ExamVerificationCourse.Verified);
        //     JsonTextWriter.WriteEndObject;
        //   UNTIL ExamVerificationCourse.NEXT =0;
        // END;
        //     JsonTextWriter.WriteEndArray;
        //     JsonTextWriter.Flush;
        //     JsonString:=GetJSon;
        // VerificationCourseInfo.ADDTEXT('{'+JsonString.ToString+'}');
    end;

    local procedure ConvertPictureToBase64(StudentNo: Code[20]) PictureText: Text
    var
      //TODO  TempBlob: Record "99008535";
        Customer: Record Customer;
        TenantMedia: Record "Tenant Media";
        PictureInStream: InStream;
        PictureOutstream: OutStream;
    begin
        Customer.GET(StudentNo);
        IF NOT TenantMedia.GET(Customer.Image.MEDIAID) THEN
          EXIT('');

        TenantMedia.CALCFIELDS(Content);
        IF TenantMedia.Content.HASVALUE THEN BEGIN
          CLEAR(PictureText);
          CLEAR(PictureInStream);
        //TODO  TempBlob.DELETEALL;

          TenantMedia.Content.CREATEINSTREAM (PictureInStream);
         // TempBlob.INIT;
         // TempBlob.Blob.CREATEOUTSTREAM(PictureOutstream);
          COPYSTREAM (PictureOutstream, PictureInStream);

          // TempBlob.INSERT;
          // TempBlob.CALCFIELDS(Blob);
          // PictureText := TempBlob.ToBase64String;
          EXIT(PictureText);
        END ELSE
          EXIT('');
    end;

    //TODO trigger TempJObject::PropertyChanged(sender: Variant;e: DotNet PropertyChangedEventArgs)
    // begin
    // end;

    //TODO trigger TempJObject::PropertyChanging(sender: Variant;e: DotNet PropertyChangingEventArgs)
    // begin
    // end;

    //TODO trigger TempJObject::ListChanged(sender: Variant;e: DotNet ListChangedEventArgs)
    // begin
    // end;

    //TODO trigger TempJObject::AddingNew(sender: Variant;e: DotNet AddingNewEventArgs)
    // begin
    // end;

    //TODO trigger TempJObject::CollectionChanged(sender: Variant;e: DotNet NotifyCollectionChangedEventArgs)
    // begin
    // end;

    //TODO trigger JsonArray::ListChanged(sender: Variant;e: DotNet ListChangedEventArgs)
    // begin
    // end;

    //TODO trigger JsonArray::AddingNew(sender: Variant;e: DotNet AddingNewEventArgs)
    // begin
    // end;

    //TODO trigger JsonArray::CollectionChanged(sender: Variant;e: DotNet NotifyCollectionChangedEventArgs)
    // begin
    // end;

    //TODO trigger JObject::PropertyChanged(sender: Variant;e: DotNet PropertyChangedEventArgs)
    // begin
    // end;

    //TODO trigger JObject::PropertyChanging(sender: Variant;e: DotNet PropertyChangingEventArgs)
    // begin
    // end;

    //TODO trigger JObject::ListChanged(sender: Variant;e: DotNet ListChangedEventArgs)
    // begin
    // end;

    //TODO trigger JObject::AddingNew(sender: Variant;e: DotNet AddingNewEventArgs)
    // begin
    // end;

    //TODO trigger JObject::CollectionChanged(sender: Variant;e: DotNet NotifyCollectionChangedEventArgs)
    // begin
    // end;
}

