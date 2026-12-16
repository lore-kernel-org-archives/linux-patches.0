Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440881;
	b=z7yFx+He6m22r4Fer3mSmMw6rxareoj2BZxIIbyslMADKOSRFdKdopDlIlm5rcn3xbK8
	 KWuGm7LyrPgwuS7fg+hidz8BqvQAGOTeyi33ZafFSWXHiMKfrfNV1R8RZk7m4XNb7R0b1
	 MLP/Jm3OBWSk7C1i/5yu0q91eYa741UrhSjx0gvJ/8MGkjewyIWeGuT/V9rwhOXWsDjt/
	 Gz2IvATn8BPJSK9HbznQ8XDvYKh0eOyZhPTf6wUQSOqt330IcJKgL7+BtE0GE1UcZ4eun
	 yLc7ANMyA0hdxSGq2ZJbuFKdrDhwZk+8bEHW83GfzsqbubXxZ2FzxCDdJ5Ispm8d+qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ow8jzLm7NnrmryxYEMyePZpgsrVmIvQyonya7KYx2oc=;
	b=SomJe2Xvnx59E02sAmWwcHU6dih1EGs/Z0d6hotomqBvMmYbZvAhnvY+1htnPz0UK5R5
	 ndJldKlyx49quXQjdpS1orR1zvV+vCTyTMyDK3WnE2cHu7usl6xq/Mx/VcatZ1Mbtmk9t
	 YGP7IDkRV38ly69uvD35lB6jceWJ/l6TcSlySzHDcxdixT3KMrVfk34MHdA2yHhaIUy25
	 zfwRBtBmIK4cKtsfTndaJmPmYFvumLR/AD7GKb542PL3CY38cjbDFMC37qEVVVD9oSC02
	 jQm9wDEh3YTCPK/MNfHVep6VeKfBO3C8RgQLJ6X47hwxTjs1ePWkWAmGc3ToQ8wmYxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2mxQN41t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A543606A322;
	Wed, 16 Dec 2026 17:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2mxQN41t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB71D1F01562;
	Wed, 16 Dec 2026 17:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440881;
	bh=Ow8jzLm7NnrmryxYEMyePZpgsrVmIvQyonya7KYx2oc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2mxQN41tm7ilwCwbCYf1nbnWFj07QkKdqviCiyS9SZSSsFxJSW/GSftxc2MxuH9cQ
	 VVoVR2H96bXAax24ckglqyWJxOYN73kZhynRrGpdxhZKsu1iuMpbL6njODEm4Bzrnz
	 J0HYo2TE91lvXizjaf30AjQUSWwmonVM7/XQmsYE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 188/747] fou: unclone skb before changing the outer header on receive
Date: Wed, 16 Dec 2026 15:44:18 +0100
Message-ID: <20261216145310.783618236@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index f4c012ad79d3f..0ecdda549b24a 100644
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



