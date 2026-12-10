Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913934;
	b=MiaFF+oiP0kYQidXUDPWqg4+Tw5+9WyN0tchldUYTVoITpo4Hjrn/U7A+CBRlJGp+BYj
	 Vv1JowGj5XvMeETJuu48X1fiSzKIiTuXN+klqKOdbPVHbCAVj9tJyPWKxI8ImqjwAEhAS
	 EYv1OFCYuYP3P6VtIu0JbqC9aT0Zm2NGM0nLSp2ZLg3dUMNQzIpNsgjVN3ezL6ZZO0gPm
	 wHoAcC0TClPkHwnzYi2X1cC1YZ6h0Py+J+y7U5rRrzNwT6ZHbmGCRHubj5Vn0eXUytnHY
	 +0QL/htO06g1r2p+zsva4iRALJrUkcLOx/hF2Kzx6x+UYV/Qy6naDqK6NUo72FB6fEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JDIC/10a2R4bQiJwSWnFxzFRoqUzDCZAgFBMGLKggJM=;
	b=Q6JxsvRxF/zYtHS6gcbHo2csb56F47bUWkqbJhc4Zuq/92dOr7rRQVWCKrPCAWlFKV30
	 nKR+/on9goKILkzw14RIbOBXrplP8f9ubOC5BS57XuWOD98nWMJOMg2jLhPDfzO4Wqnz3
	 K4xgC6CMKQ6KXk5tXVm2c124MfdkYIcOVX0wMobixBacm8oDlclGRLpZEKSA2D5ergiuP
	 t/rEo+RyXOv9lhV1NVnm9BX+Qf/bySYqdc0X+Ou/eNLgA/Dm8AGpd/xR8VuZWUfLfmS3M
	 Xs5EVzsEByzAnO2cwLYE5D6+ofJKnMUuRFIarpSYVYlxjL5dD6S+zwP9MJySYQ4dKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S17ljjHa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4B4606A31A;
	Thu, 10 Dec 2026 14:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S17ljjHa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E5791F0092B;
	Thu, 10 Dec 2026 14:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913934;
	bh=JDIC/10a2R4bQiJwSWnFxzFRoqUzDCZAgFBMGLKggJM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S17ljjHabozw0ExcquRMDwXx/w4iFyO+6j+nUfzDCx+/ho69DSLowCWvQZm/sFSr6
	 OIsnHukl8rzAVaeIfV0WI5+qA3/Fe78zP6Lr2zXQLxlft0LxnO3xUSwbYyLYMTbGiq
	 WlCEP9gCxrU22T+VXF+xtf1hJfksnJLyhP0P0GrY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Parri <parri.andrea@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 087/592] io_uring: close poll activation race when enabling rings
Date: Thu, 10 Dec 2026 14:32:38 +0100
Message-ID: <20261210134034.612043430@linuxfoundation.org>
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

From: Andrea Parri <parri.andrea@gmail.com>

Commit e20a070b2a2ba35411251850c8969c1ac1838433 upstream.

An epoll waiter can hang with completions pending when polling a
disabled SINGLE_ISSUER ring races with IORING_REGISTER_ENABLE_RINGS:

        CPU0                            CPU1
        ----                            ----
        io_activate_pollwq()
          submitter_task == NULL
                                        submitter_task = current
                                        wq_has_sleeper() == false
        poll_wait()

Neither side retries the activation.  The activation flag remains
clear, so completion and deferred task work paths skip poll_wq wakeups.

Cure this by registering the poll waiter before trying to activate
poll_wq.  The full barrier in poll_wait() pairs with the barrier in
wq_has_sleeper(), which ensures that either the poller observes
submitter_task or the ring enable path observes the waiter.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that races
EPOLL_CTL_ADD on a disabled ring against IORING_REGISTER_ENABLE_RINGS.
v7.4-rc5 missed the wakeup in each of three runs, at iterations 177,
505 and 26826.  With this patch, three runs of 100000 iterations passed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: bca39f390585 ("io_uring: add lazy poll_wq activation")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261204174710.131485-1-parri.andrea@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 has ctx->poll_activated rather than
IO_RING_F_POLL_ACTIVATED in ctx->int_flags]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 0ad03f222bf5f..1f67e0596faf5 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2910,13 +2910,14 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 	struct io_ring_ctx *ctx = file->private_data;
 	__poll_t mask = 0;
 
-	if (unlikely(!ctx->poll_activated))
-		io_activate_pollwq(ctx);
 	/*
-	 * provides mb() which pairs with barrier from wq_has_sleeper
-	 * call in io_commit_cqring
+	 * The poll_wait() barrier pairs with wq_has_sleeper() on the CQ
+	 * wakeup and ring enable paths.
 	 */
 	poll_wait(file, &ctx->poll_wq, wait);
+	/* A stale flag only causes a redundant activation attempt. */
+	if (unlikely(!ctx->poll_activated))
+		io_activate_pollwq(ctx);
 
 	if (!io_sqring_full(ctx))
 		mask |= EPOLLOUT | EPOLLWRNORM;
-- 
2.53.0



