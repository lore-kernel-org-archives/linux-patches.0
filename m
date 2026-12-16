Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435726;
	b=t7dt3C99oY/lvzF2CKvHv9d2yw8SIW4SUi/29CReLOQ6uKoUSuQ8jc+7iu7hImHYvhqS
	 oLhtN8WwLf8LpxwUuQwP9vu4s3acqxbkTumVpz1oNtRxyO80Do5jnWyvHo2zuVIoWKRMa
	 bP3PHVr2PwCgPLEw43Mzulqgf6af5KLsNa9ZZlJf2tXOSbLfoGl5Uz91PBTpqT5IMHHe3
	 estVxqeXER4jdE69vvOflrMCL+5D+AARqaTv/hdybW/3vNlv3eG8PJbh8aLqgK/49aWBx
	 3c+wPsWqi6a1CXq9hE+9YTOxMMccyQT5FgeK09xFHW1VbvJJZseCxZx6fvkm4kcDwmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1XkiBug30aCCi8hoePWH3Ni3QY+0PEJhDqp9tK3xLfs=;
	b=b9X3dxA7OMRbjn0DDg5CXcGrEKXngiV0c7vYaGsTWO1+4TMWJ8ziTOidWJFCCZQDlXso
	 bvbD8bHaBuztnX6nceVgqVR2wcM4LFFpbcg87vhA/1sVjOvTOZehcrgGgVNfHPNl+u9Op
	 UFop3/xlLBPCqSfhbbYfsCTQKQG8vzXsbftYFOJBPXyvrnWjtWUUA5TvQHiIJ6ppNx+4t
	 6oy0A8+5Z1NwHb59sqvo+Kj3MYmOtd6htuXpw6sV+PoDSUpZMGaQdl5DOf3vkcfiWTof8
	 ZgPQvQeGE0SeVyuJw9+O60PS96SZs1/6qN/kAjTjs5kUPYo7lGmFKSLWcOezYclXQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=haidU63Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFFE606A329;
	Wed, 16 Dec 2026 15:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=haidU63Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C9D1F0156C;
	Wed, 16 Dec 2026 15:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435726;
	bh=1XkiBug30aCCi8hoePWH3Ni3QY+0PEJhDqp9tK3xLfs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=haidU63QxdyIWtpriO1u+kSrdvP9qTL2PLdZfEaf7i6ZonLSfNBWaaHqgFbgOM5El
	 2Z7yksGCEP51Y1XeNUnX4goureJwKnomv+DKwdHgTADSfHUhNW3V/fapKAgDGNRp9v
	 o4zAF1jNwUOHjqrOv822dIWu0HB3nlu3bEPY28Hk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>
Subject: [PATCH 7.3 0802/1124] mac802154: avoid extra skb references in RX queues
Date: Wed, 16 Dec 2026 15:49:03 +0100
Message-ID: <20261216145402.909034547@linuxfoundation.org>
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
@@ -287,7 +287,7 @@ ieee802154_subif_frame(struct ieee802154
 		if (!mac_pkt)
 			goto fail;
 
-		mac_pkt->skb = skb_get(skb);
+		mac_pkt->skb = skb;
 		mac_pkt->sdata = sdata;
 		mac_pkt->page = sdata->local->scan_page;
 		mac_pkt->channel = sdata->local->scan_channel;
@@ -304,7 +304,7 @@ ieee802154_subif_frame(struct ieee802154
 		if (!mac_pkt)
 			goto fail;
 
-		mac_pkt->skb = skb_get(skb);
+		mac_pkt->skb = skb;
 		mac_pkt->sdata = sdata;
 		netdev_hold(sdata->dev, &mac_pkt->dev_tracker, GFP_ATOMIC);
 		spin_lock(&sdata->local->rx_lock);


