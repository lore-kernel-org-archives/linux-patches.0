Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914722;
	b=Pls5as/emCwL1T4Su5TD7rrrsU5RFd8o7zb/34FlbQ6v3XWg1yoRDhXzKQNMpyCL0rkV
	 0pBqJ+OkxfppqZ1XqfS5s7AwqxW3cCm+XE/C/OEb6PTZX28o7yJfOk+QmofzGTsygRJEx
	 OtcVhcnlO/af2VGDMkGyiQ1Ip8rDUMy5mfRpOxreny5irSPnD360XAgms7D97VgQlqWcl
	 KzqZPADtv+sUHW47/gmPAz1noGgXAEjfz/qyJqEYnbsAkNTj26SVKHq+gvCpXfnapGqeL
	 pcBWDbhNH/QQ/imkiyqnHNWz7ZFfnoZoC5yjhSKFi4s1LckxCwgRLzdwD9Ny3hZZwTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914722;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wd0Y8rIeP89bDyzLAbg0D3MLFh4wKTsrklrKBeHFDzQ=;
	b=nw3dcGS+MlTv/ldCBnW3mNEs/CwNQlwE4vwhrkJQNHsBN5MnoI6dS8Eh3TUVwwD0Yws6
	 elndvECuV3oroRjJDdvJjqN+0nXNll08oL+9gJaJNxTMLTv8y+48EFVI+jK/2/GGHkXDJ
	 8JpFrLdw0skkkwuSAUXT8dDgCc5NJZxhenjmrGLvmNrALRV/MI5/bSqI7ktElRfG305FU
	 2kyocoPKmNY8mPoikLrN9tywvwOyXcaVrDd1E8vMcvlAG0pW7IEAwDuo7u+UjkURzrAzp
	 BdyZsx+shUUdkw1wwipdHrpAzllXQjeK139UjudCYOGF9XoD6kgWr7ydMbGcoh40bmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oisC6HL4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9084560A382A;
	Thu, 10 Dec 2026 14:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oisC6HL4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5FE91F00A06;
	Thu, 10 Dec 2026 14:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914722;
	bh=Wd0Y8rIeP89bDyzLAbg0D3MLFh4wKTsrklrKBeHFDzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oisC6HL4WeGSjNJCQx7sl36QIa28v3rm2DeauIIHDmI/+HVF7s+VlXjgA1KDcsCGt
	 eCAFPrfuwlQ+Xr8vcd0uevVduA8jF7wJvrm/w2jfXaqECq8c1p/L8Qtpn8gGj6O7Zp
	 AAeAfzmevHrq8VnLcD0OkbYJOSs3Oop9LTdUUHko=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jagmeet Randhawa <jagmeet.randhawa@intel.com>,
	Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 369/592] drm/xe/guc: Do not attribute a TDR disable to a pending suspend
Date: Thu, 10 Dec 2026 14:37:20 +0100
Message-ID: <20261210134041.704931552@linuxfoundation.org>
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

From: Jagmeet Randhawa <jagmeet.randhawa@intel.com>

[ Upstream commit eb1f465e9119f7680458218a63bbb8d32844908e ]

handle_sched_done() treats any SCHED_DONE with runnable_state 0 as the
completion of a suspend whenever q->guc->suspend_pending is set. That is
not sufficient to tell apart the two producers of a scheduling disable.

When a queue is suspended, __guc_exec_queue_suspend() sets
suspend_pending and queues a SUSPEND message. If a job times out before
that message runs, guc_exec_queue_timedout_job() stops submission, which
traps the message, bans the queue and issues a disable of its own via
disable_scheduling(). When the GuC acknowledges that disable,
suspend_pending is still set, so handle_sched_done() misattributes the
reply to the trapped SUSPEND message.

