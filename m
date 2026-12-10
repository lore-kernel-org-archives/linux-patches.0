Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911163;
	b=b/NJpq9VGYOyDOnwb3u3jNg+0Ua4m37U5+PcwW0pfUQ8kz5CIcQRwwILWrxVS44dk+Y0
	 z9mRIR24cI3bme+j2BcS6YaEgSyRaKYizhOzruqQwfeM9VTqlCRll0BN3D4FmNHf28dyi
	 OsNc5ffnbbCW8AzKYrF7UJEFBOccXO6MHX1h3Y2B5YEvyUAy+ten5l4euWi71PGx5F1Gr
	 Na1t3NVYVUsrc8jrt+BCTFHzyNHAt70MkUi94ze+iwtLJL6WqvAp0NguxBf0KymZcOZHt
	 2GawUrZd4J2+ocbYasfsfoF7xOVh9hmA+IopVclgM3anEIiV2DONC/qDV181ghSDiEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LdmzdflaNVJXnvrc1QnhoNwcx7GBWBIOVuByBPX0dS8=;
	b=s5CWrf/0YEHuJYxJ9WXjtjoOy2orqzpKxqlfv9Wa17WwqTch4aBXzPUFmlbBDf7YbyD6
	 QsuV/qhrrpmnJvPhiCU4f+TU6hX6o+MDacIWSjJcbMx0GOaTG6iFoBBoyS6tj0g34urDz
	 6whXOL2Z/h3iw0dG67Kbrg8niZD9tscjAHt2BgNEn4KRnVqUz6yPt5eeram+fvzXKzB7S
	 nQR24PG4VvUXND7yDK9mE2LkvilSaKN/yN0IQy7I1dMwwhWwW1G1nS+jKsIOzCyDU4Oyg
	 WxZupZiZsBktaPy88b0PG9FxXGipVfnR1/p+m7mvNQlavGa4dVF9M1fQjHTOesf/viQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gd8Q4Zhv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357C2606A31A;
	Thu, 10 Dec 2026 13:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gd8Q4Zhv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AAB11F0092B;
	Thu, 10 Dec 2026 13:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911163;
	bh=LdmzdflaNVJXnvrc1QnhoNwcx7GBWBIOVuByBPX0dS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gd8Q4Zhvp30sJwGdIJGPlCCqTCUbfRJnjkTXhqGThA0w/QOtgIec3jIqg5ODfsnTy
	 aRtEsxUTZJv4puJmL4D8JIyXewP43j5gaYWq9HHh82/gfIuUhcZiipv4yOoKqPXEfc
	 wCIBV3RP9etAlMVuNmNzcDFeNuDQlCCy8XkRFzJI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Auld <matthew.auld@intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 331/509] drm/xe/guc: Scale suspend wait timeout with preempt timeout
Date: Thu, 10 Dec 2026 14:37:58 +0100
Message-ID: <20261210134032.124860301@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index dc4dba70612e4..d8e5c746f27cb 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2396,7 +2396,20 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 {
 	struct xe_guc *guc = exec_queue_to_guc(q);
 	struct xe_device *xe = guc_to_xe(guc);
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
+	if (!xe_exec_queue_is_multi_queue_secondary(q))
+		timeout += usecs_to_jiffies(READ_ONCE(q->sched_props.preempt_timeout_us));
+	if (q->vm)
+		timeout += msecs_to_jiffies(q->vm->preempt.min_run_period_ms);
 
 	/*
 	 * A kill does not clear suspend_pending, the queue may still be running
@@ -2410,16 +2423,16 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 retry:
 	if (blocking) {
 		if (IS_SRIOV_VF(xe))
-			ret = wait_event_timeout(guc->ct.wq, WAIT_COND, HZ * 5);
+			ret = wait_event_timeout(guc->ct.wq, WAIT_COND, timeout);
 		else
 			ret = wait_event_timeout(q->guc->suspend_wait, WAIT_COND,
-						 HZ * 5);
+						 timeout);
 	} else if (IS_SRIOV_VF(xe)) {
 		ret = wait_event_interruptible_timeout(guc->ct.wq, WAIT_COND ||
-						       vf_recovery(guc), HZ * 5);
+						       vf_recovery(guc), timeout);
 	} else {
 		ret = wait_event_interruptible_timeout(q->guc->suspend_wait,
-						       WAIT_COND, HZ * 5);
+						       WAIT_COND, timeout);
 	}
 
 	if (!blocking && vf_recovery(guc) && !xe_device_wedged(xe))
-- 
2.53.0



