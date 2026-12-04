Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383684;
	b=jEA+uVbcfi9tn+w0WWC6Ry1w28mtiKZ+bwySEacONmbHdVY4tBmISWmoEwGo2CjMrKpb
	 PbupKoiD1mDTH9f9hVU2PCI+54WMV6ttY1zfeP96lmaAubk9COowFkX9Al31Yyd9lIWbJ
	 ugFOl7fzarhdKbQaMOkTQ9cpLkC/6JqAQZbr9XdvkJ3TX4L+FrytoxVA0lB8rXkuSmKjk
	 SVOBXCUgJ9R9oXqqX/shZNbNP2ke/11KKrtnFGge9fo/pDjgtRx68pd58TcJD4USs/PoT
	 Oy6kkpoQfYBgOrF3kx5oYaVDX0/t+/CJyPubqH6kvse7CEVkV+fTHiwZJz0fThkA+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YygnE6hgkHj2JBlJKdmmgv2lnBPGJaXelid0m/HIWrs=;
	b=YLA/9zGG7+HiI2NkU28rt9LJIJmNlEf0gkzKGvqw1YP5jq185QPxTVAW+zpmO0VRbe/0
	 1MDAa5rgyxB3YRgK3eziIRM+zSflLQLmPQfFtsYy+ILjI8FjC0SuxDGm+w++a88Y9DMUk
	 PlgT2zPr+cY+EBUzxFti4ANNrKWhWT7pgRfqipaBN6SBGtiDTR5/IA8Y/qnBylY1EMAyE
	 H3TSy2EsKFhbShWl685TbW5l/6kpjIxWKVpn8NB2dovDpDj5jWdqp+thYfTSblTrGK5mB
	 +3tOJ2la/8ggeNO0HE36F4ZCpLrJfRS03MhXo8imeunOl7b9WCwCn1hC1WjT6UC/X3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yhoJJpmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E72606A322;
	Fri,  4 Dec 2026 11:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yhoJJpmK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 493E21F0092C;
	Fri,  4 Dec 2026 11:28:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383683;
	bh=YygnE6hgkHj2JBlJKdmmgv2lnBPGJaXelid0m/HIWrs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yhoJJpmKCoX70Pcglbz1pGS/lJ6569rOwarLPybRoIjwrdZlMmhn5favr2vAYoecQ
	 AVjcpLlSFISQ+pMurx6jT+zTsGcGvhQ+iyz9AkZFgF110x8d88qgvTja+umlxXg61N
	 RY3Ls/q+5v1unGFQBheK0kp3xmo23ROc3hyRdCyM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 286/555] ipv4: fix conntrack defrag forwarding after ip_frag_reinit()
Date: Fri,  4 Dec 2026 19:05:29 +0900
Message-ID: <20261204100620.009422942@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 648e80c1f8df3..62c8bcbce628c 100644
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



