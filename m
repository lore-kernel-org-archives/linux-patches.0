Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443781;
	b=0znkIAsODL0hc3QUGjOPPTBBlUvuRDsmOJVcmAqJEhKj6wrBUh5vHavHFh5OHVN4Lwhb
	 VyY2zVMylXvxFzHPjw1Sxm2B1vkWLN4ViqqEpXZXMj+5OoC8C0ruzLSDs7VYp8IPNuxks
	 obfoK8FM5ObQyhu0FkSNp6ygj3HG4mFVaiz3Oky66hZmKsi9l65LK1it2Ops1xClU9Oz2
	 hnVGlWZ76PZwnRoNmwyTstN2NEQ4lpdmIrd76lnjlrH6o2OJcMYmFzwgP2mqqhVL9Jv5M
	 RcO5IjlEDHlzUk5T4hJajbcjk+CPa12X+Iy0v8R4WSLn7LBToNfWln6Rn1ArMnutV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ynssizMuSVawYrFZ9jS1Uztdo7Wc2bCptJLtdk5rsQE=;
	b=FlA+Uq6qItulaV5vwfZZ/BC/VIf932KoYPs0Hjcd8ym3lggt1lKk9hik+RO2QytAc2jW
	 9l8NcDZg3PaOsGmDOHid3vrNcnElaoFPSFA+H/hIMz3zkNXTQIWiIs2zXVfDG4YSKl/bv
	 HGxtlJiOl1d6wvM20QPVmIVoDkdxfzlihNedfmA3+zMYJO6dzRqIxFV0pQtc3o2umN840
	 Z12l/UPR82CzqO6CrMdhN4IDVUacEj+MXRWsFOeeabJEBlRPPaE8qxxchzFJupLJHZR4/
	 HiU9x/ppqlrew1MXe/mDDeinuJAsCXrBGP0q/IodaQYcVCkfmvTissBhTXSyNaeDIBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0UCdNscZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D338606A31D;
	Wed, 16 Dec 2026 17:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0UCdNscZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD90B1F00936;
	Wed, 16 Dec 2026 17:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443781;
	bh=ynssizMuSVawYrFZ9jS1Uztdo7Wc2bCptJLtdk5rsQE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0UCdNscZEilJHY/0kJXrz73gbm6LRyBJUchfU7CLlsWLwS5KCiCUbcJAniYRRzW+Q
	 HZkQH9FU0vOQZvZnqEFf+MjvF1uxtIYFm30VBy2xMr00t0RwS/AaCIs22L2eQD5a/U
	 4T5JCmqbzV1IIaTDx1fgbY9bOs63dZr7E0meS9ho=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>
Subject: [PATCH 6.6 508/631] mac802154: avoid extra skb references in RX queues
Date: Wed, 16 Dec 2026 15:51:24 +0100
Message-ID: <20261216145307.698722294@linuxfoundation.org>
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

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

commit 6b4e5919526f89f85b2ab6541a824ad6aacf1df6 upstream.

__ieee802154_rx_handle_packet() passes each cloned skb to
ieee802154_subif_frame() and does not release it after the call. The
callee consumes the skb on every path: it either frees it, hands it to
the networking stack, or stores it in a queued RX descriptor.

The beacon and MAC command paths nevertheless call skb_get() before
storing the skb. The worker drops only that additional reference, leaving
the original clone reference without an owner and leaking every queued
skb.

kmemleak report:

unreferenced object 0xffff0000c1fcd480 (size 232):
  comm "softirq", pid 0, jiffies 4295683396
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 60 fd d4 00 00 ff ff 00 00 00 00 00 00 00 00  .`..............
  backtrace (crc ee03f6a1):
    kmemleak_alloc+0xcc/0xf8
    kmem_cache_alloc_noprof+0x240/0x418
    skb_clone+0x60/0xe0
    ieee802154_rx+0x19c/0x280 [mac802154]
    ieee802154_tasklet_handler+0xa8/0xb8 [mac802154]
    tasklet_action_common+0x148/0x528
    tasklet_action+0x38/0x50
    handle_softirqs+0x10c/0x450
    __do_softirq+0x1c/0x28

Transfer the existing skb reference to the descriptor instead of taking
another one.

Fixes: 57588c71177f ("mac802154: Handle passive scanning")
Fixes: d021d218f6d9 ("mac802154: Handle received BEACON_REQ")
Cc: stable@vger.kernel.org
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://lore.kernel.org/20260905061524.91223-1-xuanqiang.luo@linux.dev
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mac802154/rx.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/net/mac802154/rx.c
+++ b/net/mac802154/rx.c
@@ -259,7 +259,7 @@ ieee802154_subif_frame(struct ieee802154
 		if (!mac_pkt)
 			goto fail;
 
-		mac_pkt->skb = skb_get(skb);
+		mac_pkt->skb = skb;
 		mac_pkt->sdata = sdata;
 		mac_pkt->page = sdata->local->scan_page;
 		mac_pkt->channel = sdata->local->scan_channel;
@@ -276,7 +276,7 @@ ieee802154_subif_frame(struct ieee802154
 		if (!mac_pkt)
 			goto fail;
 
-		mac_pkt->skb = skb_get(skb);
+		mac_pkt->skb = skb;
 		mac_pkt->sdata = sdata;
 		netdev_hold(sdata->dev, &mac_pkt->dev_tracker, GFP_ATOMIC);
 		spin_lock(&sdata->local->rx_lock);


