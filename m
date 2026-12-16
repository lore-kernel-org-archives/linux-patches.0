Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433223;
	b=OWZ1bc08EZ9hHcVzjZcJixtStuL1azlCaymkY9M7kR0zrFXtlgUj7rC5sYaC4g2IC4VK
	 Hh//+oFihek5WyRXODc1yJeiQZUW1oxpssmAjlBQcrKiVHDaq69Sg7AaCn8gX0fQXNLwk
	 r/MZaHlez3GFBGKtYlTJzMbMCfpGMQEY6/KXNKnJ2fO/a/aDTC3AOPbQqXoCMXbTm/nx8
	 hKSoY074z5dBqq/2o4c/YtkOkai1xbyrSixMZ4n/nOGzF5X2iqvn7VkvHbAzT2sDvDNPo
	 o7VoXTL2nJuD7yQxTa4MmWHDfziTDgLt/2fQ+weAvDA+Iopgqy7xyrkQtWIjesAkVTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433223;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O9XBNAbQAQRieeizJ3d9PkKav0l+EBf3+/0QvGU61YE=;
	b=S8w+DXQzzR+b4YVCB/ifBWIxPslc4k1bP81wwmr50mRCOy+b7pNrrdUz3LhBqD5xjo4S
	 AgBKnqnP7P5sGdupxA2LOOGWXmt+wSSIG1yuBagT7bBfPHo/ezTGg4TJtLDQUgGaQgzV9
	 8jmYxSe1lo5hdMS7U5dHs36ShO8cuHDmLnLXRTqqnyzC4hzlBZSKIcCtLLmBsKtXtdint
	 gYz1UKJw/VlR7nBlbTAYB2+ZtcnDeEV4lnidG13KfWgujElF4jEtQXMXkoZ9TNelb/P5K
	 PQ0Ct2sYbA0CX4zFqEkEBCfu62icSDTuYEBnsoL7J+b6vBi8HoBZNgePs/qwIY7Iceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="e1/EM724";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838F6606A327;
	Wed, 16 Dec 2026 15:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e1/EM724
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40031F00936;
	Wed, 16 Dec 2026 15:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433223;
	bh=O9XBNAbQAQRieeizJ3d9PkKav0l+EBf3+/0QvGU61YE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e1/EM724ctPM4e3gQia+2bfzplzvkfOm+wezvL5Vg3LUehtVNmHcLT5vvhsTLX4PP
	 RVpAOTmsVTsSUZeyb6/HX9W2U+PVa+VZZF76C6RHDYnE7xIbKZJUbIOHjVIfgfPTER
	 O86HBZrwNpyWJ5VFmykmaWmdfsK3NtO226B3zlvc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0129/1124] drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
Date: Wed, 16 Dec 2026 15:37:50 +0100
Message-ID: <20261216145345.831715798@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 788e59cdfac9b..32d722c378e84 100644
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



