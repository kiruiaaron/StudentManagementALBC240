
tableextension 51523000 CustExt extends Customer
{
    fields
    {
        field(63000; CBSLGender; Option)
        {
            Caption = 'Gender';
            OptionCaption = ' ,Male,Female';
            OptionMembers = "","Male","Female";
        }
        field(63001; "Date of Birth"; Date)
        {
            Caption = 'Date of Birth';
            DataClassification = ToBeClassified;
        }
        field(63002; Age; Date)
        {
            Caption = 'Age';
            DataClassification = ToBeClassified;
        }
        field(63003; "Marital Status"; Option)
        {
            Caption = 'Marital Status';
            OptionCaption = ' Single,Married,Divorced,Deceased';
            OptionMembers = Single,Married,Divorced,Deceased;
            DataClassification = ToBeClassified;
        }
        field(63004; "Blood Group"; Text[30])
        {
            Caption = 'Blood Group';
            DataClassification = ToBeClassified;
        }
        field(63005; Weight; Decimal)
        {
            Caption = 'Weight';
            DataClassification = ToBeClassified;
        }
        field(63006; Height; Decimal)
        {
            Caption = 'Height';
            DataClassification = ToBeClassified;
        }
        field(63007; Religion; Decimal)
        {
            Caption = 'Religion';
            DataClassification = ToBeClassified;
        }
        field(63008; Citizenship; Text[30])
        {
            Caption = 'Citizenship';
            DataClassification = ToBeClassified;
        }
        field(63009; "Payments By"; Code[20])
        {
            Caption = 'Payments By';
            DataClassification = ToBeClassified;
        }
        field(63010; "Student Type"; Code[20])
        {
            Caption = 'Student Type';
            DataClassification = ToBeClassified;
        }
        field(63011; "ID No."; Code[30])
        {
            Caption = 'ID No.';
            DataClassification = ToBeClassified;
        }
        field(63012; "Date Registered"; Date)
        {
            Caption = 'Date Registered';
            DataClassification = ToBeClassified;
        }
        field(63013; "Membership No"; Text[30])
        {
            Caption = 'Membership No';
            DataClassification = ToBeClassified;
        }
        field(63014; "Customer Type"; Option)
        {
            Caption = 'Customer Type';
            OptionCaption = 'Customer,Student';
            OptionMembers = Customer,Student;
            DataClassification = ToBeClassified;
        }
        field(63015; "Birth Cert"; Code[30])
        {
            Caption = 'Birth Cert';
            DataClassification = ToBeClassified;
        }
        field(63016; "UNISA No"; Code[30])
        {
            Caption = 'UNISA No';
            DataClassification = ToBeClassified;
        }
        field(63017; "Opening Balance"; Decimal)
        {
            Caption = 'Opening Balance';
            DataClassification = ToBeClassified;
        }
        field(63018; "Old Student Code"; Code[20])
        {
            Caption = 'Old Student Code';
            DataClassification = ToBeClassified;
        }
        field(63019; Name3; Text[30])
        {
            Caption = 'Name3';
            DataClassification = ToBeClassified;
        }
        field(63020; Status; Option)
        {
            Caption = 'CBSL Status';
            OptionCaption = 'Registration,Current,Alluminae,Dropped,DeRegister,Discplinary,Leave,Discontinued,Deceased,Recess,Provisional';
            OptionMembers = Registration,Current,Alluminae,Dropped,DeRegister,Discplinary,Leave,Discontinued,Deceased,Recess,Provisional;
            DataClassification = ToBeClassified;
        }
        field(63021; "Total Billed"; Decimal)
        {
            Caption = 'Total Billed';
            CalcFormula = Sum("Student Charges".Amount WHERE("Student No." = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(63022; "Library Code"; Decimal)
        {
            Caption = 'Library Code';
            DataClassification = ToBeClassified;
        }
        field(63023; "JKUAT Code"; Code[30])
        {
            Caption = 'JKUAT Code';
            DataClassification = ToBeClassified;
        }
        field(63024; "KNEC No"; Code[30])
        {
            Caption = 'KNEC No';
            DataClassification = ToBeClassified;
        }
        field(63025; "Passport No."; Code[30])
        {
            Caption = 'Passport No.';
            DataClassification = ToBeClassified;
        }
        field(63026; "Total Paid"; Decimal)
        {
            Caption = 'Total Paid';
            CalcFormula = Sum("Student Charges"."Amount Paid" WHERE("Student No." = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(63027; "New Date"; Date)
        {
            Caption = 'New Date';
            DataClassification = ToBeClassified;
        }
        field(63028; "New Receipt Date"; Date)
        {
            Caption = 'New Receipt Date';
            DataClassification = ToBeClassified;
        }
        field(63029; "Receipt No."; Code[30])
        {
            Caption = 'Receipt No.';
            DataClassification = ToBeClassified;
        }
        field(63030; "No. Of Receipts"; Integer)
        {
            Caption = 'No. Of Receipts';
            DataClassification = ToBeClassified;
        }
        field(63031; "From Entry"; Text[30])
        {
            Caption = 'From Entry';
            DataClassification = ToBeClassified;
        }
        field(63032; "To Entry"; Text[30])
        {
            Caption = 'To Entry';
            DataClassification = ToBeClassified;
        }
        field(63033; "Student Balance"; Decimal)
        {
            Caption = 'Student Balance';
            DataClassification = ToBeClassified;
        }
        field(63034; "Confirmed Ok"; Boolean)
        {
            Caption = 'Confirmed Ok';
            DataClassification = ToBeClassified;
        }
        field(63035; "User ID"; Code[20])
        {
            Caption = 'User ID';
            DataClassification = ToBeClassified;
        }
        field(63036; "No. Of Receipts2"; Integer)
        {
            Caption = 'No. Of Receipts2';
            DataClassification = ToBeClassified;
        }
        field(63037; "No. Of Charges"; Integer)
        {
            Caption = 'No. Of Charges';
            DataClassification = ToBeClassified;
        }
        field(63038; "Library Membership"; Option)
        {
            Caption = 'Library Membership';
            OptionCaption = 'DIP IT,BSC IT,IMIS,KATC,CPACPS,ACCA,ABE,UNISA,BCOM,TEACHING STAFF,DIRECTORS,ADMIN STAFF,BR MATHS,IT,PACKAGES,DCEDHM';
            OptionMembers = "DIP IT","BSC IT",IMIS,KATC,CPACPS,ACCA,ABE,UNISA,BCOM,"TEACHING STAFF",DIRECTORS,"ADMIN STAFF","BR MATHS",IT,PACKAGES,DCEDHM;
            DataClassification = ToBeClassified;
        }
        field(63039; LibSecurity; Text[30])
        {
            Caption = 'LibSecurity';
            DataClassification = ToBeClassified;
        }
        field(63040; "No Of Reversals"; Integer)
        {
            Caption = 'No Of Reversals';
            DataClassification = ToBeClassified;
        }
        field(63041; "Document No.Filter"; Code[30])
        {
            Caption = '"Document No."Filter';
            DataClassification = ToBeClassified;
        }
        field(63042; "Student Balance2"; Decimal)
        {
            Caption = 'Student Balance2';
            DataClassification = ToBeClassified;
        }
        field(63043; "R Balance"; Decimal)
        {
            Caption = 'R Balance';
            DataClassification = ToBeClassified;
        }
        field(63044; "Semester Filter"; Code[30])
        {
            Caption = 'Semester Filter';
            DataClassification = ToBeClassified;
        }
        field(63045; "Staff No."; Code[30])
        {
            Caption = 'Staff No.';
            DataClassification = ToBeClassified;
        }
        field(63046; "Caution Money Refund"; Boolean)
        {
            Caption = 'Caution Money Refund';
            DataClassification = ToBeClassified;
        }
        field(63047; "Caution Money Refund Date"; Date)
        {
            Caption = 'Caution Money Refund Date';
            DataClassification = ToBeClassified;
        }
        field(63048; "KCAU No"; Code[30])
        {
            Caption = 'KCAU No';
            DataClassification = ToBeClassified;
        }
        field(63049; "Allow Modify"; Boolean)
        {
            Caption = 'Allow Modify';
            DataClassification = ToBeClassified;
        }
        field(63050; PhoneNo2; Text[30])
        {
            Caption = 'PhoneNo2';
            DataClassification = ToBeClassified;
        }
        field(63051; KCAUCourseFilter; Code[30])
        {
            Caption = 'KCAUCourseFilter';
            DataClassification = ToBeClassified;
        }
        field(63052; "Programme Filter"; Code[30])
        {
            Caption = 'Programme Filter';
            DataClassification = ToBeClassified;
        }
        field(63053; "Stage Filter"; Code[30])
        {
            Caption = 'Stage Filter';
            DataClassification = ToBeClassified;
        }
        field(63054; SemesterFilter; Code[30])
        {
            Caption = 'SemesterFilter';
            DataClassification = ToBeClassified;
        }
        field(63055; "Intake Period"; Code[30])
        {
            Caption = 'IntakePeriod';
            DataClassification = ToBeClassified;
        }
        field(63056; Intake; Code[30])
        {
            Caption = 'Intake';
            DataClassification = ToBeClassified;
        }
        field(63057; "New Student"; Boolean)
        {
            Caption = 'New Student';
            DataClassification = ToBeClassified;
        }
        field(63058; "Current Student"; Boolean)
        {
            Caption = 'Current Student';
            DataClassification = ToBeClassified;
        }
        field(63059; "Total New"; Integer)
        {
            Caption = 'Total New';
            DataClassification = ToBeClassified;
        }
        field(63060; "Total Current"; Integer)
        {
            Caption = 'Total Current';
            DataClassification = ToBeClassified;
        }
        field(63061; "Total Current and not New"; Integer)
        {
            Caption = 'Total Current and not New';
            DataClassification = ToBeClassified;
        }
        field(63062; "Application No"; Code[30])
        {
            Caption = 'Application No';
            DataClassification = ToBeClassified;
        }
        field(63063; "Student Programme"; Code[30])
        {
            Caption = 'Student Programme';
            DataClassification = ToBeClassified;
        }
        field(63064; "Leave From"; Date)
        {
            Caption = 'Leave From';
            DataClassification = ToBeClassified;
        }
        field(63065; "Leave To"; Date)
        {
            Caption = 'Leave To';
            DataClassification = ToBeClassified;
        }
        field(63066; "Allow Class"; Boolean)
        {
            Caption = 'Allow Class';
            DataClassification = ToBeClassified;
        }
        field(63067; "Allow Exam"; Boolean)
        {
            Caption = 'Allow Exam';
            DataClassification = ToBeClassified;
        }
        field(63068; "Student Cohort"; Code[30])
        {
            Caption = 'Student Cohort';
            DataClassification = ToBeClassified;
        }
        field(63071; "Dropped Date"; Date)
        {
            Caption = 'Dropped Date';
            DataClassification = ToBeClassified;
        }
        field(63072; "Applicant Charges"; Decimal)
        {
            Caption = 'Applicant Charges';
            DataClassification = ToBeClassified;
        }
        field(63073; "Registerd Courses"; Integer)
        {
            Caption = 'Registerd Courses';
            DataClassification = ToBeClassified;
        }
        field(63074; "Current Admission No"; Code[30])
        {
            Caption = 'Current Admission No';
            DataClassification = ToBeClassified;
        }
        field(63075; "Student Stage"; Code[30])
        {
            Caption = 'Student Stage';
            DataClassification = ToBeClassified;
        }
        field(63076; Programme; Code[30])
        {
            Caption = 'Programme';
            DataClassification = ToBeClassified;
        }
        field(63077; "Intake Filter"; Code[30])
        {
            Caption = 'Intake Filter';
            DataClassification = ToBeClassified;
        }
        field(63078; "Blank Admission Nos"; Integer)
        {
            Caption = 'Blank Admission Nos';
            DataClassification = ToBeClassified;
        }
        field(63079; Password; Text[30])
        {
            Caption = 'Password';
            DataClassification = ToBeClassified;
        }
        field(63080; "Confirmation Code"; Text[30])
        {
            Caption = 'Confirmation Code';
            DataClassification = ToBeClassified;
        }
        field(63081; "Student Type Filter"; Option)
        {
            Caption = 'Student Type Filter';
            OptionCaption = 'Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = "Full Time","Part Time","Distance Learning",Weekend;
            DataClassification = ToBeClassified;
        }
        field(63082; "Unit Filter"; Code[30])
        {
            Caption = 'Unit Filter';
            DataClassification = ToBeClassified;
        }
        field(63083; "Admitted with Exemption"; Boolean)
        {
            Caption = 'Admitted with Exemption';
            DataClassification = ToBeClassified;
        }
        field(63084; "Lock Online Application"; Boolean)
        {
            Caption = 'Lock Online Application';
            DataClassification = ToBeClassified;
        }
        field(63085; "Reg Counter"; Integer)
        {
            Caption = 'Reg Counter';
            DataClassification = ToBeClassified;
        }
        field(63086; "Exam Period Filter"; Code[30])
        {
            Caption = 'Exam Period Filter';
            DataClassification = ToBeClassified;
        }
        field(63087; "Fees Type"; Code[30])
        {
            Caption = 'Fees Type';
            DataClassification = ToBeClassified;
        }
        field(63088; "Trans Count"; Integer)
        {
            Caption = 'Trans Count';
            DataClassification = ToBeClassified;
        }
        field(63089; "Open Count"; Integer)
        {
            Caption = 'Open Count';
            DataClassification = ToBeClassified;
        }
        field(63090; "Aging Audit"; Boolean)
        {
            Caption = 'Aging Audit';
            DataClassification = ToBeClassified;
        }
        field(63091; "In Aging"; Boolean)
        {
            Caption = 'In Aging';
            DataClassification = ToBeClassified;
        }
        field(63092; "Former School"; Code[30])
        {
            Caption = 'Former School';
            DataClassification = ToBeClassified;
        }
        field(63093; "Cleared For Graduation"; Boolean)
        {
            Caption = 'Cleared For Graduation';
            DataClassification = ToBeClassified;
        }
        field(63094; "Graduation Period"; Code[30])
        {
            Caption = 'Graduation Period';
            DataClassification = ToBeClassified;
        }
        field(63095; "Units Cleared"; Integer)
        {
            Caption = 'Units Cleared';
            DataClassification = ToBeClassified;
        }
        field(63096; "Lock Supp Registration"; Boolean)
        {
            Caption = 'Lock Supp Registration';
            DataClassification = ToBeClassified;
        }
        field(63097; "Exempted Units"; Integer)
        {
            Caption = 'Exempted Units';
            DataClassification = ToBeClassified;
        }
        field(63098; "Cleared Programme"; Code[30])
        {
            Caption = 'Cleared Programme';
            DataClassification = ToBeClassified;
        }
        field(63099; Award; Code[30])
        {
            Caption = 'Award';
            DataClassification = ToBeClassified;
        }
        field(63100; "Allow Entrance From"; Date)
        {
            Caption = 'Allow Entrance From';
            DataClassification = ToBeClassified;
        }
        field(63101; "Allow Entrance To"; Date)
        {
            Caption = 'Allow Entrance To';
            DataClassification = ToBeClassified;
        }
        field(63102; SmartRead; Code[30])
        {
            Caption = 'SmartRead';
            DataClassification = ToBeClassified;
        }
        field(63103; "SmartdCard No"; Code[30])
        {
            Caption = 'SmartdCard No';
            DataClassification = ToBeClassified;
        }
        field(63104; "Programme Option"; Code[30])
        {
            Caption = 'Programme Option';
            DataClassification = ToBeClassified;
        }
        field(63105; "Block Online Access"; Boolean)
        {
            Caption = 'Block Online Access';
            DataClassification = ToBeClassified;
        }
        field(63106; "PIN of Customer"; Text[30])
        {
            Caption = 'PIN of Customer';
            DataClassification = ToBeClassified;
        }
        field(63107; "County Code"; Code[30])
        {
            Caption = 'County Code';
            DataClassification = ToBeClassified;
        }
        field(63108; "Reg Count in Curr Sem"; Code[30])
        {
            Caption = 'Reg Count in Curr Sem';
            DataClassification = ToBeClassified;
        }
        field(63109; "Graduation Cleared Date"; Date)
        {
            Caption = 'Graduation Cleared Date';
            DataClassification = ToBeClassified;
        }
        field(63110; "Graduation Cleared By"; Code[30])
        {
            Caption = 'Graduation Cleared By';
            DataClassification = ToBeClassified;
        }
        field(63111; "Government Sponsored?"; Boolean)
        {
            Caption = 'Government Sponsored?';
            DataClassification = ToBeClassified;
        }
        field(63112; "Helb Number"; Code[30])
        {
            Caption = 'Helb Number';
            DataClassification = ToBeClassified;
        }
        field(63113; "Programme Stage"; Code[30])
        {
            Caption = 'Programme Stage';
            DataClassification = ToBeClassified;
        }
        field(63114; "Student Type 2"; Option)
        {
            Caption = 'Student Type 2';
            OptionCaption = 'Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = "Full Time","Part Time","Distance Learning",Weekend;
            DataClassification = ToBeClassified;
        }
        field(63115; "Cleared by Finance"; Boolean)
        {
            Caption = 'Cleared by Finance';
            DataClassification = ToBeClassified;
        }
        field(63116; "Finance Clearance By"; Code[30])
        {
            Caption = 'Finance Clearance By';
            DataClassification = ToBeClassified;
        }
        field(63117; "Finance Clearance Date"; Date)
        {
            Caption = 'Finance Clearance Date';
            DataClassification = ToBeClassified;
        }

        field(63121; "Allow Tri Sem"; Boolean)
        {
            Caption = 'Allow Tri Sem';
            DataClassification = ToBeClassified;
        }
        field(63122; "Report Status"; Option)
        {
            Caption = 'Report Status';
            OptionCaption = ' ,Reported,Transfered,Defered';
            OptionMembers = ,Reported,Transfered,Defered;
            DataClassification = ToBeClassified;
        }
        field(63123; "Disability Status"; Option)
        {
            Caption = 'Disability Status';
            OptionCaption = ' ,No,true';
            OptionMembers = " ",No,Yes;
            DataClassification = ToBeClassified;
        }
        field(63124; "KCA Email"; Text[30])
        {
            Caption = 'KCA Email';
            DataClassification = ToBeClassified;
        }
        field(63125; "Allow Print Exam Card"; Boolean)
        {
            Caption = 'Allow Print Exam Card';
            DataClassification = ToBeClassified;
        }
        field(63126; "Cleared By"; Code[30])
        {
            Caption = 'Cleared By';
            DataClassification = ToBeClassified;
        }
        field(63127; "Bar Code"; Blob)
        {
            Caption = 'Bar Code';
            DataClassification = ToBeClassified;
        }
    }
}
