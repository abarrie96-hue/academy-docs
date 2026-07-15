$sprints = @(
"sprint-00-academy-foundation",
"sprint-01-secure-aws-foundation",
"sprint-02-enterprise-network",
"sprint-03-compute",
"sprint-04-storage",
"sprint-05-terraform",
"sprint-06-cicd",
"sprint-07-docker-ansible",
"sprint-08-eks",
"sprint-09-monitoring",
"sprint-10-security",
"sprint-11-production-operations",
"sprint-12-capstone"
)

$subfolders = @(
"student-manual",
"lab-manual",
"workbook",
"operations",
"quiz",
"interview",
"presentation",
"diagrams",
"terraform",
"scripts"
)

foreach ($sprint in $sprints) {
    foreach ($subfolder in $subfolders) {
        New-Item -ItemType Directory -Path "docs\$sprint\$subfolder" -Force | Out-Null
    }
}