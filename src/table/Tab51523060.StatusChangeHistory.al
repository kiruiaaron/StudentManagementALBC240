

table 51523060 "Status Change History"
{

    fields
    {
        field(1; "Programme Code"; Code[20])
        {
            NotBlank = true;
            //TableRelation = Table39106343.Field1;
        }
        field(2; "Stage Code"; Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Programme Code"));
        }
        field(3; "Code"; Code[20])
        {
            NotBlank = true;
        }
        field(4; "Exam Status"; Option)
        {
            OptionCaption = ' ,Setting,Typing,Proofreading,Printing,Ready,Collected';
            OptionMembers = " ",Setting,Typing,Proofreading,Printing,Ready,Collected;
        }
        field(5; Date; Date)
        {
        }
        field(6; "User ID"; Code[20])
        {
        }
        field(7; "Programme Option"; Code[20])
        {
            TableRelation = "Programme Options".Code WHERE("Programme Code" = FIELD("Programme Code"),
                                                            "Stage Code" = FIELD("Stage Code"));
        }
        field(8; Semester; Code[20])
        {
            NotBlank = true;
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD("Programme Code"));

            trigger OnValidate()
            begin
                //"Settlement Type":='';
            end;
        }
        field(9; Remarks; Text[100])
        {
        }
    }

    keys
    {
        key(Key1; "Programme Code", "Code", "Exam Status", Date, "User ID", Semester, Remarks)
        {
        }
    }

    fieldgroups
    {
    }
}

