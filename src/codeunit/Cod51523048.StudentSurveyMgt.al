codeunit 51523048 "Student Survey Mgt"
{

    trigger OnRun()
    var
        StudentInfo: BigText;
    begin
        GetStudentDetails('24/07565',StudentInfo);
        MESSAGE('%1',StudentInfo);
    end;

    var
    //TODO    JsonString: DotNet String;
        JObject: JsonObject;
        ArrayString: Text;
        JsonArray: JsonArray;
        JToken: JsonToken;
        TempJObject: JsonObject;
        //TODO JsonTextWriter: DotNet JsonTextWriter;
        //TODO StringBuilder: DotNet StringBuilder;
        //TODO StringWriter: DotNet StringWriter;
        //TODO JsonFormatting: DotNet Formatting;
        GlobalNULL: Variant;
        SurveyURL: Label 'http://web.kcau.ac.ke:8080/login.php';

    local procedure Initialize()
    begin
        //TODO StringBuilder := StringBuilder.StringBuilder;
        //TODO StringWriter := StringWriter.StringWriter(StringBuilder);
        //TODO JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);
        //TODO JsonTextWriter.Formatting := JsonFormatting.Indented;

        CLEAR(GlobalNULL);
    end;

    procedure GetJSon() JSon: Text
    begin
      //TODO  JSon := StringBuilder.ToString;
        Initialize;
    end;

    procedure GetStudentDetails(StudentNo: Code[20];var StudentInfo: BigText)
    var
        Customer: Record Customer;
        StudentUnit: Record "Student Units";
        UnitName: Text[100];
        ApplicationSetup: Record "Application Setup";
        CurrentSemester: Code[20];
        StageCode: Code[20];
        RegistrationNo: Code[20];
        RegistrationDate: Date;
        TotalBilled: Decimal;
        TotalPaid: Decimal;
        LecturersUnits: Record "Lecturers Units";
        HREmployee: Record "HR Employee";
        LecturersUnitsPrev: Record "Lecturers Units";
    begin
        //TODOIF ISNULL(StringBuilder) THEN
         // Initialize;

        ApplicationSetup.GET;

        Customer.SETRANGE("Customer Type",Customer."Customer Type"::Student);
        Customer.SETFILTER("No.",StudentNo);
        IF Customer.FINDFIRST THEN
           BEGIN
            Customer.CALCFIELDS("Balance (LCY)");
            CurrentSemester:=ApplicationSetup."Current Semester";//GetCurrentSemester(Customer."Global Dimension 1 Code",ApplicationSetup."Current Academic Year");

            // JsonTextWriter.WritePropertyName('student');
            // JsonTextWriter.WriteStartObject;
            // JsonTextWriter.WritePropertyName('no');
            // JsonTextWriter.WriteValue(Customer."No.");
            // JsonTextWriter.WritePropertyName('name');
            // JsonTextWriter.WriteValue(Customer.Name);
            // JsonTextWriter.WritePropertyName('nationalID');
            // JsonTextWriter.WriteValue(Customer."ID No.");
            //  JsonTextWriter.WritePropertyName('gender');
            // JsonTextWriter.WriteValue(FORMAT(Customer.CBSLGender));
            // JsonTextWriter.WritePropertyName('phoneNo');
            // JsonTextWriter.WriteValue(Customer."Phone No.");
            // JsonTextWriter.WritePropertyName('emailAddress');
            // JsonTextWriter.WriteValue(Customer."KCA Email");
            // JsonTextWriter.WritePropertyName('campusCode');
            // JsonTextWriter.WriteValue(Customer."Global Dimension 1 Code");
            // JsonTextWriter.WritePropertyName('programmeCode');
            // JsonTextWriter.WriteValue(Customer."Global Dimension 2 Code");
            // JsonTextWriter.WritePropertyName('intakePeriod');
            // JsonTextWriter.WriteValue(Customer."Intake Period");
            // JsonTextWriter.WritePropertyName('registrationDate');
            // JsonTextWriter.WriteValue(Customer."Date Registered");
            // JsonTextWriter.WritePropertyName('status');
            // JsonTextWriter.WriteValue(FORMAT(Customer.Status));
            // JsonTextWriter.WritePropertyName('allowPrintExamCard');
            // JsonTextWriter.WriteValue(Customer."Allow Print Exam Card");
            // JsonTextWriter.WritePropertyName('currentAcademicYear');
            // JsonTextWriter.WriteValue(ApplicationSetup."Current Academic Year");
            // JsonTextWriter.WritePropertyName('currentSemester');
            // JsonTextWriter.WriteValue(CurrentSemester);
            // JsonTextWriter.WritePropertyName('balance');
            // JsonTextWriter.WriteValue(Customer."Balance (LCY)");
            // JsonTextWriter.WritePropertyName('password');
            // JsonTextWriter.WriteValue(Customer.Password);

            GetCurrentCourseRegistrationDetails(Customer."No.",Customer."Global Dimension 1 Code",Customer."Global Dimension 2 Code",CurrentSemester,
                                                StageCode,RegistrationNo,RegistrationDate,TotalBilled,TotalPaid);

            //TODO JsonTextWriter.WritePropertyName('courseRegistration');
            // JsonTextWriter.WriteStartObject;
            // JsonTextWriter.WritePropertyName('stageCode');
            // JsonTextWriter.WriteValue(StageCode);
            // JsonTextWriter.WritePropertyName('registrationNo');
            // JsonTextWriter.WriteValue(RegistrationNo);
            // JsonTextWriter.WritePropertyName('registrationDate');
            // JsonTextWriter.WriteValue(FORMAT(RegistrationDate));
            // JsonTextWriter.WritePropertyName('totalBilled');
            // JsonTextWriter.WriteValue(FORMAT(TotalBilled));
            // JsonTextWriter.WritePropertyName('totalPaid');
            // JsonTextWriter.WriteValue(FORMAT(TotalPaid));
            // JsonTextWriter.WriteEndObject;


            //Create Array of Units
           //TODO JsonTextWriter.WritePropertyName('units');
           //TOOD JsonTextWriter.WriteStartArray;

            StudentUnit.RESET;
            //StudentUnit.SETRANGE("Reg. Transacton ID",RegistrationNo);
            StudentUnit.SETRANGE("Student No.",Customer."No.");
            StudentUnit.SETRANGE(Programme,Customer."Global Dimension 2 Code");
            StudentUnit.SETRANGE(Semester,CurrentSemester);
            StudentUnit.SETFILTER(Stage,'<>%1&<>%2','SPECIAL','SUPPLEMENTARY');
            IF StudentUnit.FINDSET THEN BEGIN
              REPEAT
                UnitName:=GetUnitName(StudentUnit.Programme,StudentUnit.Stage,StudentUnit.Unit);

                //TODO JsonTextWriter.WriteStartObject;
                // JsonTextWriter.WritePropertyName('code');
                // JsonTextWriter.WriteValue(StudentUnit.Unit);
                // JsonTextWriter.WritePropertyName('name');
                // JsonTextWriter.WriteValue(UnitName);

                // JsonTextWriter.WritePropertyName('lecturers');
                // JsonTextWriter.WriteStartArray;

                LecturersUnits.RESET;
                LecturersUnits.SETCURRENTKEY(Lecturer);
                LecturersUnits.SETRANGE(Unit,StudentUnit.Unit);
                LecturersUnits.SETRANGE(Programme,StudentUnit.Programme);
                IF LecturersUnits.FINDSET THEN BEGIN
                  REPEAT
                    IF (LecturersUnitsPrev.Lecturer <> LecturersUnits.Lecturer) THEN BEGIN
                      IF HREmployee.GET(LecturersUnits.Lecturer) THEN;

                      //TODO JsonTextWriter.WriteStartObject;
                      // JsonTextWriter.WritePropertyName('code');
                      // JsonTextWriter.WriteValue(LecturersUnits.Lecturer);
                      // JsonTextWriter.WritePropertyName('name');
                      // JsonTextWriter.WriteValue(HREmployee.FullName);
                      // JsonTextWriter.WriteEndObject;
                    END;
                     LecturersUnitsPrev := LecturersUnits;
                  UNTIL LecturersUnits.NEXT=0;
                END;
                //TODO JsonTextWriter.WriteEndArray;

                // JsonTextWriter.WriteEndObject;
              UNTIL StudentUnit.NEXT =0;
            END;
            //TODO JsonTextWriter.WriteEndArray;

            // JsonTextWriter.WriteEndObject;
        END;
        //TODO JsonTextWriter.Flush;
        // JsonString:=GetJSon;
        // StudentInfo.ADDTEXT('{'+JsonString.ToString+'}');
        //MESSAGE(JsonString);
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

    procedure GetProgrammes(var ProgrammeInfo: BigText)
    var
        Programme: Record 51523061;
    begin
        //TODO IF ISNULL(StringBuilder) THEN
        //   Initialize;

        // JsonTextWriter.WritePropertyName('programmes');
        // JsonTextWriter.WriteStartArray;

        // Programme.RESET;
        // Programme.SETRANGE(Archived,FALSE);
        // IF Programme.FINDSET THEN BEGIN
        //   REPEAT
        //     JsonTextWriter.WriteStartObject;
        //     JsonTextWriter.WritePropertyName('code');
        //     JsonTextWriter.WriteValue(Programme.Code);
        //     JsonTextWriter.WritePropertyName('name');
        //     JsonTextWriter.WriteValue(Programme.Description);
        //     JsonTextWriter.WritePropertyName('category');
        //     JsonTextWriter.WriteValue(Programme.Category);
        //     JsonTextWriter.WritePropertyName('faculty');
        //     JsonTextWriter.WriteValue(Programme.Faculty);
        //     JsonTextWriter.WriteEndObject;
        //   UNTIL Programme.NEXT=0;
        //     JsonTextWriter.WriteEndArray;
        // END;

        // JsonTextWriter.Flush;
        // JsonString:=GetJSon;
        // ProgrammeInfo.ADDTEXT('{'+JsonString.ToString+'}');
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
        //     JsonTextWriter.WritePropertyName('isSurveyAdministrator');
        //     JsonTextWriter.WriteValue(UserSetup."Is Survey Administrator");
        //     JsonTextWriter.WritePropertyName('password');
        //     JsonTextWriter.WriteValue(HREmployee."Portal Password");
        //     JsonTextWriter.WriteEndObject;
        // END;
        // JsonTextWriter.Flush;
        // JsonString:=GetJSon;
        // StaffInfo.ADDTEXT('{'+JsonString.ToString+'}');
    end;

    procedure GetLecturerDetails(LecturerNo: Code[20];var LecturerInfo: BigText)
    var
        HREmployee: Record "HR Employee";
        LecturersUnit: Record "Lecturers Units";
        LecturersUnitPrev: Record "Lecturers Units";
        UnitName: Text[50];
        ApplicationSetup: Record "Application Setup";
        CurrentSemester: Code[20];
        StageCode: Code[20];
        RegistrationNo: Code[20];
        RegistrationDate: Date;
        TotalBilled: Decimal;
        TotalPaid: Decimal;
        LecturerName: Text[50];
    begin
        //TODO IF ISNULL(StringBuilder) THEN
        //   Initialize;

        // ApplicationSetup.GET;
        // ApplicationSetup.TESTFIELD("Current Semester");

        // HREmployee.RESET;
        // HREmployee.SETRANGE("No.",LecturerNo);
        // HREmployee.SETRANGE(Lecturer,TRUE);
        // IF HREmployee.FINDFIRST THEN
        //    BEGIN
        //     JsonTextWriter.WritePropertyName('lecturer');
        //     JsonTextWriter.WriteStartObject;
        //     JsonTextWriter.WritePropertyName('no');
        //     JsonTextWriter.WriteValue(HREmployee."No.");
        //     JsonTextWriter.WritePropertyName('name');
        //     JsonTextWriter.WriteValue(HREmployee.FullName);

        //     //Create Array of Units
        //     JsonTextWriter.WritePropertyName('units');
        //     JsonTextWriter.WriteStartArray;

        //     LecturersUnit.RESET;
        //     LecturersUnit.SETCURRENTKEY(Lecturer,Unit);
        //     LecturersUnit.SETRANGE(Lecturer,LecturerNo);
        //     LecturersUnit.SETRANGE(Semester,ApplicationSetup."Current Semester");
        //     IF LecturersUnit.FINDSET THEN BEGIN
        //       REPEAT
        //         IF LecturersUnitPrev.Unit<>LecturersUnit.Unit THEN BEGIN
        //           UnitName:=GetUnitName(LecturersUnit.Programme,LecturersUnit.Stage,LecturersUnit.Unit);
        //           JsonTextWriter.WriteStartObject;
        //           JsonTextWriter.WritePropertyName('code');
        //           JsonTextWriter.WriteValue(LecturersUnit.Unit);
        //           JsonTextWriter.WritePropertyName('name');
        //           JsonTextWriter.WriteValue(UnitName);
        //           JsonTextWriter.WriteEndObject;
        //         END;
        //         LecturersUnitPrev:=LecturersUnit;
        //       UNTIL LecturersUnit.NEXT =0;
        //     END;
        //     JsonTextWriter.WriteEndArray;

        //     JsonTextWriter.WriteEndObject;
        // END;
        // JsonTextWriter.Flush;
        // JsonString:=GetJSon;
        // LecturerInfo.ADDTEXT('{'+JsonString.ToString+'}');
    end;

    local procedure GetCurrentSemester(CampusCode: Code[20];AcademicYear: Code[20]): Code[20]
    var
        Semester: Record Semester;
    begin
        Semester.RESET;
        Semester.SETRANGE(Campus,CampusCode);
        Semester.SETRANGE("Academic Year",AcademicYear);
        Semester.SETRANGE("Current Semester",TRUE);
        IF Semester.FINDFIRST THEN
          EXIT(Semester.Code);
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

    procedure CreateSurveySetup(SurveyCode: Code[20];ProgrammeCode: Code[20];StartDate: Text[20];EndDate: Text[20]): Boolean
    var
        SurveySetup: Record "Survey Setup";
        ProgrammeSemester: Record "Programme Semesters";
    begin
        SurveySetup.RESET;
        SurveySetup.SETRANGE("Survey Code",SurveyCode);
        SurveySetup.SETRANGE(Programme,ProgrammeCode);
        SurveySetup.DELETEALL;

        RANDOMIZE();

        ProgrammeSemester.RESET;
        ProgrammeSemester.SETRANGE("Programme Code",ProgrammeCode);
        ProgrammeSemester.SETRANGE(Current,TRUE);
        IF ProgrammeSemester.FINDFIRST THEN;

        IF ProgrammeSemester.Semester<>'' THEN BEGIN
          SurveySetup.INIT;
          SurveySetup."Survey Code":=SurveyCode;
          SurveySetup.SurveyUrl:=SurveyURL;//FORMAT(RANDOM(2147483647));
          SurveySetup.Programme:=ProgrammeCode;

          SurveySetup.Semester:=ProgrammeSemester.Semester;
          EVALUATE(SurveySetup."Start Date",StartDate);
          EVALUATE(SurveySetup."End Date",EndDate);
          SurveySetup.Active:=TRUE;
          SurveySetup."Created By":=USERID;
          SurveySetup."Created Date":=TODAY;
          SurveySetup."Activate on Print ExamCard":=TRUE;
          SurveySetup."Active on Course Reg.":=FALSE;
          SurveySetup.Required:=TRUE;
          EXIT(SurveySetup.INSERT);
        END;
    end;

    procedure CreateSurveyVerification(SurveyCode: Code[20];StudentNo: Code[20]): Boolean
    var
        SurveyVerification: Record "Survey Verification";
    begin
        RANDOMIZE();

        SurveyVerification.RESET;
        SurveyVerification.SETRANGE("Survey Code",SurveyCode);
        SurveyVerification.SETRANGE("Student No.",StudentNo);
        SurveyVerification.DELETEALL;

        SurveyVerification.INIT;
        SurveyVerification."Survey Code":=SurveyCode;
        SurveyVerification."Unique ID":=FORMAT(RANDOM(2147483647));
        SurveyVerification."Student No.":=StudentNo;
        SurveyVerification."Verification DateTime":=CURRENTDATETIME;;
        EXIT(SurveyVerification.INSERT);
    end;

    local procedure IsExamCardActive(StudentNo: Code[20];SemesterCode: Code[20]): Boolean
    var
        SurveyVerification: Record "Survey Verification";
    begin
        SurveyVerification.RESET;
        SurveyVerification.SETRANGE("Student No.",StudentNo);
        EXIT(SurveyVerification.FINDFIRST);
    end;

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

    // TODOtrigger JsonArray::ListChanged(sender: Variant;e: DotNet ListChangedEventArgs)
    // begin
    // end;

    //TODO trigger JsonArray::AddingNew(sender: Variant;e: DotNet AddingNewEventArgs)
    // begin
    // end;

    //TODO trigger JsonArray::CollectionChanged(sender: Variant;e: DotNet NotifyCollectionChangedEventArgs)
    // begin
    // end;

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
}

