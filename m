Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914716;
	b=gZmqdNmSfMLNjJ/iiPVVqBqcjs9eShhV85KLlIjJvWnPqN3Y3/sgiig4D3FZM8x5I3pn
	 J9QOJnSx+y1AZQlFM7OOVOQSNJqfu25q+ctoFvGHuTjTFOFPwdxZ4eTM3iO01m8zQrcuB
	 70AKawTgscie3wyh0F2MrADwqAqpr2MsUOb4WjMmeiE/5060bQRbaFDL0Xg6uInf6SdbA
	 YNRf86n0uJDbrfEVMTBkDtM0dka0CHEQbf/3fP5uRFj7SFNbMLMnL+/LnHwVIn1tSsT2W
	 vqLnhySPFMceatoma8YFaAX9EdDHV9Zn/mfO5voz3YuQrwB0eoAz/6n75xl9FFjHu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zl7JmXGgX/7pDaOsUZKZs1ZBo/e2DUtd+rzGS3S8ygM=;
	b=P6nJurhMfqlY0ek70Qd5ejdtcsHl4PHDXgPEXJTJ+snpRasETGQLOvOpjHmJthp4Fs79
	 UNgiV6k1r0IV/XoWXhGVe6+0rnrewtFwJPJTysdV7O8C+7QwOmKNAY73UM16EgTjJ36o1
	 lHMCFINQ9aUWfXpesiMgH9i3oM2TShoqX4pxx2vS1QVVuHoYBo4GOQtzMQ4xM3B0NJkFC
	 Smq98pJHsrvaOW1u8wRhu3j8UdffUFVyQoQwWieJgVayXoTFjMBY/doJ1wRHYl9qLTEwl
	 QT1V8DoY/gm9wUPGgAWYxOQqV9T4QBJgc7W5BWcJESgRPOse4uxHOMwmbN/ssvXHDUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0DE9BSqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D122E606A33F;
	Thu, 10 Dec 2026 14:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0DE9BSqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255521F00A06;
	Thu, 10 Dec 2026 14:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914716;
	bh=zl7JmXGgX/7pDaOsUZKZs1ZBo/e2DUtd+rzGS3S8ygM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0DE9BSqbkrB5eUkJxQxRKplaPfWJ/VWGRELVX+554EaacqX8CTvZZ5rk6RxnsoUkZ
	 fIK0MDK76I/bQKHpVV1hMpu2jMR9qUGiDAkk0KPJj0iC8KwybyaiKhCsTofAiQRvwz
	 ZVWNrAwJ0DE9qcmhcahp+/RpxSsm3HKHRqBDb9S0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 367/592] drm/xe/guc: Protect timeout handling from device unplug
Date: Thu, 10 Dec 2026 14:37:18 +0100
Message-ID: <20261210134041.655876427@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

[ Upstream commit 78945c8c44bb2cfd6e5d2f762535efce0cefb086 ]

The GuC scheduler timeout callback accesses device and GT state while
handling a timed-out job. Guard the callback with drm_dev_enter() and
drm_dev_exit() so device unplug waits for in-flight timeout handling.
If unplug has already started, mark the job with -ENODEV and return it
to the scheduler for cleanup.

Fixes: 6eb2aad402cc ("drm/xe: Move hw_engine_fini to devm managed")
Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Assisted-by: LLM
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261013152417.3189567-7-satyanarayana.k.v.p@intel.com
(cherry picked from commit 3e9a95f3df5b0f9de163c5ee4e4e287750ef9655)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
[ sashal: The timeout handler now explicitly requeues the job and restarts submission before returning DRM_GPU_SCHED_STAT_NOMINAL in place of DRM_GPU_SCHED_STAT_NO_HANG. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index d93db036cf765..e1a8087627a7f 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -12,6 +12,7 @@
 #include <linux/dma-fence-array.h>
 #include <linux/math64.h>
 
+#include <drm/drm_drv.h>
 #include <drm/drm_managed.h>
 
 #include "abi/guc_actions_abi.h"
@@ -1070,10 +1071,12 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 	struct xe_gpu_scheduler *sched = &q->guc->sched;
 	struct xe_guc *guc = exec_queue_to_guc(q);
 	const char *process_name = "no process";
+	struct xe_device *xe = guc_to_xe(guc);
 	int err = -ETIME;
 	pid_t pid = -1;
 	int i = 0;
 	bool wedged, skip_timeout_check;
+	int idx;
 
 	/*
 	 * TDR has fired before free job worker. Common if exec queue
@@ -1088,6 +1091,14 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 		return DRM_GPU_SCHED_STAT_NOMINAL;
 	}
 
+	if (!drm_dev_enter(&xe->drm, &idx)) {
+		xe_sched_job_set_error(job, -ENODEV);
+		xe_sched_add_pending_job(sched, job);
+		xe_sched_submission_start(sched);
+
+		return DRM_GPU_SCHED_STAT_NOMINAL;
+	}
+
 	/* Kill the run_job entry point */
 	xe_sched_submission_stop(sched);
 
@@ -1227,6 +1238,7 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 	/* Start fence signaling */
 	xe_hw_fence_irq_start(q->fence_irq);
 
+	drm_dev_exit(idx);
 	return DRM_GPU_SCHED_STAT_NOMINAL;
 
 sched_enable:
@@ -1240,6 +1252,7 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 	xe_sched_add_pending_job(sched, job);
 	xe_sched_submission_start(sched);
 
+	drm_dev_exit(idx);
 	return DRM_GPU_SCHED_STAT_NOMINAL;
 }
 
-- 
2.53.0



