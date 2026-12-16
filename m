Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445172;
	b=g+lDakYLlJ9xHzUOVqx5NQQE+NYkAWsHb6NVx5EG8R1RhkQL9oZOM/Q0xDmiSqX6bIrN
	 OkltuuysQj3dYu252iu2G/mL4H4mvFfZ13/pf7/27FvWWK1mV8xtMJ1SX69RgXpnjWooE
	 mI3cKJ9SJbdZ1HL/SOTyIZbqtXdc5d/il2p7kOVTj9nJGfwyZxDvFBAW3HuRHbDb0hY6j
	 AWFhjV1nkKcB84gD5vcClPDU6P5oYZ4GkkLqVF75BbeM0vOSg/nqqF5EABHniQH5q5jEz
	 igLkHJh1iEvzLI+NaeG2WnpYxRqUBuE1Y7+cWVPFpg8BZ+4b6R3at7KYB3VCPaOpxsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4A8O8Jf3c7Z7AGWM5UXhqgU+mNzvT29BlsrBnTbnJEs=;
	b=Guw0gVK43KN+oYnwq7NhwE8+eVMC+hNjjn0oRqDAy5K2Simwo41OaX+uwDyfXGq74qHW
	 IlrsR2cqZavLsB4JLrZ+6fGBOz4H5SMxTYrT4FZYh4WjJRgZ+bP7HlFjntVSss0kBWU+S
	 FHfohZsTgWg/60HhYaUC4yArsCjONmcd+ScXRJ+1V48+s/sWFfM9UpxHBhONNvOQ5AYNV
	 I+mIgCqBMW+HOVLJFIDSyxyrWgFQOnobO1EQ+Of/YaRUmVh600MFn3yjWaCGJzRdaQ1eY
	 aO5hjR2pB78oKi/VJEseHxr973EOoX6ZijtSU0EdeyScMdug7CgWXLLyDNTjTnqPWBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGhaWl2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F37A606A31D;
	Wed, 16 Dec 2026 18:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGhaWl2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F771F01562;
	Wed, 16 Dec 2026 18:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445172;
	bh=4A8O8Jf3c7Z7AGWM5UXhqgU+mNzvT29BlsrBnTbnJEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGhaWl2Vvt9/hVLwZTKB80oTOVmJJn0Nd5OUbuRNhxI41iSCI1llqEP6ffDPF6lfD
	 Da1MSpm8c7wsocIZjNuah77OvNmu1RwTCmCrq7WwwjHSpswIJrzYMWI64AJVnjbrUJ
	 bQ6V0s8OnD8X1jTBq8nMQFeuVrcPW4F7plyaAriA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 367/540] net: keep skbs that carry a socket out of gro_cells gro
Date: Wed, 16 Dec 2026 15:50:24 +0100
Message-ID: <20261216145256.467102086@linuxfoundation.org>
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

From: Nikolay Aleksandrov <razor@blackwall.org>

[ Upstream commit 7a3ee12c2009393da41e227e39a6c034a8a9b471 ]

bpf_sk_assign at tc ingress holds a reference on a socket that isn't
rcu freed such as an established tcp socket, until the receive path
steals it. ip_rcv_core keeps a prefetched socket so when the assigned
packet is an ipip, gre or esp packet the socket stays attached after
decap and their rx paths pass the skb to gro_cells_receive. A socket
that is rcu freed carries no reference, but if NFQUEUE queues the packet
__nf_queue takes one and switches the destructor to sock_edemux, so the
skb owns a reference when it reaches gro_cells_receive as well. GRO merges
skbs with the same skb->sk into one flow and clears skb->sk and
skb->destructor of each merged skb without calling the destructor so
every merged skb leaks a socket ref.

Send skbs that carry a socket to netif_rx instead as gro_cells_receive
already does for cloned skbs, where each skb is consumed on its own and
no ref is lost.

This also diverts sock_wfree skbs which GRO can merge when slow_gro
is set. They only get here via esp software GRO, e.g. from veth in
napi mode or netdevsim, and those lose GRO.

tun with IFF_NAPI passes sock_wfree skbs to GRO without slow_gro so
gro_cells could merge skbs from different tun queues and uncharge all of
their wmem from the aggregate's socket only.

skb->sk shares a cache line with skb->dev that is read at the start of
gro_cells_receive so the common case adds a single cheap test.

Reproduced with a tcx ingress program on a veth in a receiver netns with
an ipip tunnel which assigns an established tcp socket to ipip packets.
The sender sends 32 tcp segments of one flow inside ipip through a netem
slot qdisc so they are decapsulated in one batch and merged by gro.
Then the socket is closed and the receiver netns is deleted. The leaked
socket holds a ref on the netns so it is never torn down and its devices
are never unregistered:

Before:
  bpf_sk_assign() calls 32, sk_refcnt 32 after the burst
  receiver netns deleted, 30s later its veth peer still exists

After:
  bpf_sk_assign() calls 32, sk_refcnt 1 after the burst
  receiver netns deleted, its veth peer is gone

The problem was found during reviews of patches that add bpf_sk_assign
egress support.

Fixes: cf7fbe660f2d ("bpf: Add socket assign support")
Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
Link: https://patch.msgid.link/20261126173034.1860377-1-razor@blackwall.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Adjusted context to account for the missing skb_unset_transport_header(skb) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/gro_cells.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/core/gro_cells.c b/net/core/gro_cells.c
index ed5ec5de47f67..61f4c3705a96b 100644
--- a/net/core/gro_cells.c
+++ b/net/core/gro_cells.c
@@ -19,7 +19,8 @@ int gro_cells_receive(struct gro_cells *gcells, struct sk_buff *skb)
 	if (unlikely(!(dev->flags & IFF_UP)))
 		goto drop;
 
-	if (!gcells->cells || skb_cloned(skb) || netif_elide_gro(dev)) {
+	if (!gcells->cells || skb_cloned(skb) || netif_elide_gro(dev) ||
+	    unlikely(skb->sk)) {
 		res = netif_rx(skb);
 		goto unlock;
 	}
-- 
2.53.0



