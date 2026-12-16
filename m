Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443468;
	b=FA2PtHAryL7uAh6mXdCHoDz9nyAITzjMSSH1W+iM6r5GeMtzI933pIi6eYPv8kpKUYRg
	 wxjlX+xUmkc26+IyQsJI3nPufG10TNHkE8iOUxBrKtOT45+EEkOt2YMRKmfUL1ctrMRgu
	 fG4F8CQtQ2h2B2LTf8IP8+4n47X2CbWz1FTI1KA+tKJ83QpfxN76pOT7Yh0NtAR2gc5uG
	 ZffJmc0fJA2ZsVETwIdkn9j6I5zUBKJsaC0lfW1/LUjUY6VoZjHkFKfGJm1hM9rqHiqvV
	 0TAfpQfyN9bC+5neQdOgtJFX5u4ux9lE7jFX7mLQ3dup5tHrqKDlWWbbmOFcrQt2XPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MBkLPmTZ3S2d6Q9NTjb6/UTk0jt0pihzeTWsPctib0Y=;
	b=CEQy/ejjZsJbIpyIRl/6oNJ9QsN/H4rml1DlEVxigqHg8W5TgYk2pbm2JCqJAktGixiS
	 RhfMAka5+yIh9aH9xXhRLwmMvBVYrvXHftgxTI9f3BCdZFYGL/Rb4rqjs//116Ozo9riE
	 6FkKYJubFE5szJviHGSRXDqDmXgTt03T8Bo+kHRu5fmrLGrO2Z+GLVPyNiDMSGltYcVMA
	 84ImnjtoodZMQ3btom2UUec8IP+VRxMGDq1J/g3jTUbOB0Cg3PeLAL+ePb++6PVy2bA2J
	 iTw3ofRhDMHLPqgCK/e6xJbk7XodyBYojvATvJ8Ph1lLE7egy3LCVcvh3Cv8o0Y5Drw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sczm+0Kt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA07606A31D;
	Wed, 16 Dec 2026 17:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sczm+0Kt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2EAC1F01562;
	Wed, 16 Dec 2026 17:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443468;
	bh=MBkLPmTZ3S2d6Q9NTjb6/UTk0jt0pihzeTWsPctib0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sczm+0Kt7Tt57vvr53cKyBSCRrDHBFm9TyduD4xv3WC2QAwWvGS+xf3+G4WASvqOG
	 S3oaTLOkFyhYsL/Ei9B/VURzd3K8jmmAW3TLF/8qU1/hm8Ih6oI24aJy5tkKyu7dHb
	 AlfLcZehq5SO1LozN95By5/yZfj0GNxIJMjdcStA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 395/631] net: keep skbs that carry a socket out of gro_cells gro
Date: Wed, 16 Dec 2026 15:49:31 +0100
Message-ID: <20261216145304.524233126@linuxfoundation.org>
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
index 2c0c5870421ff..df4dae36d65dd 100644
--- a/net/core/gro_cells.c
+++ b/net/core/gro_cells.c
@@ -21,7 +21,8 @@ int gro_cells_receive(struct gro_cells *gcells, struct sk_buff *skb)
 
 	skb_unset_transport_header(skb);
 
-	if (!gcells->cells || skb_cloned(skb) || netif_elide_gro(dev)) {
+	if (!gcells->cells || skb_cloned(skb) || netif_elide_gro(dev) ||
+	    unlikely(skb->sk)) {
 		res = netif_rx(skb);
 		goto unlock;
 	}
-- 
2.53.0



