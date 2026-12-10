Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915572;
	b=PZd6cRbptBWtD6h6Nj0HmiqMC/hGLwwh0AcsLL9L3lEUWwZiq3jcUuEClN7FYtkVocdL
	 BJrNm764ZJofpXzXCTtRidzx5eiqAKrC+fKHpZfjR8st1tq436OBM4GXRn12vL38s7VZG
	 AaF6ZHVDGr8/koe6hYFN3Gb6XvhNQd+uZ5PnHk0+DvlnoKflmOVTBsQsIDAwBKn8phqRu
	 XND+jgp6kfGrFWNlHWW6UJqpZ9hQc/DkxcshuqkHyjCGanE9rPhQ+vSo1jXnGGi/SjhKg
	 t9MmYONQtsq2vOJ7K2yLAG1cPhcJhnWiyfAcmRpl0FeywF6ufRsXQSYVsFViRv3TqJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RGrZ01JyS+JnRFLtV0hmazgRZWDAewPiWl+cCJ7FuCE=;
	b=qv319SiVncGtd+RDK1bzLn8NI/QX8V1iD7LygPnNspeEuQNiaxAfU7kyU8PC5s6e+avg
	 U74AgguKuNtTopodoGKSy+8I2BwKMgRRCIuCvSw3H/c6DLr/XF5+k4odkuRGnQ0W2u3iz
	 HZCbUw17ls1+O2sgZHHYIVaHYndA9TKUNnzpsEI2VaEn4NRLJMFdLafaxbazqGqlOGWfW
	 pHLJtOy6dUxKEQEr0vYSJC5/Uayr5dxFfmSoUaEPYrVO7sexsv79HUY+ymqEzNW7EeJ+A
	 JRXpdu6X3ekwgI7yahwYRr3PqWTQZx0vhEnaom9EMXBRcHC/JzyTz+AnCgORJ30LOEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S8nuxzDO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6ECB606A325;
	Thu, 10 Dec 2026 15:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S8nuxzDO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234511F00A04;
	Thu, 10 Dec 2026 15:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915572;
	bh=RGrZ01JyS+JnRFLtV0hmazgRZWDAewPiWl+cCJ7FuCE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S8nuxzDOzLi/wbU63XGBl/oh2EWnJK1gWRPVU9J1j2KpLtCrBifQw41xthX5SfGh/
	 17Fp4ckOIFcQBNKrol4aZOuPomtLmi4B3M8m4KQD8qHaT8H/sGknIupGQDomFlKIOH
	 MEap+b3Bb6lqDQ8gdiRqk4KBb2IvrE/5TVmuQQNM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Parri <parri.andrea@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 081/502] io_uring/cancel: arm local work wakeups only for submitter
Date: Thu, 10 Dec 2026 14:33:49 +0100
Message-ID: <20261210134025.334307633@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Andrea Parri <parri.andrea@gmail.com>

Commit 709d9af776febf3a0773727939742460a55e14e2 upstream.

io_uring_try_cancel_requests() arms cq_wait_nr on every DEFER_TASKRUN
ring it visits, so that io_req_local_work_add() wakes the caller.  The
wakeup goes to submitter_task, which need not be the caller.  A
cancelling task can visit a ring whose local work belongs to another
task, and ring release and io_ring_exit_work() call in as well.

A cancelling task can also visit a ring that is still disabled, where
submitter_task is NULL.  A later ZCRX event then passes it to
wake_up_state():

  BUG: kernel NULL pointer dereference, address: 00000000000008e4
  RIP: 0010:_raw_spin_lock_irqsave+0x1b/0x50
  Call Trace:
   try_to_wake_up+0x51/0x790
   io_req_local_work_add+0xbb/0x1b0
   zcrx_send_notif+0xf9/0x120

On an enabled ring, the same arm can replace the submitter's cq_wait_nr
batch threshold and cause an early wakeup.  If the submitter is not
waiting on the ring, a later local work add can still find the count
armed and wake the submitter from an unrelated interruptible sleep.

Arm cq_wait_nr only when the caller is allowed to run the ring's local
work.  The submitter-only rearm before cancellation sleeps already uses
the same ownership check.

ZCRX could skip disabled rings, as msg_ring does, but that leaves the
wrong arm on enabled rings.  Work that ZCRX queues on a disabled ring
waits there until the ring is enabled, or until io_ring_exit_work()
drains it.

ZCRX events are the only local work a disabled ring can receive, so the
NULL pointer dereference needs commit 0719e10d826a ("io_uring/zcrx:
notify user when out of buffers").  Older kernels only see the early
wakeups.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that execs with
an io_uring request pending while ZCRX copy events target a disabled
DEFER_TASKRUN ring.  v7.4-rc5 hit the NULL pointer dereference above.
With this patch, 1000 runs completed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: 360cd42c4e95 ("io_uring: optimise io_req_local_work_add")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261204184949.185716-1-parri.andrea@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has io_uring_try_cancel_requests() in io_uring.c]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 0f5b7ce5f6183..d5bca05c6b21b 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3501,7 +3501,8 @@ static __cold bool io_uring_try_cancel_requests(struct io_ring_ctx *ctx,
 	bool ret = false;
 
 	/* set it so io_req_local_work_add() would wake us up */
-	if (ctx->flags & IORING_SETUP_DEFER_TASKRUN) {
+	if ((ctx->flags & IORING_SETUP_DEFER_TASKRUN) &&
+	    io_allowed_defer_tw_run(ctx)) {
 		atomic_set(&ctx->cq_wait_nr, 1);
 		smp_mb();
 	}
-- 
2.53.0



