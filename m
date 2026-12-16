Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438969;
	b=S38L0ArM/P+YPWADBX5e8s3caciyqQTNzhYdZ7wZEdvVb7+4qs7P+fvnvJ+17gBFvMY8
	 1eMEpeIDDh6xawk+TiNyGmPeZd9O0dFJDaqR7ohuuPXweWlJ4ElNYbO43jQwpmdHj/nnM
	 aH0R9TxXJ4PE2ExVPVOCKHuvWLVxvE80M98fZeczrUuVSHtGZSNMcJjKwuiYmXPx073Se
	 xS/XuanRaYZS8vcdpo2m/CmXxcUMzCZmgHHvAniLrh7BTg2uOr32D8Q+7G80wBoLMwF8B
	 9Xb/BoNoDR0GH7GC/7FN+PHOiDFPqtjyEb/maqonWw7S54kPUqtmbpXfr+iMJ0gDrFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8g4n43uFB+inhN4R6fcSb9BgkE08zt6K5IJif0XL1xI=;
	b=SsjMXlagnMMWkNzoSQYlOmY4wVqjoHM3pMWOPuiVkUAi8oRcmKqAuivI1HFxFzAohYAR
	 gibwXOG1cemTqshxIlV3GVHMQ+33irhRm2k/9FYa2/z9/iyNwPdiMOuNL5Lm9DohBTCQX
	 KDZfUeZajICxjJb/GpDHl0hFuej/RmT3qIv4gIkjrba4hoMA7Ft4vg6xJNXBFPch5GW+L
	 qo20cQ7zW8fe4drFrMDMuiejkT1GAEALWITgHHFoPSeIj2QonEGdMJsWOpvwOnn6w9B3V
	 q+h6N/CtQaog6Q8NgV8hO4WHRaTGfoLc6T/n6KerrCEhhnHnVKSWjZKUyJdkULHzLuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dX+qJl83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B37606A320;
	Wed, 16 Dec 2026 16:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dX+qJl83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B759A1F00936;
	Wed, 16 Dec 2026 16:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438969;
	bh=8g4n43uFB+inhN4R6fcSb9BgkE08zt6K5IJif0XL1xI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dX+qJl83/qagt9kpm8bP/16vMVY6NuL62GK1lXi9wvKDpenxXo75k9lHuGGcKoJ5t
	 tXzcn0X1tJ2yweUPrqznLwhdinwPZdCqPOIIi98usf9wcRm8YpTN938DWg4nrIquxy
	 D1TkySW054eHxaN/oO0sIZa3Id1+lgBlmdmtRsyY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Auld <matthew.auld@intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 531/986] drm/xe/guc: Scale suspend wait timeout with preempt timeout
Date: Wed, 16 Dec 2026 15:46:30 +0100
Message-ID: <20261216145341.696946866@linuxfoundation.org>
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

From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

[ Upstream commit ce10d93a1e9e4cb461ce040fea30af136e4fc316 ]

The suspend wait uses a fixed 5s timeout, but preempt_timeout_us can be
set up to 10s via sysfs, causing queues to be banned while GuC is still
legitimately preempting. Extend the timeout by preempt_timeout_us and
min_run_period_ms.

v2:
- Use long for ret to match wait_event_*_timeout() return type (Sashiko)
- Skip preempt_timeout_us for multi-queue secondaries (Matt Auld)

Fixes: 627c961d672d ("drm/xe: Add timeout to preempt fences")
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
Link: https://patch.msgid.link/20261123123436.2114961-3-himal.prasad.ghimiray@intel.com
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
(cherry picked from commit 71b89ce9fc48ad6364b62a3ae024fee6169a0e3f)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
[ sashal: applied the change in guc_exec_queue_suspend_wait() because the guc_exec_queue_wait_suspend_done() helper is absent ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 18fad24111234..59e8cb538ae91 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1868,7 +1868,19 @@ static int guc_exec_queue_suspend(struct xe_exec_queue *q)
 static int guc_exec_queue_suspend_wait(struct xe_exec_queue *q)
 {
 	struct xe_guc *guc = exec_queue_to_guc(q);
-	int ret;
+	long timeout;
+	long ret;
+
+	/*
+	 * The SUSPEND worker may sleep up to min_run_period_ms before disabling,
+	 * and GuC may then take up to preempt_timeout_us (sysfs tunable up to
+	 * XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX) to preempt the context. Keep the
+	 * historical 5s as slack on top of both.
+	 */
+	timeout = HZ * 5;
+	timeout += usecs_to_jiffies(READ_ONCE(q->sched_props.preempt_timeout_us));
+	if (q->vm)
+		timeout += msecs_to_jiffies(q->vm->preempt.min_run_period_ms);
 
 	/*
 	 * Likely don't need to check exec_queue_killed() as we clear
@@ -1879,7 +1891,7 @@ static int guc_exec_queue_suspend_wait(struct xe_exec_queue *q)
 					       !READ_ONCE(q->guc->suspend_pending) ||
 					       exec_queue_killed(q) ||
 					       xe_guc_read_stopped(guc),
-					       HZ * 5);
+					       timeout);
 
 	if (!ret) {
 		xe_gt_warn(guc_to_gt(guc),
-- 
2.53.0



