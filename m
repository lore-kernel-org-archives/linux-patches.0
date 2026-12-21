Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869470;
	b=elg6vjxcB4t2dhSLUcUE+5g4vJP1cZHJ+zbElhTzQ42hiRBntxt5GNQ8h9LZK6Foz3jM
	 cPEyLPmB1Aw8aBrS9X8ZL17Cz+N+44wKAowH3yaOxG40zi3E5HsgySSRAjU7MSqV5aUJm
	 hBeforjZe8E4mVpfpFPwrsGufUgHnQ/Kw+iaOPfGh8rYvzBAg52TqGnDF6tl2iYRYVNL6
	 bO1NmrWyW8fWFNfxhL4HSI7BLr7+CIp8AqmWMQUFZ/6gdhjYOw3scWVRrnJQEdryhf2/O
	 nt+WWl31XjX4qjBGvkB2e1cjosXIapFeHMKx/JM4mg9MLtDjUovSzfPI+qwYTjaLUiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zEbgHZwX9fOb4KU6JOM6dOSbB92vtWnOUUMOolrFVqU=;
	b=eyOGuVr3YiiWMVblAid45HB2cHpwuoVYykT+cpQwop8NT80mUQ+obQd9XiE1IAVeVTZx
	 u5GxvY2NuFHAd2gY4eGtmRcDjrgady3/bHoo+imuVAbtTEqBLr03rbu6f370wjCaQOz+H
	 Ucwazvy9fkDBu2r4Nh3aG0Y+pzqui1CWVqRUJPY5gyosb9FrRuyyFAljYoFRhAT6WceZ1
	 3fodgNlaW0lQUYPY6PY5joOkkV/v9zVKUZYNCNQxshMKoptAjUcinRrTUeWH+l4Fuc4KA
	 L/uBYDILk51I2Wmgdbrs7uyMO027Rv1z6gCP5VKe65719j/SKfLdMtDHpC6WZeTGpFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H09W7ixx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C004F606A333;
	Mon, 21 Dec 2026 16:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H09W7ixx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5C61F000D9;
	Mon, 21 Dec 2026 16:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869470;
	bh=zEbgHZwX9fOb4KU6JOM6dOSbB92vtWnOUUMOolrFVqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H09W7ixx4hTp4rkg3Rl4pQG6NT6n3hrkz7YogGRkhmxIXms2XHe7RW9/um9cvlgM7
	 hC+yJyvosRDLv6x+NWkupcWEl/zl7nT83mGDTNCtE49W4+0qi6KAEnqqjCS3sfkPtr
	 aqnVqzvzc4hLlBVX7nOytE2XCzfTJu1KjGpj/bnk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 049/336] macvlan: drop the conntrack entry of source-mode clones to fix a double free
Date: Mon, 21 Dec 2026 16:49:50 +0100
Message-ID: <20261221155104.467658148@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Juan Agustin Niccolini <juanagusnicco@gmail.com>

commit 3b06e1686f150fe7dd68d44db88cb9fae805eb89 upstream.

macvlan_forward_source_one() hands a clone of each frame from a listed
source address to a source-mode macvlan device, while the original goes
on up the lower device. The clone keeps the original's conntrack entry.
That entry is still unconfirmed if tc act_ct attached it at the lower
device's ingress, or if the lower device is a bridge and conntrack ran
on the bridge for a frame to the host. netfilter treats an unconfirmed
entry as owned by a single skb: nf_ct_ext_add() moves its extension
area with krealloc() without any locking. When RPS processes the clone
on another CPU, the original and the clone can do this at the same
time, and the old area is freed twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x1c6/0x340
  Free of addr ff11000010c04200 by task macvlan_source_/215

An unprivileged user can trigger this from a user and network
namespace: RPS can be enabled there for new devices through
net.core.rps_default_mask, and an nftables "ct expectation" adds an
extension on both paths.

Fix this by dropping the clone's conntrack entry, as __dev_forward_skb()
does when macvlan forwards a frame between its own devices.

Fixes: 79cf79abce71 ("macvlan: add source mode")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Link: https://patch.msgid.link/20261204152345.9806-2-juanagusnicco@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/macvlan.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -415,6 +415,7 @@ static void macvlan_forward_source_one(s
 		return;
 
 	len = nskb->len + ETH_HLEN;
+	nf_reset_ct(nskb);
 	nskb->dev = dev;
 
 	if (ether_addr_equal_64bits(eth_hdr(skb)->h_dest, dev->dev_addr))


