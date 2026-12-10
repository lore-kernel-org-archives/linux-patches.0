Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914474;
	b=DExo1BW1EKzdMFciPHO8nIXNl+m6Cx5NPiMrJ1/dU1Fiy/X0eFGwpF68KGbBuBHSwX3Q
	 PALXOy0FSZB9ZKguyuy+uQsZaNlSlKhH3zdbfz3AycOGYiDOi1/LUxPYC8drhC/LWdyho
	 XSt+K34C+jKAsOuDvVbD76jXAgAbKCuw47nKwqeT1MdQhGY8RBpc+IxGxG2usTR1cZR7Y
	 ciNIkQiDkGO3Ov+uBxVcBOJoffAWuxll4FcCIcJ7ieu57Mkacu2hFVP4MbaodSuPqgh8E
	 Pb+L35cjOL7iwhs+9Ec1w++gq6vnkA30dTduFxAWVtN6PdgBE+H0/ShLA4yYbqXEYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dPXeQ5dEi3Om89MlAah4usYWfrUuVu5Sxx+WDgI8CiU=;
	b=Ecdek5qsin2U+NWPrEBW6Ms0lEy7tz7r+KbW/x2ssUp8vea63uW03j0DJosi+J1s0jgJ
	 BXouE9PYF95wotdNsQ8i4tNTWzXPd88z6MK/vscofAtchAxQu3V7l87PvCdeKOChyoTIW
	 ctfOuaVa9yywD58j27FQPoAIwGmyHOlQvYYQ/9U4cVxAgMp1RXXCQoy8H0cwd3rGyweVK
	 JgdCJnytlw3OaCAhgt4MTDDoJ4pie3dFxognPxGphJgni5isPC3m+pjk7n+fDvyWW9mtQ
	 cembGoPDll7JGSd3B3Qb5rHAXT11+Fd7uifCdEJFOdvDnlBRj+z2ZBxMce0Cks00J9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2uYvMucw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8829606A31D;
	Thu, 10 Dec 2026 14:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2uYvMucw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14BA31F00A04;
	Thu, 10 Dec 2026 14:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914474;
	bh=dPXeQ5dEi3Om89MlAah4usYWfrUuVu5Sxx+WDgI8CiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2uYvMucwggvh9oxVDMJhgkrE5DpUFQXffjGPJbrWTj3p3Hxz2i2iDsCKxwvVot6iy
	 oBTf+W5X95a3M9Gpky58BxiaZ2cFkx9TAFCCCAz5eD4og/xeaiad4Gbr7LDvo35yKP
	 8QAMo/DpWcEkOYZVowgn6pPgAiDRak7/+dmAkQzI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 282/592] net: keep skbs that carry a socket out of gro_cells gro
Date: Thu, 10 Dec 2026 14:35:53 +0100
Message-ID: <20261210134039.608723243@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 15f4c8ae7384d..2314d48f6bc45 100644
--- a/net/core/gro_cells.c
+++ b/net/core/gro_cells.c
@@ -22,7 +22,8 @@ int gro_cells_receive(struct gro_cells *gcells, struct sk_buff *skb)
 
 	skb_unset_transport_header(skb);
 
-	if (!gcells->cells || skb_cloned(skb) || netif_elide_gro(dev)) {
+	if (!gcells->cells || skb_cloned(skb) || netif_elide_gro(dev) ||
+	    unlikely(skb->sk)) {
 		res = netif_rx(skb);
 		goto unlock;
 	}
-- 
2.53.0



