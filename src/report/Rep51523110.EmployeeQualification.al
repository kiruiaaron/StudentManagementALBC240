

report 51523110 "Employee Qualification"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Qualification.rdlc';

    dataset
    {
        dataitem("HR Employee"; "HR Employee")
        {
            RequestFilterFields = "No.", "Contract Type", Status;
            column(No_HREmployee; "HR Employee"."No.")
            {
            }
            column(FirstName_HREmployee; "HR Employee"."First Name")
            {
            }
            column(LastName_HREmployee; "HR Employee"."Last Name")
            {
            }
            column(IDNumber_HREmployee; "HR Employee"."ID Number")
            {
            }
            column(ContractType_HREmployee; "HR Employee"."Contract Type")
            {
            }
            dataitem("Employee Qualification"; "Employee Qualification")
            {
                DataItemLink = "Employee No."=FIELD("No.");
                //TODO RequestFilterFields = "Qualification Type";
                column(Description_EmployeeQualification; "Employee Qualification".Description)
                {
                }
                column(InstitutionCompany_EmployeeQualification; "Employee Qualification"."Institution/Company")
                {
                }
                column(ToDate_EmployeeQualification; "Employee Qualification"."To Date")
                {
                }
                // column(QualificationType_EmployeeQualification; "Employee Qualification"."Qualification Type")
                // {
                // }//TODO
                // column(Qualification_EmployeeQualification; "Employee Qualification".Qualification)
                // {
                // }//TODO
            }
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
}

