Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444356;
	b=jlyPuY6QQ2mFL1MtesAyhRnLsey8N3nE/V5T3VEpY/2Dxmyr+c9u2DK4e3N8d7CDdcPN
	 vRPP7NYf4aEDwyFN0Fw1XcMN5ZyCOkd+zc3L0QUEqkIhHuZkAZf8B7GMlZhKl81VBubRI
	 Oln/fJRgtUQyvEBUjKuiA7Pi76xTS/eZtnlDsPUOH6Kct9VtA1qb6pykKX/EzfA4ineRO
	 ZgcB+pDte62ux0KzzF2Q0HOnt8VePpITbOFOu6M6WjxeJfjzgveJP+zTeCk2jXSFtYA86
	 jZ+oKy5dt3t8OJK57GwowiaTLROnYJToI1Tf4uBE0re2Uc2r/HT133lAZ+6YoIkLKgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bmgnYKQNs4GCizDk+h5FAPguYGZdVcD6WblqJIBV1kM=;
	b=hrVjcvUxBQZH85qPVGvhTfWjX0+wdalwRAhQWZnTj0D8Dn0ff/FL7UVmoM1CNcy6JrCa
	 PcKosdgO/QR2/ByAiR8D3TJw40dV3MgGdctdQIRiCiRtG2ZCaRbJV8fbXPa7sn3QQegYT
	 ZoNoKKMOdohoLeyUbIcAA6WeoPbqZXrf+sbNmdQzD4twll7Epm9gTDejA8ZzYADGLPQh2
	 1s0TgMCuvkBKSjmx/fJjMPFLv1NiiK9HahkBkSQBeCPfnN4PBiLQHVq/VPghMhNVxPyI6
	 KofQsgb39VxiZ/j2LzAU91JRz6XNUNO7gMVbKDDfd0JWN/4Os3o8tsTO/wyK0isQv0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="am/vQXVd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E41606A33D;
	Wed, 16 Dec 2026 18:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=am/vQXVd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B431F00936;
	Wed, 16 Dec 2026 18:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444356;
	bh=bmgnYKQNs4GCizDk+h5FAPguYGZdVcD6WblqJIBV1kM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=am/vQXVdbDRLT7ell0rWjnu22b8T+a90CRkdkf4AN9MPjyo28kbYt8mSWSVEkSPBF
	 M6OzkiP6PLBd06atDdwu6CVEHqdrT5chEaB0tADhqA5SLDJzzSVecjumxhHlS/92G4
	 z0N6MEaZ8A4DAG3vOUdI34kaUKYr9h3mu1gyNb+4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 044/540] netlink: reset skb headers before unicast and multicast filtering
Date: Wed, 16 Dec 2026 15:45:01 +0100
Message-ID: <20261216145247.401657194@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

commit 8bf659bd54e1f00e34cf5244b1d289c506fa47c0 upstream.

Socket filters can use SKF_NET_OFF and SKF_LL_OFF to read relative to
an skb's network and MAC headers. Netlink producers may reserve
headroom without resetting those headers, allowing a receiving socket's
filter to read data before the initialized message.

For example, IWPM HELLO replies are allocated with dev_alloc_skb(),
which reserves NET_SKB_PAD bytes. An unprivileged NETLINK_RDMA user can
attach a classic socket filter and disclose this headroom through the
length of the delivered reply. The resets in netlink_dump() do not help
because IWPM sends a separately allocated skb through netlink_unicast().

Reset both headers before running the receiver's filter in unicast and
broadcast delivery, as is already done for dump skbs. This also covers
other netlink producers that reserve headroom without changing their
allocation or message-building code.

Fixes: b1153f29ee07 ("netlink: make socket filters work on netlink")
Assisted-by: LLM
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Link: https://patch.msgid.link/20261006224232.50724-1-kylebot@openai.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ adapted to 6.1.y: retain the older filter context ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netlink/af_netlink.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/netlink/af_netlink.c b/net/netlink/af_netlink.c
index 578997a3bc3f1..1afa58e06f2cc 100644
--- a/net/netlink/af_netlink.c
+++ b/net/netlink/af_netlink.c
@@ -1343,6 +1343,8 @@ int netlink_unicast(struct sock *ssk, struct sk_buff *skb,
 	if (netlink_is_kernel(sk))
 		return netlink_unicast_kernel(sk, skb, ssk);
 
+	skb_reset_network_header(skb);
+	skb_reset_mac_header(skb);
 	if (sk_filter(sk, skb)) {
 		err = skb->len;
 		kfree_skb(skb);
@@ -1468,6 +1470,8 @@ static void do_one_broadcast(struct sock *sk,
 			p->delivery_failure = 1;
 		goto out;
 	}
+	skb_reset_network_header(p->skb2);
+	skb_reset_mac_header(p->skb2);
 	if (sk_filter(sk, p->skb2)) {
 		kfree_skb(p->skb2);
 		p->skb2 = NULL;
-- 
2.53.0



