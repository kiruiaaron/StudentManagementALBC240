

table 51523092 "Actual Time Table"
{

    fields
    {
        field(1;Programme;Code[20])
        {
            NotBlank = true;
            TableRelation = Programme.Code;
        }
        field(2;Stage;Code[20])
        {
            NotBlank = true;
            //TableRelation = Table39106447.Field2 WHERE (Field1=FIELD(Programme));
        }
        field(3;Unit;Code[20])
        {
            NotBlank = true;
            TableRelation = "Units/Subjects.".Code WHERE ("Programme Code"=FIELD(Programme),
                                                          "Stage Code"=FIELD(Stage));
        }
        field(4;Semester;Code[20])
        {
            NotBlank = true;
            //TableRelation = Table39106456.Field2 WHERE (Field1=FIELD(Programme));
        }
        field(5;Period;Code[20])
        {
            NotBlank = true;
            TableRelation = "Day Of Week".Day;
        }
        field(6;"Day of Week";Code[20])
        {
            TableRelation = Lessons.Code WHERE (Code=FIELD("Day Filter"));
        }
        field(7;"Day Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Lessons.Code;
        }
        field(8;"Lecture Room";Code[20])
        {
            TableRelation = "Lecture Rooms".Code;
        }
        field(9;Done;Boolean)
        {
        }
        field(10;Hours;Decimal)
        {
        }
        field(11;Date;Date)
        {
        }
        field(12;"Date Filter";Date)
        {
            FieldClass = FlowFilter;
        }
        field(13;Lecturer;Code[20])
        {
            TableRelation = "HR Employee"."No.";
        }
    }

    keys
    {
        key(Key1;Date,Programme,Stage,Unit,Semester,Period,"Day of Week","Lecture Room",Done)
        {
            SumIndexFields = Hours;
        }
    }

    fieldgroups
    {
    }
}

