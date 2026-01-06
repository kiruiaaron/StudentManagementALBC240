codeunit 51523049 "Timetable Management"
{

    trigger OnRun()
    begin
    end;

    var
        TimetableSetup: Record "Timetable Setup";
        ProgressWindow: Dialog;

    procedure CreateTimeTableSlots(TimetableHeader: Record "Timetable Header")
    var
        StartDate: Date;
        DayNumber: Integer;
        DayName: Text[30];
        StartTime: array [4] of Time;
        EndTime: array [4] of Time;
        SlotsPerDay: array [4] of Integer;
        TimetableLine: Record "Timetable Line";
        LastLineNo: Integer;
        TotalRecords: Integer;
        ProcessedRecords: Integer;
        DayEntry: Text;
        WeekDays: array [7] of Text[50];
        DayIndex: Integer;
    begin
        WITH TimetableHeader DO BEGIN
          TESTFIELD("Campus Code");
          TESTFIELD("Semester Code");
          TESTFIELD("Mode of Study");

          TimetableSetup.GET;

          TimetableLine.RESET;
          TimetableLine.SETRANGE("Timetable No.","No.");
          TimetableLine.DELETEALL;

          TotalRecords:=0;
          ProcessedRecords:=0;

          ProgressWindow.OPEN('Creating Slots...@1@@@@@@@@@@\'+
                              'Day Number       #2##########\'+
                              'Day Name         #3##########\'+
                              'Start Time       #4##########\'+
                              'End Time         #5##########\'+
                              'Room Code        #6##########\'+
                              'Room Name        #7##########\');

          StartDate:=TODAY;
          FOR DayIndex := 1 TO 7 DO BEGIN
            DayNumber := DATE2DWY(StartDate + (DayIndex - 1), 1);
            DayName:=GetDayName(DayNumber);

            ProcessedRecords +=1;
            ProgressWindow.UPDATE(1,(ProcessedRecords / 7 * 10000) DIV 1);
            IF TimetableHeader."Mode of Study"=TimetableHeader."Mode of Study"::"Full-Time" THEN BEGIN
              EVALUATE(StartTime[1],'0700AM');
              EVALUATE(StartTime[2],'0800AM');
              EVALUATE(StartTime[3],'0700AM');
              IF StartTime[1]<>0T THEN BEGIN
                FOR SlotsPerDay[1]:=1 TO 3 DO BEGIN
                  EndTime[1]:=StartTime[1] + (3600000*TimetableSetup."Slot Period (Hrs)");
                  IF NOT (DayNumber IN [6,7]) THEN
                    InsertTimeTableLine(TimetableHeader,DayNumber,DayName,TimetableSetup."Slot Period (Hrs)",StartTime[1],EndTime[1],TimetableLine,LastLineNo);
                  StartTime[1]:=EndTime[1];
                END;
              END;
              IF StartTime[2]<>0T THEN BEGIN
                FOR SlotsPerDay[2]:=1 TO 3 DO BEGIN
                  EndTime[2]:=StartTime[2] + (3600000*TimetableSetup."Slot Period (Hrs)");
                  IF NOT (DayNumber IN [6,7]) THEN
                    InsertTimeTableLine(TimetableHeader,DayNumber,DayName,TimetableSetup."Slot Period (Hrs)",StartTime[2],EndTime[2],TimetableLine,LastLineNo);
                  StartTime[2]:=EndTime[2];
                END;
              END;
              IF StartTime[3]<>0T THEN BEGIN
                FOR SlotsPerDay[3]:=1 TO 3 DO BEGIN
                  EndTime[3]:=StartTime[3] + (3600000*TimetableSetup."Slot Period 2 (Hrs)");
                  IF NOT (DayNumber IN [6,7]) THEN
                    InsertTimeTableLine(TimetableHeader,DayNumber,DayName,TimetableSetup."Slot Period 2 (Hrs)",StartTime[3],EndTime[3],TimetableLine,LastLineNo);
                  StartTime[3]:=EndTime[3];
                END;
              END;
            END;

            IF TimetableHeader."Mode of Study"=TimetableHeader."Mode of Study"::"Part-Time" THEN BEGIN
              EVALUATE(StartTime[1],'1730');
              IF StartTime[1]<>0T THEN BEGIN
                EndTime[1]:=StartTime[1] + (3600000*TimetableSetup."Slot Period (Hrs)");
                IF NOT (DayNumber IN [6,7]) THEN
                  InsertTimeTableLine(TimetableHeader,DayNumber,DayName,TimetableSetup."Slot Period (Hrs)",StartTime[1],EndTime[1],TimetableLine,LastLineNo);
                StartTime[1]:=EndTime[1];
              END;
            END;

            IF TimetableHeader."Mode of Study"=TimetableHeader."Mode of Study"::Weekend THEN BEGIN
              EVALUATE(StartTime[1],'0800');
              EVALUATE(StartTime[2],'0900');

              IF StartTime[1]<>0T THEN BEGIN
                FOR SlotsPerDay[1]:=1 TO 3 DO BEGIN
                  EndTime[1]:=StartTime[1] + (3600000*TimetableSetup."Slot Period (Hrs)");
                  IF (DayNumber IN [6,7]) THEN
                    InsertTimeTableLine(TimetableHeader,DayNumber,DayName,TimetableSetup."Slot Period (Hrs)",StartTime[1],EndTime[1],TimetableLine,LastLineNo);
                  StartTime[1]:=EndTime[1];
                END;
              END;
              IF StartTime[2]<>0T THEN BEGIN
                FOR SlotsPerDay[2]:=1 TO 3 DO BEGIN
                  EndTime[2]:=StartTime[2] + (3600000*TimetableSetup."Slot Period (Hrs)");
                  IF (DayNumber IN [6,7]) THEN
                    InsertTimeTableLine(TimetableHeader,DayNumber,DayName,TimetableSetup."Slot Period (Hrs)",StartTime[2],EndTime[2],TimetableLine,LastLineNo);
                  StartTime[2]:=EndTime[2];
                END;
              END;
            END;
          END;
          ProgressWindow.CLOSE;
        END;
    end;

    local procedure InsertTimeTableLine(TimetableHeader: Record "Timetable Header";DayNumber: Integer;DayName: Text[30];SlotPeriod: Integer;StartTime: Time;EndTime: Time;var TempTimetableLine: Record "Timetable Line" temporary;var LastLineNo: Integer)
    var
        TimetableLine: Record "Timetable Line";
        LectureRoom: Record "Lecture Room";
        TempLectureRoom: Record "Lecture Room";
        LineNo: Integer;
    begin
        LectureRoom.RESET;
        LectureRoom.SETRANGE("Campus Code",TimetableHeader."Campus Code");
        LectureRoom.SETRANGE("Slot Period (Hrs)",SlotPeriod);
        IF LectureRoom.FINDSET THEN BEGIN
          REPEAT
            ProgressWindow.UPDATE(2,DayNumber);
            ProgressWindow.UPDATE(3,DayName);
            ProgressWindow.UPDATE(4,StartTime);
            ProgressWindow.UPDATE(5,EndTime);
            ProgressWindow.UPDATE(6,LectureRoom.Code);
            ProgressWindow.UPDATE(7,LectureRoom.Name);

            IF CheckLectureRoomOverlap(TimetableHeader."No.",LectureRoom.Code,DayNumber,StartTime,EndTime) THEN
              BREAK;
            TimetableLine.INIT;
            TimetableLine."Timetable No.":=TimetableHeader."No.";
            TimetableLine."Line No.":=LastLineNo+1000;
            TimetableLine."Day Number":=DayNumber;
            TimetableLine."Day Name":=DayName;
            TimetableLine."Slot Period (Hrs)":=SlotPeriod;
            TimetableLine."Start Time":=StartTime;
            TimetableLine."End Time":=EndTime;
            TimetableLine."Room Type":=LectureRoom.Type;
            TimetableLine."Room Code":=LectureRoom.Code;
            TimetableLine."Room Name":=LectureRoom.Name;
            TimetableLine.INSERT;

            LastLineNo:=LastLineNo+1000;
          UNTIL LectureRoom.NEXT=0;
        END;
    end;

    local procedure InsertUnit(var CurrentUnit: Record "Curriculum Unit";TimeTableNo: Code[20];RoomType: Integer)
    var
        TimetableUnit: Record "Timetable Unit";
        TimetableUnit2: Record "Timetable Unit";
        YearOfStudy: Integer;
        NoOfUnitsPerDay: Integer;
        NoOfSlotsPerSemester: Integer;
        RandomNo: Integer;
        i: Integer;
        NoofPools: Integer;
        NoOfStudentsPerPool: Integer;
        NoOfStudentsRemaining: Integer;
        UnitLecturer: Record "Unit Lecturer";
    begin
        TimetableSetup.GET;

        IF RoomType=1 THEN BEGIN
          NoofPools:=ROUND(CurrentUnit."No. of Students"/TimetableSetup."Physical Class Threshold",1,'>');
        END;
        IF RoomType=2 THEN BEGIN
          NoofPools:=ROUND(CurrentUnit."No. of Students"/TimetableSetup."Virtual Class Threshold",1,'>');
        END;
        IF RoomType=3 THEN BEGIN
          NoofPools:=ROUND(CurrentUnit."No. of Students"/TimetableSetup."Lab Class Threshold",1,'>');
        END;
        IF RoomType=4 THEN BEGIN
          NoofPools:=1;
        END;
        NoOfStudentsRemaining:=CurrentUnit."No. of Students";
        FOR i:=1 TO NoofPools DO BEGIN
          TimetableUnit2.RESET;
          TimetableUnit2.SETRANGE("Timetable No.",TimeTableNo);
          TimetableUnit2.SETRANGE("Unit Code",CurrentUnit."Unit Code");
          IF TimetableUnit2.FINDLAST THEN;

          IF RoomType=1 THEN BEGIN
            NoOfStudentsPerPool:=ROUND(NoOfStudentsRemaining/NoofPools,1,'<');
          END;
          IF RoomType=2 THEN BEGIN
            NoOfStudentsPerPool:=ROUND(NoOfStudentsRemaining/NoofPools,1,'<');
          END;
          IF RoomType=3 THEN BEGIN
            NoOfStudentsPerPool:=ROUND(NoOfStudentsRemaining/NoofPools,1,'<');
          END;
          IF RoomType=4 THEN
            NoOfStudentsPerPool:=NoOfStudentsRemaining;

          TimetableUnit.INIT;
          TimetableUnit."Timetable No.":=TimeTableNo;
          TimetableUnit."Unit Code":=CurrentUnit."Unit Code";
          TimetableUnit."Line No.":=TimetableUnit2."Line No."+1000;
          TimetableUnit."Programme Code":=CurrentUnit."Programme Code";
          TimetableUnit.Level:=CurrentUnit.Level;
          IF CurrentUnit."No. of Lecturers"=1 THEN BEGIN
            UnitLecturer.RESET;
            UnitLecturer.SETRANGE("Programme Code");
            UnitLecturer.SETRANGE("Unit Code",CurrentUnit."Unit Code");
            IF UnitLecturer.FINDFIRST THEN BEGIN
              TimetableUnit."Lecturer Code":=UnitLecturer."Lecturer Code";
              TimetableUnit."Lecturer Name":=UnitLecturer."Lecturer Name"
            END;
          END;
          TimetableUnit."Unit Name":=CurrentUnit."Unit Name";
          TimetableUnit."No. of Students":=CurrentUnit."No. of Students";
          TimetableUnit.Pool:='Pool-'+FORMAT(i);
          TimetableUnit."No. of Students Per Pool":=NoOfStudentsPerPool;
          TimetableUnit."Slot Period (Hrs)":=CurrentUnit."Slot Period (Hrs)";
          TimetableUnit."Room Type":=RoomType;
          TimetableUnit.INSERT;
        END;
    end;

    local procedure CheckLectureRoomOverlap(TimetableNo: Code[20];RoomCode: Code[20];DayNumber: Integer;StartTime: Time;EndTime: Time): Boolean
    var
        LectureRoom: Record "Lecture Room";
        TimetableLine: Record "Timetable Line";
    begin
        TimetableLine.RESET;
        TimetableLine.SETRANGE("Timetable No.",TimetableNo);
        TimetableLine.SETRANGE("Room Code", RoomCode);
        TimetableLine.SETRANGE("Day Number", DayNumber);
        TimetableLine.SETFILTER("Start Time", '<%1', EndTime);
        TimetableLine.SETFILTER("End Time", '>%1', StartTime);
        EXIT(TimetableLine.FINDFIRST);
    end;

    procedure ExtractUnits(TimetableHeader: Record "Timetable Header")
    var
        CurrentUnit: Record 51523409;
        TimetableUnit: Record "Timetable Unit";
        NoOfUnitsAlreadyExtracted: Integer;
        NoOfUnitsPerProgrammeLevel: Integer;
        MinNoOfUnitsToDistribute: Integer;
        RoomType: Integer;
        ProcessedRecords: Integer;
        StudentUnit: Record "Student Units";
        NoOfStudents: Integer;
        TotalRecords: Integer;
    begin
        WITH TimetableHeader DO BEGIN
          TimetableSetup.GET;

          TimetableUnit.RESET;
          TimetableUnit.SETRANGE("Timetable No.","No.");
          TimetableUnit.DELETEALL;

          ProcessedRecords:=0;
          TotalRecords:=0;

          CurrentUnit.RESET;
        //TODO  CurrentUnit.SETRANGE(Current,TRUE);
          IF "Mode of Study"="Mode of Study"::"Full-Time" THEN
            CurrentUnit.SETRANGE("Full Time",TRUE);
          IF "Mode of Study"="Mode of Study"::"Part-Time" THEN
            CurrentUnit.SETRANGE("Part Time",TRUE);
          IF "Mode of Study"="Mode of Study"::Weekend THEN
            CurrentUnit.SETRANGE(Weekend,TRUE);
          IF "Mode of Study"="Mode of Study"::"Distance Learning" THEN
            CurrentUnit.SETRANGE("Distance Learning",TRUE);

          ProcessedRecords:=0;
          TotalRecords:=0;

          CurrentUnit.RESET;
          CurrentUnit.CALCFIELDS("No. of Students","No. of Lecturers");
          CurrentUnit.SETCURRENTKEY("Programme Code",Level,"No. of Students");
          CurrentUnit.ASCENDING(TRUE);
          IF CurrentUnit.FINDSET THEN BEGIN
            ProgressWindow.OPEN('Extracting Units...@1@@@@@@@@@@\'+
                                'Programme          #2##########\'+
                                'Unit Code          #3##########\'+
                                'Unit Name          #4##########\');
            TotalRecords:=CurrentUnit.COUNT;
            REPEAT
                ProcessedRecords+= 1;
                CurrentUnit.CALCFIELDS("No. of Students");
                CurrentUnit.CALCFIELDS("No. of Lecturers");

                ProgressWindow.UPDATE(1,(ProcessedRecords / TotalRecords * 10000) DIV 1);
                ProgressWindow.UPDATE(2,CurrentUnit."Programme Code");
                ProgressWindow.UPDATE(3,CurrentUnit."Unit Code");
                ProgressWindow.UPDATE(4,CurrentUnit."Unit Name");
                RoomType:=0;
                IF CurrentUnit."Room Type"=CurrentUnit."Room Type"::Physical THEN BEGIN
                    NoOfUnitsAlreadyExtracted:=GetNoOfUnitsAlreadyExtracted("No.",CurrentUnit."Programme Code",CurrentUnit.Level);
                    NoOfUnitsPerProgrammeLevel:=GetNoOfUnitsPerProgrammeLevel(CurrentUnit."Programme Code",CurrentUnit.Level);

                    IF TimetableSetup."Min. Units Per Programme Level"=TimetableSetup."Min. Units Per Programme Level"::Half THEN
                      MinNoOfUnitsToDistribute:=ROUND((NoOfUnitsPerProgrammeLevel/2), 1, '>')
                    ELSE
                      MinNoOfUnitsToDistribute:=NoOfUnitsPerProgrammeLevel;

                    IF (NoOfUnitsAlreadyExtracted+1)<=MinNoOfUnitsToDistribute THEN
                      RoomType:=1
                    ELSE
                      RoomType:=2;
                END;
                IF CurrentUnit."Room Type"=CurrentUnit."Room Type"::Virtual THEN BEGIN
                   RoomType:=3;
                END;
                IF CurrentUnit."Room Type"=CurrentUnit."Room Type"::Lab THEN
                   RoomType:=4;
                IF ((CurrentUnit."No. of Students">0) AND (CurrentUnit."No. of Lecturers">0)) THEN
                InsertUnit(CurrentUnit,"No.",RoomType);
            UNTIL CurrentUnit.NEXT=0;
          END;
          ProgressWindow.CLOSE;
        END;
    end;

    local procedure IsUnitOfferedInCampus(UnitCode: Code[20];CampusCode: Code[20]): Boolean
    var
        UnitCampus: Record "Unit Campus";
    begin
        UnitCampus.RESET;
        UnitCampus.SETRANGE("Unit Code",UnitCode);;
        UnitCampus.SETRANGE("Campus Code",CampusCode);
        EXIT(UnitCampus.FINDFIRST);
    end;

    local procedure GetNoOfStudentsRegistered(SemesterCode: Code[20];ProgrammeCode: Code[20];UnitCode: Code[20]): Integer
    var
        StudentUnits: Record "Student Units";
    begin
        StudentUnits.RESET;
        StudentUnits.SETRANGE(Semester,SemesterCode);
        StudentUnits.SETRANGE(Programme,ProgrammeCode);
        StudentUnits.SETRANGE(Unit,UnitCode);
        EXIT(StudentUnits.COUNT);
    end;

    local procedure GetNoOfUnitsAlreadyExtracted(TimetableNo: Code[20];ProgrammeCode: Code[20];Level: Decimal): Integer
    var
        TimetableUnit: Record "Timetable Unit";
    begin
        TimetableUnit.RESET;
        TimetableUnit.SETRANGE("Timetable No.",TimetableNo);
        TimetableUnit.SETRANGE("Programme Code",ProgrammeCode);
        TimetableUnit.SETRANGE(Level,Level);
        EXIT(TimetableUnit.COUNT);
    end;

    local procedure GetNoOfUnitsPerProgrammeLevel(ProgrammeCode: Code[20];Level: Decimal): Integer
    var
        CurrentUnit: Record "Curriculum Unit";
    begin
        CurrentUnit.RESET;
        CurrentUnit.SETRANGE("Programme Code",ProgrammeCode);
        CurrentUnit.SETRANGE(Level,Level);
        EXIT(CurrentUnit.COUNT);
    end;

    procedure GetLecturerInfo(ProgrammeCode: Code[20];UnitCode: Code[20];var LecturerCode: Code[20];var LectuterName: Text[50];var FullTimePartTime: Integer)
    var
        LecturerUnit: Record "Lecturers Units";
        HREmployee: Record "HR Employee";
    begin
        LecturerUnit.RESET;
        LecturerUnit.SETRANGE(Programme,ProgrammeCode);
        LecturerUnit.SETRANGE(Unit,UnitCode);
        IF LecturerUnit.FINDFIRST THEN BEGIN
          IF HREmployee.GET(LecturerUnit.Lecturer) THEN BEGIN
            LecturerCode:=HREmployee."No.";
            LectuterName:=HREmployee.FullName;
            FullTimePartTime:=HREmployee."Full / Part Time";
          END;
        END;
    end;

    procedure DistributeUnitsRandomly(TimetableHeader: Record "Timetable Header")
    var
        TimetableUnit: Record "Timetable Unit";
        Error000: Label 'No units to distribute';
        TimetableLine: Record "Timetable Line";
        TotalRecords: Integer;
        Assigned: Boolean;
        DayNumber: Integer;
        ProcessedRecords: Integer;
        NoofDays: Integer;
    begin
        WITH TimetableHeader DO BEGIN
          TESTFIELD("Campus Code");
          TESTFIELD("Semester Code");
          TESTFIELD("Mode of Study");

          TimetableSetup.GET;
          TimetableSetup.TESTFIELD("Slot Period (Hrs)");
          TimetableSetup.TESTFIELD("Slot Period 2 (Hrs)");
          TimetableSetup.TESTFIELD("No. of Units Per Day Per Level");

          ProcessedRecords :=0;
          TotalRecords:=0;

          IF "Mode of Study" IN ["Mode of Study"::"Full-Time","Mode of Study"::"Part-Time"] THEN
            NoofDays:=5
          ELSE
            NoofDays:=2;

          TimetableUnit.RESET;
          TimetableUnit.SETRANGE("Timetable No.","No.");
          //TimetableUnit.SETRANGE("Programme Code",'KCABCOM');
         // TimetableUnit.SETRANGE(Level,4.2);
          IF TimetableUnit.FINDSET THEN  BEGIN
            ProgressWindow.OPEN('Distributing Units...@1@@@@@@@@@@\'+
                                'Day Number           #2##########\'+
                                'Day Name             #3##########\'+
                                'Programme            #4##########\'+
                                'Unit Code            #5##########\'+
                                'Unit Name            #6##########\');

            TotalRecords:=TimetableUnit.COUNT;
            REPEAT
              AssignUnitToSlot("No.",NoofDays,TimetableUnit);

              ProcessedRecords += 1;
              ProgressWindow.UPDATE(1, ROUND(ProcessedRecords / TotalRecords * 10000, 1));
              ProgressWindow.UPDATE(4,TimetableUnit."Programme Code");
              ProgressWindow.UPDATE(5,TimetableUnit."Unit Code");
              ProgressWindow.UPDATE(6,TimetableUnit."Unit Name");
              TimetableUnit.MODIFY;
            UNTIL TimetableUnit.NEXT=0;
          END;
           ProgressWindow.CLOSE;
        END;
    end;

    local procedure AssignUnitToSlot(TimeTableNo: Code[20];NoOfDays: Integer;var TimetableUnit: Record "Timetable Unit"): Boolean
    var
        DayNumber: Integer;
        NoofPoolsPerUnit: Integer;
        RoomType: Integer;
        LastUsedTimetableLine: Record "Timetable Line";
        LastUsedLineNo: Integer;
        LastUnUsedTimetableLine: Record "Timetable Line";
        LastUnUsedLineNo: Integer;
    begin
        FOR DayNumber:=1 TO NoOfDays DO BEGIN

          IF NOT IsMaxUnitsPerDayReached(TimeTableNo,DayNumber,TimetableUnit."Programme Code",TimetableUnit.Level) THEN BEGIN
            RoomType:=TimetableUnit."Room Type";
            GetLastUsedLineNoPerProgrammeLevelPerDay(TimeTableNo,DayNumber,TimetableUnit."Programme Code",TimetableUnit.Level,LastUsedTimetableLine);
            IF LastUsedTimetableLine."Line No."=0 THEN
              LastUsedLineNo:=1000;

            ProgressWindow.UPDATE(2,DayNumber);
            ProgressWindow.UPDATE(3,GetDayName(DayNumber));

            NoofPoolsPerUnit:=GetNumberOfPoolsPerUnit(TimeTableNo,TimetableUnit."Programme Code",TimetableUnit."Unit Code");
            IF NoofPoolsPerUnit>1 THEN BEGIN
              GetLastUnUsedLineNoPerProgrammeLevelPerDay2(TimeTableNo,DayNumber,LastUsedTimetableLine."Start Time",LastUsedTimetableLine."End Time",LastUsedTimetableLine."Programme Code",
                                                          LastUsedTimetableLine.Level,TimetableUnit."Lecturer Code",LastUsedTimetableLine."Room Code",TimetableUnit."Slot Period (Hrs)",
                                                          RoomType,LastUnUsedTimetableLine);
            END ELSE BEGIN
              GetLastUnUsedLineNoPerProgrammeLevelPerDay(TimeTableNo,DayNumber,LastUsedTimetableLine."Start Time",LastUsedTimetableLine."End Time",LastUsedTimetableLine."Programme Code",
                                                         LastUsedTimetableLine.Level,TimetableUnit."Lecturer Code",TimetableUnit."Slot Period (Hrs)",RoomType,LastUnUsedTimetableLine);
            END;
            IF AssignUnitToTimetable(TimeTableNo,TimetableUnit,LastUnUsedTimetableLine."Line No.") THEN
              EXIT;
          END;
        END;
    end;

    local procedure GetLastUnUsedLineNoPerProgrammeLevelPerDay(TimetableNo: Code[20];DayNumber: Integer;LastStartTime: Time;LastEndTime: Time;ProgrammeCode: Code[20];Level: Decimal;LecturerCode: Code[20];SlotPeriod: Integer;RoomType: Integer;var LastUnUsedTimetableLine: Record "Timetable Line"): Integer
    var
        TimetableLine: Record "Timetable Line";
    begin
        TimetableLine.RESET;
        TimetableLine.SETRANGE("Timetable No.",TimetableNo);
        TimetableLine.SETRANGE("Day Number",DayNumber);
        TimetableLine.SETRANGE("Unit Code",'');
        TimetableLine.SETRANGE("Programme Code",ProgrammeCode);
        TimetableLine.SETRANGE(Level,Level);
        TimetableLine.SETFILTER("Lecturer Code", '<>%1', LecturerCode);
        TimetableLine.SETFILTER("Start Time", '>%1', LastStartTime);
        TimetableLine.SETFILTER("End Time", '>%1', LastEndTime);
        TimetableLine.SETRANGE("Room Type",RoomType);
        TimetableLine.SETRANGE("Slot Period (Hrs)",SlotPeriod);
        IF TimetableLine.FINDFIRST THEN
          LastUnUsedTimetableLine:=TimetableLine;
    end;

    local procedure GetLastUnUsedLineNoPerProgrammeLevelPerDay2(TimetableNo: Code[20];DayNumber: Integer;LastStartTime: Time;LastEndTime: Time;ProgrammeCode: Code[20];Level: Decimal;LecturerCode: Code[20];RoomCode: Code[20];SlotPeriod: Integer;RoomType: Integer;var LastUnUsedTimetableLine: Record "Timetable Line"): Integer
    var
        TimetableLine: Record "Timetable Line";
    begin
        TimetableLine.RESET;
        TimetableLine.SETRANGE("Timetable No.",TimetableNo);
        TimetableLine.SETRANGE("Day Number",DayNumber);
        TimetableLine.SETRANGE("Unit Code",'');
        TimetableLine.SETRANGE("Programme Code",ProgrammeCode);
        TimetableLine.SETRANGE(Level,Level);
        TimetableLine.SETFILTER("Room Code", '<>%1', RoomCode);
        TimetableLine.SETFILTER("Lecturer Code", '<>%1', LecturerCode);
        TimetableLine.SETRANGE("Start Time",LastStartTime);
        TimetableLine.SETRANGE("End Time",LastEndTime);
        TimetableLine.SETRANGE("Room Type",RoomType);
        TimetableLine.SETRANGE("Slot Period (Hrs)",SlotPeriod);
        IF TimetableLine.FINDFIRST THEN
          LastUnUsedTimetableLine:=TimetableLine;
    end;

    local procedure GetLastUsedLineNoPerProgrammeLevelPerDay(TimetableNo: Code[20];DayNumber: Integer;ProgrammeCode: Code[20];Level: Decimal;var LastUsedTimetableLine: Record "Timetable Line"): Integer
    var
        TimetableLine: Record "Timetable Line";
    begin
        TimetableLine.RESET;
        TimetableLine.SETCURRENTKEY("Timetable No.","Day Name","Programme Code",Level);
        TimetableLine.SETRANGE("Timetable No.",TimetableNo);
        TimetableLine.SETRANGE("Day Number",DayNumber);
        TimetableLine.SETRANGE("Programme Code",ProgrammeCode);
        TimetableLine.SETRANGE(Level,Level);
        IF TimetableLine.FINDLAST THEN
          LastUsedTimetableLine:=TimetableLine;
    end;

    local procedure AssignUnitToTimetable(TimetableNo: Code[20];TimetableUnit: Record "Timetable Unit";LineNo: Integer): Boolean
    var
        TimetableLine: Record "Timetable Line";
    begin
        TimetableLine.GET(TimetableNo,LineNo);
        TimetableLine."Programme Code" := TimetableUnit."Programme Code";
        TimetableLine."Unit Code" := TimetableUnit."Unit Code";
        TimetableLine."Unit Name" := TimetableUnit."Unit Name";
        TimetableLine.Pool := TimetableUnit.Pool;
        TimetableLine.Level := TimetableUnit.Level;
        TimetableLine."No. of Students" := TimetableUnit."No. of Students";
        TimetableLine."Lecturer Code" := TimetableUnit."Lecturer Code";
        TimetableLine."Lecturer Name" := TimetableUnit."Lecturer Name";
        TimetableLine."Room Type" := TimetableUnit."Room Type";
        EXIT(TimetableLine.MODIFY);
    end;

    local procedure IsMaxUnitsPerDayReached(TimetableNo: Code[20];DayNumber: Integer;ProgrammeCode: Code[20];Level: Decimal): Boolean
    var
        TimetableLine: Record "Timetable Line";
    begin
        TimetableSetup.GET;

        TimetableLine.RESET;
        TimetableLine.SETRANGE("Timetable No.", TimetableNo);
        TimetableLine.SETRANGE("Programme Code", ProgrammeCode);
        TimetableLine.SETRANGE(Level, Level);
        TimetableLine.SETRANGE("Day Number", DayNumber);
        EXIT(TimetableLine.COUNT >=TimetableSetup."No. of Units Per Day Per Level");
    end;

    local procedure HasLecturerTimeOverlap(TimetableNo: Code[20];DayNumber: Integer;LecturerCode: Code[20];StartTime: Time;EndTime: Time): Boolean
    var
        TimetableLine: Record "Timetable Line";
    begin
        TimetableLine.RESET();
        TimetableLine.SETCURRENTKEY("Timetable No.","Day Number","Lecturer Code","Start Time","End Time");
        TimetableLine.SETRANGE("Timetable No.",TimetableNo);
        TimetableLine.SETRANGE("Day Number", DayNumber);
        TimetableLine.SETRANGE("Lecturer Code", LecturerCode);
        TimetableLine.SETFILTER("Start Time", '<%1', EndTime);
        TimetableLine.SETFILTER("End Time", '>%1', StartTime);
        EXIT(TimetableLine.FINDFIRST);
    end;

    local procedure HasProgrammeLevelUnitOverlap(TimetableNo: Code[20];DayNumber: Integer;var TimetableUnit: Record "Timetable Unit";StartTime: Time;EndTime: Time): Boolean
    var
        TimetableLine: Record "Timetable Line";
    begin
        TimetableLine.RESET;
        TimetableLine.SETCURRENTKEY("Timetable No.","Day Number","Programme Code",Level,"Start Time","End Time");
        TimetableLine.SETRANGE("Timetable No.",TimetableNo);
        TimetableLine.SETRANGE("Day Number",DayNumber);
        TimetableLine.SETRANGE("Programme Code", TimetableUnit."Programme Code");
        TimetableLine.SETRANGE(Level, TimetableUnit.Level);
        TimetableLine.SETFILTER("Start Time", '<%1', EndTime);
        TimetableLine.SETFILTER("End Time", '>%1', StartTime);
        EXIT(TimetableLine.FINDFIRST);
    end;

    local procedure GetNumberOfPoolsPerUnit(TimetableNo: Code[20];ProgrammeCode: Code[20];UnitCode: Code[20]): Integer
    var
        TimetableUnit: Record "Timetable Unit";
    begin
        TimetableUnit.RESET;
        TimetableUnit.SETRANGE("Timetable No.",TimetableNo);
        TimetableUnit.SETRANGE("Programme Code",ProgrammeCode);
        TimetableUnit.SETRANGE("Unit Code",UnitCode);
        EXIT(TimetableUnit.COUNT);
    end;

    procedure ClearUnitsfromTimetable(TimetableHeader: Record "Timetable Header")
    var
        TimetableLine: Record "Timetable Line";
        TotalRecords: Integer;
        ProcessedRecords: Integer;
    begin
        WITH TimetableHeader DO BEGIN
          TotalRecords:=0;
          ProcessedRecords := 0;

          TimetableLine.RESET;
          TimetableLine.SETRANGE("Timetable No.","No.");
          TimetableLine.SETFILTER("Unit Code",'<>%1','');
          IF TimetableLine.FINDSET() THEN BEGIN
            ProgressWindow.OPEN('Clearing Units...@1@@@@@@@@@@\'+
                                'Programme        #2##########\'+
                                'Unit Code        #3##########\'+
                                'Unit Name        #4##########\');
            TotalRecords := TimetableLine.COUNT;
            REPEAT
              ProcessedRecords += 1;
              ProgressWindow.UPDATE(1,(ProcessedRecords / TotalRecords * 10000) DIV 1);
              ProgressWindow.UPDATE(2,TimetableLine."Programme Code");
              ProgressWindow.UPDATE(3,TimetableLine."Unit Code");
              ProgressWindow.UPDATE(4,TimetableLine."Unit Name");

              TimetableLine."Programme Code" := '';
              TimetableLine."Unit Code" := '';
              TimetableLine."Unit Name" :='';
              TimetableLine.Level:=0;
              TimetableLine.Pool:='';
              TimetableLine."No. of Students":=0;
              TimetableLine."Lecturer Code" := '';
              TimetableLine."Lecturer Name" := '';
              TimetableLine.MODIFY();
            UNTIL TimetableLine.NEXT() = 0;
            ProgressWindow.CLOSE;
          END;
        END;
    end;

    procedure ExtractCurrentUnits(var StudentUnits: Record "Student Units";var UnitsSubjects: Record "Units/Subjects.";SemesterCode: Code[20])
    var
        NoOfStudents: Integer;
        CurrentUnit: Record "Curriculum Unit";
    begin
        TimetableSetup.GET;

        IF NOT CurrentUnit.GET(StudentUnits.Programme,StudentUnits.Unit) THEN BEGIN
          CurrentUnit."Semester Code":=SemesterCode;
          CurrentUnit."Programme Code":=StudentUnits.Programme;
          CurrentUnit.VALIDATE("Unit Code",StudentUnits.Unit);
          CurrentUnit."Unit Name":=UnitsSubjects.Desription;
       //TODO   CurrentUnit.Current:=TRUE;
          CurrentUnit."Full Time":=TRUE;
          CurrentUnit."Slot Period (Hrs)":=TimetableSetup."Slot Period (Hrs)";
          CurrentUnit."Room Type":=CurrentUnit."Room Type"::Physical;
          CurrentUnit.INSERT;
        END;
    end;

    local procedure GetDayName(DayNumber: Integer) DayName: Text[50]
    begin
        CASE DayNumber OF
          1: DayName := 'Monday';
          2: DayName := 'Tuesday';
          3: DayName := 'Wednesday';
          4: DayName := 'Thursday';
          5: DayName := 'Friday';
          6: DayName := 'Saturday';
          7: DayName := 'Sunday';
        END;
        EXIT(DayName);
    end;

    procedure ExtractLecturers()
    var
        UnitLecturer: Record "Unit Lecturer";
        CurriculumUnit: Record "Curriculum Unit";
        LecturersUnits: Record "Lecturers Units";
        TotalRecords: Integer;
        ProcessedRecords: Integer;
    begin
        CurriculumUnit.RESET;
        IF CurriculumUnit.FINDSET THEN BEGIN
          TotalRecords:=CurriculumUnit.COUNT;
          ProgressWindow.OPEN('Extracting  Lecturers...@1@@@@@@@@@@\'+
                              'Programme               #2##########\'+
                              'Unit Code               #3##########\'+
                              'Unit Name               #4##########\');
          REPEAT
            ProcessedRecords += 1;
            ProgressWindow.UPDATE(1,(ProcessedRecords / TotalRecords * 10000) DIV 1);
            ProgressWindow.UPDATE(2,CurriculumUnit."Programme Code");
            ProgressWindow.UPDATE(3,CurriculumUnit."Unit Code");
            ProgressWindow.UPDATE(4,CurriculumUnit."Unit Name");

            LecturersUnits.RESET;
            LecturersUnits.SETRANGE(Unit,CurriculumUnit."Unit Code");
            LecturersUnits.SETRANGE(Semester,CurriculumUnit."Semester Code");
            IF LecturersUnits.FINDSET THEN BEGIN
              REPEAT
                IF UnitLecturer.GET(CurriculumUnit."Programme Code",CurriculumUnit."Unit Code",LecturersUnits.Lecturer) THEN
                  UnitLecturer.DELETE;

                UnitLecturer.INIT;
                UnitLecturer."Programme Code":=CurriculumUnit."Programme Code";
                UnitLecturer."Unit Code":=CurriculumUnit."Unit Code";
                UnitLecturer.VALIDATE("Lecturer Code",LecturersUnits.Lecturer);
                UnitLecturer.INSERT;
              UNTIL LecturersUnits.NEXT=0;
            END;
          UNTIL CurriculumUnit.NEXT=0;
          ProgressWindow.CLOSE;
        END;
    end;

    procedure CalculateTotalStudents()
    var
        UnitLecturer: Record "Unit Lecturer";
        CurriculumUnit: Record "Curriculum Unit";
        LecturersUnits: Record "Lecturers Units";
        TotalRecords: Integer;
        ProcessedRecords: Integer;
        StudentUnits: Record "Student Units";
        TotalStudents: Integer;
        "Count": Integer;
    begin
        CurriculumUnit.RESET;

        IF CurriculumUnit.FINDSET THEN BEGIN
          TotalRecords := CurriculumUnit.COUNT;
          ProcessedRecords := 0;

          ProgressWindow.OPEN(
            'Calculating Total Students...@1@@@@@@@@@@\' +
            'Programme                    #2##########\' +
            'Unit Code                    #3##########\' +
            'Unit Name                    #4##########'
          );

          REPEAT
            ProcessedRecords += 1;
            ProgressWindow.UPDATE(1, (ProcessedRecords * 10000) DIV TotalRecords);
            ProgressWindow.UPDATE(2, CurriculumUnit."Programme Code");
            ProgressWindow.UPDATE(3, CurriculumUnit."Unit Code");
            ProgressWindow.UPDATE(4, CurriculumUnit."Unit Name");

            // Count matching student records
            StudentUnits.RESET;
            StudentUnits.SETCURRENTKEY(Programme, Unit); // Avoid SIFT by using normal keys
            StudentUnits.SETRANGE(Programme, CurriculumUnit."Programme Code");
            StudentUnits.SETRANGE(Unit, CurriculumUnit."Unit Code");
            Count := 0;
            IF StudentUnits.FINDSET(FALSE) THEN
              REPEAT
                Count += 1;
              UNTIL StudentUnits.NEXT = 0;
            CurriculumUnit."No. of Students" := Count;

            CurriculumUnit.MODIFY;
          UNTIL CurriculumUnit.NEXT = 0;

          ProgressWindow.CLOSE;
        END;
    end;
}

