Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437945;
	b=NbC9n2hhLJ+Lsot1BR9szO4Gm38yBrAD9jqM27IK8XB0tQiPDCTQAOXDnH5iA1qrUGv9
	 wZbCwnFIoM/r3IBxKy2sATqkf82KD9IOwBIxTT4pnnjYyU+aZtM/xG//xddpoJuu95gux
	 0yxiAhbTjGUWTB+WUQNxqag0uR3YUWcpaS+0D1AD9m2D+gulPu3M4ONkvVVoyZ5W80vy1
	 pF16EBF9zzZhphwh+dXXD3LuKZEpq1pZoBFpWARSu4ri7Wuj/S01/I16cOiC3t0Ho/ha5
	 CWUWjToh29Ukb/d15tbcxX1FGvlu8ygV11nsdKFDYfWhX6slv7jS/hEAGQhO3To8nTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WI7mw7ihhFssUHeAXYxZEqGqLSU74kndIhufelanK9U=;
	b=kUJqIJzjo5bdqSfQXPacnCLCM0N7nJPwdjPHZYD9uTpcKatmyW2KIwfmmsSYGWoM/lb1
	 CaRcbuuEeT1NeAv31dvY1rh7Jrgs4X8Dmr5hN7e8HJh/EFA+TlqZ/r8s6+zReMPyUFsRa
	 VwmdUglgjGtfYHp7zRs3kwxqqPuab6eH/o+6HdlrSXJYnRC9apeVsVxHvRita24GPmEGT
	 HQwZJ4iYPh24/VEQ6A+AsRt8GGZL5rtzs4UuZsKeQS7BGeX4YtKVbzwyDwYiY1U9IuCt/
	 OhXnzZ1Z9u6dmtMN6vSgd46laqv1FGTjyo7cOqaw19RzSgkAT9oEj0W7wjjigthDk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1tluHesZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A53606A699;
	Wed, 16 Dec 2026 16:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1tluHesZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8D91F0157D;
	Wed, 16 Dec 2026 16:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437944;
	bh=WI7mw7ihhFssUHeAXYxZEqGqLSU74kndIhufelanK9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1tluHesZNMWd3EEX+AQ9SKzwdLYX1VATU5XEsCuZHw4SdNfG1aGIGlQQRn0xIr/6b
	 1GwOqbsjho2uh/F/Occ5otiRY2J8W1yoHDW9DPbtWc0FmTLktzRVONkD+UOVZ/wIye
	 PNM1bUdlOYV0ihe0Wt41ExISlAmKopo0QDqmwvws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 166/986] fou: unclone skb before changing the outer header on receive
Date: Wed, 16 Dec 2026 15:40:25 +0100
Message-ID: <20261216145333.517019094@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index ab0f337b59fa0..d1b00dcb01c44 100644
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



