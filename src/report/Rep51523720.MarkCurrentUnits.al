report 51523720 "Mark Current Units"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;"Curriculum Unit")
        {
            DataItemTableView = SORTING("Programme Code",Level,"No. of Students")
                                ORDER(Ascending);

            trigger OnAfterGetRecord()
            var
               //todo TimetableManagement: Codeunit "Course Registration";
            begin
                IF SemesterCode='' THEN
                  ERROR('Semester Code Cannot be blank');

              //todo  TimetableManagement.MarkCurrentUnits("Curriculum Unit",SemesterCode);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Semester Code";SemesterCode)
                {
                  //todo  TableRelation = Semester WHERE ("Current Semester"=FILTER(true),
                    //                                Campus=CONST(MAIN));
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

    var
        SemesterCode: Code[20];
}

