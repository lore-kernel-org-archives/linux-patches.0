Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911009;
	b=VeW4X7/XJk/KavBCulCvbHIL1F+VNVTAbOmDqUvayed6isEts1lBjSTAgy2KOdF0bAd7
	 QXr0Y1r2x4lYnnlpsduDPPRORcYpJXXkBGtUQri2u9ZoGLE184vOcLGEpn3rf4r/ouQpp
	 kEfBJG3AYSsRzLwMFHoeOovc1wXCmSeBj3gLEr/BQjHbAaB1apVhcfc0sYVcD86v0KiGt
	 9Q8bI6rMPvos8mNxC55PJBVMKd0bsvWdkE5jvWoY32cfaKhwQki5Nu7q+bCtbRk+wkEJv
	 flrcodlzSuEXERog0xi+Zt+gNCQVg97ZaA1QkfyvwVoxwtpVhuP7v1yNDUpCBOevPqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911009;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5+WDJ7kwDWhLBXhRbvX8o9qsG58Gyxv3i/hfmf4hNkQ=;
	b=49r20zlFnopsGbtQ1dwaC35DXgr+ZRtyxbBLvTyH9CnF1LJxKHSfzrJbQkoayg2WPQ1t
	 Bu87RUcPFLkfElUYeNHKthbbb6BygJfjBKDLkJPnM8/swy/TzGR5KnQU2i/QZjUH8qVcv
	 94ty9AEVdJ0fPsirYzfeTx9WQuDfZABXTAZqffGFbFYTCdXAO6qM3XfNe9/h2SRnCddjJ
	 qui6gOWB0874DDak9F8y0tWG/f+quYqCnOv5sAZsn1KN8Me/68vx0r9MGu27fcnoFEkY6
	 UWYYiAmm46AWO1JDhOxlpL+IKYk0Gr9PUio/1EIAi3p1PeR1q/42wMakfi8wUauSclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M3BRyhyC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F0C606A32D;
	Thu, 10 Dec 2026 13:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M3BRyhyC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E181F00A04;
	Thu, 10 Dec 2026 13:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911009;
	bh=5+WDJ7kwDWhLBXhRbvX8o9qsG58Gyxv3i/hfmf4hNkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M3BRyhyCxSzUQI34F5e97P0t3ml45exvqu/w822H/bPGmLM5ULoHIYtZxUvqTtGog
	 zaZGgieU2PcQQHG7yvz2iqvpAyFIm8Z5jQ8U9YSPAI8uuzB1R+0goMFWPbQLVOlYll
	 iiQolU3STIPnBDLnzI2/c+oMzTCtzOS82mZnYwR0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 314/509] net: keep skbs that carry a socket out of gro_cells gro
Date: Thu, 10 Dec 2026 14:37:41 +0100
Message-ID: <20261210134031.677342138@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/gro_cells.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/core/gro_cells.c b/net/core/gro_cells.c
index d8c0a28671201..93bf8e774044d 100644
--- a/net/core/gro_cells.c
+++ b/net/core/gro_cells.c
@@ -24,7 +24,8 @@ int gro_cells_receive(struct gro_cells *gcells, struct sk_buff *skb)
 
 	skb_unset_transport_header(skb);
 
-	if (!gcells->cells || skb_cloned(skb) || netif_elide_gro(dev)) {
+	if (!gcells->cells || skb_cloned(skb) || netif_elide_gro(dev) ||
+	    unlikely(skb->sk)) {
 		res = netif_rx(skb);
 		goto unlock;
 	}
-- 
2.53.0



