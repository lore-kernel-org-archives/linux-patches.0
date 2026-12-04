Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387875;
	b=SH5q7RRRszpZ8FwgmbkGzE/dkKA9TS1SdSbzyhoq2HjhoENQLahNLMcsL86HoNKtS/iH
	 StgoMK8WZ3E+bmyWd41VMp1KMWgxwUGtdYnQv4UFbxbRKa14LP5DK3BYIqkMsHmojDDLB
	 08CdNSbL+hvHIffRcg1zNqSYTBF/OaQ+Umn5HMe08RBScqghYzC3xFc4cZuDprRrW6Y5w
	 nWqT6eBUjoqG1TlORnb5m67F2qAgm7twVjXtHVgIg6VItcUESyaDUjC9w4XiHsDKWIBwn
	 I/jLKgY2R19NrBBRY8wgBXHjGQfdpDJqJ7HPkEEltnC6c2jhu90CrufAfDrIJHQBtIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387875;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S2gWDpJtxtnGpAdTCQuAB3+H/9pdUYDOnPWD3fw8hNQ=;
	b=3wDKO+B3HKJ0QhWKm0aJFTq0t1ZoCRJndpWBiUxoZEEkWnkKV6ocbPhP83ctENM6UPxS
	 bs2cfxZaX/dz27HD8FUmFdlRy4sR/SHjg3NVdxy4GMDPIm3fsaXB0RsIhNIpWtn31hhVx
	 HxdJ/Hx/zqoh7QEx7cC0zDzhCCZZr+PMjqyAC16qOFneh4FmP2NK2dYiS4XPEb6SMVViL
	 DCkDnygwvLngrzHYbsuBu/vkRlRt7b4WiQobNAqnHXZgqX+OMHNv010t+Fyq9AdEVrJhK
	 JXcyhsPosw/mLfd55rmEF0dKrhj/DtkSXR6VrWA+wJnAwR/y4Y1PiheII5yR21leh/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iAmvF+uP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76112606A322;
	Fri,  4 Dec 2026 12:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iAmvF+uP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3E01F000CE;
	Fri,  4 Dec 2026 12:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387875;
	bh=S2gWDpJtxtnGpAdTCQuAB3+H/9pdUYDOnPWD3fw8hNQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iAmvF+uPuElPTZK9Zk2lKCtwzXIOJ9r8JSMWmtuLKjK3QaGp01XUeyiEpdZNtZ6pb
	 00FJfqRu7X3ut+KM4wxZyGauZxnmm2EU39hrviVCF7W7Is3BTUgOmWCIQjGPCxxhBy
	 RzaX/vYxIdnzcSZ1+VPr/qzBjCKyWj23/KYqNpwY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0393/1059] veth: clear rx queue hint in veth_xmit
Date: Fri,  4 Dec 2026 18:58:44 +0900
Message-ID: <20261204100654.490834792@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit 1b1c0e87cfe78d731bbab99c9c018655980b6790 ]

With more tx queues on one end of a veth pair than rx queues on the
other, and RPS or generic XDP enabled on the receiving end, we get:

    veth1 received packet on queue 2, but number of RX queues is 2
    WARNING: net/core/dev.c:5212 at get_rps_cpu+0x560/0x1360
    Call Trace:
     <TASK>
     netif_rx_internal+0x1af/0x4c0
     __netif_rx+0x99/0x350
     veth_xmit+0x713/0xca0
     dev_hard_start_xmit+0x166/0x5f0
     __dev_queue_xmit+0x1797/0x42d0
     ip_finish_output2+0xa34/0x1f40
     __ip_finish_output+0x510/0x7e0
     ip_finish_output+0x2f/0x320
     ip_output+0x17a/0x3f0
     ip_send_skb+0x1bc/0x220
     ......

Easy to hit with "ethtool -L veth0 tx 4", "ethtool -L veth1 rx 2",
rps_cpus set on veth1 and a few flows sent over the pair [1].

veth_xmit() uses skb->queue_mapping to pick the peer rq, but never
clears it before veth_forward_skb(), so the rx side still sees the tx
queue index. Everything on the rx side that goes through
skb_get_rx_queue(), like get_rps_cpu() and netif_get_rxqueue() for
generic XDP, takes it as a recorded rx queue and warns once it is out
of range.

Clear it before handing the skb to the peer:

- It is the tx queue index of this device, it says nothing about the
  rx queue of the peer.

- The two sides don't even agree on the encoding. The tx side stores
  the index as is, the rx side stores index + 1 so that 0 can mean
  "not recorded". So tx queue k is read back as rx queue k - 1, and
  tx queue 0 as "not recorded".

- Commit 710ad98c363a ("veth: Do not record rx queue hint in
  veth_xmit") already decided that veth should not pass any queue
  hint to the peer. There is no tx->rx queue mapping to preserve, so
  nothing is lost by clearing it.

On NETDEV_TX_BUSY the skb goes back to the qdisc, which looks up the
txq from skb->queue_mapping to decide when to retry, so restore it
there, next to the existing __skb_push().

[1]: https://lore.kernel.org/netdev/156834bb-8e40-496e-9443-9d515fa18eab@linux.dev/

Fixes: 76ff5cc91935 ("rtnl: allow to specify number of rx and tx queues on device creation")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Reviewed-by: Toshiaki Makita <toshiaki.makita1@gmail.com>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Link: https://patch.msgid.link/20261009040412.14571-1-jiayuan.chen@linux.dev
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

[ sashal: Dropped the NETDEV_TX_BUSY queue_mapping restore hunk because veth_xmit() has no NETDEV_TX_BUSY path here. ]

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/veth.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index b460c021c0ef5..d2ed585a31db3 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -344,6 +344,10 @@ static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 	}
 
 	skb_tx_timestamp(skb);
+
+	/* tx queue index of this device, meaningless as rx queue of the peer */
+	skb_set_queue_mapping(skb, 0);
+
 	if (likely(veth_forward_skb(rcv, skb, rq, use_napi) == NET_RX_SUCCESS)) {
 		if (!use_napi)
 			dev_sw_netstats_tx_add(dev, 1, length);
-- 
2.53.0



