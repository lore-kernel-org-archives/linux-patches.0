Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386440;
	b=HFUF06GFXX9Vvp+b/Gs/4u9wUYXHiadI6u/c6t01/rsb0Kck9enXnJ5obeGCwD+BdC03
	 TINHInzzlPwG5prcYfz/D2jd0Dcm3qSpnqk6i/aGxf/O0CinBRmsBsVe4rptrRDKMh1fs
	 DT7/AZBfMc+yB5EsO/MiZ5Q7z/CpNdkUHoCZ9unrhXtHwRBhFIQPKGOD3lNtTXT9fKQTg
	 QbXbWp5DVFHWfWzu4bibTa1uKf/+Mla8JnU/2AbVMg2gjrG6++W99SvuIHNfUMnisSoXC
	 zDYDeX9m2jMBgasxkkWootJfgkjZWv22PgGcvxm4SETfQt71dcK2pvEW2rRzBjb7IEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=soYzEtKBzW7JtX3+ntTPckmxwOFL2DJ8JzX7pzpmKFw=;
	b=k+T0RB5kcekgn/uy+kBteQGSuSVQP/Nr3CuHcNXNe95nEJiX276OLLwn5d1d182S4kSS
	 TRtuQNt0n7tvBf5dNzBdzs9xTRjr8BVdAyZz4DGafd2sheW3oGZGZW1Qm6X0/wYqUVzGg
	 /y7Zd/JqAHIIFPd3e+wuLm/3AZEfCrAqOvAiwsgg7lFoHQ37kFJlLJo0L/aaWfZ+aSEdD
	 qZNR/YurffsO7ZF1f28nNz73xtPsx3IAVlPefRIYATqbmnzj4mtb7f198FVI6ICot6Ens
	 acedSLQElyzGs8TtZUokEYx/HzjDIVr8wbWysOsGVF4yIBdSybyF+v7md1bzw2ZdNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MIMeiGvW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440B9606A322;
	Fri,  4 Dec 2026 12:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MIMeiGvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB961F000C2;
	Fri,  4 Dec 2026 12:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386440;
	bh=soYzEtKBzW7JtX3+ntTPckmxwOFL2DJ8JzX7pzpmKFw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MIMeiGvWz6D29aVbA6CvGZgtX87NULR9efJi2Vl5Fjg1ZLOImQV0tPx4ZsiR12hu5
	 HMwVWMzLYe3jcqpRBxC+nDrkj5Y3xXwe7vlSC+7fIjPcSP0BxwAd7r08p7lu6OwHJt
	 6LFIV+y3PX8fF00Yjh2Q7ITJo1neyzDh4s2YS/L4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0963/1167] ipv4: fix conntrack defrag forwarding after ip_frag_reinit()
Date: Fri,  4 Dec 2026 19:06:30 +0900
Message-ID: <20261204100727.277247215@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit 3ab5aae0eb60079d17378af5aab0db84ba946e0e ]

q.max_size and max_df_size are used by ip_frag_reasm() to set
IPCB(skb)->frag_max_size and the DF bit of the reassembled packet.

ip_frag_reinit() reuses the queue for a new datagram but does not
reset them, so the new datagram inherits them from the old one.

On a router with conntrack defrag, if the largest fragment of the old
datagram had DF set and was larger than the egress MTU, a new datagram
without DF gets DF set after reassembly and is rejected with
ICMP_FRAG_NEEDED, even though all its fragments fit.

Reset both fields.

Fixes: 5f2d04f1f9b5 ("ipv4: fix path MTU discovery with connection tracking")
Fixes: d6b915e29f4a ("ip_fragment: don't forward defragmented DF packet")
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261120094700.46500-1-jiayuan.chen@linux.dev
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/ip_fragment.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/ip_fragment.c b/net/ipv4/ip_fragment.c
index e9f3dd9880d0f..8c2a57ae65369 100644
--- a/net/ipv4/ip_fragment.c
+++ b/net/ipv4/ip_fragment.c
@@ -251,6 +251,8 @@ static int ip_frag_reinit(struct ipq *qp)
 	qp->q.flags = 0;
 	qp->q.len = 0;
 	qp->q.meat = 0;
+	qp->q.max_size = 0;
+	qp->max_df_size = 0;
 	qp->iif = 0;
 	qp->ecn = 0;
 
-- 
2.53.0