This signals the suspend fence for a queue that was never suspended,
tripping the exec_queue_suspended() assert in suspend_fence_signal(), and
skips the wake_up_all() the TDR is waiting on, so the TDR stalls for its
full 5s timeout and then triggers an unnecessary GT reset.

The suspend path marks the queue suspended before disabling scheduling,
and a trapped SUSPEND message never does, so exec_queue_suspended()
distinguishes the two cases. Use it to qualify the attribution, the same
way the VF migration replay path already does. The trapped message is not
lost: it completes the suspend once submission restarts at the end of the
TDR.

While here, wake guc->ct.wq after clearing pending_disable rather than
before, so a waiter observes the updated state on its first re-check, and
wake unconditionally since the suspend and destroy paths have waiters too.

v2: Rebase onto drm-xe-next. The suspend_pending check moved under
    sched->msg_lock in commit cf4171a20d13 ("drm/xe/guc: Fix race
    around q->guc->suspend_pending access"), so the
    exec_queue_suspended() qualification is folded into that locked
    snapshot rather than reinstating an unlocked check. No functional
    change from v1.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Jagmeet Randhawa <jagmeet.randhawa@intel.com>
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261020190705.20127-1-jagmeet.randhawa@intel.com
Signed-off-by: Dave Airlie <airlied@redhat.com>
[ sashal: Adapted handle_sched_done() to check suspend_pending directly while preserving the !check_timeout guard on deregistration. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 48 ++++++++++++++++++------------
 1 file changed, 29 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index e1a8087627a7f..b62743004cab2 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1921,30 +1921,40 @@ static void handle_sched_done(struct xe_guc *guc, struct xe_exec_queue *q,
 		xe_gt_assert(guc_to_gt(guc), runnable_state == 0);
 		xe_gt_assert(guc_to_gt(guc), exec_queue_pending_disable(q));
 
-		if (q->guc->suspend_pending) {
+		/*
+		 * A TDR stops the scheduler, which can trap a queued SUSPEND
+		 * message, and then issues a disable of its own. suspend_pending
+		 * is still set in that case, so only attribute this SCHED_DONE
+		 * to a suspend if the SUSPEND message actually ran, i.e. it
+		 * marked the queue suspended before disabling scheduling. The
+		 * trapped message completes the suspend once submission
+		 * restarts.
+		 */
+		if (q->guc->suspend_pending && exec_queue_suspended(q)) {
 			clear_exec_queue_pending_disable(q);
 			suspend_fence_signal(q);
 		} else {
-			if (exec_queue_banned(q) || check_timeout) {
-				smp_wmb();
-				wake_up_all(&guc->ct.wq);
-			}
-			if (!check_timeout && exec_queue_destroyed(q)) {
-				/*
-				 * Make sure to clear the pending_disable only
-				 * after sampling the destroyed state. We want
-				 * to ensure we don't trigger the unregister too
-				 * early with something intending to only
-				 * disable scheduling. The caller doing the
-				 * destroy must wait for an ongoing
-				 * pending_disable before marking as destroyed.
-				 */
-				clear_exec_queue_pending_disable(q);
+			/*
+			 * Make sure to clear the pending_disable only after
+			 * sampling the destroyed state. We want to ensure we
+			 * don't trigger the unregister too early with something
+			 * intending to only disable scheduling. The caller
+			 * doing the destroy must wait for an ongoing
+			 * pending_disable before marking as destroyed.
+			 */
+			bool destroyed = !check_timeout && exec_queue_destroyed(q);
+
+			clear_exec_queue_pending_disable(q);
+			if (destroyed)
 				deregister_exec_queue(guc, q);
-			} else {
-				clear_exec_queue_pending_disable(q);
-			}
 		}
+
+		/*
+		 * Wake after pending_disable is cleared, not before, so waiters
+		 * such as the TDR see the updated state on the first re-check.
+		 */
+		smp_wmb();
+		wake_up_all(&guc->ct.wq);
 	}
 }
 
-- 
2.53.0



