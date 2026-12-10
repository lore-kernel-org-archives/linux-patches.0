Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910918;
	b=pnS+FAc/5nW9ZccK/+HGjvkL66gi97s1PYqUixlFf/j5zsFdLhdSg0LG6I41dIL6G2ik
	 YoXFFEm4Hp2GrKYJWOnq4zoVCPh9Zy0mMhcDcY1ENVfrZ2KHK6EdCoK9DVMADwtrB9SM9
	 udMo4c6EDoKkaAWChXPbfCbuI8JUr8SHjmGqdFIoz4Ntkj4Cy372rCmCel7VLUM3JgcnX
	 Am1ZzgJ4VbZuZijEnwqsB0D2VS+yNkJ4+MNXGZDMk5gPxAsDhxmxj0jfelAjTMrzmg+6Y
	 4tJ4W9NG0Ru+8nTMIzwwcyfzjvGN8yVOaDtQ4FFPVohY6H1djHUjsQdW51O+1D51nCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eKyzYUEZBKiQhKFOZ9Az6jMXoXbaMxsHam67C/WPlIE=;
	b=RVcHVlilHoIYlKiFAJpwW/dpfLQ+T8GinbqndvnFURrZNsLl6qjQijYf0NrOUqg+xkF8
	 o95u49pG6gGzKAnBkINtFUDrA87QdM8g2eZ99dkvBDauqeQqvp6klnn8c3/y6cz/0lRt+
	 eBOQ4rnl/XBRjEKddL/u6ydJ47/Xu1rdLXwN+q7wT3YKrsfvVhEUEhz7w+BkI3FXtb5Tc
	 ttIVFbb0ii4kQQO1Wc0LlbSNVXGnegZX3JKRbeCSNq7XK/KQMFi6Q5phqkpbDrtoGZaMZ
	 jty4sqH8CKCfSVd/bJXkB4eEb298ScZ7UMuW1pFGgaAfg/sv9uKRnqM56jSEnndJX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=byI9RoPd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64535606A31A;
	Thu, 10 Dec 2026 13:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=byI9RoPd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B493C1F0092B;
	Thu, 10 Dec 2026 13:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910918;
	bh=eKyzYUEZBKiQhKFOZ9Az6jMXoXbaMxsHam67C/WPlIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=byI9RoPdosHiXiRQ5YGwAbkgdQA5zByaQ6vUpLXpeq4dLcQpBFhyR6Ohnxw1L71QF
	 5SBE2hZWTaA/FImyPqywyrC/w7l3nrbWNPOfLJHQqgI97i5ow+EdH27zlZckAPOmCz
	 Fnt8yEht9sfAM27B9FtNQmm2Uagdcrn1MFNmHReg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 244/509] net/sched: sch_cake: use rcu_dereference_bh() in the cake_mq sync loop
Date: Thu, 10 Dec 2026 14:36:31 +0100
Message-ID: <20261210134029.836986056@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 8c9f86c2f55f9e33ba71abd9d73e84b88d2a1c00 ]

cake_dequeue() reads the other cake_mq sub-qdiscs with rcu_dereference(),
but it runs from __qdisc_run() under rcu_read_lock_bh() or in softirq
context, not under rcu_read_lock(), so lockdep warns:

  WARNING: suspicious RCU usage
  net/sched/sch_cake.c:2039 suspicious rcu_dereference_check() usage!
  2 locks held by test/114:
   #0: ffffffff88b2ca80 (rcu_read_lock_bh){....}-{1:3}, at: __dev_queue_xmit (net/core/dev.c:5014)
   #1: ff11000013ec8170 (&sch->root_lock_key){+...}-{3:3}, at: __dev_queue_xmit (net/core/dev.c:5058)
  Call Trace:
   cake_dequeue (net/sched/sch_cake.c:2039)
   __qdisc_run (net/sched/sch_generic.c:359)
   __dev_queue_xmit (net/core/dev.c:4502)
   packet_sendmsg (net/packet/af_packet.c:3157)

A BH-disabled section is an RCU read-side critical section, so only the
annotation is wrong. Use rcu_dereference_bh(), as cake_classify() does
for the filter list.

Fixes: 1bddd758bac2 ("net/sched: sch_cake: share shaper state across sub-instances of cake_mq")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Link: https://patch.msgid.link/179549599115.54577.5943710312861930188@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sched/sch_cake.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index dc93267029e70..bc26afdd9be2d 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -2028,7 +2028,9 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 		unsigned int ntx;
 
 		for (ntx = 0; ntx < dev->num_tx_queues; ntx++) {
-			other_sch = rcu_dereference(netdev_get_tx_queue(dev, ntx)->qdisc_sleeping);
+			struct netdev_queue *txq = netdev_get_tx_queue(dev, ntx);
+
+			other_sch = rcu_dereference_bh(txq->qdisc_sleeping);
 			other_priv = qdisc_priv(other_sch);
 
 			if (other_priv == q)
-- 
2.53.0



