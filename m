Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436743;
	b=JgTvXFX6GHzJhAupP/zYWHh4bNNPFULPmuJOPKFlcwOmxYYcvWFPfiHBfmwNO1b2iCuX
	 xHSSNGvE7w044hNSgIyUNpg1ewZG/4D5GL1qBes6aNdNeQBRt+4M/erKGpM6Tkyabqmnr
	 SAFzfpEoB2s/vXS3fCXl4kPbXPsVcHkV4oNlap4duIyDDtwMDVUWYdCr1aujbtTNA/UOJ
	 ypoTTQw9y5w99YXh4NQZfzrgsu7/aShmnzLFMRaZtJavqacXC+wN0dDxU1AuunUtFoV2N
	 etHyq6Q4N17oTeZnObeCrJrvGV8wuCjIAJdc7Y6MWlSM8ws8kLlrMtJTqRBnIWaj+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TDSeKPRBo6oiN4yd3iC4xZUdOrXXs7VZZJE2GXk6R/U=;
	b=kj8Pxo7sMrmJDMQUbxjea/PVa99YmeII3kMKxBpvX94bL2b5PHOBQQg67e5hTHHijGN2
	 NTWK9YrQNPNXhroDsulD2oOZlVXtHHEVdB/BZ8j7RBWXg8B1L2qHF6Mjs9obpWRendhwP
	 epRgnlv9ucrOa4U657okcyfPUBg3mM9zrinFxm/pPuq9yMsW7HBo+7uvTFm9aX/JZN9/w
	 OJ5R+HnTBI0WpwPvUCX8mng4gV5VRlUPS99N9kMjU2HQib4wy1jzvH0WUZm44PuvTBnOX
	 CRfyaiWI1Cj+mqPa0bDG8nklXAHXhkPTZnK08iV5dqJqnPQHYAIjOs4JU5mcodHH/rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oXE5Y56q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E028C606A31D;
	Wed, 16 Dec 2026 15:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oXE5Y56q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7771F00936;
	Wed, 16 Dec 2026 15:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436742;
	bh=TDSeKPRBo6oiN4yd3iC4xZUdOrXXs7VZZJE2GXk6R/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oXE5Y56qebwVzvSyX70BAbKcB52ObsASJ/CUnj74p2ltgBm2Ku7XYaM3cU2jTafUS
	 I7MxuT7+/NhfV44WMR+azqI9BmSsJbRt3Bq640Rqa9kJI/OgBqIIhygL4vg4QCsOOX
	 gGbS6QWbkx6S6rk/Qlvbw10Bv2LdcHafGl9X3EFE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sil What <silwhat96@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 6.18 042/986] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Wed, 16 Dec 2026 15:38:21 +0100
Message-ID: <20261216145330.560328681@linuxfoundation.org>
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

From: Jens Axboe <axboe@kernel.dk>

Commit 9ba31d002f5ff411bc6cb167c319bebd63f6c1fd upstream.

RCU Tasks only takes a voluntary context switch, the idle loop, or
running in userspace as a quiescent state. An SQPOLL thread that always
finds work does none of them. It never sleeps and never returns to
userspace, being preempted doesn't count, and neither does the
cond_resched() it calls when need_resched() is set. As long as it stays
busy it's an RCU Tasks holdout, and anything that waits for an RCU Tasks
grace period, like attaching a BPF trampoline or unregistering dynamic
ftrace ops, is stuck until the thread goes idle:

rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 10095 jiffies old.
INFO: rcu_tasks detected stalls on tasks:
000000009bb34416: .. nvcsw: 0/0 holdout: 1 idle_cpu: -1/31
task:iou-sqp-2487    state:R  running task     stack:0     pid:2488
Call Trace:
 <TASK>
 ? tctx_task_work_run+0x118/0x270
 ? io_sq_tw+0x3b/0x80
 ? io_sq_thread+0x2d5/0x800
 ? ret_from_fork+0x197/0x2a0
 ? ret_from_fork_asm+0x1a/0x30
 </TASK>

Report a quiescent state at the top of each loop iteration. No request
is being submitted or completed there, and all it costs is a check of
->rcu_tasks_holdout in the task. This is the same issue that commit
1a86a1f7d889 ("net: Fix rcu_tasks stall in threaded busypoll") fixed
for threaded NAPI busy polling.

Cc: stable@vger.kernel.org
Fixes: 6c271ce2f1d5 ("io_uring: add submission polling")
Reported-by: Sil What <silwhat96@gmail.com>
Link: https://lore.kernel.org/io-uring/20261208141559.4153-1-silwhat96@gmail.com/
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/sqpoll.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -352,6 +352,12 @@ static int io_sq_thread(void *data)
 		bool cap_entries, sqt_spin = false;
 		struct io_sq_time ist = { };
 
+		/*
+		 * Ensure that even a busy thread will schedule voluntarily
+		 * when needed, so that RCU quiescent states are handled.
+		 */
+		rcu_tasks_qs(current, false);
+
 		if (io_sqd_events_pending(sqd) || signal_pending(current)) {
 			if (io_sqd_handle_event(sqd))
 				break;


