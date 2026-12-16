Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433195;
	b=Ddzb0Nl9tWLk5g1Oja6m6eoOjrmCLPIOcVFJ3ieX0F5kvlX9ekUrF81VzwQU5p0gYJfK
	 umZtem1JJIfcxNgaRvrb+POao9QxEQLC6Dqk7XLgaxxZUF/aa7Q1PpTyspWRldn6ebPSs
	 Eu5rXvJHgS1uX77T2DLa80orfWUUUBzjdKzviZbFBOkUYXllhWxW2gubFg8YCKbReHhh/
	 6cQvImnoQU4dU0tkfg3fin4UIkkxEfDfOADXsOaLA6qsc3wqZjGHhpbwaM7JA/CBnOKuB
	 SGA0fy+HrpCz59tdtxdolpSPyQ14BHFRhwVbSxCFJXZjgbQ37+VVHoFBL/AI6lpsO1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uk5IwhYLQ8U+UI6NhpusHBSRf2ogANJ+HIlix3xMbfs=;
	b=CoZjJsS6FN7eaE+u87bi2ja3nVFrBaIalekP9A+J8UMsmJbhD7r3Brfgrx5COJKd9SGB
	 sUNjRYVeSLZWm+fdGb6C7hJYTI3P4tj3MU5NeVxR6ZHdeRgh5utFz82X7XqwuLuHEd2LR
	 BSen/lGV8mmQCSC0Dnq6cQ5lgKXKJ19xe/ZX/4xAPKlwcrR+anJORqvj5hJRx1l/EYXTE
	 V49pPbzrt+ZT1/BOYIp3ZAoxT3p3C8uG8bWaQUmLdYFhqB7lUj5L4bffvsdvHmQce+UGE
	 ZkFh8w9J9UmiG3kM4gBUrnNkDnigLL1f9iFmMuaWaA4PqGO6ggeHyyE/HUY6WkJd3CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJ0DDah2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEFE606A31D;
	Wed, 16 Dec 2026 14:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJ0DDah2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721771F00936;
	Wed, 16 Dec 2026 14:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433195;
	bh=uk5IwhYLQ8U+UI6NhpusHBSRf2ogANJ+HIlix3xMbfs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IJ0DDah23FV5I4W8hZCE9ZU4s9mBM0bDKjbfZbwyXyGMC1sl9dqzMWXZzZgIbhSAd
	 uW/oUup1yby5wGib+JW2qGCg6uYdbUiLUvWcGfrWXBM6sZC9/HDkfz/US8m1qMRxGP
	 qxWMCic+ngmIhi0VWITCW8JHAF61GixcGLD4pEMo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ido Schimmel <idosch@nvidia.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0080/1124] ip6_gre: clear the optional GRE fields in ip6gre_header()
Date: Wed, 16 Dec 2026 15:37:01 +0100
Message-ID: <20261216145344.644430063@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 3429543ec77e7..baea69a655167 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1373,6 +1373,7 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	ipv6h = skb_push(skb, needed);
+	memset(ipv6h, 0, needed);
 	ip6_flow_hdr(ipv6h, 0, ip6_make_flowlabel(dev_net(dev), skb,
 						  t->fl.u.ip6.flowlabel,
 						  true, &t->fl.u.ip6));
-- 
2.53.0



