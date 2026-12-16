Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442624;
	b=eGZBiXcxGstxdeNxM5oRLPOCzkMOFqzZDd/IoBfmALBSSYQNNmbSe35MQJAqqeyf0yPP
	 V6K0f/tvK6G+nPP/9CY/M3Izvmd00cIlW/pcT8vl99QU4CupQ3l9RHRrGbdPz02alBfQI
	 EPu8SeMqfZ+Y1krvAANrHu2G0SmYvmXshcA9KaQ9Mts14pMuEIbX75bDX2R+hK94f0rio
	 Unkk0pDzC7x0nLU8q3tpJSkNxeFm8fXBfA1lGl6shAnk46xulnacBzn1SnNr7/Wh8s7e9
	 1RMjT23cfPo4vbZLLiOq6fyCfVk6bdArsOQJuvn8rXGvDkcrGjROQUvbYc77axn+t2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4+626tmvn8zJqYQcQQBR9rf2nmW3sddDSrdZPSAszCQ=;
	b=Vf+KrpTiwhEKZHYf7qZvRjI9poKlfhgZS9YwHSjGH3NpYhj7qrM3DIqMH++/vTGfXlES
	 De9+tgFMZa1R/badoRZA/Xz/MK5x75666XMI78jJM4FgGEM+Bw5CWCsAY2Q69fWYpocv+
	 Df7cCvCsZffr/w67btJ+eFcSJ8P+5SZXA9xLHH7v6vwD6Dz8OWPe1vCvEN/EXlsSqrPRx
	 w2fSsEG1t9sQvEIzsXMEv/7TL81Zdvo+L9tglIGKhOaSCR5WLUEfmt7lFwSbFBKuWsm9e
	 QFG6F9jvPzuBlitdsSqnz17KDo9qr1PAD4G81V2JpxSWV96CnHjl/EIF7s7XA709wrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gbiT4gZa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BF3606A31D;
	Wed, 16 Dec 2026 17:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gbiT4gZa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E011F00936;
	Wed, 16 Dec 2026 17:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442624;
	bh=4+626tmvn8zJqYQcQQBR9rf2nmW3sddDSrdZPSAszCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gbiT4gZa6ty0EzwB+ks+LMi0kqWlpfd+bin8/73v43ansKXGQuE+QuzeQ3bx5ZsER
	 wR0hNm/rhRlR3OPXiT6U4WznrLwbR+/bmrSjDK680VysXSmUlTGKN7iM27HdhVL9Zb
	 9QAxFdRDNNtE/Ghn0G+K/3scAF/roGik8BJGG6OM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ido Schimmel <idosch@nvidia.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 102/631] ip6_gre: clear the optional GRE fields in ip6gre_header()
Date: Wed, 16 Dec 2026 15:44:38 +0100
Message-ID: <20261216145256.795225155@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit aac2d3a2eb42e55f0e13e42c1d093600a1ef81d4 ]

ip6gre_header() pushes the outer IPv6 header and t->hlen bytes of GRE
header, but fills in only the IPv6 header and the base GRE header. When
the tunnel sends a checksum, a key or a sequence number, those fields
keep whatever was in the skb's headroom, and a packet socket bound to
the device copies them to user space.

Clear the whole header before filling it in.

Fixes: c12b395a4664 ("gre: Support GRE over IPv6")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Link: https://patch.msgid.link/17e06d085fe6b995d91ebea6e46965820acfcb52.1795755931.git.kyuwoncho18@gmail.com
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_gre.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 5e8c7071c638d..8f2983bc6e429 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1389,6 +1389,7 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	ipv6h = skb_push(skb, needed);
+	memset(ipv6h, 0, needed);
 	ip6_flow_hdr(ipv6h, 0, ip6_make_flowlabel(dev_net(dev), skb,
 						  t->fl.u.ip6.flowlabel,
 						  true, &t->fl.u.ip6));
-- 
2.53.0



