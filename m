Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911683;
	b=qWqezcar6BpXDEkSsozgN4sIooiGacWptT1ikSeH8xEm1l77YGxvh0fiOF2RJJpjTtoE
	 VaVpkOxmcfppjspzZ8KcOfBoXNT8J6kA6DhxryBZkeEUcy1VHhecVhqQ7akoK7lKGv7ee
	 0bOHqld0qHupDH5GXQEz8dSe09dty8h43D1KsrNcEHyq+oWt6TDG8sDBCglkoXS6VMF3Z
	 UwfvarcaSUWBETHUl4BSZCKJNRsd4czoGsJs/1vPwom7/xeYmIhdsYhD2sV6PX7bZ3rwk
	 d9T0+RdsGvZjqx7eymB2FgdcexS6OGOy+HyyFAIodt9Hk5D/WQUj9r/t1G7EkBxmS3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3eW8T9xXx45TOrSPEJi3emRzO6vop3MDDRzSTSQiSd8=;
	b=5Dd6p7M/EZhT7EHpBnC0/MZQzq70+FY4HLtTDcps8RKiBUMDTzQwZLIWl3MnmF72ksfu
	 Cf4SUPRbJlSAq5YgPKiPkUXPZ8mSEE7+e8HlBWRD1y2kK0WUAp7/Qq8JTEqxF0A0s96n4
	 PREh+jIZyy1hcVNUKkYXy7bp1an9z1+TEjGNet7S0GqaE1by6Rw91dWBoeZxmHTtTiutX
	 +5BvFeSZ2p0PxbirH7bo2AK33NT7GsyrKy5MDgfb+E6dEgq2q1pXVe7wHVNWKwBgBa/vc
	 n51I/gn3pCxmmO8MHydqv/gUWXVDozdXsT2+Z+TV4GPeiurd/e2cUeEmGqT+dIN5/Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tz2H5RbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB1A606A687;
	Thu, 10 Dec 2026 14:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tz2H5RbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA0C1F00936;
	Thu, 10 Dec 2026 14:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911683;
	bh=3eW8T9xXx45TOrSPEJi3emRzO6vop3MDDRzSTSQiSd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tz2H5RbUL+KkrdN98Xl/AIL+oj6n2+1B8jTpPemcv9P/UGgaJ7/1y5693G1j9x4P+
	 r18F8fKbjWxe6uYc84BpIUSH7bih1AktYSmDoXZ0oT835w2d+tmVWezCmZHKiSQNqg
	 DntCHkF9S42sdPRbyB4cYYPSXl7M2LMXEq+E8shs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Parri <parri.andrea@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 045/588] io_uring: close poll activation race when enabling rings
Date: Thu, 10 Dec 2026 14:31:57 +0100
Message-ID: <20261210134033.188522727@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
[axboe: 6.18 has ctx->poll_activated rather than
IO_RING_F_POLL_ACTIVATED in ctx->int_flags]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d300026c74bf6..2a8fb7a43c80f 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3115,13 +3115,14 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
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
 
 	rcu_read_lock();
 
-- 
2.53.0



