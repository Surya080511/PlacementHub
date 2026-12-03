
let allJobs = [];

async function loadJobs() {
    const jobList = document.getElementById("jobList");
    const totalJobs = document.getElementById("totalJobs");

    try {
        const response = await fetch("/jobs");

        if (!response.ok) {
            throw new Error("Failed to fetch jobs");
        }

        allJobs = await response.json();

        totalJobs.textContent = allJobs.length;

        displayJobs(allJobs);

    } catch (error) {
        jobList.innerHTML =
            "<p>Unable to load jobs. Please try again later.</p>";

        console.error("Error loading jobs:", error);
    }
}

function displayJobs(jobs) {
    const jobList = document.getElementById("jobList");

    jobList.innerHTML = "";

    if (jobs.length === 0) {
        jobList.innerHTML = "<p>No matching jobs found.</p>";
        return;
    }

    jobs.forEach(job => {
        const card = document.createElement("div");
        card.className = "job-card";

        card.innerHTML = `
            <h3>${job.job_title}</h3>

            <p class="company-name">
                <strong>Company:</strong> ${job.company_name}
            </p>

            <p>${job.job_description || "No description available."}</p>

            <p>
                <strong>Minimum CGPA:</strong>
                ${job.eligibility_cgpa}
            </p>

            <p class="salary">
                ₹${job.salary_lpa} LPA
            </p>

            <p>
                <strong>Location:</strong>
                ${job.job_location}
            </p>

            <p>
                <strong>Deadline:</strong>
                ${job.application_deadline}
            </p>

            <form action="/apply/${job.job_id}" method="POST">
            <button type="submit" class="apply-btn">
            Apply Now
            </button>
            </form>
        `;

        jobList.appendChild(card);
    });
}

function filterJobs() {
    const searchText =
        document.getElementById("jobSearch").value.toLowerCase();

    const cgpaValue =
        document.getElementById("studentCgpa").value;

    const eligibleOnly =
        document.getElementById("eligibleOnly").checked;

    const studentCgpa =
        cgpaValue === "" ? null : parseFloat(cgpaValue);

    const filteredJobs = allJobs.filter(job => {
        const title = job.job_title.toLowerCase();
        const company = job.company_name.toLowerCase();

        const matchesSearch =
            title.includes(searchText) ||
            company.includes(searchText);

        const isEligible =
            studentCgpa !== null &&
            studentCgpa >= Number(job.eligibility_cgpa);

        const matchesEligibility =
            !eligibleOnly || isEligible;

        return matchesSearch && matchesEligibility;
    });

    displayJobs(filteredJobs);
}

document.addEventListener("DOMContentLoaded", function () {
    loadJobs();

    document.getElementById("jobSearch")
        .addEventListener("input", filterJobs);

    document.getElementById("studentCgpa")
        .addEventListener("input", filterJobs);

    document.getElementById("eligibleOnly")
        .addEventListener("change", filterJobs);
});
