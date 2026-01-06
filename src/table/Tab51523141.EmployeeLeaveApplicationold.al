
table 51523141 "Employee Leave Applicationold"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            NotBlank = false;
            TableRelation = "HR Employee"."No.";
        }
        field(2; "Application Code"; Code[20])
        {
            NotBlank = true;

            trigger OnValidate()
            begin
                "Application Date" := TODAY;
            end;
        }
        field(3; "Leave Code"; Code[20])
        {
            TableRelation = "Employee Leaves"."Leave Code" WHERE("Employee No" = FIELD("Employee No"));
        }
        field(4; "Days Applied"; Decimal)
        {

            trigger OnValidate()
            begin
                "Approved Days" := "Days Applied";

                IF "Start Date" <> 0D THEN BEGIN
                    ;
                    "Approved Start Date" := "Start Date";

                    IF "Days Applied" > 0 THEN BEGIN
                        LeaveTypes.RESET;
                        LeaveTypes.SETFILTER(LeaveTypes.Code, "Leave Code");
                        CurDate := "Start Date";
                        DayApp := "Days Applied";
                        REPEAT
                            DayApp := DayApp - 1;
                            /*
                            IF LeaveTypes."Inclusive of Holidays" = FALSE THEN BEGIN
                            GeneralOptions.FIND('-');
                            BaseCalender.RESET;
                            BaseCalender.SETFILTER(BaseCalender."Base Calendar Code",GeneralOptions."Base Calender");
                            BaseCalender.SETRANGE(BaseCalender.Date,CurDate);
                            IF BaseCalender.FIND('-') THEN BEGIN
                              IF BaseCalender.Nonworking = FALSE THEN BEGIN
                                 CurDate := CALCDATE('1D',CurDate);
                              END
                              ELSE BEGIN
                                 CurDate := CurDate;
                              END;


                            END
                            ELSE BEGIN
                              CurDate := CALCDATE('1D',CurDate);
                            END;

                            END;
                            */
                            CurDate := CALCDATE('1D', CurDate);
                        UNTIL DayApp = 0;

                    END;

                    "End Date" := CurDate;

                END;

            end;
        }
        field(5; "Start Date"; Date)
        {

            trigger OnValidate()
            begin
                "Approved Start Date" := "Start Date";

                IF "Days Applied" > 0 THEN BEGIN
                    LeaveTypes.RESET;
                    LeaveTypes.SETFILTER(LeaveTypes.Code, "Leave Code");
                    CurDate := "Start Date";
                    DayApp := "Days Applied";
                    REPEAT
                        DayApp := DayApp - 1;
                        /*
                        IF LeaveTypes."Inclusive of Saturday" <> TRUE THEN BEGIN
                        BaseCalender.SETFILTER(BaseCalender."Base Calendar Code",GeneralOptions."Base Calender");
                        BaseCalender.SETRANGE(BaseCalender.Date,CurDate);
                        IF BaseCalender.FIND('-') THEN BEGIN
                          IF BaseCalender.Nonworking <> TRUE THEN
                             CurDate := CALCDATE('1D',CurDate);

                        END
                        ELSE BEGIN
                          CurDate := CALCDATE('1D',CurDate);
                        END

                        END
                        */
                        CurDate := CALCDATE('1D', CurDate);
                    UNTIL DayApp = 0;

                END;

                "End Date" := CurDate;
                "Approved End Date" := CurDate;

            end;
        }
        field(6; "End Date"; Date)
        {

            trigger OnValidate()
            begin
                //"Approved To Date":="To Date";
            end;
        }
        field(7; "Application Date"; Date)
        {
        }
        field(8; "Approved Days"; Decimal)
        {
        }
        field(9; "Approved Start Date"; Date)
        {
        }
        field(10; "Verified By Manager"; Boolean)
        {

            trigger OnValidate()
            begin
                "Verification Date" := TODAY;
            end;
        }
        field(11; "Verification Date"; Date)
        {
        }
        field(12; Status; Option)
        {
            OptionCaption = 'Being Processed,Approved,Rejected,Canceled';
            OptionMembers = "Being Processed",Approved,Rejected,Canceled;

            trigger OnValidate()
            begin
                IF (Status = Status::Approved) AND (xRec.Status <> Status::Approved) THEN BEGIN
                    ;
                    "Approval Date" := TODAY;
                    "Employee Leaves".RESET;
                    "Employee Leaves".SETRANGE("Employee Leaves"."Employee No", "Employee No");
                    "Employee Leaves".SETRANGE("Employee Leaves"."Leave Code", "Leave Code");
                    IF "Employee Leaves".FIND('-') THEN;
                    "Employee Leaves".Balance := "Employee Leaves".Balance - "Approved Days";
                    "Employee Leaves".MODIFY;

                END
                ELSE IF (Status <> Status::Approved) AND (xRec.Status = Status::Approved) THEN BEGIN
                    "Approval Date" := TODAY;
                    "Employee Leaves".RESET;
                    "Employee Leaves".SETRANGE("Employee Leaves"."Employee No", "Employee No");
                    "Employee Leaves".SETRANGE("Employee Leaves"."Leave Code", "Leave Code");
                    IF "Employee Leaves".FIND('-') THEN;
                    "Employee Leaves".Balance := "Employee Leaves".Balance + "Approved Days";
                    "Employee Leaves".MODIFY;

                END
            end;
        }
        field(13; "Approved End Date"; Date)
        {
        }
        field(14; "Approval Date"; Date)
        {
        }
        field(15; Comments; Text[250])
        {
        }
        field(16; Taken; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Employee No", "Application Code", "Leave Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        "Employee Leaves": Record "Employee Leaves";
        BaseCalender: Record 7601;
        CurDate: Date;
        LeaveTypes: Record "Leave Types";
        DayApp: Decimal;
}

