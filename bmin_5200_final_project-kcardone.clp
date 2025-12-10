;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; CREATE CLASSIFICATION CRITERIA FACTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deftemplate person
    (slot person_id_is (type STRING) (default "person1")))

(deftemplate egfr
    (slot has_egfr_is (type SYMBOL) (default unknown)
         (allowed-symbols yes no unknown))
    (slot egfr1_is (type INTEGER) (default -1))
    (slot year_egfr1_is (type INTEGER) (default -1))
    (slot month_egfr1_is (type INTEGER) (default -1))
    (slot day_egfr1_is (type INTEGER) (default -1))
    (slot has_egfr2_is (type SYMBOL) (default unknown)
         (allowed-symbols yes no unknown))
    (slot egfr2_is (type INTEGER) (default -1))
    (slot year_egfr2_is (type INTEGER) (default -1))
    (slot month_egfr2_is (type INTEGER) (default -1))
    (slot day_egfr2_is (type INTEGER) (default -1)))

(deftemplate kidney_transplant
    (slot has_kidney_transplant_is (type SYMBOL) (default unknown)
        (allowed-symbols yes no unknown)))

(deftemplate dialysis
    (slot has_dialysis_is (type SYMBOL) (default unknown)
        (allowed-symbols yes no unknown))
    (slot year_dialysis_is (type INTEGER) (default -1))
    (slot month_dialysis_is (type INTEGER) (default -1))
    (slot day_dialysis_is (type INTEGER) (default -1)))

(deftemplate acute_condition
    (slot has_acute_condition_is (type SYMBOL) (default unknown)
        (allowed-symbols yes no unknown))
    (slot year_acute_condition_is (type INTEGER) (default -1))
    (slot month_acute_condition_is (type INTEGER) (default -1))
    (slot day_acute_condition_is (type INTEGER) (default -1)))

(deftemplate chronic_kidney_condition
    (slot has_chronic_kidney_condition_is (type SYMBOL) (default unknown)
        (allowed-symbols yes no unknown)))

