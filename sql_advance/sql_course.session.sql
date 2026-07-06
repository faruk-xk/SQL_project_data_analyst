SELECT
    skills_dim.skills, -- 公司名字
    top_skills.skill_count --技能被提及的次数
FROM   --接下来都是为了得出哪一个skill_id 被提及的次数最多
    (SELECT
        skill_id,
        COUNT(*) AS skill_count
    FROM
        skills_job_dim
    GROUP BY
        skill_id
    ORDER BY
        skill_count DESC
    LIMIT
        5
    ) AS top_skills
LEFT JOIN skills_dim --将两个表中的skill-id链接起来，最后得出技能名称
    ON top_skills.skill_id = skills_dim.skill_id
ORDER BY
    top_skills.skill_count DESC
