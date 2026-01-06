codeunit 51523059 BioConnect
{

    trigger OnRun()
    begin
    end;

    var
        customerRec: Record Customer;
        i: Integer;
        EndingEntry: Integer;
        StartingEntry: Integer;
        staffRec: Record "HR Employee";
        TotalEntries: Integer;
        AllowEntry: Boolean;
        courseReg: Record "Course Registration";
        CurrentSemesters: Record "Programme Semesters";
        units: Record "Student Units";
        allunits: Text;
        cardregister: Record "Card Register";
        TimetableUnits: Record "Timetable Line";
        TimetableSetup: Record "Timetable Header";
        Role: Text;

    procedure GetStudents(var StudentNo: Code[10];EntriesPerPage: Integer;PageNo: Integer;CurrentSemester: Code[10]) Result: Text
    begin
        IF PageNo=0 THEN BEGIN
           IF EntriesPerPage<>0 THEN BEGIN
              ERROR('If you specify No. of Entries per page, you must also specify Page Number');
           END;
        END;
        IF EntriesPerPage<>0 THEN BEGIN
           IF PageNo=0 THEN BEGIN
              ERROR('If you specify Page No, you must also specify number of Entries per page!');
           END;
        END;
        IF PageNo=0 THEN BEGIN
           //ERROR('Provide Page No!');
           PageNo:=1;
        END;

        //Pagination===============================================================
        customerRec.RESET;
        IF StudentNo<>'' THEN BEGIN
           customerRec.SETRANGE("No.",StudentNo);
           customerRec.SETRANGE(Blocked,customerRec.Blocked::" ");
           //customerRec.SETRANGE("Customer Posting Group",'STUDENT');
           customerRec.SETRANGE(Status,customerRec.Status::Current);
           customerRec.SETASCENDING("No.",FALSE);
        END ELSE BEGIN
           customerRec.SETRANGE(Blocked,customerRec.Blocked::" ");
           customerRec.SETRANGE(Status,customerRec.Status::Current);
           customerRec.SETASCENDING("No.",FALSE);
         END;

         //// student status
        cardregister.RESET;
        cardregister.SETRANGE("Account Number", StudentNo);
        IF cardregister.FINDSET THEN BEGIN
          // AllowEntry :=FORMAT(cardregister."Account Status");
           AllowEntry :=cardregister."Account Status";
           Role :=FORMAT(cardregister."Account Category");
         //  IF cardregister."Account Status" THEN
             // AllowEntry = TRUE
           // ELSE
               // AllowEntry = FALSE;
        END ;


        ////End student status

         IF customerRec.FINDSET THEN
            TotalEntries:=customerRec.COUNT;
        StartingEntry:=0;
        EndingEntry:=0;
        //StartingEntry:=((pageno-1)*1000)+1;
        //EndingEntry:=(StartingEntry+EntriesPerPage-1);
         StartingEntry := ((PageNo - 1) * EntriesPerPage) + 1;
          EndingEntry := (StartingEntry + EntriesPerPage - 1);


        //Pagination===============================================================End
        IF customerRec.FINDFIRST THEN BEGIN
          Result:='{"success":true,';
          Result+='"pageNo":'+FORMAT(PageNo)+',';
          Result+='"maxEntriesinthispage":'+FORMAT(EntriesPerPage)+',';
          Result+='"totalentries":'+FORMAT(TotalEntries)+',';
          Result+='"Result":[';
           i:=0;
           REPEAT
              ////Generate student units

        units.RESET;
        units.SETRANGE("Student No.", StudentNo);
        units.SETRANGE(Semester,CurrentSemester);
        IF units.FINDSET THEN BEGIN
            REPEAT
              IF DELCHR(units.Unit, '=', ' ')<>''
                THEN BEGIN
                allunits +=FORMAT(units.Unit)+',';
               END ELSE BEGIN
               // allunits +=FORMAT(units.Unit) +',';
                  //allunits := 'No units found1 .';
               END
            UNTIL units.NEXT = 0;
           IF STRLEN(allunits) > 0 THEN
                allunits := DELSTR(allunits, STRLEN(allunits), 1);
        END ELSE BEGIN
            allunits := 'No units found .';
        END;


        ////End student unit list generation

              i+=1;
             IF (i>=StartingEntry) AND (i<=EndingEntry) THEN BEGIN
          Result+='{"sn":"'+FORMAT(i)+'",';
          Result+='"student_no":"'+FORMAT(customerRec."No.")+'",';
          Result+='"name":"'+FORMAT(customerRec.Name)+'",';
          Result+='"campus":"'+FORMAT(customerRec."Global Dimension 1 Code")+'",';
          Result+='"date_registered":"'+FORMAT(customerRec."Date Registered")+'",'  ;
          Result+='"intake_period":"'+FORMAT(customerRec."Intake Period")+'",';
          Result+='"dob":"'+FORMAT(customerRec."Date Of Birth")+'",'  ;
          Result+='"Gender":"'+FORMAT(customerRec.CBSLGender)+'",'  ;
          Result+='"Email":"'+FORMAT(customerRec."KCA Email")+'",'  ;
          //Result+='"Password":"'+FORMAT(customerRec.Password)+'",'  ;
          Result+='"Allow":"'+FORMAT(AllowEntry)+'",'  ;
          Result+='"Status":"'+FORMAT(allunits)+'"'  ;
          Result+='},';
          END;
          UNTIL customerRec.NEXT=0;
          Result:=COPYSTR(Result,1,STRLEN(Result)-1);
          Result+=']}';
        END ELSE BEGIN
          Result:='[{';
          Result+='"student_no":"",';
          Result+='"name":"",';
          Result+='"campus":"",';
          Result+='"date_registered":"",';
          Result+='"intake_period":"",';
          Result+='"dob":"",';
          Result+='"Gender":"",';
           Result+='"Email":"",';
          Result+='"Allow":"",';
          Result+='"Status":""';
          Result+='}]';
        END;
    end;

    procedure GetStaff(StaffNo: Code[10];EntriesPerPage: Integer;PageNo: Integer) Result: Text
    begin

        IF PageNo=0 THEN BEGIN
           IF EntriesPerPage<>0 THEN BEGIN
              ERROR('If you specify No. of Entries per page, you must also specify Page Number');
           END;
        END;
        IF EntriesPerPage<>0 THEN BEGIN
           IF PageNo=0 THEN BEGIN
              ERROR('If you specify Page No, you must also specify number of Entries per page!');
           END;
        END;
        IF PageNo=0 THEN BEGIN
           //ERROR('Provide Page No!');
           PageNo:=1;
        END;
        //Pagination===============================================================

        staffRec.RESET;
        IF StaffNo<>'' THEN BEGIN
           staffRec.SETRANGE("No.",StaffNo);
           staffRec.SETRANGE(Status,staffRec.Status::Normal);
           staffRec.SETASCENDING("No.",FALSE);
        END ELSE BEGIN
           staffRec.SETRANGE(Status,staffRec.Status::Normal);
           staffRec.SETASCENDING("No.",FALSE);
         END;
         // AllowEntry :='TRUE';
           AllowEntry :=cardregister."Account Status";

         //// Staff status/Role
        cardregister.RESET;
        cardregister.SETRANGE("Account Number", StaffNo);
        IF cardregister.FINDSET THEN BEGIN
          // AllowEntry :=FORMAT(cardregister."Account Status");
           AllowEntry :=cardregister."Account Status";
           Role :=FORMAT(cardregister."Account Category");
        END ;

         IF staffRec.FINDSET THEN
            TotalEntries:=staffRec.COUNT;
        StartingEntry:=0;
        EndingEntry:=0;
        //StartingEntry:=((pageno-1)*1000)+1;
        //EndingEntry:=(StartingEntry+EntriesPerPage-1);
            StartingEntry := ((PageNo - 1) * EntriesPerPage) + 1;
            EndingEntry := (StartingEntry + EntriesPerPage - 1);
        //Pagination===============================================================End
        IF staffRec.FINDFIRST THEN BEGIN
          Result:='{"success":true,';
          Result+='"pageNo":'+FORMAT(PageNo)+',';
          Result+='"maxEntriesinthispage":'+FORMAT(EntriesPerPage)+',';
          Result+='"totalentries":'+FORMAT(TotalEntries)+',';
          Result+='"Result":[';
           i:=0;
           REPEAT
              i+=1;
             IF (i>=StartingEntry) AND (i<=EndingEntry) THEN BEGIN
          Result+='{"sn":"'+FORMAT(i)+'",';
          Result+='"staff_no":"'+FORMAT(staffRec."No.")+'",';
          Result+='"first_name":"'+FORMAT(staffRec."First Name")+'",';
          Result+='"middle_name":"'+FORMAT(staffRec."Middle Name")+'",';
          Result+='"last_name":"'+FORMAT(staffRec."Last Name")+'",';
          Result+='"campus":"'+FORMAT(staffRec.Campus)+'",';
          Result+='"date_joined":"'+FORMAT(staffRec."Date Of Join")+'",'  ;
          Result+='"department":"'+FORMAT(staffRec."Department Code")+'",'  ;
          Result+='"job_title":"'+FORMAT(staffRec."Job Title")+'",'  ;
          Result+='"Gender":"'+FORMAT(staffRec.Gender)+'",'  ;
          Result+='"Email":"'+FORMAT(staffRec."Company E-Mail")+'",'  ;
          Result+='"Allow":"'+FORMAT(AllowEntry)+'",'  ;
          Result+='"Role":"'+Role+'"'  ;
          Result+='},';
          END;
          UNTIL staffRec.NEXT=0;
          Result:=COPYSTR(Result,1,STRLEN(Result)-1);
          Result+=']}';
        END ELSE BEGIN
         Result:='[{';
         Result+='"staff_no":"",';
         Result+='"first_name":"",';
         Result+='"middle_name":"",';
         Result+='"middle_name":"",';
         Result+='"campus":"",';
         Result+='"date_joined":"",';
         Result+='"department":"",';
         Result+='"job_title":"",';
         Result+='"Gender":"",';
         Result+='"Email":"",';
         Result+='"Allow":""';
         Result+='"Role":""';
         Result+='}]';
        END;
    end;

    procedure ActiveSemester() Result: Text
    begin

           CurrentSemesters.RESET;
           CurrentSemesters.SETRANGE(Current,TRUE);
           //CurrentSemesters.SETCURRENTKEY(Semester);

         IF CurrentSemesters.FINDSET THEN
            TotalEntries:=CurrentSemesters.COUNT;
        StartingEntry:=0;
        EndingEntry:=0;
            StartingEntry := ((1 - 1) * 1) + 1;
            EndingEntry := (StartingEntry + 1 - 1);
        //Pagination===============================================================End
        IF CurrentSemesters.FINDFIRST THEN BEGIN
          Result:='{"success":true,';
          Result+='"pageNo":'+FORMAT(1)+',';
          Result+='"maxEntriesinthispage":'+FORMAT(1)+',';
          Result+='"totalentries":'+FORMAT(1)+',';
          Result+='"Result":[';
           i:=0;
           REPEAT
              i+=1;
             IF (i>=StartingEntry) AND (i<=EndingEntry) THEN BEGIN
          Result+='{"sn":"'+FORMAT(i)+'",';
          Result+='"semester":"'+FORMAT(CurrentSemesters.Semester)+'",';
          Result+='},';
          END;
          UNTIL CurrentSemesters.NEXT=0;
          Result:=COPYSTR(Result,1,STRLEN(Result)-1);
          Result+=']}';
        END ELSE BEGIN
         Result:='[{';
         Result+='"semester":"",';
         Result+='}]';
        END;
    end;

    procedure GetCurrentTimetable(CurrentSemester: Code[10];EntriesPerPage: Integer;PageNo: Integer) Result: Text
    begin
         TimetableSetup.RESET;
           TimetableSetup.SETRANGE("Semester Code",CurrentSemester);
         IF TimetableSetup.FINDSET THEN
            TotalEntries:=TimetableSetup.COUNT;
        StartingEntry:=0;
        EndingEntry:=0;
            StartingEntry := ((1 - 1) * 1) + 1;
            EndingEntry := (StartingEntry + 1 - 1);
        //Pagination===============================================================End
        IF TimetableSetup.FINDFIRST THEN BEGIN
          Result:='{"success":true,';
          Result+='"pageNo":'+FORMAT(1)+',';
          Result+='"maxEntriesinthispage":'+FORMAT(1)+',';
          Result+='"totalentries":'+FORMAT(1)+',';
          Result+='"Result":[';
           i:=0;
           REPEAT
              i+=1;
             IF (i>=StartingEntry) AND (i<=EndingEntry) THEN BEGIN
          Result+='{"sn":"'+FORMAT(i)+'",';
          Result+='"TimetableCode":"'+FORMAT(TimetableSetup."No.")+'",';
          Result+='},';
          END;
          UNTIL TimetableSetup.NEXT=0;
          Result:=COPYSTR(Result,1,STRLEN(Result)-1);
          Result+=']}';
        END ELSE BEGIN
         Result:='[{';
         Result+='"TimetableCode":"",';
         Result+='}]';
        END;
    end;

    procedure GetTimeTabledUnits(CurrentSemester: Code[10];EntriesPerPage: Integer;PageNo: Integer;TimetableCode: Code[10]) Result: Text
    begin
        IF PageNo=0 THEN BEGIN
           IF EntriesPerPage<>0 THEN BEGIN
              ERROR('If you specify No. of Entries per page, you must also specify Page Number');
           END;
        END;
        IF EntriesPerPage<>0 THEN BEGIN
           IF PageNo=0 THEN BEGIN
              ERROR('If you specify Page No, you must also specify number of Entries per page!');
           END;
        END;
        IF PageNo=0 THEN BEGIN
           //ERROR('Provide Page No!');
           PageNo:=1;
        END;

        //Pagination===============================================================
        TimetableUnits.RESET;
        IF TimetableCode<>'' THEN BEGIN
           TimetableUnits.SETRANGE("Timetable No.",TimetableCode);
           TimetableUnits.SETASCENDING("Unit Code",FALSE);
         END;

         IF TimetableUnits.FINDSET THEN
            TotalEntries:=TimetableUnits.COUNT;
        StartingEntry:=0;
        EndingEntry:=0;
         StartingEntry := ((PageNo - 1) * EntriesPerPage) + 1;
          EndingEntry := (StartingEntry + EntriesPerPage - 1);
        //Pagination===============================================================End
        IF TimetableUnits.FINDFIRST THEN BEGIN
          Result:='{"success":true,';
          Result+='"pageNo":'+FORMAT(PageNo)+',';
          Result+='"maxEntriesinthispage":'+FORMAT(EntriesPerPage)+',';
          Result+='"totalentries":'+FORMAT(TotalEntries)+',';
          Result+='"Result":[';
           i:=0;
           REPEAT
              i+=1;
             IF (i>=StartingEntry) AND (i<=EndingEntry) THEN BEGIN
          Result+='{"sn":"'+FORMAT(i)+'",';
          Result+='"DayName":"'+FORMAT(TimetableUnits."Day Name")+'",';
          Result+='"DayNo":"'+FORMAT(TimetableUnits."Day Number")+'",';
          Result+='"ProgrammeCode":"'+FORMAT(TimetableUnits."Programme Code")+'",';
          Result+='"UnitCode":"'+FORMAT(TimetableUnits."Unit Code")+'",'  ;
          Result+='"UnitName":"'+FORMAT(TimetableUnits."Unit Name")+'",';
          Result+='"SlotPeriod":"'+FORMAT(TimetableUnits."Slot Period (Hrs)")+'",'  ;
          Result+='"LectureCode":"'+FORMAT(TimetableUnits."Lecturer Code")+'",'  ;
          Result+='"LecturerName":"'+FORMAT(TimetableUnits."Lecturer Name")+'",'  ;
          Result+='"Level":"'+FORMAT(TimetableUnits.Level)+'",'  ;
          Result+='"NoOfStudents":"'+FORMAT(TimetableUnits."No. of Students")+'",'  ;
          Result+='"RoomType":"'+FORMAT(TimetableUnits."Room Type")+'",'  ;
          Result+='"RoomCode":"'+FORMAT(TimetableUnits."Room Code")+'",'  ;
          Result+='"RoomName":"'+FORMAT(TimetableUnits."Room Name")+'",'  ;
          Result+='"Pool":"'+FORMAT(TimetableUnits.Pool)+'",'  ;
          Result+='},';
          END;
          UNTIL TimetableUnits.NEXT=0;
          Result:=COPYSTR(Result,1,STRLEN(Result)-1);
          Result+=']}';
        END ELSE BEGIN
          Result:='[{';
          Result+='"DayName":"",';
          Result+='"DayNo":"",';
          Result+='"ProgrammeCode":"",';
          Result+='"UnitCode":"",';
          Result+='"UnitName":"",';
          Result+='"SlotPeriod":"",';
          Result+='"LectureCode":"",';
          Result+='"LecturerName":"",';
          Result+='"Level":"",';
          Result+='"NoOfStudents":"",';
          Result+='"RoomType":"",';
          Result+='"RoomCode":"",';
          Result+='"RoomName":"",';
          Result+='"Pool":"",';
          Result+='}]';
        END;
    end;
}