(deftemplate urine_protein_test
    (slot has_urine_protein_test_is (type SYMBOL) (default unknown)
        (allowed-symbols yes no unknown))
    (slot year_urine_protein_test_is (type INTEGER) (default -1))
    (slot month_urine_protein_test_is (type INTEGER) (default -1))
    (slot day_urine_protein_test_is (type INTEGER) (default -1))
    (slot type_proteinuria_is (type SYMBOL) (default unknown)
        (allowed-symbols A1 A2 A3 unknown)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; CREATE CKD CLASSIFICATION FACTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deftemplate ckd_control
    (slot meets_criteria (type SYMBOL) (default unknown)
        (allowed-symbols yes no unknown)))

(deftemplate ckd_g1_control
    (slot meets_criteria (type SYMBOL) (default unknown)
        (allowed-symbols yes no unknown)))

(deftemplate ckd_g1a1_control
    (slot meets_criteria (type SYMBOL) (default unknown)
        (allowed-symbols yes no unknown)))

(deftemplate esrd_case_transplant
    (slot meets_criteria (type SYMBOL) (default unknown)
        (allowed-symbols yes no unknown)))

(deftemplate esrd_case_dialysis
    (slot meets_criteria (type SYMBOL) (default unknown)
        (allowed-symbols yes no unknown)))

(deftemplate ckd_case
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_stage1_case
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_stage2_5_case
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_stage2_case
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_stage3a_case
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_stage3b_case
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_stage4_case
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_stage5_case
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_unknown
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_unknown_dialysis_aki
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_unknown_no_egfr
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_unknown_egfr_acute_condition
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_unknown_ckd_dx_no_egfr
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

(deftemplate ckd_unknown_no_a1
    (slot meets_criteria (type SYMBOL) (default unknown)
    (allowed-symbols yes no unknown)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; INITITALIZE CKD CLASSIFICATION FACTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule initialize ; initialize all facts as unknown
    =>
    (assert (ckd_control (meets_criteria unknown)))
    (assert (ckd_g1_control (meets_criteria unknown)))
    (assert (ckd_g1a1_control (meets_criteria unknown)))
    (assert (esrd_case_dialysis (meets_criteria unknown)))
    (assert (esrd_case_transplant (meets_criteria unknown)))
    (assert (ckd_case (meets_criteria unknown)))
    (assert (ckd_stage1_case (meets_criteria unknown)))
    (assert (ckd_stage2_case (meets_criteria unknown)))
    (assert (ckd_stage2_5_case (meets_criteria unknown)))
    (assert (ckd_stage3a_case (meets_criteria unknown)))
    (assert (ckd_stage3b_case (meets_criteria unknown)))
    (assert (ckd_stage4_case (meets_criteria unknown)))
    (assert (ckd_stage5_case (meets_criteria unknown)))
    (assert (ckd_unknown (meets_criteria unknown)))
    (assert (ckd_unknown_dialysis_aki (meets_criteria unknown)))
    (assert (ckd_unknown_no_egfr (meets_criteria unknown)))
    (assert (ckd_unknown_egfr_acute_condition (meets_criteria unknown)))
    (assert (ckd_unknown_ckd_dx_no_egfr (meets_criteria unknown)))
    (assert (ckd_unknown_no_a1 (meets_criteria unknown)))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; OBTAIN INPUTS FROM USER
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule reading_input_initial
    =>
    (printout t "Enter person ID: ")
    (bind ?person_id (readline))
    (assert (person (person_id_is ?person_id)))

    (printout t "Enter whether individual has had at least one eGFR test (yes or no): ")
    (bind ?has_egfr (read))
    (assert (egfr (has_egfr_is ?has_egfr)))
    
    (printout t "Enter whether individual has had end stage renal disease with kidney transplant (yes or no): ")
    (bind ?has_kidney_transplant (read))
    (assert (kidney_transplant (has_kidney_transplant_is ?has_kidney_transplant )))

    (printout t "Enter whether individual has had end stage renal disease with dialysis (yes or no): ")
    (bind ?has_dialysis (read))
    (assert (dialysis (has_dialysis_is ?has_dialysis)))

    (printout t "Enter whether individual has had acute kidney condition (acute kidney injury, prerenal kidney injury, sepsis, volume depletion, or shock) (yes or no): ")
    (bind ?has_acute_condition (read))
    (assert (acute_condition (has_acute_condition_is ?has_acute_condition)))

    (printout t "Enter whether individual has had urine protein test (yes or no): ")
    (bind ?has_urine_protein_test (read))
    (assert (urine_protein_test (has_urine_protein_test_is ?has_urine_protein_test)))

    (printout t "Enter whether individual has had chronic kidney disease diagnosis (yes or no): ")
    (bind ?has_chronic_kidney_condition (read))
    (assert (chronic_kidney_condition (has_chronic_kidney_condition_is ?has_chronic_kidney_condition)))
)

(defrule reading_input_egfr_data "Ask for eGFR data if they have it"
    ?f1 <- (egfr (has_egfr_is yes) (egfr1_is -1))
    =>

    (printout t "Enter your most recent eGFR value: ")
    (bind ?egfr_value1 (read))
    (printout t "Enter year (4 digits) of most recent eGFR value: ") 
    (bind ?year_egfr1 (read))
    (printout t "Enter month (2 digits) of most recent eGFR value: ") 
    (bind ?month_egfr1 (read))
    (printout t "Enter day (2 digits) of most recent eGFR value: ") 
    (bind ?day_egfr1 (read))
    (printout t "Enter whether the individual had another eGFR test done before the most recent one (yes or no): ") 
    (bind ?has_egfr2 (read))
    (modify ?f1 (egfr1_is ?egfr_value1) (year_egfr1_is ?year_egfr1) (month_egfr1_is ?month_egfr1) (day_egfr1_is ?day_egfr1) (has_egfr2_is ?has_egfr2) (egfr2_is -1))
)

(defrule reading_input_egfr2_data "Ask for eGFR data from an additional time point if they have it"
    ?f1 <- (egfr (has_egfr2_is yes) (egfr2_is -1))
    =>

    (printout t "Enter the closest eGFR value before the most recent value: ")
    (bind ?egfr_value2 (read))
    (printout t "Enter year (4 digits) of second most recent eGFR value: ") 
    (bind ?year_egfr2 (read))
    (printout t "Enter month (2 digits) of second most recent eGFR value: ") 
    (bind ?month_egfr2 (read))
    (printout t "Enter day (2 digits) of second most recent eGFR value: ") 
    (bind ?day_egfr2 (read))
    (modify ?f1 (egfr2_is ?egfr_value2) (year_egfr2_is ?year_egfr2) (month_egfr2_is ?month_egfr2) (day_egfr2_is ?day_egfr2)) 
)

(defrule reading_input_acute_condition_data "Ask for acute kidney condition data if they have it"
    ?f1 <- (acute_condition (has_acute_condition_is yes) (year_acute_condition_is -1))

    =>
    (printout t "Enter year (4 digits) of most recent acute kidney condition diagnosis (acute kidney injury, prerenal kidney injury, sepsis, volume depletion, or shock): ") 
    (bind ?year_acute_condition (read))
    (printout t "Enter month (2 digits) of most recent acute kidney condition diagnosis (acute kidney injury, prerenal kidney injury, sepsis, volume depletion, or shock): ") 
    (bind ?month_acute_condition (read))
    (printout t "Enter day (2 digits) of most recent acute kidney condition diagnosis (acute kidney injury, prerenal kidney injury, sepsis, volume depletion, or shock): ") 
    (bind ?day_acute_condition (read))
    (modify ?f1 (year_acute_condition_is ?year_acute_condition) (month_acute_condition_is ?month_acute_condition) (day_acute_condition_is ?day_acute_condition))
)

(defrule reading_input_urine_protein_test_data "Ask for urine protein test data if they have it"
    ?f1 <- (urine_protein_test (has_urine_protein_test_is yes) (type_proteinuria_is unknown))

    =>

    (printout t "Enter year (4 digits) of most recent urine protein test: ") 
    (bind ?year_urine_protein_test (read))
    (printout t "Enter month (2 digits) of most recent urine protein test: ") 
    (bind ?month_urine_protein_test (read))
    (printout t "Enter day (2 digits) of most recent urine protein test: ") 
    (bind ?day_urine_protein_test (read))
    (printout t "Enter type of proteinuria diagnosed (A1, A2, A3): ")
    (bind ?type_proteinuria (read))
    (modify ?f1 (year_urine_protein_test_is ?year_urine_protein_test) (month_urine_protein_test_is ?month_urine_protein_test) (day_urine_protein_test_is ?day_urine_protein_test) (type_proteinuria_is ?type_proteinuria))
)

(defrule reading_input_dialysis_data "Ask for dialysis data if they have it"
    ?f1 <- (dialysis (has_dialysis_is yes) (year_dialysis_is -1))

    =>

    (printout t "Enter year (4 digits) of most recent dialysis: ") 
    (bind ?year_dialysis (read))
    (printout t "Enter month (2 digits) of most recent dialysis: ") 
    (bind ?month_dialysis (read))
    (printout t "Enter day (2 digits) of most recent dialysis: ") 
    (bind ?day_dialysis (read))
    (modify ?f1 (year_dialysis_is ?year_dialysis) (month_dialysis_is ?month_dialysis) (day_dialysis_is ?day_dialysis))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; BUILD DATE DIFFERENCE CALCULATION FUNCTION
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deffunction date_diff (?year1 ?month1 ?day1 ?year2 ?month2 ?day2) "Function to calculate date difference in days"
    
    ; convert first date to days
    (bind ?a1 (integer (/ (- 14 ?month1) 12)))
    (bind ?year1 (- ?year1 ?a1))
    (bind ?month1 (+ ?month1 (* 12 ?a1) -3))
    (bind ?date_days1 (+ ?day1 (integer (/ (+ (* 153 ?month1) 2) 5)) (* 365 ?year1) (integer (/ ?year1 4)) (- 0 (integer (/ ?year1 100))) (+ (integer (/ ?year1 400)) 1721119)))

    ; convert second date to days
    (bind ?a2 (integer (/ (- 14 ?month2) 12)))
    (bind ?year2 (- ?year2 ?a2))
    (bind ?month2 (+ ?month2 (* 12 ?a2) -3))
    (bind ?date_days2 (+ ?day2 (integer (/ (+ (* 153 ?month2) 2) 5)) (* 365 ?year2) (integer (/ ?year2 4)) (- 0 (integer (/ ?year2 100))) (+ (integer (/ ?year2 400)) 1721119)))

    (- ?date_days1 ?date_days2)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; CKD CONTROL CLASSIFICATION RULES
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule ckd_control "Rule to define a person as a CKD control"
    (logical
        (egfr (egfr1_is ?egfr_value))
        (egfr (year_egfr1_is ?year_egfr1))
        (egfr (month_egfr1_is ?month_egfr1))
        (egfr (day_egfr1_is ?day_egfr1))
        (acute_condition (year_acute_condition_is ?year_acute_condition))
        (acute_condition (month_acute_condition_is ?month_acute_condition))
        (acute_condition (day_acute_condition_is ?day_acute_condition))

        (and
        	(egfr (has_egfr_is yes))
            (test (>= ?egfr_value 90))
            (kidney_transplant (has_kidney_transplant_is no))
            (dialysis (has_dialysis_is no))
            (chronic_kidney_condition (has_chronic_kidney_condition_is no))
            (or
                (acute_condition (has_acute_condition_is no))
                (and 
                    (acute_condition (has_acute_condition_is yes))
                    (test (> (abs (date_diff ?year_egfr1 ?month_egfr1 ?day_egfr1 ?year_acute_condition ?month_acute_condition ?day_acute_condition)) 31))
                )
            )
        )
    )

    ?f1 <-(ckd_control (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_g1_control "Rule to define a person as a CKD G1 control" 
    (logical
        (egfr (year_egfr1_is ?year_egfr1))
        (egfr (month_egfr1_is ?month_egfr1))
        (egfr (day_egfr1_is ?day_egfr1))
        (urine_protein_test (year_urine_protein_test_is ?year_urine_protein_test))
        (urine_protein_test (month_urine_protein_test_is ?month_urine_protein_test))
        (urine_protein_test (day_urine_protein_test_is ?day_urine_protein_test))
        (urine_protein_test (type_proteinuria_is ?type_proteinuria))

        (and
            (ckd_control (meets_criteria yes))
            (or
                (urine_protein_test (has_urine_protein_test_is no))
                (and
                    (urine_protein_test (has_urine_protein_test_is yes))
                    (test (not (eq ?type_proteinuria A1)))
                    (test (> (date_diff ?year_egfr1 ?month_egfr1 ?day_egfr1 ?year_urine_protein_test ?month_urine_protein_test ?day_urine_protein_test) 730))
                )
            )
        )
    )

    ?f1 <-(ckd_g1_control (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_g1a1_control "Rule to define a person as a CKD G1A1 control"
    (logical
        (egfr (year_egfr1_is ?year_egfr1))
        (egfr (month_egfr1_is ?month_egfr1))
        (egfr (day_egfr1_is ?day_egfr1))
        (urine_protein_test (year_urine_protein_test_is ?year_urine_protein_test))
        (urine_protein_test (month_urine_protein_test_is ?month_urine_protein_test))
        (urine_protein_test (day_urine_protein_test_is ?day_urine_protein_test))

        (and
            (ckd_control (meets_criteria yes))
            (urine_protein_test (has_urine_protein_test_is yes) (type_proteinuria_is A1))
            (test (<= (date_diff ?year_egfr1 ?month_egfr1 ?day_egfr1 ?year_urine_protein_test ?month_urine_protein_test ?day_urine_protein_test) 730))
        )
    )

    ?f1 <-(ckd_g1a1_control (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; ESRD CASE CLASSIFICATION RULES
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule esrd_case_transplant "Rule to define a person as a CKD case with ESRD with kidney transplant"
    (logical
        (kidney_transplant (has_kidney_transplant_is yes))
    )

    ?f1 <-(esrd_case_transplant (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule esrd_case_dialysis "Rule to define a person as a CKD case with ESRD with dialysis"
    (logical
        (acute_condition (year_acute_condition_is ?year_acute_condition))
        (acute_condition (month_acute_condition_is ?month_acute_condition))
        (acute_condition (day_acute_condition_is ?day_acute_condition))
        (dialysis (year_dialysis_is ?year_dialysis))
        (dialysis (month_dialysis_is ?month_dialysis))
        (dialysis (day_dialysis_is ?day_dialysis))
        
        (and 
            (dialysis (has_dialysis_is yes))
            (or
                (acute_condition (has_acute_condition_is no))
                (and 
                    (acute_condition (has_acute_condition_is yes))
                    (test (> (abs (date_diff ?year_acute_condition ?month_acute_condition ?day_acute_condition ?year_dialysis ?month_dialysis ?day_dialysis)) 31))
                    
                )
            )
        )
    )

    ?f1 <- (esrd_case_dialysis (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; CKD CASE CLASSIFICATION RULES
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule ckd_case "Rule to define a person as a CKD case"
    (logical
        (egfr (year_egfr1_is ?year_egfr1))
        (egfr (month_egfr1_is ?month_egfr1))
        (egfr (day_egfr1_is ?day_egfr1))
        (acute_condition (year_acute_condition_is ?year_acute_condition))
        (acute_condition (month_acute_condition_is ?month_acute_condition))
        (acute_condition (day_acute_condition_is ?day_acute_condition))

        (and
        	(egfr (has_egfr_is yes))
            (kidney_transplant (has_kidney_transplant_is no))
            (dialysis (has_dialysis_is no))
            (or
                (acute_condition (has_acute_condition_is no))
                (and 
                    (acute_condition (has_acute_condition_is yes))
                    (test (> (abs (date_diff ?year_acute_condition ?month_acute_condition ?day_acute_condition ?year_egfr1 ?month_egfr1 ?day_egfr1)) 31))
                ) 
            )
        )
    )

    ?f1 <-(ckd_case (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_case_stage1 "Rule to define a person as a CKD Stage 1"
    (logical
        (egfr (egfr1_is ?egfr1_value))
        (egfr (year_egfr1_is ?year_egfr1))
        (egfr (month_egfr1_is ?month_egfr1))
        (egfr (day_egfr1_is ?day_egfr1))
        (acute_condition (year_acute_condition_is ?year_acute_condition))
        (acute_condition (month_acute_condition_is ?month_acute_condition))
        (acute_condition (day_acute_condition_is ?day_acute_condition))
        (urine_protein_test (year_urine_protein_test_is ?year_urine_protein_test))
        (urine_protein_test (month_urine_protein_test_is ?month_urine_protein_test))
        (urine_protein_test (day_urine_protein_test_is ?day_urine_protein_test))

        (and
            (ckd_case (meets_criteria yes))
            (test (>= ?egfr1_value 90))
            (or
                (chronic_kidney_condition (has_chronic_kidney_condition_is yes))
                (and
                    (urine_protein_test (has_urine_protein_test_is yes))
                    (test (<= (date_diff ?year_urine_protein_test ?month_urine_protein_test ?day_urine_protein_test ?year_egfr1 ?month_egfr1 ?day_egfr1) 730))

                    (or
                        (urine_protein_test (type_proteinuria_is A2))
                        (urine_protein_test (type_proteinuria_is A3))
                    )
                )
            )
        )
    )

    ?f1 <-(ckd_stage1_case (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_case_stage2_5 "Rule to define a person as a CKD Stage 2 to 5"
    (logical
        (egfr (egfr1_is ?egfr1_value))
        (egfr (year_egfr1_is ?year_egfr1))
        (egfr (month_egfr1_is ?month_egfr1))
        (egfr (day_egfr1_is ?day_egfr1))
        (egfr (egfr2_is ?egfr2_value))
        (egfr (year_egfr2_is ?year_egfr2))
        (egfr (month_egfr2_is ?month_egfr2))
        (egfr (day_egfr2_is ?day_egfr2))

        (and
            (ckd_case (meets_criteria yes))
            (test (< ?egfr1_value 90))
            (or
                (chronic_kidney_condition (has_chronic_kidney_condition_is yes))
                (and
                    (egfr (has_egfr2_is yes))
                    (test (< ?egfr2_value 90))
                    (test (> (date_diff ?year_egfr1 ?month_egfr1 ?day_egfr1 ?year_egfr2 ?month_egfr2 ?day_egfr2) 90))
                )
            )
        )
    )

    ?f1 <-(ckd_stage2_5_case (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_case_stage2 "Rule to define a person as a CKD Stage 2"
    (logical
        (egfr (egfr1_is ?egfr1_value)) 

        (and
            (ckd_stage2_5_case (meets_criteria yes))
            (test (and (>= ?egfr1_value 60) (< ?egfr1_value 90)))
        )
    )

    ?f1 <-(ckd_stage2_case (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_case_stage3a "Rule to define a person as a CKD Stage 3a"
    (logical
        (egfr (egfr1_is ?egfr1_value)) 

        (and
            (ckd_stage2_5_case (meets_criteria yes))
            (test (and (>= ?egfr1_value 45) (< ?egfr1_value 60)))
        )
    )

    ?f1 <-(ckd_stage3a_case (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_case_stage3b "Rule to define a person as a CKD Stage 3b"
    (logical
        (egfr (egfr1_is ?egfr1_value)) 

        (and
            (ckd_stage2_5_case (meets_criteria yes))
            (test (and (>= ?egfr1_value 30) (< ?egfr1_value 45)))
        )
    )

    ?f1 <-(ckd_stage3b_case (meets_criteria unknown))
    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_case_stage4 "Rule to define a person as a CKD Stage 4"
    (logical
        (egfr (egfr1_is ?egfr1_value)) 

        (and
            (ckd_stage2_5_case (meets_criteria yes))
            (test (and (>= ?egfr1_value 15) (< ?egfr1_value 30)))
        )
    )

    ?f1 <-(ckd_stage4_case (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_case_stage5 "Rule to define a person as a CKD Stage 5"
    (logical
        (egfr (egfr1_is ?egfr1_value)) 

        (and
            (ckd_stage2_5_case (meets_criteria yes))
            (test (< ?egfr1_value 15))
        )
    )

    ?f1 <-(ckd_stage5_case (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; UNKNOWN CLASSIFICATION RULES
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule ckd_unknown_dialysis_aki_classification "Rule to define a person unknown because dialysis cooccurs with acute kidney condition"
    (logical
        (acute_condition (year_acute_condition_is ?year_acute_condition))
        (acute_condition (month_acute_condition_is ?month_acute_condition))
        (acute_condition (day_acute_condition_is ?day_acute_condition))
        (dialysis (year_dialysis_is ?year_dialysis))
        (dialysis (month_dialysis_is ?month_dialysis))
        (dialysis (day_dialysis_is ?day_dialysis))
        
        (and 
            (dialysis (has_dialysis_is yes))
            (acute_condition (has_acute_condition_is yes))
            (test (<= (abs (date_diff ?year_acute_condition ?month_acute_condition ?day_acute_condition ?year_dialysis ?month_dialysis ?day_dialysis)) 31))
        )
    )

    ?f1 <-(ckd_unknown_dialysis_aki (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_unknown_no_egfr_classification "Rule to define a person unknown because dialysis cooccurs with acute kidney condition"
    (logical
        (egfr (has_egfr_is no))
        (kidney_transplant (has_kidney_transplant_is no))
        (dialysis (has_dialysis_is no))
    )

    ?f1 <-(ckd_unknown_no_egfr (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_unknown_egfr_acute_condition_classification "Rule to define a person unknown because most recent eGFR co-occurs with acute kidney condition"
    (logical
        (egfr (year_egfr1_is ?year_egfr1))
        (egfr (month_egfr1_is ?month_egfr1))
        (egfr (day_egfr1_is ?day_egfr1))
        (acute_condition (year_acute_condition_is ?year_acute_condition))
        (acute_condition (month_acute_condition_is ?month_acute_condition))
        (acute_condition (day_acute_condition_is ?day_acute_condition))

        (and
        	(egfr (has_egfr_is yes))
            (acute_condition (has_acute_condition_is yes))
            (test (<= (abs (date_diff ?year_acute_condition ?month_acute_condition ?day_acute_condition ?year_egfr1 ?month_egfr1 ?day_egfr1)) 31))
        )
    )

    ?f1 <-(ckd_unknown_egfr_acute_condition (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_unknown_ckd_dx_no_egfr_classification "Rule to define a person unknown because of no dx of CKD and no second qualifying eGFR"
    (logical
        (egfr (egfr1_is ?egfr1_value))
        (egfr (year_egfr1_is ?year_egfr1))
        (egfr (month_egfr1_is ?month_egfr1))
        (egfr (day_egfr1_is ?day_egfr1))
        (egfr (egfr2_is ?egfr2_value))
        (egfr (year_egfr2_is ?year_egfr2))
        (egfr (month_egfr2_is ?month_egfr2))
        (egfr (day_egfr2_is ?day_egfr2))

        (and
            (ckd_case (meets_criteria yes))
            (ckd_stage2_5_case (meets_criteria unknown))
            (test (< ?egfr1_value 90))
            (or
                (chronic_kidney_condition (has_chronic_kidney_condition_is no))
                (egfr (has_egfr2_is no))
                (and
                    (egfr (has_egfr2_is yes))
                    (or
                        (test (>= ?egfr2_value 90))
                        (test (<= (date_diff ?year_egfr1 ?month_egfr1 ?day_egfr1 ?year_egfr2 ?month_egfr2 ?day_egfr2) 90))
                    )
                )
            )
        )
    )

    ?f1 <-(ckd_unknown_ckd_dx_no_egfr (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

(defrule ckd_unknown_no_a1_classification "Rule to define a person unknown because of no qualified previous A-staging for defining G1A1 control"
    (logical
        (egfr (year_egfr1_is ?year_egfr1))
        (egfr (month_egfr1_is ?month_egfr1))
        (egfr (day_egfr1_is ?day_egfr1))
        (urine_protein_test (year_urine_protein_test_is ?year_urine_protein_test))
        (urine_protein_test (month_urine_protein_test_is ?month_urine_protein_test))
        (urine_protein_test (day_urine_protein_test_is ?day_urine_protein_test))

        (and
            (ckd_control (meets_criteria yes))
            (urine_protein_test (has_urine_protein_test_is yes) (type_proteinuria_is A1))
            (test (> (date_diff ?year_egfr1 ?month_egfr1 ?day_egfr1 ?year_urine_protein_test ?month_urine_protein_test ?day_urine_protein_test) 730))
        )
    )

    ?f1 <-(ckd_unknown_no_a1 (meets_criteria unknown))

    =>

    (modify ?f1 (meets_criteria yes))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; FINAL CLASSIFICATION PRINT STATEMENTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule print_ckd_g1_control "Rule for CKD G1 Control Print Statement"
    (logical
        (ckd_g1_control (meets_criteria yes))
    )

    =>
    (assert (ckd_g1_control (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Individual is classifed as Chronic Kidney Disease G1 Control" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_g1a1_control "Rule for CKD G1A1 Control Print Statement"
    (logical
        (ckd_g1a1_control (meets_criteria yes))
    )

    =>
    (assert (ckd_g1a1_control (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Individual is classifed as Chronic Kidney Disease G1A1 Control" crlf)
    (printout t "___________" crlf)
)

(defrule print_esrd_transplant "Rule for ESRD with Transplant Print Statement"
    (logical
        (esrd_case_transplant (meets_criteria yes))
    )

    =>
    (assert (esrd_case_transplant (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Individual is classifed as End Stage Renal Disease Case with Kidney Transplant" crlf)
    (printout t "___________" crlf)
)

(defrule print_esrd_dialysis "Rule for ESRD with Dialysis Print Statement"
    (logical
        (esrd_case_dialysis (meets_criteria yes))
    )

    =>
    (assert (esrd_case_dialysis (meets_criteria yes)))


    (printout t "___________" crlf)
    (printout t "Individual is classifed as End Stage Renal Disease Case with Dialysis" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_stage1 "Rule for CKD stage 1 Print Statement"
    (logical
        (ckd_stage1_case (meets_criteria yes))
    )

    =>
    (assert (ckd_stage1_case (meets_criteria yes)))


    (printout t "___________" crlf)
    (printout t "Individual is classifed as Chronic Kidney Disease Stage 1 Case" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_stage2 "Rule for CKD stage 2 Print Statement"
    (logical
        (ckd_stage2_case (meets_criteria yes))
    )

    =>
    (assert (ckd_stage2_case (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Individual is classifed as Chronic Kidney Disease Stage 2 Case" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_stage3a "Rule for CKD stage 3a Print Statement"
    (logical
        (ckd_stage3a_case (meets_criteria yes))
    )

    =>
    (assert (ckd_stage3a_case (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Individual is classifed as Chronic Kidney Disease Stage 3a Case" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_stage3b "Rule for CKD stage 3b Print Statement"
    (logical
        (ckd_stage3b_case (meets_criteria yes))
    )

    =>
    (assert (ckd_stage3b_case (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Individual is classifed as Chronic Kidney Disease Stage 3b Case" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_stage4 "Rule for CKD stage 4 Print Statement"
    (logical
        (ckd_stage4_case (meets_criteria yes))
    )

    =>
    (assert (ckd_stage4_case (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Individual is classifed as Chronic Kidney Disease Stage 4 Case" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_stage5 "Rule for CKD stage 5 Print Statement"
    (logical
        (ckd_stage5_case (meets_criteria yes))
    )

    =>
    (assert (ckd_stage5_case (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Individual is classifed as Chronic Kidney Disease Stage 5 Case" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_unknown_dialysis_aki "Rule for Unknown CKD Due to Dialysis Cooccuring with Acute Kidney Condition Print Statement"
    (logical
        (ckd_unknown_dialysis_aki (meets_criteria yes))
    )

    =>
    (assert (ckd_unknown_dialysis_aki (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Chronic Kidney Disease Status is Unknown because Dialysis Coocurred with Acute Kidney Condition" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_unknown_no_egfr "Rule for Unknown CKD due to no eGFR data Print Statement"
    (logical
        (ckd_unknown_no_egfr (meets_criteria yes))
    )

    =>
    (assert (ckd_unknown_no_egfr (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Chronic Kidney Disease Status is Unknown because individual has no eGFR data" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_unknown_egfr_acute_condition "Rule for unknown CKD because most recent eGFR co-occurs with acute kidney condition"
    (logical
        (ckd_unknown_egfr_acute_condition (meets_criteria yes))
    )

    =>
    (assert (ckd_unknown_egfr_acute_condition (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Chronic Kidney Disease Status is Unknown because Most Recent eGFR Coocurred with Acute Kidney Condition" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_unknown_ckd_dx_no_egfr "Rule for unknown CKD status because of no dx of CKD and no second qualifying eGFR print statment"
    (logical
        (ckd_unknown_ckd_dx_no_egfr (meets_criteria yes))
    )

    =>
    (assert (ckd_unknown_ckd_dx_no_egfr (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Chronic Kidney Disease Status is Unknown because Individual Has No Diagnosis of Chronic Kidney Disease and No Second Qualifying eGFR Measurement" crlf)
    (printout t "___________" crlf)
)

(defrule print_ckd_unknown_no_a1 "Rule for unknown CKD because of no qualified previous A-staging for defining G1A1 control print statement"
    (logical
        (ckd_unknown_no_a1 (meets_criteria yes))
    )

    =>
    (assert (ckd_unknown_no_a1 (meets_criteria yes)))

    (printout t "___________" crlf)
    (printout t "Chronic Kidney Disease Status is Unknown because There is No Previous Qualified A-staging to Define Individual as G1A1 Control" crlf)
    (printout t "___________" crlf)
)