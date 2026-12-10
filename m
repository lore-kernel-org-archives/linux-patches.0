Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912396;
	b=QL+u1pG2I1kX1MY7eibEojpXWRuruE9Gi2efxgnBRD1tg0qoYQVJLXeqQodkIgbCqy4l
	 eXKp/aYZWs27pCBsWLlGRQHEflAt4PMhTN6V7awYyeN3y3hpRM1ZQn+rb1jOWWi5JPSis
	 SJMWFCoOQlG/cI+Rq57hIclmf7Nv1ZL121mi+SEZb5eTTndOURJL/nbPlAvWq8yqmAHlo
	 N5yec4vikxdJkDHOKrFcSzuciccKc4rWCtPxd/YdQpwVnGV2tPHdqPoSC2ALaAfA+d761
	 2ThvIeAO3Jtr0R6fhZ83uSHUAy1qSs+BM8bPS837j7q75vQKPsRKVjZKkajG6sYMlTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yM51pepH3I0kcilkxszk4pJIk0AQxfcCBaldO7uPqzU=;
	b=MyY7z8xbz149RdGErSRDKGTIacc2+lMrZ4qt0I8QdaS0CGf3rjloKrvdpIMKoPEUXUA6
	 iAksTTBYZFd8ZRnIuJIG0cXljnkvq9eL6OiJfrz/z6v9z6fWfltq91r3W/CfQYQ5Na6Io
	 hUunX/afaxIWLkubS9vsWQyrG/SWw1p42lK3y1LPDr9+e9yzUqmNJfJeUx69zYZ1/Z19I
	 zVBW9diaGuTR9oRZ4jwPJfbWbI/daXLMnw29x3cvglJBr47g45XHAS+y4bIbAg6vd5dKo
	 GQWtFqovbb3bbYN4fJB9a09WFugVUSkGoQb1aMerqvvXqsNFbHpmrSEjF0U+Bf7WCSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1XL06Ul4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BE6606A31D;
	Thu, 10 Dec 2026 14:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1XL06Ul4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7941F0092B;
	Thu, 10 Dec 2026 14:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912396;
	bh=yM51pepH3I0kcilkxszk4pJIk0AQxfcCBaldO7uPqzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1XL06Ul4RUNsAmZAmlL+YKsLyCQYUHyPFOZLq2+3sp3Z5n37HR1dJ+dfpo+lag+tb
	 78XVM8uaJerS78Mp0yTfCb22dSKy1EubL+nzHJ76oBPhh9zZt54IrtoBwukBB6qdMI
	 TgpGHQlxCdU+KTLxA8+kpPuT00jB7Ed3eTrKiOog=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 298/588] tcp: fix spurious RST when SYN_RECV race is lost
Date: Thu, 10 Dec 2026 14:36:10 +0100
Message-ID: <20261210134039.702905109@linuxfoundation.org>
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
index accd276830e2e..02246a2b8c23f 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -968,6 +968,13 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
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
@@ -979,13 +986,6 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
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
 EXPORT_IPV6_MOD(tcp_check_req);
-- 
2.53.0



