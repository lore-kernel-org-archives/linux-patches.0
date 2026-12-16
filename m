Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441583;
	b=rO/ToSu+yTkj5CtOyUJskmmxGbsFWOGjmuqLXxufq6mJq49itCJMTE4R49cEzcKg2mku
	 i4WCMhPkNd0Cv1VIAC+1/F5hzynFBjrUaNapQeIzVTZjzdG/NRpKnm7GkpEBYOvkp2JBO
	 W79p9N6XjH1mrwSwtsBMwu0BKMT3kne0t1q/VtZRwqJ+Yue8LLP1eS5TPwLnjLUZbdUQS
	 +njqxa2WHl+hzx6NxYMBmXXPyGkr7cvobk/yi56Pj6JUkc430wEXuF9MYZ1FVsqL+wQzd
	 ORTMY6LXA2OHjvJTKdmH0YN7ohmEk7+KSLJ9L681ySkX+ukaBZ6+Ly5lWg4ojmfpbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I6HCZx5kv/QC83n/iMTZodrWMGvOt0Pl5UyE8zYbrVk=;
	b=qXcLBdE2bBI2BLVcO4aBRFvXLYOUlO0xq7+g1FXcAUTwZL3HDLVkdqoBzS+AJGuodHfD
	 DDRKLlftv9bxlzIxRUmI47AYuwOh6voh3stJWGuSXlit2SqeHBEaIzYPktJU1M106mSBa
	 sNsPETcHnhZihSFnct3QhkHsDvUyB4yX2f3K6KwiY8cGGHz9n9yvRLnLDgTqjNnTtmpwS
	 wGGEgeCk3I3Cy49uz1Avkp4f56q835NKzF6oTZJDU9Dv+Wt280dIXAaPvfR1jYEYh+73M
	 w5M5WbWTU7gvgwOwv7IkQzwD1Al+ow1OynFviYpUXLdkKu93p43rU7QFazPFhq+WoJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ocS5RoPY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFC1606A31D;
	Wed, 16 Dec 2026 17:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ocS5RoPY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80BF51F01562;
	Wed, 16 Dec 2026 17:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441583;
	bh=I6HCZx5kv/QC83n/iMTZodrWMGvOt0Pl5UyE8zYbrVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ocS5RoPYIG9yLp7TrOWRmBKdUQk8QK19twhL2SRb1N6QTeeJPvp3J3dMjJzOrlVq0
	 /YZEQ6kFvWE+I2yvDoPINzyA+U5RZGmnapJ9m0FiAx2Ta1KcgAenkM+Ao7BYPUxaRf
	 MJtHwIAKsw5E/FM7Me8RzjMzUenfQmMe7vxyfFpw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Auld <matthew.auld@intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 477/747] drm/xe/guc: Scale suspend wait timeout with preempt timeout
Date: Wed, 16 Dec 2026 15:49:07 +0100
Message-ID: <20261216145318.904218186@linuxfoundation.org>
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
[ sashal: Adapted the change to guc_exec_queue_suspend_wait() instead of guc_exec_queue_wait_suspend_done(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index b62743004cab2..e8d33aff0b5f1 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1653,7 +1653,19 @@ static int guc_exec_queue_suspend(struct xe_exec_queue *q)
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
@@ -1664,7 +1676,7 @@ static int guc_exec_queue_suspend_wait(struct xe_exec_queue *q)
 					       !READ_ONCE(q->guc->suspend_pending) ||
 					       exec_queue_killed(q) ||
 					       guc_read_stopped(guc),
-					       HZ * 5);
+					       timeout);
 
 	if (!ret) {
 		xe_gt_warn(guc_to_gt(guc),
-- 
2.53.0



