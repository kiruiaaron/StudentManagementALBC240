

report 51523154 "Course Registration_Stream"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Course Registration_Stream.rdlc';

    dataset
    {
        dataitem( "Course Registration"; "Course Registration")
        {
            DataItemTableView = WHERE("Units Taken" = FILTER(<> 0));
            RequestFilterFields = Semester, Campus, Programme, "Registration Date", Stream;
            column(StudentNo_CourseRegistration; "Course Registration"."Student No.")
            {
            }
            column(StudentName_CourseRegistration; "Course Registration"."Student Name")
            {
            }
            column(Programme_CourseRegistration; "Course Registration".Programme)
            {
            }
            column(ProgrammeName_CourseRegistration; "Course Registration"."Programme Name")
            {
            }
            column(Campus_CourseRegistration; "Course Registration".Campus)
            {
            }
            column(Semester_CourseRegistration; "Course Registration".Semester)
            {
            }
            column(IntakeCode_CourseRegistration; "Course Registration"."Intake Code")
            {
            }
            column(UnitsTaken_CourseRegistration; "Course Registration"."Units Taken")
            {
            }
            column(TotalPaid_CourseRegistration; "Course Registration"."Total Paid")
            {
            }
            column(TotalBilled_CourseRegistration; "Course Registration"."Total Billed")
            {
            }
            column(Balance_CourseRegistration; "Course Registration".Balance)
            {
            }
            column(BalanceTotal_CourseRegistration; "Course Registration".BalanceTotal)
            {
            }
            column(RegDate_CourseRegistration; "Course Registration"."Registration Date")
            {
            }
            column(Stream_CourseRegistration; "Course Registration".Stream)
            {
            }
            column(GRNo_; GRNo)
            {
            }

            trigger OnAfterGetRecord()
            begin

                GRNo := GRNo + 1;
            end;

            trigger OnPreDataItem()
            begin
                IF GStream = GStream::" " THEN
                    ERROR('Kinldy select Stream');

                IF NoOfStudInStream <= 0 THEN
                    ERROR('Kindly specify number of students');
                "Course Registration".SETRANGE(Stream, Stream::" ");
                IF "Course Registration".FINDFIRST THEN BEGIN

                    REPEAT
                        GRNo := GRNo + 1;
                        Stream := GStream;
                        MODIFY;
                        IF GRNo = NoOfStudInStream THEN
                            EXIT;
                    UNTIL "Course Registration".NEXT = 0;
                END;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("No of Student In a Stream"; NoOfStudInStream)
                {
                }
                field(Stream; GStream)
                {
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        GRNo := 0;
    end;

    trigger OnPreReport()
    begin
        /* IF NOT (GUserRec.GET(USERID) AND (GUserRec."Create Course Streams")) THEN
            ERROR('You are not allowed to create Course Registration Streams!'); *///TODO
    end;

    var
        GRNo: Integer;
        NoOfStudInStream: Integer;
        GCreg: Record "Course Registration";
        GStream: Option " ",A,B,C,D,E,F;
        GUserRec: Record "User Setup";
}

