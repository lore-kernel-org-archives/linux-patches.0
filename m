Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382611;
	b=zatFRc30rgfYbVXdyUMoSGYFOdqc88YmJk3AfxKlzak4KVBhaMTSoZT1WS8tRV3xLmD7
	 Z7feWPfYv8VjvjLsXm/M5RVZzm0wG5x0uHarYN7SwCRXJKbDwEV0ulJ7l8GCmO0UZy6Aa
	 6e1Fm8uvL6JnTvbJVOv2j6zoKqQex35brkU2uWdAJLkOsfUmy8oKI7U9qGWzTHOoiOiEy
	 qGJU2y8F/vSCMhoa2POr5WBdILwZ09lJZF8JCw0XRFL/z2aYfMGSd6SYUjJdkbn8HZYt/
	 un9veZxPh44CGEGBjoG8qz6ABHjXgAxmFQOiz4JdqI8ozUblvtoPt2ry2B+4oi/fdJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/HlBK9oFcxISjtx2Y33Rj9Sk6sMZ7EmTc4h+lqoCJc=;
	b=AF6ZdjrroANBZAPFez53LrPj183rBMF3rMouP4f/rc4K4VLEusWtrIST1TGgXVzz47z8
	 IeUPbrfRcr3XaIP/cGPMUCsQ9+djfCydUkmufXGXJJrQ4WDzdqcRVGShxYBTgzfnX+wjv
	 IFD2FoJsVS4YpO91RzEnU+gXrmtE1MoxGPEt8yj4uDBJz31e0z6iM33uiLZnuHbhrT5sq
	 4NCRSxGe8ymeRng+3ZUAtG8EPQxUL84Q/WCCFgVRC/aGT7nCFMTwJAF8fcVx8Ke5QwvgL
	 NSkajIBkFSWX7vKXAqG8YnoKPnOl1Q8pdolxiRj0NzvZc7PSKbfe8QN+AQ+guWLAJqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q5rzGiiw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A952B606A322;
	Fri,  4 Dec 2026 11:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q5rzGiiw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3AF51F000CE;
	Fri,  4 Dec 2026 11:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382611;
	bh=d/HlBK9oFcxISjtx2Y33Rj9Sk6sMZ7EmTc4h+lqoCJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q5rzGiiw/91w5e+F6Nfok6HwR8PDY24Axrr+xGSocq63ZF+ESChh1sAoSFEGIboRA
	 ZJcZ5l89Or5Ui4I1OzSWSHn28c8TGVwimXJtm1qexdTYScgb75B08ZF97lqeGeZxaP
	 IIju48kgog4bb8pk20ZIiFO+miEaXbnDwx8wqN0A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 527/703] sctp: use skb_set_transport_header_careful() in sctp_v6_err()
Date: Fri,  4 Dec 2026 19:07:06 +0900
Message-ID: <20261204100641.810629700@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

commit 13391f1a8c584e7c1addaea3fd47105d92cc724c upstream.

skb->transport_header is a 16-bit offset from skb->head, and U16_MAX is
reserved as the "not set" value. skb_set_transport_header() silently
truncates an offset that does not fit.

sctp_v6_err() stores @offset, computed by icmpv6_notify() from the
extension headers of the packet embedded in an ICMPv6 error. Should
the value be truncated, sctp_err_lookup() would read the SCTP header
at the wrong place.

Since commit 3744b0964d52 ("ipv6: Implement limits on extension header
parsing") a single chain is bounded to IP6_MAX_EXT_HDRS_CNT headers
(24576 bytes), so this needs a large skb->data - skb->head on top of it,
for instance after several nested decapsulations, each of them possibly
pulling its own extension header chain, since @offset is relative to
the IPv6 header embedded in the ICMPv6 error. No reproducer was written,
this is hardening.

Use skb_set_transport_header_careful() and ignore the ICMPv6 error if
the offset can not be stored. Do this before changing the network
header, so that nothing has to be restored on failure.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261113124625.4010206-5-edumazet@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sctp/ipv6.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/net/sctp/ipv6.c
+++ b/net/sctp/ipv6.c
@@ -170,8 +170,11 @@ static int sctp_v6_err(struct sk_buff *s
 	/* Fix up skb to look at the embedded net header. */
 	saveip	 = skb->network_header;
 	savesctp = skb->transport_header;
+	if (unlikely(!skb_set_transport_header_careful(skb, offset))) {
+		__ICMP6_INC_STATS(net, __in6_dev_get(skb->dev), ICMP6_MIB_INERRORS);
+		return -EINVAL;
+	}
 	skb_reset_network_header(skb);
-	skb_set_transport_header(skb, offset);
 	sk = sctp_err_lookup(net, AF_INET6, skb, sctp_hdr(skb), &asoc, &transport);
 	/* Put back, the original pointers. */
 	skb->network_header   = saveip;


