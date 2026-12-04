Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384654;
	b=u4LUJdhVHse7FGpi9HZNzs8JTrXINTSSSzkXiyLp5pEgLVHTWsSIFNS7S0aBxl9GF8k1
	 JKAqH0NfjwSh5HiXgMCDYOAWiNnHVJO5dlkLKc4l1589qucyGa0e5OlZBjyRWituGW9S0
	 d4oThnMw3Q1PwVRQEInZMLRjxY1E7nDo5Qtdlpc7P9qM8c2zvxuagugnTpUOmidwYeqgK
	 66RgfmAUKXRmQS3MVhY9nUnTBJgmZdpHrbmAqE+Inn0etTXFPoEVRvPhB7Netd9WV7F/A
	 kKOP+Wc/ythm21GDXfuhFh+aEqpwBeBQpk8uJRWWEMvELoLCZzUBiPQibrNzkQFPy0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WnKhcpO8a6sQaK5zLWE7Qr9GIcYHywQ7Emxxuqfn3rU=;
	b=xCGCD6vu6uak/vxBzlRnsocolfuTzPmD+sXWwNU0W9dnegrBpmFfaTjizxMzGXlyx/Zt
	 bFZadFPxDO0pxE+tFG5nMLCqR98f0alKaO9FLAlHm3Rlv8q88mcFPt+WaeBsBNA9DN699
	 GI8IJPVWlrC+1COFvlbCYzDYhv9r9XjvPXB2CCKKCIF1CL62B7Lla18dpHFf7Dk8zsm8k
	 hsLA4RPhiAvv7LZscEW6GScwb6CvXITzD13FC0aNH+LjyPUAEt2BR/LPFbmbRa+JxdA2a
	 DNta/BOUw/RUrLt8rwLreC9ZPLE6axEgPDQj1jZWIjUrSzsvk2k33ZQq3sszXfjuKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zM22q0EJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C45606A322;
	Fri,  4 Dec 2026 11:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zM22q0EJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C929C1F00937;
	Fri,  4 Dec 2026 11:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384654;
	bh=WnKhcpO8a6sQaK5zLWE7Qr9GIcYHywQ7Emxxuqfn3rU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zM22q0EJerAapAABX+nimXq1PV6lKGabdAzGG5UAG8V8TIwNUkDYwYuFnfBp8GDK8
	 42YHAGsHMLivpmgLVKQ/FBZBsMtBuUAg3XJ+WU23pPRPUw6BHN8tSSpnztMyZ5aZ3n
	 ROP/gFV+c2DVmFszWhrCMjLhWCuaFV++I+2+X43s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0198/1167] cpufreq: staticize cpufreq_boost_trigger_state()
Date: Fri,  4 Dec 2026 18:53:45 +0900
Message-ID: <20261204100707.219854856@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Viresh Kumar <viresh.kumar@linaro.org>

[ Upstream commit 1f04815057a4c1ca557448b56ad5ab536978540e ]

cpufreq_boost_trigger_state() is only used by cpufreq core, mark it
static.

Signed-off-by: Viresh Kumar <viresh.kumar@linaro.org>
Stable-dep-of: 3d5720dff09f ("cpufreq: Serialize global boost updates")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c | 3 ++-
 include/linux/cpufreq.h   | 5 -----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index fb4c02a6893bb..a592d515f75ea 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -87,6 +87,7 @@ static int cpufreq_set_policy(struct cpufreq_policy *policy,
 			      struct cpufreq_governor *new_gov,
 			      unsigned int new_pol);
 static bool cpufreq_boost_supported(void);
+static int cpufreq_boost_trigger_state(int state);
 
 /*
  * Two notifier lists: the "policy" list is involved in the
@@ -2792,7 +2793,7 @@ static int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
 	return 0;
 }
 
-int cpufreq_boost_trigger_state(int state)
+static int cpufreq_boost_trigger_state(int state)
 {
 	struct cpufreq_policy *policy;
 	unsigned long flags;
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index afb7e1ef705dd..a77efb227bc27 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -798,7 +798,6 @@ int cpufreq_frequency_table_get_index(struct cpufreq_policy *policy,
 ssize_t cpufreq_show_cpus(const struct cpumask *mask, char *buf);
 
 #ifdef CONFIG_CPU_FREQ
-int cpufreq_boost_trigger_state(int state);
 bool cpufreq_boost_enabled(void);
 int cpufreq_enable_boost_support(void);
 bool policy_has_boost_freq(struct cpufreq_policy *policy);
@@ -1196,10 +1195,6 @@ static inline int of_perf_domain_get_sharing_cpumask(int pcpu, const char *list_
 	return 0;
 }
 #else
-static inline int cpufreq_boost_trigger_state(int state)
-{
-	return 0;
-}
 static inline bool cpufreq_boost_enabled(void)
 {
 	return false;
-- 
2.53.0



