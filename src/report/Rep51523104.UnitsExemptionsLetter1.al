
report 51523104 "Units Exemptions Letter1"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Units Exemptions Letter1.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = SORTING("No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Programme Filter";
            column(No_Customer; Customer."No.")
            {
            }
            column(Name_Customer; Customer.Name)
            {
            }
            column(Address_Customer; Customer.Address)
            {
            }
            column(Address2_Customer; Customer."Address 2")
            {
            }
            column(Programe_Description; Prog.Description)
            {
            }
            column(Phone; Customer."Phone No.")
            {
            }
            dataitem("Student Units Exemptions"; "Student Units Exemptions")
            {
                DataItemLink = "Student No." = FIELD("No."),
                               Programme = FIELD("Programme Filter");
                column(Unit_StudentUnitsExemptions; "Student Units Exemptions".Unit)
                {
                }
                // column(Units_Description; UnitsSubj.Desription)
                // {
                // }//TODO
                column(Counter; CN)
                {
                }

                trigger OnAfterGetRecord()
                begin

                    UnitsSubj.RESET;
                    //TODO UnitsSubj.SETRANGE(UnitsSubj."Programme Code", "Student Units Exemptions".Programme);
                    //TODO  UnitsSubj.SETRANGE(UnitsSubj.Code, "Student Units Exemptions".Unit);
                    //TODO  UnitsSubj.SETRANGE(UnitsSubj."Stage Code", "Student Units Exemptions".Stage);
                    IF UnitsSubj.FIND('-') THEN
                        CN := CN + 1;
                end;
            }

            trigger OnAfterGetRecord()
            begin

                IF Prog.GET(Customer.GETFILTER(Customer."Programme Filter")) THEN BEGIN
                    DimV.RESET;
                    DimV.SETRANGE(DimV."Dimension Code", 'FACULTY');
                    DimV.SETRANGE(DimV.Code, Prog.Faculty);
                    IF DimV.FIND('-') THEN;
                END ELSE
                    ERROR('Programme filter must be specified for this report');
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
        UnitsSubj: Record 51523209;
        CN: Integer;
        Prog: Record Programme;
        DimV: Record "Dimension Value";
}

