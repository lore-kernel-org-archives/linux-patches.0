Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869476;
	b=UF5RPuLj6CjWlBL6F4ndJL0AT/e+EF49WDyxTgdn7Yu+n8EucRKCVUhj+K7dsXXV7H0k
	 6KuoDgbhZCNqifihbPO15d9cH/OV8dEZFpQyFO7eukHJSVoQJXQTrZKevQ+1YWCKFCq2Z
	 3irCLmXGpk99geoTuuq+9nh2D6soqG8M/7554xKzLMrGoQ3wV3Vpg3Ju3AZtiqLaSDUlD
	 jZ/8a8ovkR84rfv/Cd24+GNK3zO0cBY0WnDyjXowTUKIw51Oduw5iFDgCcCk1BKrHNZXr
	 ApegyrOFofvk1iaeddsaadxAjJveWCgOpHtI0aFfFPC3gaTrB8n6l10rOmRM5u1kAQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yiDobKfeCn7Z9siPNPWupeu4v0v0UfG4pqOTgy6YA28=;
	b=vM1ExhGzeQFa+YOL1H1UhhwTN/tKDLIjT3cak5kTQ/LBZXJz7dYL5MZwNPm1mB2v+lEw
	 IzDzgcA/zCQ2Qlnsj3rhyDiBMJL7KtyFduPelyBZisy3lN84elfLArVOAF4f2HDYMyMrz
	 SoGwritfWFfYqOiklNg/NRFoajgJiLVA2cAWqXxVsngQZfuSyoAbecN7tBC7bCM+3Keyq
	 1PKt7snGnc/F2kHfVuOCE3C9rMdm2JCN7DcZMYSmAc2vvnV8jcvjl1icx3995TiR0wZBV
	 G3/UMHx0lw6NrvdfF2FF4Gnppm8Urw6JD/yieFJyaDY/Mzy9hZPS5Sf1imUU66xuTQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wP6I4or3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE99606A31A;
	Mon, 21 Dec 2026 16:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wP6I4or3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BBF81F000D9;
	Mon, 21 Dec 2026 16:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869475;
	bh=yiDobKfeCn7Z9siPNPWupeu4v0v0UfG4pqOTgy6YA28=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wP6I4or3TmjrzldHoSb+3JOdql+GHHP57W8OYoqvUirH74SMyn0nRI9X42K76lQOs
	 hcDiHbJkBhMKh0/oMRvGM4t6Y0KuILfol1V3bUUjWeJ6nB4YTtMaYwIbNGbEdRi0Pl
	 WKe16uqpjuBY7/3cgUvcKoz9howlB3wBuSBXm9E0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Cen Zhang (Microsoft)" <cenzhang@linux.microsoft.com>,
	Weiming Shi <bestswngs@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 051/336] net/sched: fix rate estimator use-after-free when clearing NOLOCK
Date: Mon, 21 Dec 2026 16:49:52 +0100
Message-ID: <20261221155104.512862089@linuxfoundation.org>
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

From: Weiming Shi <bestswngs@gmail.com>

commit 870e839194aea76533bed416cefc83355aaa0d39 upstream.

qdisc_create() sets up the TCA_RATE estimator before qdisc_graft() runs.
When a lockless qdisc with per-CPU stats (such as pfifo_fast) is
attached under a locked classful parent, gen_new_estimator() saves
sch->cpu_bstats in est->cpu_bstats and arms est->timer, after which
qdisc_graft() calls qdisc_clear_nolock() and frees sch->cpu_bstats.

Creating the dangling estimator needs CAP_NET_ADMIN in a user/network
namespace:

  tc qdisc add dev lo root handle 1: prio
  tc qdisc add dev lo parent 1:1 estimator 250msec 500msec pfifo_fast

est_timer() then reads the freed per-CPU stats on every tick. Because
per-CPU memory is not KASAN-instrumented, those reads stay silent until
a freed dynamic per-CPU chunk is reclaimed and unmapped, at which point
est_timer() faults in softirq context:

  BUG: unable to handle page fault for address: ffffe8ffffa5dbc0
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:gnet_stats_add_basic (net/core/gen_stats.c:139 net/core/gen_stats.c:160)
  Call Trace:
   <IRQ>
   est_fetch_counters (net/core/gen_estimator.c:69)
   est_timer (net/core/gen_estimator.c:83)
   call_timer_fn (kernel/time/timer.c:1749)
   __run_timers (kernel/time/timer.c:1800 kernel/time/timer.c:2375)
   run_timer_softirq (kernel/time/timer.c:2387)
   handle_softirqs (kernel/softirq.c:669)
   __irq_exit_rcu (kernel/softirq.c:786)
   sysvec_apic_timer_interrupt (arch/x86/kernel/apic/apic.c:1062)
   </IRQ>
  Kernel panic - not syncing: Fatal exception in interrupt

Pass the parent qdisc to qdisc_create() and clear NOLOCK right after
qdisc_alloc(), so gen_new_estimator() sees sch->cpu_bstats as NULL and
falls back to &sch->bstats. Keep the check in qdisc_graft() for stable
trees predating commit bc50835e83f6 ("net: sched: Disallow replacing of
child qdisc from one parent to another").

Found with an LLM-assisted code review (also reported earlier by Cen
Zhang) and reproduced in QEMU on an unmodified kernel. Tested with the
reproducer in QEMU; tdc selftests were not run.

Fixes: 8a53e616de29 ("net: sched: when clearing NOLOCK, clear TCQ_F_CPUSTATS, too")
Reported-by: Cen Zhang (Microsoft) <cenzhang@linux.microsoft.com>
Link: https://lore.kernel.org/netdev/20261030030453.31928-1-cenzhang@linux.microsoft.com/
Cc: stable@vger.kernel.org
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Link: https://patch.msgid.link/20261208171230.2285426-2-bestswngs@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sched/sch_api.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -1269,7 +1269,7 @@ static int qdisc_block_indexes_set(struc
 
 static struct Qdisc *qdisc_create(struct net_device *dev,
 				  struct netdev_queue *dev_queue,
-				  u32 parent, u32 handle,
+				  struct Qdisc *p, u32 parent, u32 handle,
 				  struct nlattr **tca, int *errp,
 				  struct netlink_ext_ack *extack)
 {
@@ -1293,6 +1293,8 @@ static struct Qdisc *qdisc_create(struct
 	}
 
 	sch->parent = parent;
+	if (p && (sch->flags & TCQ_F_NOLOCK) && !(p->flags & TCQ_F_NOLOCK))
+		qdisc_clear_nolock(sch);
 
 	if (handle == TC_H_INGRESS) {
 		if (!(sch->flags & TCQ_F_INGRESS)) {
@@ -1759,7 +1761,7 @@ create_n_graft:
 create_n_graft2:
 	if (clid == TC_H_INGRESS) {
 		if (dev_ingress_queue(dev)) {
-			q = qdisc_create(dev, dev_ingress_queue(dev),
+			q = qdisc_create(dev, dev_ingress_queue(dev), NULL,
 					 tcm->tcm_parent, tcm->tcm_parent,
 					 tca, &err, extack);
 		} else {
@@ -1776,7 +1778,7 @@ create_n_graft2:
 		else
 			dev_queue = netdev_get_tx_queue(dev, 0);
 
-		q = qdisc_create(dev, dev_queue,
+		q = qdisc_create(dev, dev_queue, p,
 				 tcm->tcm_parent, tcm->tcm_handle,
 				 tca, &err, extack);
 	}


