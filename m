Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440702;
	b=u88GshWe/5njRl2WvQV9aLWkc4I4g4VqkRFvMaR1OJKuoVgKT6mXkIJLBIqdF0n5o0zb
	 RlAJUW+uyr9a3ZT8sPabkkHGEvHs9EPAFUPLXLdf0Kswduv7lBl0WXd8yoVoncbDjboUF
	 Xds+rqG3Q7MDhPGfgVip9YTF2FXqgEMT699s5Zi5EalBvEafQI3lwPwL59Yu1hiI7L0I7
	 yskh2e9m08iAIv3MrRzkVBDPf7YDXcks6+7gzo891dnkcmamqHtI9qNAA/zSMH6qkRBoF
	 I/M4v49ipqbycO2EUew0YWshcBeEjY1HLl3mgdwdAspDgYId8KFdfPHGDiNF1yVf5Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vi1IUzFb3Zyx1Kg9qXIZ4x5uGzhUv8t/czkWaPXJWVY=;
	b=lc9LecNqmcp4EwM2aeENki5QZOdivOb7gTvQS/DrJ9Fz5vsy1xL++tgdryU5XQC9xzdw
	 HSqIZnRRNpQmOSOO19ipm3G//vt4XQ1ZeCUhCe4ilEeSMecTHSUT+4HEj+9pHcVnHR7Cy
	 /LJdE5gRoBOP4Cd5vScLHeTnLw2IMQcWeSv866GBPXSJ+zY+/uHq+caaIiezz+PqPI5NL
	 bCPt+bYXfpMFixiLBkJ2iApcYvG9BqfWiu7wp8wxVkB4skkDZj0KaeP9n/8QiG5aehzRz
	 g3amVtWqnf1/7tgKlAJ2b/N3fn5l0e0c4S+4vXh5PGf38pseeS42/QSaWTQEnrBv0kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FSyr1H5U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE61606A31D;
	Wed, 16 Dec 2026 17:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FSyr1H5U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B009D1F01562;
	Wed, 16 Dec 2026 17:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440702;
	bh=Vi1IUzFb3Zyx1Kg9qXIZ4x5uGzhUv8t/czkWaPXJWVY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FSyr1H5Ukwmq2iOQ2hxoOqWdpfzijEZQa+H/OSFwyanSRxO6SgbfLL+/5kqDGWPpu
	 RmUOk0BHYLNAGTefdK2UDSgfQIolx1GHMUEl1U+/DBQYGNXwjE8bpSbrF3nXZMK/lt
	 bQH2fje6VKYd9MAmIh5tjFFGJWM1Hxlm7ciEkQdI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 162/747] drm/i915/pmu: Use a delayed wakeref put in get_rc6()
Date: Wed, 16 Dec 2026 15:43:52 +0100
Message-ID: <20261216145310.058048757@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit 6a380c11887773d9d870afbe7e356927b16077d6 ]

get_rc6() has the same runqueue lock deadlock as guc_engine_busyness():
it is called from the PMU callbacks, which perf can invoke from the
scheduler with the runqueue lock held, and intel_gt_pm_put_async() there
can wake a workqueue worker via try_to_wake_up().

Use intel_gt_pm_put_delay() so the deferred put arms a timer instead.

The remaining async puts in atomic contexts (hrtimer, tasklet, irq_work,
G2H handlers) cannot run with the runqueue lock held and are left alone.

Fixes: 07779a76ee1f ("drm/i915: Mark up the calling context for intel_wakeref_put()")
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
Link: https://patch.msgid.link/20261203194610.2030696-6-umesh.nerlige.ramappa@intel.com
(cherry picked from commit a9526971515a68c56cdaa1076eb0d8ec4473def2)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/i915_pmu.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/i915_pmu.c b/drivers/gpu/drm/i915/i915_pmu.c
index 5cc302ad13e16..3edc58794ea67 100644
--- a/drivers/gpu/drm/i915/i915_pmu.c
+++ b/drivers/gpu/drm/i915/i915_pmu.c
@@ -230,7 +230,16 @@ static u64 get_rc6(struct intel_gt *gt)
 	wakeref = intel_gt_pm_get_if_awake(gt);
 	if (wakeref) {
 		val = __get_rc6(gt);
-		intel_gt_pm_put_async(gt, wakeref);
+		/*
+		 * Perf framework may invoke this from the scheduler with the
+		 * runqueue lock held. If we are the last to drop the reference
+		 * here, then we cannot use intel_gt_pm_put_async since that can
+		 * result in waking up a task from this context which would try
+		 * to re-acquire the runqueue lock. To avoid such a deadlock,
+		 * defer the put on a timer so that waking the task can happen
+		 * from a timer context.
+		 */
+		intel_gt_pm_put_delay(gt, wakeref, 1);
 	}
 
 	spin_lock_irqsave(&pmu->lock, flags);
-- 
2.53.0



