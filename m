Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439470;
	b=OBC7s0OeC6uqfENBKm/1ttMOXY52q5ygt0t3R9EmFBM+KcVm6x0LJi8JEwjAonZsrY30
	 aQDS4JVOe/p2cOs7e7Bj2Qd01IeU2SvY92PK04KiYeNsSN3+Vd2gg/iMP/bhfRCJzI21a
	 9Gh8PulJfWp3Klqi2UUZpoY0lvtfoJzLxoF02BLLk8JO4+Xs8M0cbxJRijl+6K5IiDc3y
	 jl0pleUbnSlu4djP5sxH3nY8nKkpYlWtX5Nvo3Mgvw4HpU+SYzxRrLSy2h5tOg7uFpfV5
	 DBYgJFuQFBPYpewgvuA9CfwzMKCXPhPA4lGSw1qt4g0L0z5mPwCcbBz9uXaLTtX+Sxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EHRUv6PokzZMfeAe7ybPFqZ3DjYZ+jcqmLwoI2ul+Mo=;
	b=mgc1OKo0bHlXm5sjGVIJKGyJ3gfkExU0hLHiZZgT8Dm25aiSz6iu+KSVOW3vHLXt0Sgb
	 pvmDA4wD9wSBvwfbIB0sFUEyaM+MMB0t6SNncrq/z7IT9LUqh2gVCoexwCs0nV7cRX55B
	 SMyUy/5SuTubAxFLc5ZQJbKc90tAACak6i6FoLsyRH0Ys+LnRVKM0nDwEYtJw6U6l8Plk
	 YJyiYIqrHxT4uAmVu3rRhQaofEpxjOTT7XuuNc6OgxxNy7jn5D4UR4can2BmscD5bj2CA
	 cGbYIgxTnGM/6KV/tlzU3TYJC0WiJlUZWOVUWn4o539YjWPpvCJBHbvEzuWHb0yS5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0soFSOQb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962C7606A31D;
	Wed, 16 Dec 2026 16:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0soFSOQb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A541F00936;
	Wed, 16 Dec 2026 16:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439470;
	bh=EHRUv6PokzZMfeAe7ybPFqZ3DjYZ+jcqmLwoI2ul+Mo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0soFSOQbpiVMiaZ/UAYGG+IeUznkkTMyYaMirpjIBzNtkaRm5Y5qZtdX0K4H182aW
	 Z7ulBTYdFEy7vvOJ/AzRV2fap/XexSoX0Z076oA9tkOGQbY2Dhl/+y/G5N/Ju7v3kH
	 ukr+FyFBrFf9nv9kSBpIRbVZW2/XzwqI8WhHhV28=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petr Oros <poros@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 707/986] net: reset the mac header in __dev_direct_xmit()
Date: Wed, 16 Dec 2026 15:49:26 +0100
Message-ID: <20261216145345.855373918@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -4939,6 +4939,8 @@ int __dev_direct_xmit(struct sk_buff *sk
 		     !netif_carrier_ok(dev)))
 		goto drop;
 
+	skb_reset_mac_header(skb);
+
 	skb = validate_xmit_skb_list(skb, dev, &again);
 	if (skb != orig_skb)
 		goto drop;


