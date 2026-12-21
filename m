Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869295;
	b=MrcvyKiFOozfnwUdofMRstGHOpQG00WyRbVGSW3sfZKU+1e1xWBefxlFaqF6w/PVAMTm
	 rk53UsqTmkN9W7feSmB0JhaB9qI2Cf4HZERnOgxMFk2XNF50AL/dbm7h95EWLUjYPZBBz
	 EkmSyjRqtjx7kwvzxExMaYTe/EW6qhBn2r7eX6zrUOQg8KnThLxJhd9PP7SETuUxr0lHE
	 6lpwcZ3Nb7DkLERXesfagm/966R1RlXYO2F970BPel4i2H+j8eC5vORLVO6IYxD/Lo4/W
	 c5eH1QJ/Mq9sO8zgwapEXYColPdV4BgfttYEcYDiyRb4CLhG52DLj4ivxnedDbPyahQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869295;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zeG+lhq2vr+mY/1t2m+gDQYRwcZ7bm0P708u8nb4ng4=;
	b=fceNY0wqoYpS4DXgSsZLgCc1g3F+XKXM9DRPvP8UyzwlVnSrmIehwzIpGfJE2kJgRU1h
	 uqsy0aYxQdCXOJvBzb268tTe1XiGdK7bp6ngayUdfpGtEfg7vAdrng/NBOrG6HYc85MZa
	 hLsujCnvnz2fx0+2sNSpZJOvraLoCGS098TkEN+1d+XkDm9Af1BLHyNkqxj+kne8cqxBQ
	 hWjRtKCk1rKjjUY8CKCPw03jxg0t+0VWH/sQWEk+Tn9c099gGo4GLOoYJ6AEaDdvk2B/u
	 JeDl+9rKXROvBJ4XcXyIxCWv7ZvIyQMl5tyjH+mWl1W9X5D9gprLbYY8lV3busIaRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2E4IzfuG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7766606A339;
	Mon, 21 Dec 2026 16:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2E4IzfuG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56F0D1F000DE;
	Mon, 21 Dec 2026 16:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869294;
	bh=zeG+lhq2vr+mY/1t2m+gDQYRwcZ7bm0P708u8nb4ng4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2E4IzfuG1rGUM9U7FsahKu3yAm51brHf/75Kadv2AqlgsO1uOkuze+zmHKquPz18j
	 DVRV834aYAXgvEbjCrEtp10Ql6TNzXi3gnNbJ1QkHOkTHUQKQDRyj7Ty6b/XqsyLwo
	 hV+cou9anKEFygseVezx7eNcr4GNmX8r5Eyc/+JA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	Stuart Summers <stuart.summers@intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 339/359] drm/xe/guc: Restore TDR timeout when resubmitting jobs after GT reset
Date: Mon, 21 Dec 2026 16:53:59 +0100
Message-ID: <20261221155113.896212117@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

[ Upstream commit ddb375d2ea5fd9f4bc5ebc998a4b1372354bc8e6 ]

xe_sched_tdr_queue_imm() permanently zeroes the scheduler timeout.
Kernel queues survive a GT reset and have their jobs replayed, but the
timeout is never restored, so the TDR fires on the replayed job
immediately and burns its retry budget, eventually wedging the device.

Recompute the timeout from the queue's sched_props before resubmitting
jobs on kernel queues. Other queues that had their timeout zeroed are
banned or killed and are not resubmitted, so leave them untouched.

v2:
- avoid xe_sched_reinit(), which is not available on stable kernels (Raag)
- Restrict the restore to kernel queues so it cannot clobber the
  immediate TDR of a concurrent userspace kill (Sashiko)

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Stuart Summers <stuart.summers@intel.com>
Link: https://patch.msgid.link/20261202115201.3232012-2-himal.prasad.ghimiray@intel.com
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
(cherry picked from commit f0af5fd5278651128a6e64b810b9b0ccabddebab)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 6bbb7f8abbef7..572618746669d 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1997,6 +1997,12 @@ static const struct xe_sched_backend_ops xe_sched_ops = {
 	.process_msg = guc_exec_queue_process_msg,
 };
 
+static long guc_exec_queue_job_timeout(struct xe_exec_queue *q)
+{
+	return (q->vm && xe_vm_in_lr_mode(q->vm)) ? MAX_SCHEDULE_TIMEOUT :
+		msecs_to_jiffies(q->sched_props.job_timeout_ms);
+}
+
 static int guc_exec_queue_init(struct xe_exec_queue *q)
 {
 	struct xe_gpu_scheduler *sched;
@@ -2023,8 +2029,7 @@ static int guc_exec_queue_init(struct xe_exec_queue *q)
 	for (i = 0; i < MAX_STATIC_MSG_TYPE; ++i)
 		INIT_LIST_HEAD(&ge->static_msgs[i].link);
 
-	timeout = (q->vm && xe_vm_in_lr_mode(q->vm)) ? MAX_SCHEDULE_TIMEOUT :
-		  msecs_to_jiffies(q->sched_props.job_timeout_ms);
+	timeout = guc_exec_queue_job_timeout(q);
 
 	err = alloc_guc_id(guc, q);
 	if (err)
@@ -2886,6 +2891,9 @@ static void guc_exec_queue_start(struct xe_exec_queue *q)
 						     xe_lrc_ring_head(q->lrc[i]));
 			}
 		}
+		/* Only kernel queues survive a TDR with a zeroed timeout */
+		if (q->flags & EXEC_QUEUE_FLAG_KERNEL)
+			sched->base.timeout = guc_exec_queue_job_timeout(q);
 		xe_sched_resubmit_jobs(sched);
 	}
 
-- 
2.53.0



