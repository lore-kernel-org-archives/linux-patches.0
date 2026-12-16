Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432961;
	b=mU+sghyvgH+Tq5VU+pvdaD6JWQI2pQkVNQZ0RDKvrY6zdIUM1RCVRnf4vpUa7ap45F+T
	 m4fTjQttktD6zTZGj8MN9BMGkOr/OdqpXSdWSRDRO2wo3Vr2PGxDULrCVtOrcc2hgA5U4
	 tziQAmKAAD7CKiLhzWdWIvFbRUKuXlVMG3udpjEsFOFXlk4WNw7JH1nf6r0lWvs7icvAv
	 L2vYyMI4PKPbqiuaEBmFZh8ufVWL7hQ8OQx48EoVKoq/TDjIA8fW177PdX/WJdtWU9PE4
	 Ur6S+s34Rx/S4JXklNzi7vGpLTcWfBWqPaZq+4lWFMcYzUG9ATO+oz0HlYcxJDHLOPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mhFsVcCzg8P3Oro7GcRB1CDwWy6RpW5JWL/kghOAPBM=;
	b=pLP7dsdVNO72a3Yk5VB1qxbFZc81TRNeVYTU14zXtifkyHTIWD12umi6a95/wPbJuhUi
	 xCZ4/AV8i9bgghO81l0GW7q6VFDp+7rJCb+MopyFD56roOxEFNjoe9ZjVtsRZ/ntpRyyr
	 koIhSyjAunLQf2L8pryoSK8zhOGruhBWmXJSbnUAJguhq+8pmotxP24jrJ3n0RBArkuG6
	 LUrAlWJnv30kliRE+x213GbG1XaFpS9R5IPbwnxp5wJmuqoJbkhBhxPWmwPJESkURcFhw
	 0Ux0MJF14VRK3XKVoMMfYtrBOTafcBjJ30i4s3GnpcVZzLehXZXZ9mGrzLgqzoSFfeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WZVUnSxI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BE2606A31D;
	Wed, 16 Dec 2026 14:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WZVUnSxI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A397C1F00936;
	Wed, 16 Dec 2026 14:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432961;
	bh=mhFsVcCzg8P3Oro7GcRB1CDwWy6RpW5JWL/kghOAPBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WZVUnSxIA3mSJFphcRNaOdf/dHRpyXvEoS5JEX9+UAj3kCOWKjb3UYgpMgtCyvEtz
	 dg/oZa4C8RMCu5S8doyNBDIyf6uirZWsa1/mtM+WSGJd+lL8WMUp5BESdU/Al/QZw5
	 wKesOArufO2/+NQNWxvlNz11PHoB1XhNqvcYqhhQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sil What <silwhat96@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 0010/1124] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Wed, 16 Dec 2026 15:35:51 +0100
Message-ID: <20261216145342.973365696@linuxfoundation.org>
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
@@ -343,6 +343,12 @@ static int io_sq_thread(void *data)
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


