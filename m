Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915407;
	b=T5Lh6aAYpYu2ZQiBJJFSsojlemwb2zIVAyPhToa0OReBanmYenf0Zn/5A7PT7g2kqsv6
	 mLxfKz0EiGUQJDCTt7TvVf/C7xZjJRW7YJbkf1Jbd7fNObA9eawHDk1xlcE14aD41SRp6
	 E3crPy2rm3Tjnb3Mro9ZavvEgamrh8+H5nyT3Q84bvOYaIXa8t1VuLjkq6U4kfyjKon8t
	 Z3kaCNlvSH439/A53KTBnmj5+oTar2TDKijBl0styEQMCwmhBYUTCG/8tTeDJG5bcKccL
	 FPbQGRzvJeJNadAz068NNQ8XRX5x0W/UdyaHonBpfCjOw7jmtohAP2B0bG5vIEXgejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aIFzTPetw6Pf8t1BWyBXc8iq8HxcgP1us+3DJD+XZA8=;
	b=Lv3VVHPVSdeDN1oNwWVUaklhIY+IKdU55hJG+kGUYMQIwAmU7YXS6U2kvnNisBeHkKzO
	 tGEnthhAz+tkwBhHTPW/PCzNz6f6CJqEoyGpxCg2tfVn/IOIIC2YYuvCzmKi89k7OEPaT
	 Ug96wonbZxZeAdtoGGiHrRlEUwBrzWkytLhRD0i//l9kN3J7Z00nHEvgAV7PtT+2PoRgY
	 QUwCD/WkHlbnDCUT78eU4RprpABdMi+YK7BM4hX1RlS0mtQ54C6GYAnagoBfq1E+VJK1K
	 t/NxduMVPARJUpwT0ryieM80Qevg9s4Iw3p6fXShZocRXOLUDGxb5K3p04seskl2tMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PguOLnEO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3239B606A331;
	Thu, 10 Dec 2026 15:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PguOLnEO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9581F00A06;
	Thu, 10 Dec 2026 15:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915406;
	bh=aIFzTPetw6Pf8t1BWyBXc8iq8HxcgP1us+3DJD+XZA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PguOLnEO27EtyLfh6K7BkZMxN90TgICEBtud/PGDCGkzIggVQnxVDwko8Fn90N5xl
	 5PQrnqZpCW+uzhIg7pYad5fSj0tz8qUNiGOnruJShXk+gPIN3+WgVgeqgA89/PCX9L
	 xoUWhTzKhS/EFuj0rSDhCCMXhkLELMsbi8oSVpqQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Sudeep Holla <sudeep.holla@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 012/502] cpufreq: Consolidate some code in cpufreq_online()
Date: Thu, 10 Dec 2026 14:32:40 +0100
Message-ID: <20261210134023.444022185@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 7c9e7d6556d38..6450bca6e3b74 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -1323,7 +1323,6 @@ static struct cpufreq_policy *cpufreq_policy_alloc(unsigned int cpu)
 	init_waitqueue_head(&policy->transition_wait);
 	INIT_WORK(&policy->update, handle_update);
 
-	policy->cpu = cpu;
 	return policy;
 
 err_min_qos_notifier:
@@ -1411,17 +1410,18 @@ static int cpufreq_online(unsigned int cpu)
 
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



