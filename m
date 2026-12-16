Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442746;
	b=H79JzH7ki2AgI0BW23xrXFyatVZWbrI74XHWfC+L3H2eRE4McnZ18vtewWapheqUei3T
	 tuLM8seIpPpLivOis0X6MDZNY455q2T0Q6SMM7yYLaSNBdJz0ZvynZwCidEdfapwy/Eis
	 wbzknuWOO8YZaS6ir5ycftaKheoAKshT3ZZfvZqqt2l2aQaV41pfvLWKK6NgGWjaqtgNo
	 j1DB+d0nLqVmH9MSNNa3W09GtZwH0Xy7HKCVv6Ae3ZszfqKHZ2o499CIjM/HFaRJa8U5p
	 fWnNPVT1BnfbpUtDrdFKFequlGhwVzEUfpjB8fqs2ism6ssHOx139REEtimbEx6v2Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UJN2Fium/UPbRGPQTqU2HSCGezgsy2/yUlosHtei33s=;
	b=yx0vCc2GH+x34kzg+3WrV4MpFwg4GJtzZRgLai/eB9WsGvE0vECVJDHczd0pNQswlg5t
	 U92sQJCk55b751e1a14ijK7KUmiMzlq5FkSvrugpZo2uqPPZLKZCpkPUE3dxKi3eHOujd
	 fE6zKtWsZLV2tuKYhUbzF/NDCWUMA5/z7mp3jgN5iVysmFkNkgHLU+qomHiNd2zhDNYNV
	 ez+1g/QEWd1vKVSUlXVK6FFK2Z5KAxxbskO/QpoqC6YoAdqyHS6JKtqi1zAHrshOT1t1c
	 pjQn+OD4JAdJvmfO2i/4yWJ7ERltRNaY8zF/NL67OeFKHrKlBjtrQakY2f8T8B44m1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rUnxn6sr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7952B606A31D;
	Wed, 16 Dec 2026 17:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rUnxn6sr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D042C1F00936;
	Wed, 16 Dec 2026 17:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442746;
	bh=UJN2Fium/UPbRGPQTqU2HSCGezgsy2/yUlosHtei33s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rUnxn6srbsJf06oVgQTRaoZCoRwycZaAiSGQbcUwgAD6bdx0oY99gQ1G2gU1yXF6w
	 mCa57iuruH/mixEtRvowQpB9sRv/TdjKTy5muOStpKXjMSHMMqpl/Iqq7lyORif8G7
	 GVCgxx+gj1gDG7DKJXS8yR+JVkOnE6nT6JvWfAng=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 145/631] fou: unclone skb before changing the outer header on receive
Date: Wed, 16 Dec 2026 15:45:21 +0100
Message-ID: <20261216145257.989206070@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

[ Upstream commit 89ca1693647dd3118c4185a02044ec913a3e890b ]

fou_recv_pull() and gue_udp_recv() shrink the outer IPv4 tot_len or IPv6
payload_len in place. If the skb is a clone (e.g. AF_PACKET or tc mirred
holds a copy), that copy sees a wrong outer length.

Call skb_unclone() first, as xfrm{4,6}_udp_encap_rcv() do, and reload
guehdr afterwards in gue_udp_recv().

Found by code review. Tested in a KVM guest with FOU and GUE over IPv4
and IPv6 while an AF_PACKET socket holds the received frames: the outer
length it reads is no longer modified.

Fixes: 23461551c006 ("fou: Support for foo-over-udp RX path")
Fixes: 37dd0247797b ("gue: Receive side for Generic UDP Encapsulation")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261203100311.50445-1-yanhaishuang@cmss.chinamobile.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/fou_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/ipv4/fou_core.c b/net/ipv4/fou_core.c
index d9ca9c1f24a37..db3a3bee72026 100644
--- a/net/ipv4/fou_core.c
+++ b/net/ipv4/fou_core.c
@@ -55,6 +55,9 @@ static inline struct fou *fou_from_sock(struct sock *sk)
 
 static int fou_recv_pull(struct sk_buff *skb, struct fou *fou, size_t len)
 {
+	if (skb_unclone(skb, GFP_ATOMIC))
+		return -ENOMEM;
+
 	/* Remove 'len' bytes from the packet (UDP header and
 	 * FOU header if present).
 	 */
@@ -177,6 +180,12 @@ static int gue_udp_recv(struct sock *sk, struct sk_buff *skb)
 	if (validate_gue_flags(guehdr, optlen))
 		goto drop;
 
+	if (skb_unclone(skb, GFP_ATOMIC))
+		goto drop;
+
+	/* guehdr may change after unclone */
+	guehdr = (struct guehdr *)&udp_hdr(skb)[1];
+
 	hdrlen = sizeof(struct guehdr) + optlen;
 
 	if (fou->family == AF_INET)
-- 
2.53.0



