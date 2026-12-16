Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445456;
	b=H+xpOnTtmEGhGu0ljMKsOZoELJBraK9TUfI4SLnyUbjl/wfkzNqO2R7QmWFW+PuP6xg4
	 84eIoZH5eexaJtlChew7UDOYmuV0u1/IRxjJI4+T+CTGc4vEM2oBn8V4PZfbWguNpplHx
	 00hHCCpu42FowHuia1cb9OTsY+2r4kRBkXL9/w7xFangyxg+3fXKB2L+pkOwHSqcnmEdu
	 otzG5vouffR6vaB2Mdb9G9KYrhD96oUH73NcPVx6TiAn0E9MWtjzBtuCJujODEp8xHuv3
	 VwCFp+8QudWolDPweyZHK9NDK6wj3/H6+iaFtsRr6L8Jq/Zak4R0mc9/86r5duF4wHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LygI4mHYvcy3/BO1s7z2yUcfYKgmL178jXtyeSk4Gh4=;
	b=rXfD9QnOhfv4n9HQ0vJf6kl4Dk3MMDaQ92I/kieSA20jb7s1qjXdkKRumtsqoG9oHDmk
	 LQ0KU/fLiqQjz5zqvE2Tv/TZTDUz6cpwBq+UiTwSjcv2YeVnWbdi4ArMlk6SqY5oIN/bV
	 MJddZoA1S58qo1iOJGE7y+E/hKF+ONJaUZ5H4wlG1SUViaXV7Yd+A7V1wUqLm0TXs39zm
	 tRnbVgT/Ol2K/WYMpeImzQ1lQIOMjOD6F89HMtISWSpwndpNcZs6XAgv7JDZV8OQ2UHdJ
	 Mop0j9Iyq0TQS0iWvFiKYC8xCRkFO8Z2ayYb6WBjKgRkP78xVIex55h65iF2qZezqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZnATvKe9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9E2606A31D;
	Wed, 16 Dec 2026 18:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZnATvKe9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EAE21F00936;
	Wed, 16 Dec 2026 18:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445456;
	bh=LygI4mHYvcy3/BO1s7z2yUcfYKgmL178jXtyeSk4Gh4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZnATvKe9+hFIRQof8nkV2Gpgox4yDK1bdH8RCvhoixdkW9Aor/NZzkDsArMpiUyh/
	 G6Ji8WSH/GDVwVXayqSokbaGC6yTi460EeMj4eHf/PH2ibYi/SbHY8HesymrkCTLFp
	 ancEAnywolnFAEqjhGIEjB0bEsReTKlk4CBTSL7o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petr Oros <poros@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 468/540] net: reset the mac header in __dev_direct_xmit()
Date: Wed, 16 Dec 2026 15:52:05 +0100
Message-ID: <20261216145259.192269184@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jason Xing <kerneljasonxing@gmail.com>

commit 748d6366ed6bd93dd4e5d0023b285ecf056e9d04 upstream.

Compared to __dev_queue_xmit(), __dev_direct_xmit() is the only open
gate for skbs whose mac_header might not be initialized. A few months
ago commit c2707480cfbf ("net/packet: reset the MAC header on the
packet-socket transmit path") solves the case where AF_PACKET skb can
miss resetting mac header if a few conditions in packet_parse_headers()
are not satisified and it will cause out-of-bounds access.

Similarly, Petr reported an issue about AF_XDP path where copy mode
can also trigger the uninitialized mac header problem.

In reply to Petr's patch, Eric suggested to add the reset logic in a
general layer to stop future issues like this happening instead of
dealing with scattered cases one by one[1]. So anchor the mac header in
__dev_direct_xmit() exactly as __dev_queue_xmit() does, before
validate_xmit_skb_list() so that ndo_features_check() and the vlan helpers
see it too.

For callers that already reset the header the operation is idempotent.

[1]: https://lore.kernel.org/all/CANn89i+aacS2PfaMXnimzGgbCLz-JSnqo6QyoS122Gf+kxya3w@mail.gmail.com/

Fixes: 35fcde7f8deb ("xsk: support for Tx")
Cc: stable@vger.kernel.org
Reported-by: Petr Oros <poros@redhat.com>
Closes: https://lore.kernel.org/all/20260817153957.3177627-1-poros@redhat.com/
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Link: https://patch.msgid.link/20261201075731.36746-2-kerneljasonxing@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/dev.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -4480,6 +4480,8 @@ int __dev_direct_xmit(struct sk_buff *sk
 		     !netif_carrier_ok(dev)))
 		goto drop;
 
+	skb_reset_mac_header(skb);
+
 	skb = validate_xmit_skb_list(skb, dev, &again);
 	if (skb != orig_skb)
 		goto drop;


