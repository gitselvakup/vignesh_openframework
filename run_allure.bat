@echo off
echo Removing previous Allure reports and results...

rmdir /s /q allure-results
rmdir /s /q allure-report

# python -m robot -A args\%1.txt tests
python -m robot -A args/allure.txt tests
allure generate allure-results -o allure-report --clean
allure open allure-report

echo Allure report generated and opened successfully.