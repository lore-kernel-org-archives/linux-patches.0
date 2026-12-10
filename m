Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916113;
	b=jZQz6cKFM4MUHgv5xFXK8tsAPsc+g0zSfUr0EWF9JWU2cj0fPM1zkx7/oIgH4F6hVJnl
	 e8qq9Usu56PLCH0vM/K3UFWxZtbHGjM/nFK+VIBI6qjxepTIkByQfr/wMc7k56/WL2j4a
	 Dv5YvezOymGyV3ArDlLvr0ottm9bYj6OVJ06jdSNRoRjzVK1PgfTS+MTdATN8NtMnzjIK
	 PjgUOJUL0uRm+aePgMX5WD+JQfam0/gz0GmtSENbguSZkjPPr9XRb4dbSxuUL2dTGH5zY
	 ODVuXV1Kq7NAZ+f8Fa8a3+mV82BfLcjg+bPXmsHH2tNOXmOGU+NJ4ihwyIye0g/VTCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FibnYexDMdEqH7eRCWw+nxsxyiDpKRvb5cEz0J2jI0=;
	b=AP3mFqSIalVwgcQpZ45Xu2Snm2qTL09KXb+t7yNBC1suywEBxpkkQheNGzC496WFyDYW
	 oMF6tn1tQSL+C6Jow81ACOPJ/wEMzGSfqmwYfqD2ljKGc9zlEr/t4JANJOygyffasqAFT
	 0aDKUu0gkNSaavTGwul0j/x/JqN2pTZb+T1wJwYmQ4HZSbhXmzcQHej1bAj+I7V9ITjiI
	 mrRBNlGe3wnaDZgNYK9Y3OKHqt/qb5H9DB7OPOv4dkNsiy6w/FnD4dUllVATRbyJmmHCU
	 hODyfN1Lv+GlbER3N1DQG4Lkav1pNQZeRTp6UpHJFK4oX8eFX8dwlozOS3HaoXFAmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l+Tg30LT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420D1606A327;
	Thu, 10 Dec 2026 15:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l+Tg30LT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97AE41F00936;
	Thu, 10 Dec 2026 15:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916113;
	bh=9FibnYexDMdEqH7eRCWw+nxsxyiDpKRvb5cEz0J2jI0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l+Tg30LTdlHkQGLdJSrAttN1br64v2O0EvjtmjvUUVwwwfHomm4fckv9YkJ6vTvaG
	 33ZqSQ5O4i2iBwLRm3TwYuczXw6/LAbfyShHnzJ2PKTK7y/FgSjZSvy6kgLoyCNQmD
	 OJjs/vuZO2SOUAHrOrpe67otOiLdL1pzy5KKgSKA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 228/502] tcp: fix spurious RST when SYN_RECV race is lost
Date: Thu, 10 Dec 2026 14:36:16 +0100
Message-ID: <20261210134029.261796290@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

[ Upstream commit 7e11cfaed2bd4eb2784b2ac43a9d054db64e9bdb ]

When the last ACK of 3WHS and the first data packet are processed on
different cpus, both can find the same req. The winner creates the
child and adds it to the accept queue. If this makes the accept queue
full, syn_recv_sock() fails for the loser and tcp_check_req() sends a
RST when tcp_abort_on_overflow is set. Only after that it finds the
req was stolen, and the packet is fed to the child.

The client gets a RST for a connection the server has accepted, and
the server application can even read the data.

Drop the req first, and do not send the RST if another cpu already
took it.

Fixes: 079096f103fa ("tcp/dccp: install syn_recv requests into ehash table")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261125124653.289409-1-jiayuan.chen@linux.dev
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_minisocks.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index d1e71a60eeb09..d850fc61e695f 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -846,6 +846,13 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 	}
 
 embryonic_reset:
+	if (!fastopen) {
+		if (!inet_csk_reqsk_queue_drop(req->rsk_listener, req)) {
+			*req_stolen = true;
+			return NULL;
+		}
+		__NET_INC_STATS(sock_net(sk), LINUX_MIB_EMBRYONICRSTS);
+	}
 	if (!(flg & TCP_FLAG_RST)) {
 		/* Received a bad SYN pkt - for TFO We try not to reset
 		 * the local connection unless it's really necessary to
@@ -857,13 +864,6 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 		reqsk_fastopen_remove(sk, req, true);
 		tcp_reset(sk, skb);
 	}
-	if (!fastopen) {
-		bool unlinked = inet_csk_reqsk_queue_drop(req->rsk_listener, req);
-
-		if (unlinked)
-			__NET_INC_STATS(sock_net(sk), LINUX_MIB_EMBRYONICRSTS);
-		*req_stolen = !unlinked;
-	}
 	return NULL;
 }
 EXPORT_SYMBOL(tcp_check_req);
-- 
2.53.0



