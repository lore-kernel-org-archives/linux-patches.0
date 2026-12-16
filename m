Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435831;
	b=vtGf/+ac0b01DrmUFVWVZZzFllotmWJXBPD2liFy/sLFzl7SgZm5cRK5fU6h79tdBS5V
	 jG3acIIvaHHQfpIko7QIIFp0evQZr6971C+a5yoeLRbOit2IbxdY0wXBxrGMt3eIyvG/M
	 N5bwETMQ7fJEFNx8uUSJeMPQkxHZHlhmj8AtmojnA1jaZb0hRx0B8z5+mudPlmTykwsay
	 IPnc6tIR4KT4x6jeX6r2680bOFZI7g7N5lrInykG8MQtNh1xgQc01qDDvdSDeMehlvZi2
	 Gl+Lfn91lQi3TBdnKAaj0Gp6A0nyXpmSk6UkswlhoEpMwB2EZ6DSSJf/BG88qb6iD+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dAIyuXI3RIO35W1Z27ice10wSV3s0Bocdd9xCcmP1oM=;
	b=OzYP/tTMSaeR+YbET00FUIDRxQHd1Fhq1oZzlpi5uD8d4I2RAB6sa0hOnbeWjKJnpPLM
	 +GTm14JktEf7yjkzfyaSV9okIFhXl/8i1T1nsl3OuMRnD2sp/ct+bUw6f/uFejBIOE/8x
	 nd5wd9reIzw8lRD/S8tm6Ufot7lxlXlVFrkpk22AyDdFGjr48FL9SaISfI5M5lRTZwGkB
	 b5cFJX2R/unocK1KiuuUIQqamlOFE+8+iMxcUcF7//fvfc1K9CnyJN6YXoFrdBpDb+rQ1
	 lSYfV8c6qTvWL2+QHvTgaFMhbQQBsjOJnBhKKjRmvxvh1x59C/h8QIl3+NpBM+pf1ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FLxG0QK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EDB606A31D;
	Wed, 16 Dec 2026 15:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FLxG0QK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1926B1F01566;
	Wed, 16 Dec 2026 15:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435831;
	bh=dAIyuXI3RIO35W1Z27ice10wSV3s0Bocdd9xCcmP1oM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FLxG0QK1d3wBIZ7nTtwFnJAV52I5afqxMoXa47WLav8O4a6hPETkVT9BJcbf/tgYQ
	 871XSOEENT1YPX9ETCjDC3fGS35K6PreuJKTHxjOwYXyTRbGwNRuTGroYFoBkP+lRN
	 rAMdxnPj0yzikshXxyo0/2xP2YS11suqZEvlPaUc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petr Oros <poros@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 0839/1124] net: reset the mac header in __dev_direct_xmit()
Date: Wed, 16 Dec 2026 15:49:40 +0100
Message-ID: <20261216145403.851877501@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -5046,6 +5046,8 @@ int __dev_direct_xmit(struct sk_buff *sk
 		     !netif_carrier_ok(dev)))
 		goto drop;
 
+	skb_reset_mac_header(skb);
+
 	skb = validate_xmit_skb_list(skb, dev, &again);
 	if (skb != orig_skb)
 		goto drop;


