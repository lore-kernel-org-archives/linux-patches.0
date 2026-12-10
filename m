Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917215;
	b=QmIRhoOZ43m8uxA2FxFWL31psmEbc8b4c7FegWuDR5rT5IU9vCf6gwI7TKroeLKYSKfS
	 OKBoQ3vCLwTWsbmrrPirNQ9jjG2a1vdI9fu8N62JbAA2xDXu3jH7VrL0RmtkJf+N4Hqll
	 l3eZmQDuqAFrKIpOmACyW2PF2ie98MkedXrWb7mmzhLSLp+fhYPDBB7Z3WNP13naVwdgn
	 3nriDxPcgybizFHsbixvhmyCpJi3WafYOwVEmZYBZbu1muMPfAeHi0pD2WSA8WAVN2qfC
	 HSc27hv50wpzZUZ4v9iZS5+ivCgsr0eNDN6yVaB6rjZGQ1YGc2UWPrttK74HquD/xpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ktf18ajllbbRowLndITQFM04CI6gYry+zDjBC1EMaJ8=;
	b=0drcPm2fCzW6CZbxbGTjF3fnFWHNoh61RMjT6+Y47/FxgVw2zSq7pkWGfkQWLkxCpI4g
	 y7kK1/ZA7SMi4fCj3RDmHo+EzowuZFPWROxt5h9gBt1RpofyfKFhgB4vZjZlbmLlGpV/R
	 569u7I2Z6Ks9YHijBUphlDVcaPFYKPLVUT917vTmErwo9ecdfPJqgVQ64uqu08cZdc8ew
	 K2IXHtKBjyqsNSborzQsroXbwbbdp5VK9VJKkERSaOLs/+903rcHFjpx/PA7azAQ0Abc4
	 6tWTQvSaNAIVOsnoA+G7bRcE+dIOMVX66yZnCubwXAJNYg3VxF6tezzYJTRAxM2HsbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OMqISiZw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361F460A2607;
	Thu, 10 Dec 2026 15:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OMqISiZw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BD961F00A11;
	Thu, 10 Dec 2026 15:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917215;
	bh=Ktf18ajllbbRowLndITQFM04CI6gYry+zDjBC1EMaJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OMqISiZwV20QwRpThzy8A2Kw+SpB/vVkg/yDRQG1kciXeBNBWcvkrAY4Tv61/OLyZ
	 Xd7CkOaaLuxIdJg4YPhYQBWXlGiHBX633syjd+YjECbE5mcEJNyxhJMcIg1lazfzmo
	 tKCz/bK3eAeAgx8bzhvt+GqJ1DJWrfPBxWVto7cM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 152/443] net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
Date: Thu, 10 Dec 2026 14:35:55 +0100
Message-ID: <20261210134024.098529186@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 911e929f07d35d4ec1727256c6b8b5ddeaf74a86 ]

fq_pie_reset() frees all queued packets but does not update
q->memory_usage, which is only decremented in fq_pie_qdisc_dequeue().

After each reset of a non-empty qdisc (dev_deactivate(), parent purge),
the memory_usage reported in tc statistics is too high, and once it
exceeds memory_limit the overmemory counter is incremented for every
enqueued packet.

Clear q->memory_usage like fq_codel_reset() does.

Also clear flow->backlog, as fq_pie_timer() keeps feeding it to
pie_calculate_probability() for flows that no longer hold packets.

Found by code inspection (AI review) while looking at an unrelated
syzbot KCSAN report in fq_pie_reset(), not reproduced.

Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
Cc: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>
Link: https://patch.msgid.link/20261123184602.386372-1-edumazet@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sched/sch_fq_pie.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index 1bf86b65dacfd..56824cc0088e5 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -545,10 +545,12 @@ static void fq_pie_reset(struct Qdisc *sch)
 		/* Removes all packets from flow */
 		rtnl_kfree_skbs(flow->head, flow->tail);
 		flow->head = NULL;
+		flow->backlog = 0;
 
 		INIT_LIST_HEAD(&flow->flowchain);
 		pie_vars_init(&flow->vars);
 	}
+	q->memory_usage = 0;
 }
 
 static void fq_pie_destroy(struct Qdisc *sch)
-- 
2.53.0



