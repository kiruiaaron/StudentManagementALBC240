

report 51523162 "Students Admision Contacts"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Students Admision Contacts.rdlc';

    dataset
    {
        dataitem("Admission Form Header";"Admission Form Header")
        {
            column(No_Customer;"Admission No.")
            {
            }
            column(Surname_AdmissionFormHeader;"Admission Form Header".Surname)
            {
            }
            column(Name_Customer;"Other Names")
            {
            }
            column(PhoneNo_Customer;"Telephone No. 1")
            {
            }
            column(EMail_Customer;"E-Mail")
            {
            }
            column(ApplicationNo_AdmissionFormHeader;"Admission Form Header"."Application No.")
            {
            }
            column(FormerSchoolCode_AdmissionFormHeader;"Admission Form Header"."Former School Code")
            {
            }
            column(County_AdmissionFormHeader;"Admission Form Header".County)
            {
            }
            column(RegistrationNo_AdmissionFormHeader;"Admission Form Header"."Registration No")
            {
            }
            column(FacultyAdmittedTo_AdmissionFormHeader;"Admission Form Header"."Faculty Admitted To")
            {
            }
            column(DegreeAdmittedTo_AdmissionFormHeader;"Admission Form Header"."Degree Admitted To")
            {
            }

            trigger OnAfterGetRecord()
            begin

                  //IF Customer."Date Of Birth"<>0D THEN
                 // Age:=ROUND((TODAY-Customer."Date Of Birth")/365,1);
            end;

            trigger OnPreDataItem()
            begin

                 // SETFILTER(Customer.Programme,GETFILTER(Customer."Programme Filter"));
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
        Age: Integer;
}

