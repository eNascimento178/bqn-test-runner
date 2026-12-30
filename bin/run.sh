#!/usr/bin/env sh

# Synopsis:
# Run the test runner on a solution.

# Arguments:
# $1: exercise slug
# $2: path to solution folder
# $3: path to output directory

# Output:
# Writes the test results to a results.json file in the passed-in output directory.
# The test results are formatted according to the specifications at https://github.com/exercism/docs/blob/main/building/tooling/test-runners/interface.md

# Example:
# ./bin/run.sh two-fer path/to/solution/folder/ path/to/output/directory/

# If any required arguments is missing, print the usage and exit
if [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
    echo "usage: ./bin/run.sh exercise-slug path/to/solution/folder/ path/to/output/directory/"
    exit 1
fi

# Create the output directory if it doesn't exist
mkdir -p "$3"

slug="$1"
solution_dir=$(realpath "$2")
output_dir=$(realpath "$3")
runner_dir=$(dirname "$(realpath "$0")")
results_file="${output_dir}/results.json"
test_file="$(echo "${slug}" | tr '-' '_')_test.bqn"

echo "${slug}: testing..."

# Remove any stale results so a crash can't leave old results behind
rm -f "${results_file}"

# Run a copy of the solution, so that it stays read-only. The test file imports
# "unittest.bqn" from its own folder, and gets the version of the runner.
work_dir=$(mktemp -d)
trap 'rm -rf "${work_dir}"' EXIT
exercise_dir="${work_dir}/${slug}"
mkdir "${exercise_dir}"
cp -R "${solution_dir}/." "${exercise_dir}"
cp -f "${runner_dir}/unittest.bqn" "${exercise_dir}"

# Run the tests, with stdout and stderr in the same file. It has the output of
# the solution and, if the tests could not run, the error.
(
    cd "${exercise_dir}" &&
    bqn "${runner_dir}/run.bqn" "${exercise_dir}/${test_file}" "${work_dir}/tests.txt"
) > "${work_dir}/output.txt" 2>&1 < /dev/null
exit_code=$?

if [ "${exit_code}" -eq 0 ] && [ -s "${work_dir}/tests.txt" ]; then
    jq -n --rawfile tests "${work_dir}/tests.txt" --rawfile output "${work_dir}/output.txt" \
        -f "${runner_dir}/results.jq" > "${results_file}"
else
    jq -n --rawfile output "${work_dir}/output.txt" \
        --arg solution "${exercise_dir}/" --arg runner "${runner_dir}/" \
        --arg exit_code "${exit_code}" \
        -f "${runner_dir}/error.jq" > "${results_file}"
fi

echo "${slug}: done"
