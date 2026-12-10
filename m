Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913839;
	b=wLNwGSAT0Ug2sqO+e1hdxdXaxbs6XOngcmkbjqOgLIUD/MaKzCJXdfOsZfzn/Nl+d0gI
	 wbgUFx01wkpD9w/VHf5n9esd7cNB0gKUCmauptedm2ZSk+6BY/I77Fi0F36tBNHm3hCBj
	 QPx7F7zTZJEIwY/r2eLlN3Kzk/5gFGOvf0DyuIQwr0IiVidWWJtD7jDI5p8JB2QUFPwJF
	 8inTf17U15WMFnTD0rhhQYxtA9xv9o8Nototxoq/iB8wY7O/gZhynFv5V+DHE9/gP+i4D
	 UDRplgCUD+03rwjqwmgolSMNH29+ex9roAjeGa22dIW14+chs2VSFmngfsrIbUP12uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tpGZ2MKm+NcmKVGGyTIEJu/dnSU+ZSGrbrBHSNwBBuw=;
	b=VQ1XQcQmj4hrVgKcaNw0f+cJa2t6JNb/9avwzW0w4SU2Du8kNvqvDx+7DbPo1uRj2oKj
	 G163l+Ry9t8I1lmnwXNmSWUTk9NCuZmMtBAZLomrGFWcZxQIfHEm4w/uptC8jNwIY7k0D
	 2WION7Rt8NleAONt8VoK7niXfwvhCV+wlZkTJNoVFeDQpxTO1iSTieLsqhBDH8R/mvFNb
	 lD/XLIxAhFCSRvDW5iu8huaceok/DeE3MyPiHhWInQH0ePgDy4CJHILKUVkJdNQ2j5RVG
	 VnJRrvtUa4Xohn2x5uNy81ZQO0Tg6ETKSLmhSQ0DRRfizvh8QN//zlrOKO0ZGA0n3JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h+wT07Iv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F3E606A31A;
	Thu, 10 Dec 2026 14:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h+wT07Iv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597501F0092B;
	Thu, 10 Dec 2026 14:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913838;
	bh=tpGZ2MKm+NcmKVGGyTIEJu/dnSU+ZSGrbrBHSNwBBuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h+wT07IvVqT8SDmFxx6GrrN/axoEv/8U9J/dikSs9xeWvqdzd/uEUU8xRfnx/IxF2
	 ICmPZBQK9BhCLe9TR/mfQFJ9o6t249saTpXa8k8sUE89WrHTbTJojvAKfxAdCnV9vD
	 LVmZMNYvmBsjm+loL5DO6YqkurOmzCN2doDlyUE8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 017/592] cpufreq: Skip inactive policies in cpufreq_driver_target()
Date: Thu, 10 Dec 2026 14:31:28 +0100
Message-ID: <20261210134032.731082826@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

[ Upstream commit c5bdb87573726d3a10c58bb3ae09daf017be2297 ]

A policy obtained with cpufreq_cpu_get() may become inactive before
cpufreq_driver_target() acquires its rwsem, which may lead to a NULL
pointer dereference:

  CPU X                      CPU Y (last CPU in policy)
  cpufreq_cpu_get()
                             cpufreq_offline()
                               __cpufreq_offline()
                                 ->exit()  /* frees freq_table */
                                 policy->freq_table = NULL
  cpufreq_driver_target()
    __cpufreq_driver_target()
      __target_index()
        policy->freq_table[index]  /* NULL dereference */

Before commit 2372784542cb ("cpufreq: Drop 'freq_table' argument of
__target_index()"), __cpufreq_driver_target() returned an error if
policy->freq_table was NULL. Since the offline path clears it under the
policy rwsem, which cpufreq_driver_target() also holds, that check was
sufficient to prevent the crash.

The race has been reachable in-tree since commit c210063b40ac
("cpufreq: mediatek: Add opp notification support"), which added the
first caller of cpufreq_driver_target() that can run concurrently with
CPU offline.

Address this by making cpufreq_driver_target() return -EBUSY if the
policy is inactive after acquiring its rwsem, in analogy with the checks
in cpufreq_get(), refresh_frequency_limits() and the sysfs show() and
store() callbacks.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261104153042.3987338-1-zhongqiu.han%40oss.qualcomm.com
Fixes: 2372784542cb ("cpufreq: Drop 'freq_table' argument of __target_index()")
Fixes: c210063b40ac ("cpufreq: mediatek: Add opp notification support")
Cc: 5.19+ <stable@vger.kernel.org> # v5.19+
Signed-off-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Link: https://patch.msgid.link/20261110135814.621355-1-zhongqiu.han@oss.qualcomm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 4649c6ec541fc..8dacb922e0bb4 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2435,6 +2435,14 @@ int cpufreq_driver_target(struct cpufreq_policy *policy,
 {
 	guard(cpufreq_policy_write)(policy);
 
+	/*
+	 * The last CPU in the policy may have gone offline after the caller
+	 * obtained it, in which case the policy is inactive and must not be
+	 * used for changing the frequency.
+	 */
+	if (unlikely(policy_is_inactive(policy)))
+		return -EBUSY;
+
 	return __cpufreq_driver_target(policy, target_freq, relation);
 }
 EXPORT_SYMBOL_GPL(cpufreq_driver_target);
-- 
2.53.0



