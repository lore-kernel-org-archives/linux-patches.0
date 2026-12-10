Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916849;
	b=CtHAYDvb0HZPi7I5UDoD6QXyb5kRUFkS/IXNJ+YFocc0IvjEsQkktuXl1S7dVV9l9W/Z
	 xmY9EX57RkD1dSoG4bMj7pFHy75ocv2PJQca4iwnjaIjMMzCrah6AG5n96qiOARFxkdhD
	 hedLRdE6/iDZSQuSp2bkyPrm08sIJPcvurDrB1LQbNx74WQHoy9mZaxhvOA8iF6jwumbS
	 H2OMh6+d1VjN+BGWLgdwuKwfBSMzweBhNWS7qCirGmRLG7LXBI1ajcFNvcrP38PEqRiS0
	 GH4/LLZMrVOwSZrVMCbnx0UC4HcPHc83sGepGNoVAm3D6frsjx/6nohEnPD+2ciWWEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WHag2cs6WUXXi+RDxD7vplSPvHdP5nCAKcNWJYeCtWE=;
	b=iRcWxpC22Z/CfsW6xwMwYhfLQv74mJybYRiQ6NgHJVXDYubfc6TbykW2grC7S8GVvWfp
	 KM2BWckt7iLjz0tltB2sqhvqfSNxsHkY3k7GW7CKjZYmBkk3Hzb23tdiDdEewJXfuWcAf
	 gvCVKbmNiOxVcchPI3edxG24on70BqC9u509jn967FC1UoQp4FIAUkx9JZFj4jM2bVO59
	 IMwBZ2WYzkbNq5bc+RFXIiVa4J7C5MuM7Y5GsoAsep6zYOmawUMWB+uWqurugGqXq0afp
	 a/mYTXtHBlt2/0MwwtUTQqsbSkAu+lkBtVBrjSY8DI5GXswBL7B8uoaGM4r5Gf/Gu4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bijqZqq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4A8606A325;
	Thu, 10 Dec 2026 15:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bijqZqq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E0521F00A06;
	Thu, 10 Dec 2026 15:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916849;
	bh=WHag2cs6WUXXi+RDxD7vplSPvHdP5nCAKcNWJYeCtWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bijqZqq5rC5fSbDar2sgeCOrFXc4WFEs1IwKoDc//D0PGYvRbMHcThP570T+SYxMA
	 o6oo6U4AkKtafgjT8HvbZEpgC7J4NmRQ1dyK7EOqsY6crOVavK0YJjAB/w2HUbK3o2
	 E5AFzAQjPiSuH6f7PWTyeqO3z9fGyKA4VLVMKhWs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Sudeep Holla <sudeep.holla@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 010/443] cpufreq: Consolidate some code in cpufreq_online()
Date: Thu, 10 Dec 2026 14:33:33 +0100
Message-ID: <20261210134020.115156571@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

[ Upstream commit 387b51709db546033cf9a940860b6614a5cda5b6 ]

Notice that the policy->cpu update in cpufreq_policy_alloc() can be
moved to cpufreq_online() and then it can be carried out under the
policy rwsem, along with the clearing of policy->governor (unnecessary
in the "new policy" code branch, but also not harmful).  If this is
done, the bottom parts of the "if (policy)" branches become identical
and they can be collapsed and moved below the conditional.

Modify the code accordingly which makes it somewhat easier to follow.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Reviewed-by: Mario Limonciello <mario.limonciello@amd.com>
Acked-by: Sudeep Holla <sudeep.holla@arm.com>
Tested-by: Sudeep Holla <sudeep.holla@arm.com>
Link: https://patch.msgid.link/13741234.uLZWGnKmhe@rjwysocki.net
Stable-dep-of: c5bdb8757372 ("cpufreq: Skip inactive policies in cpufreq_driver_target()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 931ab927316bd..de9dec99781b0 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -1274,7 +1274,6 @@ static struct cpufreq_policy *cpufreq_policy_alloc(unsigned int cpu)
 	init_waitqueue_head(&policy->transition_wait);
 	INIT_WORK(&policy->update, handle_update);
 
-	policy->cpu = cpu;
 	return policy;
 
 err_min_qos_notifier:
@@ -1362,17 +1361,18 @@ static int cpufreq_online(unsigned int cpu)
 
 		/* This is the only online CPU for the policy.  Start over. */
 		new_policy = false;
-		down_write(&policy->rwsem);
-		policy->cpu = cpu;
-		policy->governor = NULL;
 	} else {
 		new_policy = true;
 		policy = cpufreq_policy_alloc(cpu);
 		if (!policy)
 			return -ENOMEM;
-		down_write(&policy->rwsem);
 	}
 
+	down_write(&policy->rwsem);
+
+	policy->cpu = cpu;
+	policy->governor = NULL;
+
 	if (!new_policy && cpufreq_driver->online) {
 		/* Recover policy->cpus using related_cpus */
 		cpumask_copy(policy->cpus, policy->related_cpus);
-- 
2.53.0



