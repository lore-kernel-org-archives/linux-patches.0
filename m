Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910845;
	b=azLjtb273XVOVez99jRvkqcgROF09EgCskerrZE8I7pWtdc0BdRZmnFowCyn85OnNfc5
	 7ciGhAr9OfXb/TW8W75DUHAIfl5aqdDmaNuifQocIHWvCf8d14OFovXO3cv7i3f0NvhQK
	 5PjNZEHzr6NoiO//0jt6SymXU8rB4Yye8EZSrEB95erwC16gdf1AQOl4oGLHPNNAUR7KN
	 HaE3DQxKDYQPF2Ofino7r5V+NO2U5K7tQBwMEJPkU9JJ2xGhJ4CIx48ncxgNn4qjU/G+3
	 TNTTh1JFCYPHibD274K9y9ARzmELImchVf2kWRC4NS52NEHyELxcr3AvyQkIXMrIFmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PT9PcyaMDmZO/miUnOrEh6kUEoQt9rpPjg8hfTzjT3c=;
	b=Mg2sn5UWmLOAcRcVyhevEBu32O4qNs2cmz2EXsFYn+GOmYJy+HFZULcPkSRAiVpeBceD
	 0kASpBs7HmFnHgfoZHi0zwok/T8hPXUlOW6z4woswDekDloUIVcgdte3JdfO30DxZ13lV
	 SFYLyi/Tli4z+5JZshtP/eN9JIpbVMpXKnSRmZE62Ecvq00STicxKweBaJZAC4XX1SkbW
	 K03kO/9aVh4YW8PpMKmTh9miu3FvHcCNPz448jVR+yvm309YiKg7zJOaMstMuqK5Ts9ou
	 F2mWolHUdJ4i0UWZ5665WaESFJ/0tw820dv+WMNrGMOsB250NyFRc5u8x8qokAF0aSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L4x05zAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDC5606A325;
	Thu, 10 Dec 2026 13:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L4x05zAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5AFF1F00A04;
	Thu, 10 Dec 2026 13:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910845;
	bh=PT9PcyaMDmZO/miUnOrEh6kUEoQt9rpPjg8hfTzjT3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L4x05zAUR1Fnx+qleC9tzSapgag2fZNk5du+8Da0i5SzJ9d87TD2tikKp7uzjS6Rr
	 3fsgvbq9B9Sr4X2rt1BSCGpi6fxY5HJIvmJzLJEdrldXvrinN96Wf75IVE/iquftlA
	 Q3oarl04qnlpF2W0pJD8cqRpHPIuJBNaDIFN4zpY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 258/509] net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
Date: Thu, 10 Dec 2026 14:36:45 +0100
Message-ID: <20261210134030.209894260@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 5982847df8f85..a5e2a83efb679 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -547,10 +547,12 @@ static void fq_pie_reset(struct Qdisc *sch)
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



