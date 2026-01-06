query 51523009 LecturerUnits
{
    Caption = 'LecturerUnits';
    QueryType = Normal;

    elements
    {
        dataitem(Lecturers_Units; "Lecturers Units")
        {
            column(Stage; Stage)
            {
            }
            column(Unit; Unit)
            {
            }
            column(Semester; Semester)
            {
            }
            column(Lecturer; Lecturer)
            {
            }
            column(Programme; Programme)
            {
            }
            dataitem(Programme_DataItem; Programme)
            {
                DataItemLink = Code = Lecturers_Units."Programme";

                column(Programme_Description; Description)
                {
                }
                column(Programme_Code; Code)
                {
                }
                dataitem(Programme_Stages; "Programme Stages")
                {
                    DataItemLink = "Programme Code" = Programme_DataItem.Code;
                    column(Stage_Code; Code)
                    {
                    }
                    column(Stage_Description; Description)
                    {
                    }
                    dataitem(Units_Subjects; "Units/Subjects.")
                    {
                        DataItemLink = "Stage Code" = Programme_Stages.Code, Code = Lecturers_Units.Unit;
                        column(Unit_Code; Code)
                        {
                        }
                        column(Unit_Description; Desription)
                        {
                        }

                        dataitem(Programme_Semesters; "Programme Semesters")
                        {
                            DataItemLink = "Programme Code" = Programme_DataItem.Code;
                            column(Semester_Name; Semester)
                            {
                            }

                            column(Campus; Campus)
                            {
                            }

                        }
                    }

                }
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
