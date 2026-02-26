package com.Job_Recommendation_System.Model;

public class CompanyDTO {
    private String companyName;
    private String industryType;
    private String location;
    private String website;
    private Long activeJobs;
    private String logoBase64;

    // Getters and Setters
    public String getCompanyName() { return companyName; }
    public void setCompanyName(String companyName) { this.companyName = companyName; }

    public String getIndustryType() { return industryType; }
    public void setIndustryType(String industryType) { this.industryType = industryType; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getWebsite() { return website; }
    public void setWebsite(String website) { this.website = website; }

    public Long getActiveJobs() { return activeJobs; }
    public void setActiveJobs(Long activeJobs) { this.activeJobs = activeJobs; }

    public String getLogoBase64() { return logoBase64; }
    public void setLogoBase64(String logoBase64) { this.logoBase64 = logoBase64; }
}
