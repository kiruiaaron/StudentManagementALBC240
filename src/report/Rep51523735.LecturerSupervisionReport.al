report 51523735 "Lecturer-Supervision Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Lecturer-Supervision Report.rdlc';

    dataset
    {
        dataitem(DataItem1000000000;"Lecturer-Supervision")
        {
            RequestFilterFields = "Semester Code","Programme Code","Lecturer Code";
            column(StudentNo_LecturerSupervision;"Student No.")
            {
            }
            column(SemesterCode_LecturerSupervision;"Semester Code")
            {
            }
            column(StudentName_LecturerSupervision;"Student Name")
            {
            }
            column(LecturerCode_LecturerSupervision;"Lecturer Code")
            {
            }
            column(LecturerName_LecturerSupervision;"Lecturer Name")
            {
            }
            column(UnitCode_LecturerSupervision;"Unit Code")
            {
            }
            column(UnitName_LecturerSupervision;"Unit Name")
            {
            }
            column(ProgrammeCode_LecturerSupervision;"Programme Code")
            {
            }
            column(Filters;Filters)
            {
            }

            trigger OnPreDataItem()
            begin
                Filters:=GETFILTERS;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Filters: Text;
}

