package com.bajaj.webhook.constants;

public class SqlQueries {

    /**
     * ODD Problem: Find the highest salaried employee per department
     * (excluding payments made on 1st day of month)
     * Output: DEPARTMENT_NAME, SALARY, EMPLOYEE_NAME, AGE
     */
    public static final String ODD_QUERY = 
        "WITH EmployeeSalaries AS ( " +
        "    SELECT " +
        "        e.EMP_ID, " +
        "        e.FIRST_NAME, " +
        "        e.LAST_NAME, " +
        "        e.DOB, " +
        "        e.DEPARTMENT, " +
        "        SUM(p.AMOUNT) AS TOTAL_SALARY " +
        "    FROM EMPLOYEE e " +
        "    INNER JOIN PAYMENTS p ON e.EMP_ID = p.EMP_ID " +
        "    WHERE DAY(p.PAYMENT_TIME) != 1 " +
        "    GROUP BY e.EMP_ID, e.FIRST_NAME, e.LAST_NAME, e.DOB, e.DEPARTMENT " +
        "), " +
        "RankedSalaries AS ( " +
        "    SELECT " +
        "        es.*, " +
        "        d.DEPARTMENT_NAME, " +
        "        TIMESTAMPDIFF(YEAR, es.DOB, CURDATE()) AS AGE, " +
        "        ROW_NUMBER() OVER (PARTITION BY es.DEPARTMENT ORDER BY es.TOTAL_SALARY DESC) AS rn " +
        "    FROM EmployeeSalaries es " +
        "    INNER JOIN DEPARTMENT d ON es.DEPARTMENT = d.DEPARTMENT_ID " +
        ") " +
        "SELECT " +
        "    DEPARTMENT_NAME, " +
        "    TOTAL_SALARY AS SALARY, " +
        "    CONCAT(FIRST_NAME, ' ', LAST_NAME) AS EMPLOYEE_NAME, " +
        "    AGE " +
        "FROM RankedSalaries " +
        "WHERE rn = 1 " +
        "ORDER BY DEPARTMENT_NAME";

    /**
     * EVEN Problem: Average age and employee list for salaries > 70,000 per department
     * Output: DEPARTMENT_NAME, AVERAGE_AGE, EMPLOYEE_LIST (comma-separated, up to 10)
     * Ordered by DEPARTMENT_ID DESC
     */
    public static final String EVEN_QUERY = 
        "WITH HighEarners AS ( " +
        "    SELECT DISTINCT " +
        "        e.EMP_ID, " +
        "        e.FIRST_NAME, " +
        "        e.LAST_NAME, " +
        "        e.DOB, " +
        "        e.DEPARTMENT, " +
        "        d.DEPARTMENT_ID, " +
        "        d.DEPARTMENT_NAME, " +
        "        TIMESTAMPDIFF(YEAR, e.DOB, CURDATE()) AS AGE " +
        "    FROM EMPLOYEE e " +
        "    INNER JOIN DEPARTMENT d ON e.DEPARTMENT = d.DEPARTMENT_ID " +
        "    INNER JOIN PAYMENTS p ON e.EMP_ID = p.EMP_ID " +
        "    WHERE p.AMOUNT > 70000 " +
        "), " +
        "DepartmentStats AS ( " +
        "    SELECT " +
        "        DEPARTMENT_ID, " +
        "        DEPARTMENT_NAME, " +
        "        AVG(AGE) AS AVERAGE_AGE " +
        "    FROM HighEarners " +
        "    GROUP BY DEPARTMENT_ID, DEPARTMENT_NAME " +
        "), " +
        "EmployeeNames AS ( " +
        "    SELECT " +
        "        he.DEPARTMENT_ID, " +
        "        he.DEPARTMENT_NAME, " +
        "        CONCAT(he.FIRST_NAME, ' ', he.LAST_NAME) AS EMPLOYEE_NAME, " +
        "        ROW_NUMBER() OVER (PARTITION BY he.DEPARTMENT_ID ORDER BY he.EMP_ID) AS rn " +
        "    FROM HighEarners he " +
        ") " +
        "SELECT " +
        "    ds.DEPARTMENT_NAME, " +
        "    ds.AVERAGE_AGE, " +
        "    GROUP_CONCAT(en.EMPLOYEE_NAME ORDER BY en.rn SEPARATOR ', ') AS EMPLOYEE_LIST " +
        "FROM DepartmentStats ds " +
        "LEFT JOIN EmployeeNames en ON ds.DEPARTMENT_ID = en.DEPARTMENT_ID AND en.rn <= 10 " +
        "GROUP BY ds.DEPARTMENT_ID, ds.DEPARTMENT_NAME, ds.AVERAGE_AGE " +
        "ORDER BY ds.DEPARTMENT_ID DESC";

    private SqlQueries() {
        // Private constructor to prevent instantiation
    }
}

