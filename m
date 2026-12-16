Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437861;
	b=zd8b7r0mWjJiuY1Dhr1OnuNeI909+QFZyS1730AOKY+SeGi7V24PsJ1kLUiaWxFPWpp+
	 WJqQPfNvjkDbZi5cJJpyQmUT3rla1e9oIAEenB1sDjmiUp3ty5HiFRfB9RX1ARlqKnsGx
	 5kK6du1DBhXIZJCpx9/JeU/DTzJJ4BLATYARxY4UczdyJtkIfObFCQ4mj3fDZkN6LloMC
	 23FhmRLx86zlEfCS1R/NVk0yERCbUyQ6YYHpWJzKLpMA7PxscKHG+8g6BHgFGAitQ9bUr
	 hRMLGJOdrBLKhGAY/894VK9VuAbCjh0zXkKAnEqBWtnjGTa6VdZicpIfhGRd58gPdwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HW73DpFrkefbL5p9CjziKp5FGiQZ2L+MHwqFd5zvOeA=;
	b=5Y6Ni7V08JrwWxvysaSuNN9tkVd7vXIHLSajWjogbp8nqyijg/8GF2l/4R2unvGLEkSt
	 M71hz2g5VIR1T8VfRZ9fpSCaM3ATS/Qnug2OtjpDI0hhKUM6FWLS2Jt7bxUiUD0ngcWi5
	 hipH8Ut5/6meVzO/xaxLwYgbepJ5UOyIx9CaeAlJr3aFIpelat4yc+qIjwtXlfN+IYNRX
	 muEWlxAnTYxvyMMIy79pAO3/ipPv94PNIF/vkflwxfIzVP2Ee26A3GkB3SZZf8jzFZC/P
	 AFf9f9xXmrqqJx4UptNqA7Q4dRRF1c6tYfS+sfTfsaBxFTk4Xz9K6lvFk/P19ZFLyRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MOAEmiIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC44F606A31D;
	Wed, 16 Dec 2026 16:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MOAEmiIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4871F00936;
	Wed, 16 Dec 2026 16:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437861;
	bh=HW73DpFrkefbL5p9CjziKp5FGiQZ2L+MHwqFd5zvOeA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MOAEmiISxrcfbGBpNA0oSWO657EP0CZz/5Qp1NIcfMYRK1xWZDithqmUb9v9ahWOq
	 +LM0Yp6/imvAsrVOrL+xIHJ7gXCwF8ioY7kmI47xeDr6zVDOdlGSbBEGhT03rsXMuB
	 aQ1qfUgfINhcUjqPtS8t20xgBvQHOaqKOFs8LWGA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 136/986] drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
Date: Wed, 16 Dec 2026 15:39:55 +0100
Message-ID: <20261216145332.848743162@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit 4bb63ec3463abb17d2d86e22a56274d1a4174ab4 ]

perf can invoke the PMU callbacks from the scheduler with the runqueue
lock held, e.g. pmu->del() via perf_cgroup_switch() from
finish_task_switch(). guc_engine_busyness() drops its GT wakeref there
with intel_gt_pm_put_async(), which lands in mod_delayed_work() with a
zero delay. That queues the work immediately and wakes a worker via
try_to_wake_up(), which then deadlocks on the runqueue lock we are
already holding. The put also happens under guc->timestamp.lock, so the
stall blocks any concurrent __guc_context_update_stats() too, and the
machine hard locks up.

Only reachable when a concurrent put drops the refcount to 1 inside the
get_if_awake()/put_async() window, which makes it rare and load
dependent.

Add intel_gt_pm_put_delay() and use it with a 1 jiffy delay. A non-zero
delay takes the add_timer_on() path in __queue_delayed_work() instead,
so no task is ever woken from here.

Fixes: 77cdd054dd2c ("drm/i915/pmu: Connect engine busyness stats from GuC to pmu")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16984
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
Link: https://patch.msgid.link/20261203194610.2030696-5-umesh.nerlige.ramappa@intel.com
(cherry picked from commit af7603ddde508caff831a54fb49df899fe2a9f55)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/gt/intel_gt_pm.h         | 24 +++++++++++++++++++
 .../gpu/drm/i915/gt/uc/intel_guc_submission.c |  7 +++++-
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_gt_pm.h b/drivers/gpu/drm/i915/gt/intel_gt_pm.h
index 6f25c747bc29b..24c8b014864d8 100644
--- a/drivers/gpu/drm/i915/gt/intel_gt_pm.h
+++ b/drivers/gpu/drm/i915/gt/intel_gt_pm.h
@@ -72,6 +72,30 @@ static inline void intel_gt_pm_put_async(struct intel_gt *gt, intel_wakeref_t ha
 	intel_gt_pm_put_async_untracked(gt);
 }
 
+/**
+ * intel_gt_pm_put_delay - release the GT wakeref, deferred by a timer
+ *
+ * @gt: pointer to the gt
+ * @handle: the handle returned by the matching intel_gt_pm_get*()
+ * @delay: delay, in jiffies, before the release is processed
+ *
+ * As intel_gt_pm_put_async(), except that dropping the last reference arms a
+ * timer instead of queueing the release immediately.
+ *
+ * intel_gt_pm_put_async() ends up in mod_delayed_work() with a zero delay,
+ * which queues the work straight away and so wakes a workqueue worker through
+ * try_to_wake_up(). That deadlocks if the caller already holds a runqueue
+ * lock, since try_to_wake_up() then tries to take it again. Callers which can
+ * run from inside the scheduler must use this variant with a non-zero @delay,
+ * which takes the add_timer_on() path and never wakes a task.
+ */
+static inline void intel_gt_pm_put_delay(struct intel_gt *gt, intel_wakeref_t handle,
+					 unsigned long delay)
+{
+	intel_wakeref_untrack(&gt->wakeref, handle);
+	intel_wakeref_put_delay(&gt->wakeref, delay);
+}
+
 #define with_intel_gt_pm(gt, wf) \
 	for ((wf) = intel_gt_pm_get(gt); (wf); intel_gt_pm_put((gt), (wf)), (wf) = NULL)
 
diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index 68f2b8d363acb..1308a1c9f4743 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -1361,7 +1361,12 @@ static ktime_t guc_engine_busyness(struct intel_engine_cs *engine, ktime_t *now)
 		 */
 		guc_update_engine_gt_clks(engine);
 		guc_update_pm_timestamp(guc, now);
-		intel_gt_pm_put_async(gt, wakeref);
+		/*
+		 * We are reached from the perf callbacks, which perf may invoke
+		 * from the scheduler with the runqueue lock held. Defer the put
+		 * on a timer so that it can never wake a task from here.
+		 */
+		intel_gt_pm_put_delay(gt, wakeref, 1);
 		if (i915_reset_count(gpu_error) != reset_count) {
 			*stats = stats_saved;
 			guc->timestamp.gt_stamp = gt_stamp_saved;
-- 
2.53.0



