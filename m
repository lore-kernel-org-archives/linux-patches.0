Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444527;
	b=hiDmU1Wo9sgl13e6+zzbjcX2MUAvccYf2BVERCtGZgelpCGmX2B7voqEWlB/HDOVzgXR
	 cvSmRGudJq4bSGQcnGO99czsP0crMxRoRBzpHZ8k08xYh0WZ/Bba3vYG5+6LZrWkgHwy2
	 GOec91iUMYytXpgA1DPZrXax6WSihf9KWsFh/taM8vafRQuINmGt/HRnCPaVsU4Q87sfl
	 cPCfhgySulACsy08h/FsC9AHgyUo6NZ2DpQpkpYREmgIuJ+pSDnsS2fyTsv8yvOmGfxfb
	 mn1Xwo8WZGz1GMMPQsDPVV1L4KhbAAoH9SBNF0oM+oyoD4MbhyE0TvNwTSbwOZzZLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r3BCFwMIcTwnd18g8t8Hhp28OB/m2k1KeyI36Nf/59I=;
	b=v0OQdr1KE8OziBmUvjjrqP0Piojw3Iz0b9FH96J8VfCtXyb3MgoTqDbqJMHElA1PqXVa
	 U6Da80cl23trCKDzEKGiRXdRqqSlrmjFQT5w92tLwuMCbDTr+wTNPX+SGdshIOzipmPtb
	 k/sZ6acTHHtQgE6aPplAZBgfMWtaFbKJvV3cjjrc1sRXPcV5CUSU8U0zcSaZpsPgvgULm
	 2jzjQFbmDleXnETrBZyejDkQ8VjKGoclGMhrj4QGcjY1ZNTbz2PaCq7YdQAVAGFSmuk8l
	 xjTcYphsQXSMRvvmZyo3R16jhHv74myUGJmZOHiy5AY6kjzfSdKXhU+94RyC+VtUbAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zgzHpTZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DE8606A682;
	Wed, 16 Dec 2026 18:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zgzHpTZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6610C1F00936;
	Wed, 16 Dec 2026 18:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444527;
	bh=r3BCFwMIcTwnd18g8t8Hhp28OB/m2k1KeyI36Nf/59I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zgzHpTZnHQPSbf2JuABcLM3MVJjzyYlSsa4n4EqLOmDnFCKS7MguGRnIeE/5Cj+i8
	 qiRNPNjK/oFPLZXxYgn7kOhalGvjUtb4K89BE1FI4Yi1uZbPK3XPQsxNLFOfYXklvt
	 LowCXCn6VgH0jkXUXxSfGQ/9bAYwk8LNZUaNSlZ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 140/540] fou: unclone skb before changing the outer header on receive
Date: Wed, 16 Dec 2026 15:46:37 +0100
Message-ID: <20261216145250.071100507@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index 0558c5b886b8b..deef124dd7a31 100644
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



