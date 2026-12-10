Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912209;
	b=nKw6ObNUor4pOwB9VTec+5tj3JhqnRTmMDK5zfaXSjzlGajX8qw9fMsS8RYlEdFw6lzz
	 wR2iYDplyh2nEjatQ7mijVUvUlMiuayztig+nyJDOguYLDJForC080OFdwvUUKYIxizeY
	 zewsL6klVLTa3nueeERdSyPiO//Buo7FXB3CBhTCYPAspXbiqZyJ6oOhh2+sR1iImj3c/
	 MkUrFMR7z3O/JBxhU5kStyC+QjCbLh3UuxqcoNk1F1GUN4oSUQFK9RQA3L/MXV22KsDiH
	 fu/P/RPgmJxhTQkoGrgiiBxgI6fcf/EAryxixNfsBInyBf0rw/zdRBuEgvv5fZ9pq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G9SU/FhiWfmCE47fpqxw/pQU5TGeAYDMaJ9W73bCoSU=;
	b=tSvOTfTOtEPz3U+NKJx7o840Y4HXL4YqlvZcNTWxaoD/nQu8s2u4yr3/qp1EZdJQ0pDX
	 XTW1ivNxjzdH9lDTIRlG1WnP+1+X1+GhLXQoL89z1WKVLTAj+girPvG+fGv+dSAA5p5YY
	 mTcsOIfzKpFWW+hIWRNN5qiNmPD5MbkdrNCll7TFFQk8mnjSbKkEALwlZWUaIdGgQoszv
	 CnUTOPZv7kmsZCK8HCJW8ELPX6hZ8K+BAMPBKAfRO4n1NG3cg5iys3W0JjL5v3qVxo/nX
	 ZPf37C9/XKNv0v3fRp5e0JcEqoL/lMcL+alzv5RmjhlKs9vQ/QoLWJIK3nacsD+IfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LSLWJTpZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358DC606A31D;
	Thu, 10 Dec 2026 14:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LSLWJTpZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883221F0092B;
	Thu, 10 Dec 2026 14:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912209;
	bh=G9SU/FhiWfmCE47fpqxw/pQU5TGeAYDMaJ9W73bCoSU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LSLWJTpZJgExgyng9SichCR9TL/yQUuE5xnFkCEjqo8jwexPsDLX8Tt5U/Lt4XiGJ
	 WJi6tre//gWtpB/n3mlTXRjhGYnwAiDO41sYOhlY15xt4gbEIcvl5vPWxKKZieUsvt
	 o7O/tqmNSpH/AEnBHz105xi2XXIAOhUBwXR/6CkM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 234/588] net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
Date: Thu, 10 Dec 2026 14:35:06 +0100
Message-ID: <20261210134038.100479032@linuxfoundation.org>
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
index 0d09c7e9f7549..21f87b44043b4 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -548,10 +548,12 @@ static void fq_pie_reset(struct Qdisc *sch)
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



