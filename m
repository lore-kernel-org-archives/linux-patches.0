Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385333;
	b=PdmQZLiwJ+38IBFfphDvk8uWH4TwUiBzOIgb9+2hZ38pgkHEAgx8rqn5dqlJXvtT5dOX
	 XRk81geYRkh2JkNxrTkmVOue+i0/uuYyp62ClTkYUzQW45qNSATr/lgmFB+ugqtQGEddD
	 42XSrW0R7UWDDsx5X0s+4CnJk0ms+TzwrHav2mCAbdGKMoI8oKhsBTekE/EitABp2ZTRA
	 jNfQU1vk+mNQAjYJb4eYuUuhZoOJKggnM6tWQ1HzjI6TsKTP0RQUM+bmXq+1TOM+Pcaob
	 wq/2mKUr4E2kzOUr6KW6VP5nILzpSQkWuiewa56W5mXtfSsBurMfZOSNionR4yuvO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OGh7R1BJm2syXinM0qGEj+AzPlBZ/BiaWvXzM8oyfUE=;
	b=YuOdpXa+5KpJcp3ZSjUhJXKvWP4RRBJqkzce3TnfvSjyCew6rI2lr2+byd8wB4nLiNNy
	 gOUpfxOGhaUQLTNdMMkdVSyoCBrjdWC3bM0vkywPmCvnIoLQuUkx5Be2lbQl6mrcQIoov
	 QxEDCc5UXnIhdB97YhH9tiXBSLhZp3rOgUmtFJ7Qc0uZ2Kzfjpiw3arArjQQCfUulF1xR
	 ppcO4GYl+Bx7K9URt1FWSTC8tbXawL3e1CAVi8P7bUOGLGFpSH3Dy5HufPdmE4AIYXkJv
	 zMsES5NofI9aorDnUlz29MjG3yMlUV9Yat4q9E0UinRedRGVT4HOWcJrPYoSBTKFLrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nIpzSfaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F624606A335;
	Fri,  4 Dec 2026 11:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nIpzSfaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEF4A1F00897;
	Fri,  4 Dec 2026 11:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385333;
	bh=OGh7R1BJm2syXinM0qGEj+AzPlBZ/BiaWvXzM8oyfUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nIpzSfaTy/FbLw3CP+xYCwai7kmawaiFdKg4pykvsahGFcGbBycj+6/9z3wn1rP3g
	 ZpPUp0HNvXiRY3TwOc3VpQSIxvO3EI55rK2GaIT/rj6jmbxKuQOS6xzYEtKTdw05qg
	 qsfDmKQu3ickSVGPJhdZ3DYtYzR9xH8o8vqrvHCg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH 6.6 0514/1167] tsacct: Keep task begin times stable across suspend
Date: Fri,  4 Dec 2026 18:59:01 +0900
Message-ID: <20261204100715.455341511@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Hungyu Lin <dennylin0707@gmail.com>

commit c49b3c20a2d0b22700e2100a527e68e829ece7f0 upstream.

bacct_add_tsk() derives ac_btime and ac_btime64 by subtracting a
CLOCK_MONOTONIC elapsed duration from CLOCK_REALTIME. MONOTONIC stops
during suspend while REALTIME continues, so querying an existing task
after resume moves its reported begin time forward by the time spent
suspended.

Calculate the begin time from the wall-clock boot timestamp and the
task's CLOCK_BOOTTIME start timestamp instead. This accounts for suspend
and adds the nanoseconds before truncating to seconds. Keep ac_etime and
ac_tgetime on CLOCK_MONOTONIC and retain the existing rebasing when the
wall clock is adjusted.

The new begin time can be negative: setting CLOCK_REALTIME is bounded
by CLOCK_MONOTONIC, which excludes suspend, rather than CLOCK_BOOTTIME.
A permitted backward clock adjustment after suspend can therefore put
the task's begin time before the epoch. Clamp ac_btime64 at zero too,
instead of wrapping in the unsigned field, and retain its positive range.

Fixes: f3cef7a99469 ("[PATCH] csa: basic accounting over taskstats")
Reported-by: Oleg Nesterov <oleg@redhat.com>
Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20130611200600.GA15168@redhat.com
Link: https://lore.kernel.org/r/alpine.DEB.2.21.1911071335320.4256@nanos.tec.linutronix.de
Link: https://patch.msgid.link/20261030054227.35453-3-dennylin0707@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/tsacct.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -24,7 +24,7 @@ void bacct_add_tsk(struct user_namespace
 	const struct cred *tcred;
 	u64 utime, stime, utimescaled, stimescaled;
 	u64 now_ns, delta;
-	time64_t btime;
+	struct timespec64 btime;
 
 	BUILD_BUG_ON(TS_COMM_LEN < TASK_COMM_LEN);
 
@@ -39,9 +39,11 @@ void bacct_add_tsk(struct user_namespace
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_etime = delta;
 	/* Convert to seconds for btime (note y2106 limit) */
-	btime = ktime_get_real_seconds() - div_u64(delta, USEC_PER_SEC);
-	stats->ac_btime = clamp_t(time64_t, btime, 0, U32_MAX);
-	stats->ac_btime64 = btime;
+	getboottime64(&btime);
+	btime = timespec64_add(btime, ns_to_timespec64(tsk->start_boottime));
+	stats->ac_btime = clamp_t(time64_t, btime.tv_sec, 0, U32_MAX);
+	/* Setting the clock back after suspend can make btime negative. */
+	stats->ac_btime64 = max_t(time64_t, btime.tv_sec, 0);
 
 	if (tsk->flags & PF_EXITING)
 		stats->ac_exitcode = tsk->exit_code;


