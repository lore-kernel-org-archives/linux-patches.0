Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911323;
	b=ryYAA2g24uFnB22mfEbyhyNNjjAsLGAZjwKs1XkvgxraEHnJlYPrTwuxN5xk2PNsZGA7
	 RM4PdoEPgPPXtSEINqnZPaaCzqpGqgpvy8eF4Tg7oFAkB3EVs3VibcogDxMQsQwyyinSo
	 fcmyj2X8aUJMY5Xh86PNGLbNv4kR/kpz487YlWEJt4pQdh7HIIJSsi3D7Z59lsNJnWjOu
	 RfFoHP7AOc4NVvX9+cTMpYya2H5YQfN9UDwvq9DHSygfRlctyurw3CM/jmmF6zrXdFN6v
	 KRWqAk7G4VBGCoRyMZ7QlezRpqRSo6iS8Q4vbPV4DUjgX7kfpadO0360XkiQFjq82JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VZSA4iBGqUrzMaikhgryIpanpFNkL/O8cfp0j/qwdgI=;
	b=uJRVtGhDAJ8J2Sg1z35uhBkm9J4FfUJxAqkXWc3CGK7jsqicLFZBcQZZxGpKsWcWOZCD
	 wOjiQRvw0gkJJos/rdVH6O8kMQvAvMsPvGoNjh1zEyasvI6bPb3HuKNk8+UyGvpo+gAil
	 vYotSRkq7csFbvZyX38auRzv5KPEpMOJAA92BHZUcDnTCFz05ZJnKRi0qw2C30+HGs0wv
	 mAIOfDOQMUX6cFiChP8IsqB3kJE5jcpeDmv5ccm2xdzcEagsBf6XYMWl8aN7wB31bnwiE
	 v944aVMuSDiOzcUB8O4ifr1NUfFCUoVN1T2M5oFe0PQccSOnvZ30RBus17zQQs7/E2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oPlJ1X4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E193B606A684;
	Thu, 10 Dec 2026 14:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oPlJ1X4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E5131F00936;
	Thu, 10 Dec 2026 14:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911322;
	bh=VZSA4iBGqUrzMaikhgryIpanpFNkL/O8cfp0j/qwdgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oPlJ1X4s6cc1dPCu12d4i1bIBvde6yXQ0jRqKnz0RCjjUZGDnPCQ6WGb3WR4xuq6f
	 FEOzEUiQGq2H3MtDCApv23Yvofd9IelJgzWcJn2I6nwDRvWlHw3M840yai3nq2eG9v
	 lO/nrFmsQEfCqNAIyPcggt7UfdHHmBCNQ4TPTmho=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Sawyer <jamessawyer@outlook.com>,
	syzbot+f16c1b285c9f63994eec@syzkaller.appspotmail.com,
	Jason Xing <kerneljasonxing@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 408/509] xsk: set network header on skb at generic transmit
Date: Thu, 10 Dec 2026 14:39:15 +0100
Message-ID: <20261210134034.207427257@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Jason Xing <kerneljasonxing@gmail.com>

commit ef7bf0628915c18d9391fb0c1fa78b581ab2c4be upstream.

When constructing an skb in the XSK generic transmit path, neither
xsk_build_skb() nor xsk_build_skb_zerocopy() calls
skb_reset_network_header(). After __finalize_skb_around(), the
network_header offset defaults to 0 (pointing to skb->head). The
subsequent skb_reserve(skb, hr) moves skb->data forward by hr bytes,
but leaves network_header still at 0. This makes skb_network_offset()
return a negative value (-hr).

When such an skb reaches a tunnel driver like ipgre_xmit(), the call
chain pskb_inet_may_pull() -> pskb_network_may_pull_reason() computes:

    pskb_may_pull_reason(skb, skb_network_offset(skb) + nhlen)

The negative int from skb_network_offset() is implicitly promoted to
unsigned int, wrapping around to a huge value. This triggers the
DEBUG_NET_WARN_ON_ONCE(len > INT_MAX) in pskb_may_pull_reason().

Call trace from syzkaller:
  ipgre_xmit+0x958/0xcd0 net/ipv4/ip_gre.c:658
  __netdev_start_xmit include/linux/netdevice.h:5400
  netdev_start_xmit include/linux/netdevice.h:5409
  __dev_direct_xmit+0x4b6/0x730 net/core/dev.c:4942
  __xsk_generic_xmit net/xdp/xsk.c:1079
  xsk_generic_xmit+0x277a/0x40a0 net/xdp/xsk.c:1120

Reset the network header so skb_network_offset() is valid (0). For the
non-CHECKSUM_PARTIAL case, unlike AF_PACKET, AF_XDP does not need to
locate the real L2/L3 boundary: an AF_XDP frame is always a complete,
opaque blob from userspace. So resetting the network header is enough
to restore the invariant and avoid the crash.

Note this is not sufficient for CHECKSUM_PARTIAL skbs, where drivers
derive the L2/L3 split from the header offsets for checksum offload;
that will be handled separately after this patch.

Fixes: 3914d88f7608 ("xsk: Respect device's headroom and tailroom on generic xmit path")
Cc: stable@vger.kernel.org
Reported-by: James Sawyer <jamessawyer@outlook.com>
Reported-by: syzbot+f16c1b285c9f63994eec@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f16c1b285c9f63994eec
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Tested-by: James Sawyer <jamessawyer@outlook.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Link: https://patch.msgid.link/20261120073917.63158-1-kerneljasonxing@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/xdp/xsk.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -930,6 +930,8 @@ static int xsk_skb_init_misc(struct sk_b
 {
 	int err;
 
+	skb_reset_network_header(skb);
+
 	err = xsk_skb_destructor_set_addr(skb, addr);
 	if (unlikely(err))
 		return err;


