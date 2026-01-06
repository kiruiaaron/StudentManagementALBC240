codeunit 51523063 "Moodle Integration"
{

    trigger OnRun()
    var
        FormattedUnitCode: Code[50];
        FormattedUnitDesc: Code[50];
    begin
    end;

    var
        APIToken: Text;
        MoodleURL: Text;
        HttpClient: HttpClient;
        HttpRequest: HttpRequestMessage;
        HttpResponse: HttpResponseMessage;
        HttpContent: HttpContent;
        //TODO HttpMethod: DotNet HttpMethod;
        //TODO StringContent: DotNet StringContent;
        ResponseText: Text;
        //TODO MediaType: DotNet MediaTypeHeaderValue;
        EncodedData: Text;
        MoodleSetup: Record "Moodle Setup";
        ApplicationSetup: Record "Application Setup";
      //TODO  Encoding: Encoding;
        JsonData: Text;
      //TOOD  SharedManagement: Codeunit Programme;
        //TODO HttpClientHandler: DotNet HttpClientHandler;
        //TODO ServicePointManager: DotNet ServicePointManager;
        //TODO SecurityProtocolType: DotNet SecurityProtocolType;
        //TODO UriHelper: DotNet Uri;
        //TODO HttpWebRequest: DotNet HttpWebRequest;
        //TODO HttpWebResponse: DotNet HttpWebResponse;
        //TODO StreamReader: DotNet StreamReader;
        IsUpdatingCourse: Boolean;

    procedure BulkExtractUsers(SemesterCode: Code[20])
    var
        StudentUnits: Record "Student Units";
        StudentUnitsPrev: Record "Student Units";
        HREmployee: Record "HR Employee";
        LecturersUnits: Record "Lecturers Units";
        LecturersUnitsPrev: Record "Lecturers Units";
        MoodleUser: Record "Moodle User";
        Customer: Record Customer;
        Counter: Integer;
        Skip: Boolean;
    begin
        StudentUnits.RESET;
        StudentUnits.SETCURRENTKEY("Student No.");
        StudentUnits.SETRANGE(Semester,SemesterCode);
        StudentUnits.SETFILTER("Student No.",'<>%1','');
        StudentUnits.SETFILTER(Unit,'<>%1&<>%2','','0');
        StudentUnits.SETRANGE(Taken,TRUE);
        IF StudentUnits.FINDSET THEN BEGIN
          REPEAT
            IF StudentUnitsPrev."Student No."<>StudentUnits."Student No." THEN BEGIN
              IF Customer.GET(StudentUnits."Student No.") THEN;
              IF NOT MoodleUser.GET(MoodleUser.Type::Student,StudentUnits."Student No.") THEN BEGIN
                MoodleUser.INIT;
                MoodleUser."Semester Code":=StudentUnits.Semester;
                MoodleUser.Type:=MoodleUser.Type::Student;
                MoodleUser."User ID":=StudentUnits."Student No.";
                MoodleUser."Full Name":=DELCHR(Customer.Name, '<>', ' ');
                IF Customer."KCA Email"<>'' THEN
                  MoodleUser."Email Address":=DELCHR(Customer."KCA Email", '=' , ' ')
                ELSE
                  MoodleUser."Email Address":=ExtractNumbers(StudentUnits."Student No.")+'@students.kcau.ac.ke';
                MoodleUser."National ID":=Customer."ID No.";
                MoodleUser."Created DateTime":=CURRENTDATETIME;
                MoodleUser.INSERT;
              END;
            END;
            StudentUnitsPrev:=StudentUnits;
          UNTIL StudentUnits.NEXT=0;
        END;


        LecturersUnits.RESET;
        LecturersUnits.SETCURRENTKEY(Lecturer);
        LecturersUnits.SETRANGE(Semester,SemesterCode);
        LecturersUnits.SETFILTER(Lecturer,'<>%1','');
        IF LecturersUnits.FINDSET THEN BEGIN
          REPEAT
            Skip:=FALSE;
            IF LecturersUnitsPrev.Lecturer<>LecturersUnits.Lecturer THEN BEGIN
              IF HREmployee.GET(LecturersUnits.Lecturer) THEN;

              IF NOT MoodleUser.GET(MoodleUser.Type::Lecturer,LecturersUnits.Lecturer) THEN BEGIN
                MoodleUser.INIT;
                MoodleUser."Semester Code":=LecturersUnits.Semester;
                MoodleUser.Type:=MoodleUser.Type::Lecturer;
                MoodleUser."User ID":=LecturersUnits.Lecturer;
                MoodleUser."Full Name":=DELCHR(HREmployee.FullName, '<>', ' ');
                MoodleUser."National ID":=HREmployee."ID Number";
                IF HREmployee."E-Mail"='' THEN
                  MoodleUser."Email Address":=ExtractNumbers(LecturersUnits.Lecturer)+'_blank@kcau.ac.ke'
                ELSE
                  MoodleUser."Email Address":=DELCHR(HREmployee."Company E-Mail", '=' , ' ');
                MoodleUser."Created DateTime":=CURRENTDATETIME;
                IF HREmployee.FullName<>'' THEN
                  MoodleUser.INSERT;
               END;
            END;
            LecturersUnitsPrev:=LecturersUnits;
          UNTIL LecturersUnits.NEXT=0;
        END;
    end;

    procedure BulkExtractCurriculumUnits(SemesterCode: Code[20])
    var
        StudentUnits: Record "Student Units";
        StudentUnitsPrev: Record "Student Units";
        UnitsSubjects: Record "Units/Subjects.";
        MoodleCourse: Record "Moodle Course";
        LecturersUnits: Record "Lecturers Units";
        LecturersUnitsPrev: Record "Lecturers Units";
        Skip: Boolean;
        AliasCode: Code[50];
        CurriculumUnit: Record "Curriculum Unit";
        UnitName: Text[150];
        FormattedUnitCode: Code[20];
        FormattedUnitDesc: Text[150];
        FullTime: Boolean;
        PartTime: Boolean;
        Weekend: Boolean;
        DistanceLearning: Boolean;
    begin
        StudentUnits.RESET;
        StudentUnits.SETCURRENTKEY(Unit);
        StudentUnits.SETRANGE(Semester,SemesterCode);
        StudentUnits.SETFILTER("Student No.",'<>%1','');
        StudentUnits.SETFILTER(Unit,'<>%1&<>%2','','0');
        StudentUnits.SETFILTER(Stage,'<>%1&<>%2','SUPPLEMENTARY','SPECIAL');
        StudentUnits.SETRANGE(Taken,TRUE);
        IF StudentUnits.FINDSET THEN BEGIN
          REPEAT
            IF (StudentUnitsPrev.Programme <> StudentUnits.Programme) OR (StudentUnitsPrev.Stage <> StudentUnits.Stage) OR (StudentUnitsPrev.Unit <> StudentUnits.Unit) THEN BEGIN
              UnitsSubjects.RESET;
              UnitsSubjects.SETRANGE("Programme Code",StudentUnits.Programme);
              UnitsSubjects.SETRANGE("Stage Code",StudentUnits.Stage);
              UnitsSubjects.SETRANGE(Code,StudentUnits.Unit);
              IF UnitsSubjects.FINDFIRST THEN
                FormattedUnitCode := DELCHR(StudentUnits.Unit, '=', ' ');

              GetUnitModeOfStudy(SemesterCode,StudentUnits.Programme,StudentUnits.Stage,StudentUnits.Unit,FullTime,PartTime,Weekend,DistanceLearning);
              AliasCode:=StudentUnits.Programme+'-'+StudentUnits.Stage+'-'+FormattedUnitCode;
              CurriculumUnit.RESET;
              IF NOT CurriculumUnit.GET(StudentUnits.Programme,StudentUnits.Stage,StudentUnits.Unit) THEN BEGIN
                CurriculumUnit.INIT;
                CurriculumUnit."Semester Code":=SemesterCode;
                CurriculumUnit."Programme Code":=StudentUnits.Programme;
                CurriculumUnit."Stage Code":=StudentUnits.Stage;
                CurriculumUnit."Unit Code":=StudentUnits.Unit;
                CurriculumUnit."Unit Name":=TrimText(UnitsSubjects.Desription);
                CurriculumUnit."Short Code":=AliasCode;
                CurriculumUnit."Full Time":=FullTime;
                CurriculumUnit."Part Time":=PartTime;
                CurriculumUnit.Weekend:=Weekend;
                CurriculumUnit."Distance Learning":=DistanceLearning;
                CurriculumUnit.INSERT;
                COMMIT;
              END;
            END;
            StudentUnitsPrev:=StudentUnits;
          UNTIL StudentUnits.NEXT=0;
        END;

        LecturersUnits.RESET;
        LecturersUnits.SETCURRENTKEY(Unit);
        LecturersUnits.SETRANGE(Semester,SemesterCode);
        LecturersUnits.SETFILTER(Lecturer,'<>%1','');
        LecturersUnits.SETFILTER(Unit,'<>%1&<>%2','','0');
        LecturersUnits.SETFILTER(Stage,'<>%1&<>%2','SUPPLEMENTARY','SPECIAL');
        IF LecturersUnits.FINDSET THEN BEGIN
          REPEAT
            Skip:=FALSE;
            IF (LecturersUnitsPrev.Programme <> LecturersUnits.Programme) OR (LecturersUnitsPrev.Stage <> LecturersUnits.Stage) OR (LecturersUnitsPrev.Unit <> LecturersUnits.Unit) THEN BEGIN
              UnitsSubjects.RESET;
              UnitsSubjects.SETRANGE("Programme Code",LecturersUnits.Programme);
              UnitsSubjects.SETRANGE("Stage Code",LecturersUnits.Stage);
              UnitsSubjects.SETRANGE(Code,LecturersUnits.Unit);
              IF UnitsSubjects.FINDFIRST THEN
                FormattedUnitCode := DELCHR(LecturersUnits.Unit, '=', ' ');

              GetUnitModeOfStudy(SemesterCode,LecturersUnits.Programme,LecturersUnits.Stage,LecturersUnits.Unit,FullTime,PartTime,Weekend,DistanceLearning);
              AliasCode:=LecturersUnits.Programme+'-'+LecturersUnits.Stage+'-'+FormattedUnitCode;

              CurriculumUnit.RESET;
              IF NOT CurriculumUnit.GET(LecturersUnits.Programme,LecturersUnits.Stage,LecturersUnits.Unit) THEN BEGIN
                CurriculumUnit.INIT;
                CurriculumUnit."Semester Code":=SemesterCode;
                CurriculumUnit."Programme Code":=LecturersUnits.Programme;
                CurriculumUnit."Stage Code":=LecturersUnits.Stage;
                CurriculumUnit."Unit Code":=LecturersUnits.Unit;
                CurriculumUnit."Unit Name":=TrimText(UnitsSubjects.Desription);
                CurriculumUnit."Short Code":=AliasCode;
                CurriculumUnit."Full Time":=FullTime;
                CurriculumUnit."Part Time":=PartTime;
                CurriculumUnit.Weekend:=Weekend;
                CurriculumUnit."Distance Learning":=DistanceLearning;
                CurriculumUnit.INSERT;
                COMMIT;
              END;
            END;
            LecturersUnitsPrev:=LecturersUnits;
          UNTIL LecturersUnits.NEXT=0;
        END;
    end;

    procedure BulkExtractCourses(SemesterCode: Code[20])
    var
        MoodleCourse: Record "Moodle Course";
        Skip: Boolean;
        AliasCode: Code[70];
        CurriculumUnit: Record "Curriculum Unit";
        AliasName: Text[250];
        AliasNameText: Label '%1-%2-%3-%4-%5';
        Counter: Integer;
        UniqueCampusList: array [10] of Code[20];
        UniqueCampusCount: Integer;
        i: Integer;
        CampusCode: Code[20];
        BaseUnitCode: Code[20];
        BaseUnitName: Text[150];
        LecturerName: Text[50];
        ShortCode: Code[50];
        CampusListText: Text;
    begin
        Counter:=0;

        CurriculumUnit.RESET;
        CurriculumUnit.SETRANGE("Semester Code",SemesterCode);
        //CurriculumUnit.SETRANGE("Programme Code",'CS');
        //CurriculumUnit.SETRANGE("Unit Code",'PAPERNO2');
        IF CurriculumUnit.FINDSET THEN BEGIN
          REPEAT
            Counter+=1;
            CurriculumUnit.CALCFIELDS("No. of Students");
            IF (CurriculumUnit."No. of Students">0) AND
               (CurriculumUnit."Full Time" OR
                CurriculumUnit."Part Time" OR
                CurriculumUnit.Weekend OR
                CurriculumUnit."Distance Learning") THEN BEGIN

              CLEAR(UniqueCampusList);
              UniqueCampusCount := 0;
              GetUnitsCampus(SemesterCode,CurriculumUnit."Unit Code",UniqueCampusCount,UniqueCampusList);
              GetBaseUnit(CurriculumUnit."Programme Code",CurriculumUnit."Unit Code",BaseUnitCode,BaseUnitName);

              IF BaseUnitCode='' THEN BEGIN
                BaseUnitCode:=CurriculumUnit."Unit Code";
                BaseUnitName:=CurriculumUnit."Unit Name";
                ShortCode:=CurriculumUnit."Programme Code"+'-'+CurriculumUnit."Stage Code"+'-'+DELCHR(CurriculumUnit."Unit Code", '=', ' ');
              END ELSE BEGIN
                BaseUnitCode:=BaseUnitCode;
                BaseUnitName:=BaseUnitName;
                ShortCode:=CurriculumUnit."Programme Code"+'-'+CurriculumUnit."Stage Code"+'-'+DELCHR(BaseUnitCode, '=', ' ');;
              END;

              IF CurriculumUnit."Full Time" THEN BEGIN
                FOR i := 1 TO UniqueCampusCount DO BEGIN
                  CampusCode := UniqueCampusList[i];
                  LecturerName:=GetUnitLecturerName(SemesterCode,CurriculumUnit."Programme Code",CurriculumUnit."Stage Code",CurriculumUnit."Unit Code",CampusCode,1);

                  AliasCode:=ShortCode+'-FT:'+CampusCode;
                  AliasName:=UPPERCASE(STRSUBSTNO(AliasNameText,BaseUnitCode,BaseUnitName,LecturerName,'FT',CampusCode));
                  IF LecturerName<>'' THEN
                    InsertCourse(SemesterCode,CurriculumUnit."Programme Code",CurriculumUnit."Stage Code",AliasCode,CurriculumUnit."Unit Code",CurriculumUnit."Unit Name",BaseUnitCode,BaseUnitName,AliasName,CampusCode,1);
                END;
              END;
              IF CurriculumUnit."Part Time" THEN BEGIN
                FOR i := 1 TO UniqueCampusCount DO BEGIN
                  CampusCode := UniqueCampusList[i];
                  LecturerName:=GetUnitLecturerName(SemesterCode,CurriculumUnit."Programme Code",CurriculumUnit."Stage Code",CurriculumUnit."Unit Code",CampusCode,2);

                  AliasCode:=ShortCode+'-PT:'+CampusCode;
                  AliasName:=UPPERCASE(STRSUBSTNO(AliasNameText,BaseUnitCode,BaseUnitName,LecturerName,'PT',CampusCode));
                  IF LecturerName<>'' THEN
                    InsertCourse(SemesterCode,CurriculumUnit."Programme Code",CurriculumUnit."Stage Code",AliasCode,CurriculumUnit."Unit Code",CurriculumUnit."Unit Name",BaseUnitCode,BaseUnitName,AliasName,CampusCode,2);
                END;
              END;
              IF CurriculumUnit.Weekend THEN BEGIN
                FOR i := 1 TO UniqueCampusCount DO BEGIN
                  CampusCode := UniqueCampusList[i];
                  LecturerName:=GetUnitLecturerName(SemesterCode,CurriculumUnit."Programme Code",CurriculumUnit."Stage Code",CurriculumUnit."Unit Code",CampusCode,3);

                  AliasCode:=ShortCode+'-WK:'+CampusCode;
                  AliasName:=UPPERCASE(STRSUBSTNO(AliasNameText,BaseUnitCode,BaseUnitName,LecturerName,'WK',CampusCode));
                  IF LecturerName<>'' THEN
                    InsertCourse(SemesterCode,CurriculumUnit."Programme Code",CurriculumUnit."Stage Code",AliasCode,CurriculumUnit."Unit Code",CurriculumUnit."Unit Name",BaseUnitCode,BaseUnitName,AliasName,CampusCode,3);
                END;
              END;
              IF CurriculumUnit."Distance Learning" THEN BEGIN
                FOR i := 1 TO UniqueCampusCount DO BEGIN
                  CampusCode := UniqueCampusList[i];
                  LecturerName:=GetUnitLecturerName(SemesterCode,CurriculumUnit."Programme Code",CurriculumUnit."Stage Code",CurriculumUnit."Unit Code",CampusCode,4);

                  AliasCode:=ShortCode+'-DL:'+CampusCode;
                  AliasName:=UPPERCASE(STRSUBSTNO(AliasNameText,BaseUnitCode,BaseUnitName,LecturerName,'DL',CampusCode));
                  IF LecturerName<>'' THEN
                    InsertCourse(SemesterCode,CurriculumUnit."Programme Code",CurriculumUnit."Stage Code",AliasCode,CurriculumUnit."Unit Code",CurriculumUnit."Unit Name",BaseUnitCode,BaseUnitName,AliasName,CampusCode,4);
                END;
              END;
            END;
           UNTIL CurriculumUnit.NEXT=0;
          //UNTIL ((CurriculumUnit.NEXT=0) OR (Counter=500));
        END;
    end;

    procedure BulkExtractUserCourses(SemesterCode: Code[20])
    var
        StudentUnits: Record "Student Units";
        MoodleUserCourse: Record "Moodle User Course";
        LecturersUnits: Record "Lecturers Units";
        Skip: Boolean;
        AliasCode: Code[70];
        Customer: Record Customer;
        MoodleCourse: Record "Moodle Course";
        HREmployee: Record "HR Employee";
        FormattedUnitCode: Code[20];
        FormattedBaseUnitCode: Code[20];
        MoodleUser: Record "Moodle User";
        LecturerCampusAllocation: Record "Lecturer Campus Allocation";
        BaseUnitCode: Code[20];
        BaseUnitName: Text[150];
    begin
        MoodleUser.RESET;
        MoodleUser.SETRANGE("Semester Code",SemesterCode);
        MoodleUser.SETRANGE(Type,MoodleUser.Type::Student);
        IF MoodleUser.FINDSET THEN BEGIN
          REPEAT
            IF Customer.GET(MoodleUser."User ID") THEN;

            StudentUnits.RESET;
            StudentUnits.SETCURRENTKEY("Student No.",Unit);
            StudentUnits.SETRANGE(Semester,SemesterCode);
            StudentUnits.SETRANGE("Student No.",MoodleUser."User ID");
            StudentUnits.SETFILTER(Unit,'<>%1&<>%2','','0');
            StudentUnits.SETFILTER(Stage,'<>%1&<>%2','SUPPLEMENTARY','SPECIAL');
            StudentUnits.SETRANGE(Taken,TRUE);
            IF StudentUnits.FINDSET THEN BEGIN
              REPEAT

                MoodleCourse.RESET;
                MoodleCourse.SETRANGE("Semester Code",SemesterCode);
                MoodleCourse.SETRANGE("Programme Code",StudentUnits.Programme);
                MoodleCourse.SETRANGE("Stage Code",StudentUnits.Stage);
                MoodleCourse.SETRANGE("Unit Code",StudentUnits.Unit);
                IF MoodleCourse.FINDFIRST THEN BEGIN
                  FormattedUnitCode := DELCHR(MoodleCourse."Base Unit Code", '=', ' ');

                  IF StudentUnits."Student Type"=StudentUnits."Student Type"::"Full Time" THEN BEGIN
                     AliasCode:=StudentUnits.Programme+'-'+StudentUnits.Stage+'-'+FormattedUnitCode+'-FT:'+Customer."Global Dimension 1 Code";
                    IF MoodleCourse."Alias Code" = AliasCode THEN
                      InsertUserCourse(SemesterCode,MoodleUser.Type::Student,StudentUnits."Student No.",MoodleCourse."Programme Code",MoodleCourse."Stage Code",AliasCode,MoodleCourse."Unit Code",MoodleCourse."Unit Name",MoodleCourse."Alias Name",MoodleCourse."Campus Code",1);
                  END;
                  IF StudentUnits."Student Type"=StudentUnits."Student Type"::"Part Time" THEN BEGIN
                    AliasCode:=StudentUnits.Programme+'-'+StudentUnits.Stage+'-'+FormattedUnitCode+'-PT:'+Customer."Global Dimension 1 Code";
                    IF MoodleCourse."Alias Code" = AliasCode THEN
                      InsertUserCourse(SemesterCode,MoodleUser.Type::Student,StudentUnits."Student No.",MoodleCourse."Programme Code",MoodleCourse."Stage Code",AliasCode,MoodleCourse."Unit Code",MoodleCourse."Unit Name",MoodleCourse."Alias Name",MoodleCourse."Campus Code",2);
                  END;
                  IF StudentUnits."Student Type"=StudentUnits."Student Type"::Weekend THEN BEGIN
                    AliasCode:=StudentUnits.Programme+'-'+StudentUnits.Stage+'-'+FormattedUnitCode+'-WK:'+Customer."Global Dimension 1 Code";
                    IF MoodleCourse."Alias Code" = AliasCode THEN
                      InsertUserCourse(SemesterCode,MoodleUser.Type::Student,StudentUnits."Student No.",MoodleCourse."Programme Code",MoodleCourse."Stage Code",AliasCode,MoodleCourse."Unit Code",MoodleCourse."Unit Name",MoodleCourse."Alias Name",MoodleCourse."Campus Code",3);
                  END;
                  IF StudentUnits."Student Type"=StudentUnits."Student Type"::"Distance Learning" THEN BEGIN
                    AliasCode:=StudentUnits.Programme+'-'+StudentUnits.Stage+'-'+FormattedUnitCode+'-DL:'+Customer."Global Dimension 1 Code";
                    IF MoodleCourse."Alias Code" = AliasCode THEN
                      InsertUserCourse(SemesterCode,MoodleUser.Type::Student,StudentUnits."Student No.",MoodleCourse."Programme Code",MoodleCourse."Stage Code",AliasCode,MoodleCourse."Unit Code",MoodleCourse."Unit Name",MoodleCourse."Alias Name",MoodleCourse."Campus Code",4);
                  END;
                END;
              UNTIL StudentUnits.NEXT=0;
            END;
          UNTIL MoodleUser.NEXT=0;
        END;

        MoodleUser.RESET;
        MoodleUser.SETRANGE("Semester Code",SemesterCode);
        MoodleUser.SETRANGE(Type,MoodleUser.Type::Lecturer);
        IF MoodleUser.FINDSET THEN BEGIN
          REPEAT
            IF HREmployee.GET(MoodleUser."User ID") THEN;

            LecturersUnits.RESET;
            LecturersUnits.SETCURRENTKEY(Lecturer,Unit);
            LecturersUnits.SETRANGE(Semester,SemesterCode);
            LecturersUnits.SETRANGE(Lecturer,MoodleUser."User ID");
            LecturersUnits.SETFILTER(Lecturer,'<>%1','');
            LecturersUnits.SETFILTER(Unit,'<>%1&<>%2','','0');
            LecturersUnits.SETFILTER(Stage,'<>%1&<>%2','SUPPLEMENTARY','SPECIAL');
            IF LecturersUnits.FINDSET THEN BEGIN
              REPEAT
                //FormattedUnitCode := DELCHR(LecturersUnits.Unit, '=', ' ');

                MoodleCourse.RESET;
                MoodleCourse.SETRANGE("Semester Code",SemesterCode);
                MoodleCourse.SETRANGE("Programme Code",LecturersUnits.Programme);
                MoodleCourse.SETRANGE("Stage Code",LecturersUnits.Stage);
                MoodleCourse.SETRANGE("Unit Code",LecturersUnits.Unit);
                IF MoodleCourse.FINDFIRST THEN BEGIN
                  FormattedUnitCode := DELCHR(MoodleCourse."Base Unit Code", '=', ' ');

                  LecturerCampusAllocation.RESET;
                  //Programme,Stage,Unit,Semester,Lecturer
                  LecturerCampusAllocation.SETRANGE("Programme Code",LecturersUnits.Programme);
                  LecturerCampusAllocation.SETRANGE("Stage Code",LecturersUnits.Stage);
                  LecturerCampusAllocation.SETRANGE("Unit Code",LecturersUnits.Unit);
                  LecturerCampusAllocation.SETRANGE("Semester Code",LecturersUnits.Semester);
                  LecturerCampusAllocation.SETRANGE("Lecturer Code",LecturersUnits.Lecturer);
                  IF LecturerCampusAllocation.FINDSET THEN BEGIN
                    REPEAT
                      IF LecturerCampusAllocation."Full Time" THEN BEGIN
                        AliasCode:=LecturersUnits.Programme+'-'+LecturersUnits.Stage+'-'+FormattedUnitCode+'-FT:'+LecturerCampusAllocation."Campus Code";
                        IF MoodleCourse."Alias Code" = AliasCode THEN
                          InsertUserCourse(SemesterCode,MoodleUser.Type::Lecturer,LecturersUnits.Lecturer,MoodleCourse."Programme Code",MoodleCourse."Stage Code",AliasCode,MoodleCourse."Unit Code",MoodleCourse."Unit Name",MoodleCourse."Alias Name",MoodleCourse."Campus Code",1);
                      END;
                      IF LecturerCampusAllocation."Part Time" THEN BEGIN
                        AliasCode:=LecturersUnits.Programme+'-'+LecturersUnits.Stage+'-'+FormattedUnitCode+'-PT'+LecturerCampusAllocation."Campus Code";
                        IF MoodleCourse."Alias Code" = AliasCode THEN
                          InsertUserCourse(SemesterCode,MoodleUser.Type::Lecturer,LecturersUnits.Lecturer,MoodleCourse."Programme Code",MoodleCourse."Stage Code",AliasCode,MoodleCourse."Unit Code",MoodleCourse."Unit Name",MoodleCourse."Alias Name",MoodleCourse."Campus Code",2);
                      END;
                      IF LecturerCampusAllocation.Weekend THEN BEGIN
                        AliasCode:=LecturersUnits.Programme+'-'+LecturersUnits.Stage+'-'+FormattedUnitCode+'-WK'+LecturerCampusAllocation."Campus Code";
                        IF MoodleCourse."Alias Code" = AliasCode THEN
                          InsertUserCourse(SemesterCode,MoodleUser.Type::Lecturer,LecturersUnits.Lecturer,MoodleCourse."Programme Code",MoodleCourse."Stage Code",AliasCode,MoodleCourse."Unit Code",MoodleCourse."Unit Name",MoodleCourse."Alias Name",MoodleCourse."Campus Code",3);
                      END;
                      IF LecturerCampusAllocation."Distance Learning" THEN BEGIN
                        AliasCode:=LecturersUnits.Programme+'-'+LecturersUnits.Stage+'-'+FormattedUnitCode+'-DL'+LecturerCampusAllocation."Campus Code";
                        IF MoodleCourse."Alias Code" = AliasCode THEN
                          InsertUserCourse(SemesterCode,MoodleUser.Type::Lecturer,LecturersUnits.Lecturer,MoodleCourse."Programme Code",MoodleCourse."Stage Code",AliasCode,MoodleCourse."Unit Code",MoodleCourse."Unit Name",MoodleCourse."Alias Name",MoodleCourse."Campus Code",4);
                      END;
                   UNTIL LecturerCampusAllocation.NEXT=0;
                  END;
                END;
              UNTIL LecturersUnits.NEXT=0;
            END;
          UNTIL MoodleUser.NEXT=0;
        END;
    end;

    procedure BulkCreateUsers()
    var
        MoodleUser: Record "Moodle User";
    begin
        MoodleUser.RESET;
        MoodleUser.SETRANGE(Action,MoodleUser.Action::" ");
        MoodleUser.SETRANGE("Status Code",'');
        IF MoodleUser.FINDSET THEN BEGIN
          REPEAT
            CreateUser(MoodleUser);
          UNTIL MoodleUser.NEXT=0;
        END;
    end;

    procedure BulkUnEnrollUnits(SemesterCode: Code[20])
    var
        MoodleUserCourse: Record "Moodle User Course";
        StudentUnits: Record "Student Units";
        LecturersUnits: Record "Lecturers Units";
    begin
        MoodleUserCourse.RESET;
        MoodleUserCourse.SETRANGE("User Type",MoodleUserCourse."User Type"::Student);
        MoodleUserCourse.SETRANGE("Semester Code",SemesterCode);
        IF MoodleUserCourse.FINDSET THEN BEGIN
          REPEAT
            LecturersUnits.RESET;
            StudentUnits.SETRANGE(Semester,MoodleUserCourse."Semester Code");
            StudentUnits.SETRANGE("Student No.",MoodleUserCourse."User ID");
            StudentUnits.SETRANGE(Unit,MoodleUserCourse."Unit Code");
            IF StudentUnits.FINDFIRST THEN BEGIN
              IF NOT StudentUnits.Taken THEN
                UnEnrollCourse(MoodleUserCourse);
            END ELSE
              UnEnrollCourse(MoodleUserCourse);
              MoodleUserCourse.DELETE;
          UNTIL MoodleUserCourse.NEXT=0;
        END;

        MoodleUserCourse.RESET;
        MoodleUserCourse.SETRANGE("User Type",MoodleUserCourse."User Type"::Lecturer);
        MoodleUserCourse.SETRANGE("Semester Code",SemesterCode);;
        IF MoodleUserCourse.FINDSET THEN BEGIN
          REPEAT
            LecturersUnits.RESET;
            LecturersUnits.SETRANGE(Semester,MoodleUserCourse."Semester Code");
            LecturersUnits.SETRANGE(Lecturer,MoodleUserCourse."User ID");
            LecturersUnits.SETRANGE(Unit,MoodleUserCourse."Unit Code");
            IF NOT LecturersUnits.FINDFIRST THEN BEGIN
              UnEnrollCourse(MoodleUserCourse);
            END;
            UnEnrollCourse(MoodleUserCourse);
            MoodleUserCourse.DELETE;
          UNTIL MoodleUserCourse.NEXT=0;
        END
    end;

    procedure BulkDeleteUnits(SemesterCode: Code[20])
    var
        MoodleCourse: Record "Moodle Course";
        StudentUnits: Record "Student Units";
        LecturersUnits: Record "Lecturers Units";
    begin
        MoodleCourse.RESET;
        MoodleCourse.SETRANGE("Semester Code",SemesterCode);
        IF MoodleCourse.FINDSET THEN BEGIN
          REPEAT
              DeleteCourse(MoodleCourse);
              MoodleCourse.DELETE;
          UNTIL MoodleCourse.NEXT=0;
        END;
    end;

    procedure BulkDeleteUsers(SemesterCode: Code[20])
    var
        MoodleUser: Record "Moodle User";
    begin
        MoodleUser.RESET;
        MoodleUser.SETRANGE("Semester Code",SemesterCode);
        IF MoodleUser.FINDSET THEN BEGIN
          REPEAT
            DeleteUser(MoodleUser);
            MoodleUser.DELETE;
          UNTIL MoodleUser.NEXT=0;
        END;
    end;

    local procedure GetUnitModeOfStudy(SemesterCode: Code[20];ProgrammeCode: Code[20];StageCode: Code[20];UnitCode: Code[20];var FullTime: Boolean;var PartTime: Boolean;var Weekend: Boolean;var DistanceLearning: Boolean)
    var
        StudentUnits: Record "Student Units";
    begin
        FullTime:=FALSE;
        PartTime:=FALSE;
        Weekend:=FALSE;
        DistanceLearning:=FALSE;

        StudentUnits.RESET;
        StudentUnits.SETRANGE(Semester,SemesterCode);
        StudentUnits.SETRANGE(Programme,ProgrammeCode);
        StudentUnits.SETRANGE(Stage,StageCode);
        StudentUnits.SETRANGE(Unit,UnitCode);
        StudentUnits.SETRANGE("Student Type",StudentUnits."Student Type"::"Full Time");
        FullTime:=StudentUnits.COUNT > 0;

        StudentUnits.RESET;
        StudentUnits.SETRANGE(Semester,SemesterCode);
        StudentUnits.SETRANGE(Programme,ProgrammeCode);
        StudentUnits.SETRANGE(Stage,StageCode);
        StudentUnits.SETRANGE(Unit,UnitCode);
        StudentUnits.SETRANGE("Student Type",StudentUnits."Student Type"::"Part Time");
        PartTime:=StudentUnits.COUNT > 0;

        StudentUnits.RESET;
        StudentUnits.SETRANGE(Semester,SemesterCode);
        StudentUnits.SETRANGE(Programme,ProgrammeCode);
        StudentUnits.SETRANGE(Stage,StageCode);
        StudentUnits.SETRANGE(Unit,UnitCode);
        StudentUnits.SETRANGE("Student Type",StudentUnits."Student Type"::Weekend);
        Weekend:=StudentUnits.COUNT > 0;

        StudentUnits.RESET;
        StudentUnits.SETRANGE(Semester,SemesterCode);
        StudentUnits.SETRANGE(Programme,ProgrammeCode);
        StudentUnits.SETRANGE(Stage,StageCode);
        StudentUnits.SETRANGE(Unit,UnitCode);
        StudentUnits.SETRANGE("Student Type",StudentUnits."Student Type"::"Distance Learning");
        DistanceLearning:=StudentUnits.COUNT > 0;
    end;

    local procedure InsertCourse(SemesterCode: Code[20];ProgrammeCode: Code[20];StageCode: Code[20];AliasCode: Code[70];UnitCode: Code[20];UnitName: Text[150];BaseUnitCode: Code[20];BaseUnitName: Text[150];AliasName: Text[250];CampusCode: Code[20];ModeOfStudy: Integer)
    var
        MoodleCourse: Record "Moodle Course";
    begin
        MoodleCourse.RESET;
        IF NOT MoodleCourse.GET(ProgrammeCode,StageCode,UnitCode,AliasCode) THEN BEGIN
          MoodleCourse.INIT;
          MoodleCourse."Semester Code":=SemesterCode;
          MoodleCourse."Programme Code":= ProgrammeCode;
          MoodleCourse."Stage Code":=StageCode;
          MoodleCourse."Alias Code":=AliasCode;
          MoodleCourse."Unit Code":=UnitCode;
          MoodleCourse."Unit Name":=UnitName;
          MoodleCourse."Base Unit Code":=BaseUnitCode;
          MoodleCourse."Base Unit Name":=BaseUnitName;
          MoodleCourse."Alias Name":=AliasName;
          MoodleCourse."Campus Code":=CampusCode;
          MoodleCourse."Mode of Study":=ModeOfStudy;
          MoodleCourse."Created DateTime":=CURRENTDATETIME;
          MoodleCourse.INSERT;
        END;
    end;

    local procedure InsertUserCourse(SemesterCode: Code[20];UserType: Integer;VUserID: Code[20];ProgrammeCode: Code[20];StageCode: Code[20];AliasCode: Code[70];UnitCode: Code[20];UnitName: Text[150];AliasName: Text[250];CampusCode: Code[20];ModeOfStudy: Integer)
    var
        MoodleUserCourse: Record "Moodle User Course";
    begin
        MoodleUserCourse.RESET;
        IF NOT MoodleUserCourse.GET(VUserID,UnitCode,AliasCode) THEN BEGIN
          MoodleUserCourse.INIT;
          MoodleUserCourse."Semester Code":=SemesterCode;
          MoodleUserCourse."User Type":=UserType;
          MoodleUserCourse."User ID":=VUserID;
          MoodleUserCourse."Programme Code":= ProgrammeCode;
          MoodleUserCourse."Stage Code":=StageCode;
          MoodleUserCourse."Alias Code":=AliasCode;
          MoodleUserCourse."Unit Code":=UnitCode;
          MoodleUserCourse."Unit Name":=UnitName;
          MoodleUserCourse."Alias Name":=AliasName;
          MoodleUserCourse."Campus Code":=CampusCode;
          MoodleUserCourse."Mode of Study":=ModeOfStudy;
          MoodleUserCourse."Created DateTime":=CURRENTDATETIME;
          MoodleUserCourse.INSERT;
        END;
    end;

    local procedure GetSiteInfo()
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_webservice_get_site_info&moodlewsrestformat=json';

        InitializeHttpClient;

        //TODO HttpMethod := HttpMethod.Get;
        //TODO HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        //TODO HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        //TODO HttpContent := HttpResponse.Content;
        //TODO ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF HttpResponse.IsSuccessStatusCode THEN BEGIN
         MESSAGE('Site Info: ' + ResponseText);
        END ELSE
          ERROR('Site Info not found.'+ResponseText);
    end;

    local procedure GetUserByEmail(var MoodleUser: Record "Moodle User";var MoodleUserID: Text[50];var MoodleUserName: Text[50])
    var
        JsonObject:  JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        MoodleURL := MoodleSetup."Base URL" +
                     '?wstoken=' + MoodleSetup."New API Token" +
                     '&wsfunction=core_user_get_users' +
                     '&criteria[0][key]=email' +
                     '&criteria[0][value]=' + MoodleUser."Email Address" +
                     '&moodlewsrestformat=json';

        InitializeHttpClient;

        //todo HttpMethod := HttpMethod.Get;
        //todo HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        //todo HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        //TODO HttpContent := HttpResponse.Content;
        //TODO ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
            //todoJsonObject := JsonObject.Parse(ResponseText);
           //todo JsonArray := JsonObject.SelectToken('users');
            IF JsonArray.Count > 0 THEN BEGIN
             //TODO MoodleUserID := JsonArray.Item(0).SelectToken('id').ToString();
             //TODO MoodleUserName := JsonArray.Item(0).SelectToken('username').ToString();
            END ELSE BEGIN
              MoodleUserID:='';
              MoodleUserName:='';
            END;
          END ELSE BEGIN
            MoodleUserID:='';
            MoodleUserName:=''
          END;
        END ELSE BEGIN
          MoodleUserID:='';
          MoodleUserName:='';
        END;
    end;

    procedure CreateUser(var MoodleUser: Record "Moodle User")
    var
        FormattedUserID: Text[20];
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
        MoodleUserID: Text[50];
        MoodleUserName: Text[50];
    begin
        MoodleSetup.GET;
        ApplicationSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");
        MoodleSetup.TESTFIELD("Default Password");
        ApplicationSetup.TESTFIELD("Current Semester");
        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_user_create_users&moodlewsrestformat=json';

        IF MoodleUser.Type=MoodleUser.Type::Student THEN
          FormattedUserID:=ExtractNumbers(MoodleUser."User ID")
        ELSE
          FormattedUserID:=FormatUserID(MoodleUser."User ID");

        IF NOT IsValidEmail(MoodleUser."Email Address") THEN
          EXIT;

        EncodedData := 'users[0][username]=' + MoodleUser."Email Address" +
                       '&users[0][firstname]=' + MoodleUser."Full Name" +
                       '&users[0][lastname]= #' +
                       '&users[0][email]=' + MoodleUser."Email Address" +
                       '&users[0][password]=' + MoodleSetup."Default Password" +
                       '&users[0][auth]=manual';

        InitializeHttpClient;

        //todo HttpMethod := HttpMethod.Post;
        //TODO HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        //TODO StringContent := StringContent.StringContent(EncodedData);
        //TODO MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        //TODO StringContent.Headers.ContentType := MediaType;

        //TODO HttpRequest.Content := StringContent;
        //TODO HttpResponse := HttpClient.SendAsync(HttpRequest).Result;
        //TODO HttpContent := HttpResponse.Content;
        //TODO ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
            MoodleUser."Status Code" := 'SUCCESS';

          //TODO  JsonArray := JsonArray.Parse(ResponseText);
            IF JsonArray.Count > 0 THEN BEGIN
            //TODO  JsonToken := JsonArray.Item(0);
            //TODO  EVALUATE(MoodleUser."Moodle ID",JsonToken.Item('id').ToString());
            //TODO  MoodleUser."Moodle UserName" := JsonToken.Item('username').ToString();
            END;
            IF MoodleSetup."Send Email Notification" THEN
              SendUserEmail(MoodleUser,1);
          END ELSE
            MoodleUser."Status Code" := 'FAIL';
        END ELSE
          MoodleUser."Status Code" := 'FAIL';

        MoodleUser.Action:=MoodleUser.Action::Creation;
        MoodleUser."API Response" := COPYSTR(ResponseText,1,250);
        MoodleUser."Last Modified DateTime":=CURRENTDATETIME;
        MoodleUser.MODIFY;

        IF MoodleUser."Status Code"='FAIL' THEN BEGIN
          GetUserByEmail(MoodleUser,MoodleUserID,MoodleUserName);
          IF MoodleUserID<>'' THEN BEGIN
            MoodleUser."Status Code":='SUCCESS';
            MoodleUser."API Response" := 'Already Exist';
            EVALUATE(MoodleUser."Moodle ID",MoodleUserID);
            MoodleUser."Moodle UserName":=MoodleUserName;
            MoodleUser."Last Modified DateTime":=CURRENTDATETIME;
          END;
        END;
        MoodleUser.MODIFY;
    end;

    procedure "Activate/DeactivateUser"(var MoodleUser: Record "Moodle User";"Action": Integer)
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        IF MoodleUser."Moodle ID"=0 THEN
          EXIT;
        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_user_update_users&moodlewsrestformat=json';
        EncodedData :='users[0][id]=' + FORMAT(MoodleUser."Moodle ID") + '&users[0][suspended]=' + FORMAT(Action);

        InitializeHttpClient;

        //TODO HttpMethod := HttpMethod.Post;
        //TODO HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        //TODO StringContent := StringContent.StringContent(EncodedData);
        //TODO MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        //TODO StringContent.Headers.ContentType := MediaType;

        //TODO HttpRequest.Content := StringContent;
        //TODO HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        //TODO HttpContent := HttpResponse.Content;
        //TODO ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN
              MoodleUser."Status Code":='SUCCESS'
          ELSE
              MoodleUser."Status Code" := 'FAIL';
        END ELSE
          MoodleUser."Status Code" := 'FAIL';

        IF Action=1 THEN BEGIN
          MoodleUser.Action:=MoodleUser.Action::Deactivation;

          IF MoodleSetup."Send Email Notification" THEN
            SendUserEmail(MoodleUser,2);
        END ELSE BEGIN
          MoodleUser.Action:=MoodleUser.Action::Activation;

          IF MoodleSetup."Send Email Notification" THEN
              SendUserEmail(MoodleUser,3);
        END;
        MoodleUser."API Response" := COPYSTR(ResponseText,1,250);
        MoodleUser."Last Modified DateTime":=CURRENTDATETIME;
        MoodleUser.MODIFY;
    end;

    procedure DeleteUser(var MoodleUser: Record "Moodle User")
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        IF MoodleUser."Moodle ID"=0 THEN
          EXIT;

        EncodedData := 'userids[0]=' + FORMAT(MoodleUser."Moodle ID");
        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_user_delete_users' + '&moodlewsrestformat=json';

        InitializeHttpClient;
        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
        //TODO ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
            MoodleUser."Status Code":='SUCCESS';

            IF MoodleSetup."Send Email Notification" THEN
              SendUserEmail(MoodleUser,4);
          END ELSE
            MoodleUser."Status Code":='FAIL';
        END ELSE
          MoodleUser."Status Code":='FAIL';

        MoodleUser.Action:=MoodleUser.Action::Deletion;
        MoodleUser."Last Modified DateTime" := CURRENTDATETIME;
        MoodleUser."API Response" := COPYSTR(ResponseText, 1, 250);
        MoodleUser.MODIFY;
    end;

    procedure GetUser(var MoodleUser: Record "Moodle User") MoodleUserID: Text
    var
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
        FormattedUserID: Text[50];
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_user_get_users&moodlewsrestformat=json';
        FormattedUserID:=ExtractNumbers(MoodleUser."User ID");
        EncodedData := 'criteria[0][key]=username&criteria[0][value]=' + FormattedUserID;

        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
        //ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
          //  JsonObject := JsonObject.Parse(ResponseText);
           // JsonArray := JsonObject.SelectToken('users');
            IF JsonArray.Count > 0 THEN BEGIN
             // JsonToken := JsonArray.Item(0).SelectToken('id');
             // MoodleUserID := JsonToken.ToString();
            END ELSE
              MoodleUserID:='';
          END ELSE
            MoodleUserID:='';
        END ELSE
          MoodleUserID:='';
        EXIT(MoodleUserID);
    end;

    procedure AssignRoletoUser(var MoodleUser: Record "Moodle User")
    var
        RoleId: Integer;
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        IF MoodleUser."Moodle ID"=0 THEN
          EXIT;

        IF MoodleUser.Type=MoodleUser.Type::Student THEN
          RoleId:=5
        ELSE
          RoleId:=3;
        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_role_assign_roles&moodlewsrestformat=json';
        EncodedData :='assignments[0][roleid]=' + FORMAT(RoleId) +
                      '&assignments[0][userid]=' + FORMAT(MoodleUser."Moodle ID") +
                      '&assignments[0][contextid]=' + FORMAT(2);

        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
     //   ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN
              MoodleUser."Status Code" := 'SUCCESS'
          ELSE
              MoodleUser."Status Code" := 'FAIL';
        END ELSE
          MoodleUser."Status Code":='FAIL';

        MoodleUser.Action:=MoodleUser.Action::"Role Assignment";
        MoodleUser."Last Modified DateTime":=CURRENTDATETIME;
        MoodleUser."API Response" := COPYSTR(ResponseText,1,250);
        MoodleUser.MODIFY;
    end;

    local procedure GetRoles()
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_role_get_roles&moodlewsrestformat=json';

        InitializeHttpClient;

        // HttpMethod := HttpMethod.Get;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
        // ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF HttpResponse.IsSuccessStatusCode THEN BEGIN
         MESSAGE('Roles: ' + ResponseText);
        END ELSE
          ERROR('Roles not found.'+ResponseText);
    end;

    procedure BulkCreateCourses()
    var
        MoodleCourse: Record "Moodle Course";
    begin
        MoodleCourse.RESET;
        MoodleCourse.SETRANGE(Action,MoodleCourse.Action::" ");
        MoodleCourse.SETRANGE("Status Code",'');
        IF MoodleCourse.FINDSET THEN BEGIN
          REPEAT
            CreateCourse(MoodleCourse);
          UNTIL MoodleCourse.NEXT=0;
        END;
    end;

    procedure CreateCourse(var MoodleCourse: Record "Moodle Course")
    var
        Semester: Record Semester;
        StartDateTime: DateTime;
        EndDateTime: DateTime;
        StartUnixTimeStamp: BigInteger;
        EndUnixTimeStamp: BigInteger;
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
        MoodleCategory: Record "Moodle Category";
        MoodleCourseID: Text[20];
    begin
        MoodleSetup.GET;
        ApplicationSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");
        ApplicationSetup.TESTFIELD("Current Semester");

        MoodleCategory.RESET;
        IF MoodleCategory.FINDFIRST THEN;

        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_course_create_courses&moodlewsrestformat=json';

        Semester.GET(ApplicationSetup."Current Semester",'MAIN');
        StartDateTime :=CREATEDATETIME(Semester.From, 0T);
        EndDateTime := CREATEDATETIME(Semester."To",0T);

        StartUnixTimeStamp := ConvertDateTimeToUnix(StartDateTime);
        EndUnixTimeStamp := ConvertDateTimeToUnix(EndDateTime);

        EncodedData :='courses[0][fullname]=' + FormatUnitName(MoodleCourse."Alias Name") +
                      '&courses[0][shortname]=' + MoodleCourse."Alias Code" +
                      '&courses[0][categoryid]=' + FORMAT(MoodleCategory."Moodle ID") +
                      '&courses[0][summary]=' + FormatUnitName(MoodleCourse."Alias Name") +
                      '&courses[0][summaryformat]=1' +
                      '&courses[0][format]=topics' +
                      '&courses[0][startdate]=' + FORMAT(StartUnixTimeStamp) +
                      '&courses[0][enddate]=' + FORMAT(EndUnixTimeStamp) +
                      '&courses[0][visible]=1';
        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
      //  ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
            MoodleCourse."Status Code":='SUCCESS';

          //  JsonArray := JsonArray.Parse(ResponseText);
            IF JsonArray.Count > 0 THEN BEGIN
           //   JsonToken := JsonArray.Item(0);
           //   EVALUATE(MoodleCourse."Moodle ID",JsonToken.Item('id').ToString());
            END;
          END ELSE
            MoodleCourse."Status Code":='FAIL';
        END ELSE
          MoodleCourse."Status Code":='FAIL';

        MoodleCourse.Action:=MoodleCourse.Action::Creation;
        MoodleCourse."Last Modified DateTime":=CURRENTDATETIME;
        MoodleCourse."API Response" := COPYSTR(ResponseText,1,250);
        MoodleCourse.MODIFY;

        IF MoodleCourse."Status Code"='FAIL' THEN BEGIN
          MoodleCourseID:=GetCourseByShortName(MoodleCourse);
          IF MoodleCourseID<>'' THEN BEGIN
            MoodleCourse."Status Code":='SUCCESS';
            EVALUATE(MoodleCourse."Moodle ID",MoodleCourseID);
            MoodleCourse."Last Modified DateTime":=CURRENTDATETIME;
            MoodleCourse."API Response" := 'Already Exist';
          END;
        END;
        MoodleCourse.MODIFY;
    end;

    local procedure ConvertDateTimeToUnix(DateTimeValue: DateTime) UnixTimeStamp: BigInteger
    var
        UnixEpoch: DateTime;
        TimeDifference: Duration;
    begin
        UnixEpoch := CREATEDATETIME(19700101D,0T);
        TimeDifference := DateTimeValue - UnixEpoch;
        UnixTimeStamp := TimeDifference DIV 1000;
        EXIT(UnixTimeStamp);
    end;

    procedure UpdateCourse(var MoodleCourse: Record "Moodle Course")
    var
        Semester: Record Semester;
        StartDateTime: DateTime;
        EndDateTime: DateTime;
        StartUnixTimeStamp: BigInteger;
        EndUnixTimeStamp: BigInteger;
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
        MoodleCategory: Record "Moodle Category";
        MoodleCourseID: Text[20];
    begin
        MoodleSetup.GET;
        ApplicationSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");
        ApplicationSetup.TESTFIELD("Current Semester");

        MoodleURL := MoodleSetup."Base URL" +
                     '?wstoken=' + MoodleSetup."New API Token" +
                     '&wsfunction=core_course_update_courses&moodlewsrestformat=json';

        Semester.GET(ApplicationSetup."Current Semester",'MAIN');
        StartDateTime := CREATEDATETIME(Semester.From, 0T);
        EndDateTime := CREATEDATETIME(Semester."To",0T);

        StartUnixTimeStamp := ConvertDateTimeToUnix(StartDateTime);
        EndUnixTimeStamp := ConvertDateTimeToUnix(EndDateTime);

        IF MoodleCourse."Moodle ID" = 0 THEN
          EXIT;

        EncodedData := 'courses[0][id]=' + FORMAT(MoodleCourse."Moodle ID") +
                       '&courses[0][fullname]=' + FormatUnitName(MoodleCourse."Alias Name") +
                       '&courses[0][shortname]=' + MoodleCourse."Alias Code" +
                       '&courses[0][summary]=' + FormatUnitName(MoodleCourse."Alias Name") +
                       '&courses[0][summaryformat]=1' +
                       '&courses[0][format]=topics' +
                       '&courses[0][startdate]=' + FORMAT(StartUnixTimeStamp) +
                       '&courses[0][enddate]=' + FORMAT(EndUnixTimeStamp) +
                       '&courses[0][visible]=1';

        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
       // ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
            MoodleCourse."Status Code" := 'SUCCESS';
          END ELSE
            MoodleCourse."Status Code" := 'FAIL';
        END ELSE
          MoodleCourse."Status Code" := 'FAIL';

        MoodleCourse.Action := MoodleCourse.Action::Updation;
        MoodleCourse."Last Modified DateTime" := CURRENTDATETIME;
        MoodleCourse."API Response" := COPYSTR(ResponseText, 1, 250);
        //MoodleCourse.MODIFY;
    end;

    procedure DeleteCourse(var MoodleCourse: Record "Moodle Course")
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        IF MoodleCourse."Moodle ID"=0 THEN
          EXIT;

        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_course_delete_courses&moodlewsrestformat=json';
        EncodedData :='courseids[0]=' + FORMAT(MoodleCourse."Moodle ID");

        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
       // ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN
            MoodleCourse."Status Code" := 'SUCCESS'
          ELSE
            MoodleCourse."Status Code" := 'FAIL';
        END ELSE
          MoodleCourse."Status Code" := 'FAIL';

        MoodleCourse.Action:=MoodleCourse.Action::Deletion;
        MoodleCourse."Last Modified DateTime":=CURRENTDATETIME;
        MoodleCourse."API Response" := COPYSTR(ResponseText,1,250);
        MoodleCourse.MODIFY;
    end;

    procedure GetCourseByShortName(var MoodleCourse: Record "Moodle Course") CourseID: Text
    var
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_course_get_courses_by_field&moodlewsrestformat=json';
        EncodedData :='field=shortname&value=' + MoodleCourse."Alias Code";

        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
        //ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
         //   JsonObject := JsonObject.Parse(ResponseText);
         //   JsonArray := JsonObject.SelectToken('courses');
            IF JsonArray.Count > 0 THEN BEGIN
            //  JsonToken := JsonArray.Item(0).SelectToken('id');
            //  CourseID := JsonToken.ToString();
            END ELSE
              CourseID:='';
          END ELSE
            CourseID:='';
        END ELSE
          CourseID:='';
        EXIT(CourseID);
    end;

    procedure "Activate/DeactivateCourse"(var MoodleCourse: Record "Moodle Course";"Action": Integer)
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        IF MoodleCourse."Moodle ID"=0 THEN
          EXIT;
        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_course_update_courses&moodlewsrestformat=json';
        JsonData := '{' +'"courses": [' +'{"id": ' + FORMAT(MoodleCourse."Moodle ID") + ', "visible": ' + FORMAT(Action) + '}' +']' +'}';

        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(JsonData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/json');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
       // ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN
            MoodleCourse."Status Code":='SUCCESS'
          ELSE
            MoodleCourse."Status Code":='FAIL';
        END ELSE
          MoodleCourse."Status Code":='FAIL';

        IF Action=1 THEN
          MoodleCourse.Action:=MoodleCourse.Action::Deactivation
        ELSE
          MoodleCourse.Action:=MoodleCourse.Action::Activation;
        MoodleCourse."Last Modified DateTime":=CURRENTDATETIME;
        MoodleCourse."API Response" := COPYSTR(ResponseText,1,250);
        MoodleCourse.MODIFY;
    end;

    procedure BulkEnrollCourses()
    var
        MoodleUserCourse: Record "Moodle User Course";
    begin
        MoodleUserCourse.RESET;
        MoodleUserCourse.SETRANGE(Action,MoodleUserCourse.Action::" ");
        MoodleUserCourse.SETRANGE("Status Code",'');
        IF MoodleUserCourse.FINDSET THEN BEGIN
          REPEAT
            EnrollCourse(MoodleUserCourse);
          UNTIL MoodleUserCourse.NEXT=0;
        END;
    end;

    procedure EnrollCourse(var MoodleUserCourse: Record "Moodle User Course")
    var
        MoodleUser: Record "Moodle User";
        MoodleCourse: Record "Moodle Course";
        RoleId: Integer;
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        IF NOT MoodleUser.GET(MoodleUserCourse."User Type",MoodleUserCourse."User ID") THEN
          EXIT;

        IF NOT MoodleCourse.GET(MoodleUserCourse."Programme Code",MoodleUserCourse."Stage Code",MoodleUserCourse."Unit Code",MoodleUserCourse."Alias Code") THEN
          EXIT;

        IF MoodleUser."Moodle ID"=0 THEN
          EXIT;

        IF MoodleCourse."Moodle ID"=0 THEN
          EXIT;

        IF MoodleUser.Type=MoodleUser.Type::Student THEN
          RoleId:=5
        ELSE
          RoleId:=3;

        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=enrol_manual_enrol_users&moodlewsrestformat=json';

        EncodedData :='enrolments[0][roleid]=' + FORMAT(RoleId) +
                      '&enrolments[0][userid]=' + FORMAT(MoodleUser."Moodle ID") +
                      '&enrolments[0][courseid]=' + FORMAT(MoodleCourse."Moodle ID");

        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
       // ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN  BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
            MoodleUserCourse."Status Code":='SUCCESS';

            IF MoodleSetup."Send Email Notification" THEN
              SendEnrollmentEmail(MoodleUserCourse,1);
          END ELSE
            MoodleUserCourse."Status Code":='FAIL';
        END ELSE
          MoodleUserCourse."Status Code":='FAIL';

        MoodleUserCourse.Action:=MoodleUserCourse.Action::Enrollment;
        MoodleUserCourse."Last Modified DateTime":=CURRENTDATETIME;
        MoodleUserCourse."API Response" := COPYSTR(ResponseText,1,250);
        MoodleUserCourse.MODIFY;
    end;

    procedure UnEnrollCourse(var MoodleUserCourse: Record "Moodle User Course")
    var
        MoodleUser: Record "Moodle User";
        MoodleCourse: Record "Moodle Course";
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        IF NOT MoodleUser.GET(MoodleUserCourse."User Type",MoodleUserCourse."User ID") THEN
          EXIT;

        IF MoodleUser."Moodle ID"=0 THEN
          EXIT;

        IF NOT MoodleCourse.GET(MoodleUserCourse."Programme Code",MoodleUserCourse."Stage Code",MoodleUserCourse."Unit Code",MoodleUserCourse."Alias Code") THEN
          EXIT;

        IF MoodleCourse."Moodle ID"=0 THEN
          EXIT;

        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=enrol_manual_unenrol_users &moodlewsrestformat=json';

        EncodedData :='&enrolments[0][userid]=' + FORMAT(MoodleUser."Moodle ID") +
                      '&enrolments[0][courseid]=' + FORMAT(MoodleCourse."Moodle ID");

        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
     //   ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
            MoodleUserCourse."Status Code":='SUCCESS';

            IF MoodleSetup."Send Email Notification" THEN
              SendEnrollmentEmail(MoodleUserCourse,2);
          END  ELSE
            MoodleUserCourse."Status Code":='FAIL';
        END ELSE
          MoodleUserCourse."Status Code":='FAIL';

        MoodleUserCourse.Action:=MoodleUserCourse.Action::"Un-Enrollement";
        MoodleUserCourse."Last Modified DateTime":=CURRENTDATETIME;
        MoodleUserCourse."API Response" := COPYSTR(ResponseText,1,250);
        MoodleUserCourse.MODIFY;
    end;

    local procedure ExtractNumbers(InputText: Text): Text
    var
        Char: Text;
        i: Integer;
        NumericText: Text;
    begin
        NumericText := '';
        FOR i := 1 TO STRLEN(InputText) DO BEGIN
          Char:= COPYSTR(InputText, i, 1);
          IF Char IN ['0'..'9'] THEN
            NumericText := NumericText + Char;
        END;
        EXIT(NumericText);
    end;

    procedure CreateCategory(var MoodleCategory: Record "Moodle Category")
    var
        JsonObject:  JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
    begin
        MoodleSetup.GET;
        ApplicationSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");
        ApplicationSetup.TESTFIELD("Current Semester");

        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_course_create_categories&moodlewsrestformat=json';
        EncodedData := 'categories[0][name]=' + MoodleCategory.Name +
                       '&categories[0][idnumber]=' + MoodleCategory.Code +
                       '&categories[0][parent]=0';

        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
       // ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
            MoodleCategory."Status Code":='SUCCESS';

          //  JsonArray := JsonArray.Parse(ResponseText);
            IF JsonArray.Count > 0 THEN BEGIN
              //JsonToken := JsonArray.Item(0);
             // EVALUATE(MoodleCategory."Moodle ID",JsonToken.Item('id').ToString());
            END;
          END ELSE
            MoodleCategory."Status Code":='FAIL';
        END ELSE
          MoodleCategory."Status Code":='FAIL';

        MoodleCategory.Action:=MoodleCategory.Action::Creation;
        MoodleCategory."Last Modified DateTime":=CURRENTDATETIME;
        MoodleCategory."API Response" := COPYSTR(ResponseText,1,250);
        MoodleCategory.MODIFY;
    end;

    procedure DeleteCategory(var MoodleCategory: Record "Moodle Category")
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");

        IF MoodleCategory."Moodle ID"=0 THEN
          EXIT;

        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_course_delete_categories&moodlewsrestformat=json';
        EncodedData := 'categories[0][id]=' + FORMAT(MoodleCategory."Moodle ID") + '&categories[0][recursive]=1';
        MESSAGE(EncodedData);
        InitializeHttpClient;

        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);

        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;

        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;

        HttpContent := HttpResponse.Content;
      //todo  ResponseText := HttpContent.ReadAsStringAsync().Result;

        IF  HttpResponse.IsSuccessStatusCode THEN BEGIN
          IF STRPOS(ResponseText, '"exception"') = 0 THEN
            MoodleCategory."Status Code" := 'SUCCESS'
          ELSE
            MoodleCategory."Status Code" := 'FAIL';
        END ELSE
          MoodleCategory."Status Code" := 'FAIL';

        MoodleCategory.Action:=MoodleCategory.Action::Deletion;
        MoodleCategory."Last Modified DateTime":=CURRENTDATETIME;
        MoodleCategory."API Response" := COPYSTR(ResponseText,1,250);
        MoodleCategory.MODIFY;
    end;

    [EventSubscriber(ObjectType::Table, 51523416, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnInsertUserCreateUser(var Rec: Record "Moodle User";RunTrigger: Boolean)
    begin
        CreateUser(Rec);
        AssignRoletoUser(Rec);
        COMMIT;
    end;

    [EventSubscriber(ObjectType::Table, 51523417, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnInsertCourseCreateCourse(var Rec: Record "Moodle Course";RunTrigger: Boolean)
    begin
        CreateCourse(Rec);
        COMMIT;
    end;

    [EventSubscriber(ObjectType::Table, 51523418, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnInsertUserCourseEnrollUserCourse(var Rec: Record "Moodle User Course";RunTrigger: Boolean)
    begin
        EnrollCourse(Rec);
        COMMIT;
    end;

    [EventSubscriber(ObjectType::Table, 51523417, 'OnAfterModifyEvent', '', false, false)]
    local procedure OnModifyCourseUpdateCourse(var Rec: Record "Moodle Course";var xRec: Record "Moodle Course";RunTrigger: Boolean)
    begin
        UpdateCourse(Rec);
        COMMIT;
    end;

    local procedure FormatUnitName(UnitName: Text[150]) FormattedUnitName: Text[150]
    var
        Pos: Integer;
    begin
        FormattedUnitName := UnitName;
        Pos := STRPOS(FormattedUnitName, '&');

        WHILE Pos > 0 DO BEGIN
            FormattedUnitName := COPYSTR(FormattedUnitName, 1, Pos - 1) + ' and ' + COPYSTR(FormattedUnitName, Pos + 1);
            Pos := STRPOS(FormattedUnitName, '&');
        END;
        EXIT(FormattedUnitName);
    end;

    local procedure FormatUserID(UserIDTxt: Text[150]) FormattedUserID: Text[150]
    var
        i: Integer;
        Char: Text[1];
        OutputText: Integer;
    begin
        FOR i := 1 TO STRLEN(UserIDTxt) DO BEGIN
          Char := COPYSTR(UserIDTxt, i, 1);
          IF Char IN ['A'..'Z', 'a'..'z'] THEN
              FormattedUserID := FormattedUserID + '0'
          ELSE
              FormattedUserID := FormattedUserID + Char;
        END;
        EXIT(FormattedUserID);
    end;

    procedure SendUserEmail(var MoodleUser: Record "Moodle User";"Action": Integer)
    var
        Text000: Label 'Dear %1, You have been successfully added on KCAU Virtual Campus. Your Username: %2 and Password: %3.';
        Text001: Label 'Dear %1, You have been deactivated on KCAU Virtual Campus. Contact Virtual Campus for assistance.';
        Text002: Label 'Dear %1, You have been re-activated on KCAU Virtual Campus. Contact Virtual Campus for assistance.';
        Text003: Label 'Dear %1, You have been removed on KCAU Virtual Campus. Contact Virtual Campus for assistance.';
        Text004: Label 'Dear %1, You are notified that you have a fees balance of KES %2. Please clear your balance to continue accessing Virtual Campus.';
        SenderName: Label 'Virtual Campus';
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Send Email Notification");
        MoodleSetup.TESTFIELD("Default Password");
        MoodleUser.CALCFIELDS("Fees Balance");
        IF NOT IsValidEmail(MoodleUser."Email Address") THEN
          EXIT;

        CASE Action OF
          1: BEGIN
              //todo SharedManagement.SendEmail(SenderName,MoodleUser."Email Address",SenderName+' Activation',STRSUBSTNO(Text000,MoodleUser."Full Name",
              //                            MoodleUser."Moodle UserName",MoodleSetup."Default Password"));
             END;
          2: BEGIN
             //todo SharedManagement.SendEmail(SenderName,MoodleUser."Email Address",SenderName+' Deactivation',STRSUBSTNO(Text001,MoodleUser."Full Name"));
             END;
          3: BEGIN
             //todo SharedManagement.SendEmail(SenderName,MoodleUser."Email Address",SenderName+' Re-Activation',STRSUBSTNO(Text002,MoodleUser."Full Name"));
             END;
          4: BEGIN
            //todo SharedManagement.SendEmail(SenderName,MoodleUser."Email Address",SenderName+' Deleted',STRSUBSTNO(Text003,MoodleUser."Full Name"));
             END;
          5: BEGIN
              //todo SharedManagement.SendEmail(SenderName,MoodleUser."Email Address",SenderName+' Fees Reminder',STRSUBSTNO(Text004,MoodleUser."Full Name",MoodleUser."Fees Balance"));
            END;
        END;
    end;

    local procedure SendEnrollmentEmail(var MoodleUserCourse: Record "Moodle User Course";"Action": Integer)
    var
        Text000: Label 'Dear %1, Your course %2 %3 has been successfully enrolled on Virtual Campus.';
        Text001: Label 'Dear %1, Your course %2 %3 has been un-enrolled on Virtual Campus. Contact Virtual Campus for assistance';
        MoodleUser: Record "Moodle User";
        Text002: Label 'Virtual Campus';
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Send Email Notification");
        MoodleSetup.TESTFIELD("Default Password");
        IF NOT MoodleUser.GET(MoodleUserCourse."User Type",MoodleUserCourse."User ID") THEN
          EXIT;

        IF NOT IsValidEmail(MoodleUser."Email Address") THEN
          EXIT;

        CASE Action OF
          1: BEGIN
              //todo SharedManagement.SendEmail(Text002,MoodleUser."Email Address",Text002+' Course Enrollment',STRSUBSTNO(Text000,MoodleUser."Full Name",
              //                            MoodleUserCourse."Unit Code",MoodleUserCourse."Unit Name"));
             END;
          2: BEGIN
              //todo SharedManagement.SendEmail(Text002,MoodleUser."Email Address",Text002+' Course Un-Enrollment',STRSUBSTNO(Text001,MoodleUser."Full Name",
              //                           MoodleUserCourse."Unit Code",MoodleUserCourse."Unit Name"));
             END;
        END;
    end;

    local procedure IsValidEmail(EmailAddress: Text[150]): Boolean
    var
       //todo RegEx: DotNet Regex;
        Pattern: Text;
    begin
        Pattern := '^([a-zA-Z0-9._%+-]+)@([a-zA-Z0-9.-]+)\.([a-zA-Z]{2,})$'; // Standard email regex
      //todo  RegEx := RegEx.Regex(Pattern);

      //todo  EXIT(RegEx.IsMatch(EmailAddress));
    end;

    procedure GetTranferOldContents(var MoodleCourse: Record "Moodle Course") Response: Text
    var
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
    begin
        MoodleSetup.GET;
        MoodleSetup.TESTFIELD("Base URL");
        MoodleSetup.TESTFIELD("New API Token");
        
        MoodleURL := MoodleSetup."Base URL" + '?wstoken=' + MoodleSetup."New API Token" + '&wsfunction=core_course_get_contents&moodlewsrestformat=json';
        EncodedData :='courseid='+FORMAT(MoodleCourse."Moodle ID");
        
        InitializeHttpClient;
        
        // HttpMethod := HttpMethod.Post;
        // HttpRequest := HttpRequest.HttpRequestMessage(HttpMethod, MoodleURL);
        
        // StringContent := StringContent.StringContent(EncodedData);
        // MediaType := MediaType.MediaTypeHeaderValue('application/x-www-form-urlencoded');
        // StringContent.Headers.ContentType := MediaType;
        
        // HttpRequest.Content := StringContent;
        // HttpResponse := HttpClient.SendAsync(HttpRequest).Result;
        
        HttpContent := HttpResponse.Content;
       //todo ResponseText := HttpContent.ReadAsStringAsync().Result;
        ERROR(ResponseText);
        IF HttpResponse.IsSuccessStatusCode THEN BEGIN
          /*IF STRPOS(ResponseText, '"exception"') = 0 THEN BEGIN
            JsonObject := JsonObject.Parse(ResponseText);
            JsonArray := JsonObject.SelectToken('courses');
            IF JsonArray.Count > 0 THEN BEGIN
              JsonToken := JsonArray.Item(0).SelectToken('id');
              CourseID := JsonToken.ToString();
            END ELSE
              CourseID:='';
          END ELSE
            CourseID:='';*/
        END ELSE
          //CourseID:='';
        EXIT(Response);

    end;

    procedure ExemptUserFromFeeCheck(var MoodleUser: Record "Moodle User")
    begin
        MoodleUser.TESTFIELD(Type,MoodleUser.Type::Student);
        MoodleUser.CALCFIELDS("Fees Balance");
        IF MoodleUser."Fees Balance">0 THEN BEGIN
          MoodleUser."Exempt Fee Check":=TRUE;
          MoodleUser.MODIFY;
        END ELSE
          EXIT;
    end;

    procedure RemoveFeeExemptionCheck(var MoodleUser: Record "Moodle User")
    begin
        MoodleUser.TESTFIELD(Type,MoodleUser.Type::Student);
        MoodleUser.CALCFIELDS("Fees Balance");
        IF MoodleUser."Exempt Fee Check" THEN BEGIN
          MoodleUser."Exempt Fee Check":=FALSE;
          MoodleUser.MODIFY;
        END ELSE
          EXIT;
    end;

    local procedure InitializeHttpClient()
    begin
        //todo IF ISNULL(HttpClientHandler) THEN
        //   HttpClientHandler := HttpClientHandler.HttpClientHandler;

        //todo IF ISNULL(HttpClient) THEN
        //   HttpClient := HttpClient.HttpClient(HttpClientHandler);

        // ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;
    end;

    local procedure TrimText(TexttoTrim: Text[150]) Result: Text[150]
    var
        iStart: Integer;
        iEnd: Integer;
    begin
        iStart := 1;
        iEnd := STRLEN(TexttoTrim);

        WHILE (iStart <= iEnd) AND ((TexttoTrim[iStart] = ' ') OR (TexttoTrim[iStart] = 160)) DO
          iStart := iStart + 1;

        WHILE (iEnd >= iStart) AND ((TexttoTrim[iEnd] = ' ') OR (TexttoTrim[iEnd] = 160)) DO
          iEnd := iEnd - 1;

        IF iEnd >= iStart THEN
          Result := COPYSTR(TexttoTrim, iStart, iEnd - iStart + 1)
        ELSE
          Result := '';
    end;

    local procedure GetUnitsCampus(SemesterCode: Code[20];UnitCode: Code[20];var UniqueCampusCount: Integer;var UniqueCampusList: array [10] of Code[20])
    var
        StudentUnits: Record "Student Units";
        Customer: Record Customer;
        CampusCode: Code[20];
        IsDuplicate: Boolean;
        i: Integer;
    begin
        StudentUnits.RESET;
          StudentUnits.SETRANGE(Semester, SemesterCode);
          StudentUnits.SETRANGE(Unit, UnitCode);
          StudentUnits.SETRANGE(Taken, TRUE);

          CLEAR(UniqueCampusList);
          UniqueCampusCount := 0;

          IF StudentUnits.FINDSET THEN BEGIN
            REPEAT
              IF Customer.GET(StudentUnits."Student No.") THEN BEGIN
                // Normalize CampusCode
                CampusCode := UPPERCASE(DELCHR(Customer."Global Dimension 1 Code", '=', ' '));
                IsDuplicate := FALSE;

                // Check for duplicates
                FOR i := 1 TO UniqueCampusCount DO BEGIN
                  IF UniqueCampusList[i] = CampusCode THEN BEGIN
                    IsDuplicate := TRUE;
                    BREAK;
                  END;
                END;

                // Add new campus code if not a duplicate
                IF NOT IsDuplicate THEN BEGIN
                  UniqueCampusCount := UniqueCampusCount + 1;
                  IF UniqueCampusCount <= ARRAYLEN(UniqueCampusList) THEN
                    UniqueCampusList[UniqueCampusCount] := CampusCode;
                END;
              END;
            UNTIL StudentUnits.NEXT = 0;
          END;
    end;

    local procedure GetBaseUnit(ProgrammeCode: Code[20];UnitCode: Code[20];var BaseUnitCode: Code[20];var BaseUnitName: Text[150])
    var
        UnitMerging: Record "Unit Merging";
        UnitSubMerging: Record "Unit Sub-Merging";
    begin
        CLEAR(BaseUnitCode);
        CLEAR(BaseUnitName);

        UnitSubMerging.RESET;
        UnitSubMerging.SETRANGE("Programme Code",ProgrammeCode);
        UnitSubMerging.SETRANGE("Unit Code",UnitCode);
        IF UnitSubMerging.FINDFIRST THEN BEGIN
          IF UnitMerging.GET(UnitSubMerging."Base Programme Code",UnitSubMerging."Base Unit Code") THEN BEGIN
            BaseUnitCode:=UnitMerging."Unit Code";
            BaseUnitName:=UnitMerging."Unit Name";
          END;
        END;

    end;

    local procedure GetUnitLecturerName(SemesterCode: Code[20];ProgrammeCode: Code[20];StageCode: Code[20];UnitCode: Code[20];CampusCode: Code[20];ModeOfStudy: Integer): Text[50]
    var
        LecturerCampusAllocation: Record "Lecturer Campus Allocation";
        HREmployee: Record "HR Employee";
    begin
        LecturerCampusAllocation.RESET;
        LecturerCampusAllocation.SETRANGE("Semester Code", SemesterCode);
        LecturerCampusAllocation.SETRANGE("Programme Code", ProgrammeCode);
        LecturerCampusAllocation.SETRANGE("Stage Code", StageCode);
        LecturerCampusAllocation.SETRANGE("Unit Code", UnitCode);
        LecturerCampusAllocation.SETRANGE("Campus Code", CampusCode);

        CASE ModeOfStudy OF
          1: LecturerCampusAllocation.SETRANGE("Full Time", TRUE);
          2: LecturerCampusAllocation.SETRANGE("Part Time", TRUE);
          3: LecturerCampusAllocation.SETRANGE(Weekend, TRUE);
          4: LecturerCampusAllocation.SETRANGE("Distance Learning", TRUE);
        END;

        IF LecturerCampusAllocation.FINDFIRST THEN BEGIN
          IF HREmployee.GET(LecturerCampusAllocation."Lecturer Code") THEN
            EXIT(UPPERCASE(HREmployee.FullName));
        END;
        EXIT('');
    end;
}

