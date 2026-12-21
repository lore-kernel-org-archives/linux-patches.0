Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869648;
	b=ca1TtDD9WDQ192/5lZTzyhTTeiZAG3ylMAxLxcHfEf+nlhcjyrTDfy03CW8h0lSZPX1K
	 7XmpJkmitYWM951odlMy+zzADoevtpQvbK03GB7zjVAzPDMKtIQwID5SDXSXtM0OJOUSR
	 n8ifmYvzYNMi9Hv0YUPACV52KsYGt5aeJgTV0puVxFTckf+ionujHWrV5qU7Qv0xnUXgt
	 LE2ReQ1Xj09mU+fdmI/lVJk6FYSCQ+vulqT9Paiqs1e958Yu/01Srasv+ESBmrUka1oFb
	 lVwdagKLccuO3AhXYW7+uNTq5ndF4D1EDRo7RXlbfUvUN9xSrvJD9v/4hxXqxYGuVuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wyRETYME2aZzn75DypVuB43h1LYK2QYVSNvhXyop9Dk=;
	b=ptXAhInEURD+sVKoquhMIQtQxpdTYYTgi19UQsOg1kvsGzPML1VX3CMPl66VJ12l/1Vi
	 kSr1/tvvwoHOoD7idm8dFmXdA/9laPM16Kt2LVzjpd/LI/EgSNJlNB/Vid32Bj4sLsq/g
	 BmQUVU20xHRSV6M+5a4L8OAEY/1WKtoOAVmXspHsY8ACm74MRwr5zxi4U1n1mnzb5uPEx
	 Lobsx6H9P5XV6Z/3FvzU2aLAPlDQpDoP6xaYJD8AxDO/1r4mFXdnniBerGkHevAPf4jpm
	 OdumLBWhdBZvacX8nA/Ne4yMhtmPwWXt86nxtVDkuFeuetytJfRbeoIBcVg6E7s7OGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RaWC4STG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079BC606A31A;
	Mon, 21 Dec 2026 16:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RaWC4STG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69C831F000D9;
	Mon, 21 Dec 2026 16:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869647;
	bh=wyRETYME2aZzn75DypVuB43h1LYK2QYVSNvhXyop9Dk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RaWC4STGmRZHhFjHm2caJbWcNCZKFUZAp42/GJTIHDEGxtobcRz380mbO0Al4C+/d
	 F93TtH+cpi1ZnbYxdJ+UurlHLziIJmTKTbqLdM4ZLXlZqzXIqCbLUrXOh4wNcOBiRZ
	 9XIQmjKKi35QFG5/1Othd39Y6vp7tNFiAYkKeXXY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 118/336] misc: fastrpc: make put_work scheduling lock-free
Date: Mon, 21 Dec 2026 16:50:59 +0100
Message-ID: <20261221155106.078831686@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>

[ Upstream commit d2aa638ce2187b0bf32a7027316b3c1701885d53 ]

fastrpc_context_schedule_put_work() guards the once-only schedule_work()
with fl->lock. That helper is called from fastrpc_rpmsg_callback(), which
runs in hard-IRQ context on the glink rx interrupt, while every other
user of fl->lock takes it with a plain spin_lock() in process context
with interrupts enabled.

If the glink interrupt fires on a CPU that is already holding fl->lock,
for example fastrpc_context_put_wq() -> fastrpc_context_free() or
fastrpc_free_map() running in a kworker on that CPU, the handler spins
on the lock the interrupted code holds. The holder can never run again,
so the CPU hangs with interrupts masked, an RCU stall is reported for
it, and the system is eventually reset by the watchdog. It is easy to
hit because schedule_work() queues onto the local CPU's worker pool, so
the worker that takes fl->lock tends to run on the very CPU that
receives the glink interrupt.

The same helper is also called by fastrpc_notify_users() while it holds
user->lock, and ctx->fl == user, so a context left on fl->pending or
fl->interrupted when the channel is removed deadlocks on the same lock
there too.

The flag is only used to make sure put_work is queued once, so no lock
is needed. Turn it into an atomic_t and claim it with atomic_xchg().
Whichever caller sees the old value 0 queues the work; any later or
racing caller sees 1 and does nothing. This makes the helper safe from
hard-IRQ context and with fl->lock already held.

Fixes: 28b1f55cba43 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
Cc: stable@vger.kernel.org
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232434.537327-2-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/fastrpc.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index f8f7b059c3045..dae572ccd6e1d 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -239,8 +239,8 @@ struct fastrpc_invoke_ctx {
 	u32 *crc;
 	u64 ctxid;
 	u64 msg_sz;
-	/* set once put_work has been scheduled for this ctx, guarded by fl->lock */
-	bool put_work_scheduled;
+	/* set once put_work is queued; atomic as it's set from IRQ context */
+	atomic_t put_work_scheduled;
 	struct kref refcount;
 	struct list_head node; /* list of ctxs */
 	struct completion work;
@@ -587,17 +587,13 @@ static void fastrpc_context_put_wq(struct work_struct *work)
 	fastrpc_context_put(ctx);
 }
 
-/* Schedules put_work at most once per ctx; racing callers may both try. */
+/*
+ * Schedules put_work at most once per ctx. Must stay lock-free: it runs from
+ * the glink rx hard-IRQ and from fastrpc_notify_users() with fl->lock held.
+ */
 static void fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
 {
-	bool do_schedule;
-
-	spin_lock(&ctx->fl->lock);
-	do_schedule = !ctx->put_work_scheduled;
-	ctx->put_work_scheduled = true;
-	spin_unlock(&ctx->fl->lock);
-
-	if (do_schedule)
+	if (!atomic_xchg(&ctx->put_work_scheduled, 1))
 		schedule_work(&ctx->put_work);
 }
 
-- 
2.53.0



