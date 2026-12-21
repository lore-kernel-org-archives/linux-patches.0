Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868684;
	b=S3xjReNwCfhfeJZkKP+BiXNErPLquA2KPh12tlTbCaaNw+jJkHEi4LM1CiGObAWyVQOf
	 t0qLQ/FsCwfJ8oB1He3AroqyzhPg8zPfoPRNvE/PlGiIehAHWqo0ghxvksaAFzFJ6oAav
	 7j5iaMxVSHMHkmlfyQo7nfWpJmWxMHhnkRUwlMAcuKt5ZGHDD5FEPf73j05IFujmJPVsN
	 eqEUepRliApzJkQyylUFuIRa+ZbxVizCB6AlO6Y1yFqq05QWQk6/xF3f8+O1hVpK9wt41
	 kL9Jn3KP6z15+DnEGdNmQUGdxr6K7LKWDXi0B0g+PAOsKcQVU4/3BuVMExdckpH4MKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KlAMCfs/sPHJ4Vf12uzuRHF6qrYtAXV3P/PEz+WcULw=;
	b=P1awPZjMK90TdNV0Zzs3E2B5BSW4kMT9AkA/ywcwVZKcMukxs/4ALUdLOyymLfEk1NJW
	 2dTMOCA9Lx61NjBAWeo3t6M1/r4n8hvzB/e7xYFcLUlMn6H9wVAYyL0RdNrrHLIpZQTFr
	 RWMTN8sTwz1D1cdHyUqDQFoN5EaGsXiKkN30yQ1izy6h38dZFTzLlC7LI05dhrvrcgBek
	 /YqwwjdPOPBLxCbeRQfNTI4VE3p7cr2JgaSucb1IIt1/BvhbJKS5jMPr3PDfWvPjpbW3R
	 LdaVUgii4d9BImS/0z+kTVerfGtzdzpDnh+p+xlPg6FzE5zTRRGsC2YnVLgTS5KA5vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="amjlHwH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EDF606A31A;
	Mon, 21 Dec 2026 15:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=amjlHwH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4318A1F000D9;
	Mon, 21 Dec 2026 15:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868683;
	bh=KlAMCfs/sPHJ4Vf12uzuRHF6qrYtAXV3P/PEz+WcULw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=amjlHwH/Twba0ZG02bGotefIA39lPGVDAyhJUeAW3OhX2km7TqCGRTyr1LZEq7OMg
	 5aK3DOCZrybDTjsTdGEkU7xgn0Qcwr4E6dPeMT1UFYYRN1Mhw4p/jzNl97fFgAvXh+
	 M5ymgbKkMUC0OJRX6whT2NssasxiKeU9JdeIM0M0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 095/359] misc: fastrpc: make put_work scheduling lock-free
Date: Mon, 21 Dec 2026 16:49:55 +0100
Message-ID: <20261221155108.264080070@linuxfoundation.org>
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
index 1552239fa5f64..3802b134a045b 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -276,8 +276,8 @@ struct fastrpc_invoke_ctx {
 	bool is_work_done;
 	/* process updates poll memory instead of glink response */
 	bool is_polled;
-	/* set once put_work has been scheduled for this ctx, guarded by fl->lock */
-	bool put_work_scheduled;
+	/* set once put_work is queued; atomic as it's set from IRQ context */
+	atomic_t put_work_scheduled;
 	struct kref refcount;
 	struct list_head node; /* list of ctxs */
 	struct completion work;
@@ -656,17 +656,13 @@ static void fastrpc_context_put_wq(struct work_struct *work)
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



