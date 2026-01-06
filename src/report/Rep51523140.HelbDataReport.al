
report 51523140 "Helb Data Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Helb Data Report.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            //TODO RequestFilterFields = "No.", "Intake Period", "Government Sponsered?";
            column(No_Customer; Customer."No.")
            {
            }
            column(Name_Customer; Customer.Name)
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
            column(HelbNumber_Customer; Customer."Helb Number")
            {
            }
            column(index; index)
            {
            }

            trigger OnAfterGetRecord()
            begin
                CourseReg.SETRANGE("Student No.", Customer."No.");
                IF CourseReg.FIND('-') THEN
                    Prog := CourseReg.Programme;
                //MESSAGE(FORMAT(Customer.Picture));
                AdmissionFormHeader.SETRANGE("Admission No.", Customer."No.");
                IF AdmissionFormHeader.FIND('-') THEN
                    index := AdmissionFormHeader."Index Number";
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
        AdmissionFormHeader: Record "Admission Form Header";
        index: Text;
}

