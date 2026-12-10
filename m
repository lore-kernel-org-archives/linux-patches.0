Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916038;
	b=rkY0S8GXsijaSyrap72ymGASZppkitew0t03kPYD4nwObAOJgX6xzlXKIeo7HiqR2p/1
	 0pV6rYftyrXn3UAK+kypq0M8cvJ6eNwSdoALS2C8kM+zmPegh02Y5imx99StdUSMhUsmG
	 4vxRKPOjbz2iAQdZfp1+qSPJwXkuGcDelrZrL57RNAF9f1Z0PVih4H9h4q606hpON9O/p
	 uaoDoA1nnFtM9hf6Gks64ZNyIxPMqntVgCpHPdCfFh1SVLWGIWX/YlmvlJ2oPm0jwegu2
	 sbWofFUhjiLWgJmum7nyS6Iy41449fdjHp7iY2wANSgzdKchudO1/xhOkNYPa6Jva0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jlWHMIH3lPxYmEz8QgOqV51j7QaC4NY6S1oQE9swJ4g=;
	b=oufSlNthdYA/iIik/ei9+tW0Kqq0xwakpMbAtu9gJUqQfV7ZkzIOGly6/mPMfqHMixb0
	 PnDfsugd62vRG4Cx7J7clIrTM7V8adWpCaNVyzSH+k+7SJBAPcNk+x6o1UwA02yG4uhit
	 vvffs0/MMa9K4Ksd7IxvQ4MznUo5KGPKmiGddXlniBCNMATeo0GFd2QtN5U4xLi5235vw
	 +nN3NnAMizUTkJkTvMC1r78D3O2b8VMmfHAfJTWoxqRpBPhp4sCR6ebRjPm9UC6vaMR1B
	 r0ilPUBK7wAcGRi0Hoi10PkBRICF2X0P6gY1PuSFUdzSTZV+OgLJmQKvhOzZaej82uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FbT6H6o5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE7B606A325;
	Thu, 10 Dec 2026 15:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FbT6H6o5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC6C11F0092B;
	Thu, 10 Dec 2026 15:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916038;
	bh=jlWHMIH3lPxYmEz8QgOqV51j7QaC4NY6S1oQE9swJ4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FbT6H6o5Gvio8YR/5n7gr9LHh34+XFcoXr/m/8Rv3l5yD38gY0LQZAVVxPRYYvgUA
	 kqfoKdGjTMf6gYZG9oUExhiJDB8bOl/1RD3/Xg7fazPR/Mrj9/739M6k33cY8Ytznh
	 jQuZWdFSSnvGtyggob3VDwxB/DoKfZqhkK6452m8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Malo <nathan.malo@ovhcloud.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 240/502] bpf: Fix stale skb->csum in bpf_redirect_neigh()
Date: Thu, 10 Dec 2026 14:36:28 +0100
Message-ID: <20261210134029.577391308@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit e52523bdef238da29c42b6eff1dce00b09685fe3 ]

Nathan Malo reported a "hw csum failure" splat on a veth peer when a
tc ingress program redirects packets from a NIC with
bpf_redirect_neigh().

A CHECKSUM_COMPLETE skb carries the checksum of the whole packet in
skb->csum, as computed by the NIC. When such a skb is redirected with
bpf_redirect_neigh() from tc ingress, skb->csum ends up wrong:

- __bpf_redirect_neigh() calls bpf_push_mac_rcsum(), which adds the
  received L2 header to skb->csum, and then drops that header with a
  plain skb_pull(), so it is never subtracted again.

- neigh_output() then pushes the new L2 header without adding it to
  skb->csum.

The packet itself is fine, only skb->csum no longer matches it. This
is a transmit path and nobody validates a packet against skb->csum
there, so nothing notices as long as the target is a real NIC.

A veth target is different, the skb is received by the peer as is,
still marked CHECKSUM_COMPLETE. The peer then validates the packet
against the stale skb->csum:

  v1: hw csum failure
  csum(0x401e814 start=59412 offset=1025 ip_summed=2 complete_sw=0 valid=0 level=0)
  Call Trace:
   <IRQ>
   dump_stack_lvl+0xc1/0xf0
   dump_stack+0x10/0x20
   netdev_rx_csum_fault+0x6c/0x80
   __skb_checksum_complete+0x285/0x2f0
   udp_rcv+0x125b/0x2e80
   ip_protocol_deliver_rcu+0x23b/0x4a0
   ip_local_deliver_finish+0x369/0x5c0
   ip_local_deliver+0x165/0x1d0
   ip_rcv+0x284/0x320
   __netif_receive_skb_one_core+0x16b/0x1c0
   __netif_receive_skb+0x21/0x150
   process_backlog+0x3ec/0x14d0
   __napi_poll.constprop.0+0xa5/0x5e0
   net_rx_action+0x4ed/0xeb0
   handle_softirqs+0x251/0xa70
   __do_softirq+0x10/0x18
   do_softirq.part.0+0xab/0x100
   </IRQ>

The NIC driver is not at fault here, the value is broken by
bpf_redirect_neigh().

Keeping skb->csum correct is not really an option, the new L2 header
is pushed deep inside neigh_output(). This is a forwarding path, so do
what ip_forward() does and call skb_forward_csum(). skb->csum is not
used after that, so drop the bpf_push_mac_rcsum() call as well.

Fixes: b4ab31414970 ("bpf: Add redirect_neigh helper as redirect drop-in")
Reported-by: Nathan Malo <nathan.malo@ovhcloud.com>
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Tested-by: Nathan Malo <nathan.malo@ovhcloud.com>
Link: https://patch.msgid.link/20261204102812.36739-1-jiayuan.chen@linux.dev
Closes: https://lore.kernel.org/netdev/F6F168C5-A1C7-4029-90D3-CD402BC11E33@corp.ovh.com/
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 6c1d63c0a3522..0104ae44fe95c 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2453,13 +2453,13 @@ static int __bpf_redirect_neigh(struct sk_buff *skb, struct net_device *dev,
 	if (unlikely(skb_network_offset(skb) < ETH_HLEN ||
 		     !pskb_may_pull(skb, ETH_HLEN)))
 		goto out;
-	bpf_push_mac_rcsum(skb);
 	if (is_multicast_ether_addr(eth_hdr(skb)->h_dest))
 		goto out;
 
 	skb_pull(skb, ETH_HLEN);
 	skb_unset_mac_header(skb);
 	skb_reset_network_header(skb);
+	skb_forward_csum(skb);
 
 	if (skb->protocol == htons(ETH_P_IP))
 		return __bpf_redirect_neigh_v4(skb, dev, nh);
-- 
2.53.0



