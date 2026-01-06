

report 51523159 "Equity Student Numbers"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Equity Student Numbers.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
          //TODO  RequestFilterFields = "No.", "Intake Period", "Government Sponsered?";
            column(Name_Customer; Customer.Name)
            {
            }
            column(No_Customer; Customer."No.")
            {
            }
            // column(IDNo_Customer; Customer."ID No")
            // {
            // }//TODO
            column(Programme; Prog)
            {
            }
            // column(Picture_Customer; Customer.Picture)
            // {
            // }//TODO
            // column(IntakePeriod_Customer; Customer."Intake Period")
            // {
            // }//TODO
            column(PhoneNo_Customer; Customer."Phone No.")
            {
            }
            column(DateOfBirth_Customer; Customer."Date Of Birth")
            {
            }
            column(City_Customer; Customer.City)
            {
            }
            column(Address2_Customer; Customer."Address 2")
            {
            }
            column(Address_Customer; Customer.Address)
            {
            }
            // column(Gender_Customer; Customer.Gender)
            // {
            // }//TODO
            column(No_Number; No)
            {
            }
            column(G_gender; Ggender)
            {
            }
            column(New_No; NewNo)
            {
            }
            column(Date; Datetime)
            {
            }
            column(Surname; Surname)
            {
            }
            column(Names; OtherNames)
            {
            }

            trigger OnAfterGetRecord()
            begin
                CourseReg.SETRANGE("Student No.", Customer."No.");
                IF CourseReg.FIND('-') THEN
                    Prog := CourseReg.Programme;
                //MESSAGE(FORMAT(Customer.Picture));
                No := No + 1;

                /* CASE Customer.Gender OF
                    Customer.Gender::Male:
                        BEGIN
                            Ggender := 'M';
                        END;
                    Customer.Gender::Female:
                        Ggender := 'F';
                    ELSE BEGIN
                        Ggender := '';

                    END
                END; *///TODO
                NewNo := CONVERTSTR(Customer."No.", '/', '-');
                AdimHeader.RESET;
                AdimHeader.SETRANGE("Registration No", "No.");
                IF AdimHeader.FINDFIRST THEN BEGIN
                    Surname := AdimHeader.Surname;
                    OtherNames := AdimHeader."Other Names";
                END;
            end;

            trigger OnPreDataItem()
            begin
                No := 0;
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
        CourseReg: Record "Course Registration";
        Prog: Code[100];
        No: Integer;
        Ggender: Code[10];
        NewNo: Code[10];
        Datetime: DateTime;
        Surname: Text;
        OtherNames: Text;
        AdimHeader: Record "Admission Form Header";
}

