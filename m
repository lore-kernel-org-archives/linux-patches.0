Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915637;
	b=DNmzR96yjFsp2ykCBD0NrepfzRLzH52PoGV98WaB59ioe95zQmWmlE60JmL361FHmgYG
	 baM0t4B3ZM9gzB+lOGG1gPOtl5CfuCJsmMU1BtWeuzRV1l/wBM/7A/ickxcD+nNJSM/BN
	 LvMaSr5rGXCdcS2hVbzrMzWZXsWQ1XR6hTW6sqhaMsP9DCtmZhk9OPkt0CKTQhWzZNydd
	 SDhx4y2ykR3cTkTl5qn1vyN9d2dLsX8QqWFKZSv2Zm7/Uv0xGund3Zj+doUfI/NDbpxyW
	 fHGTs1Jb/gYGO7EZXGBc2dvVDzpuV56RNV8gUXFXVbEvu7at6WTBzVfT2CGO4FtGEiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iONZc2Hu/l1CCgiYfFkBpmP7pL+KChrjEWm+rMM+zyA=;
	b=U8ulbF3pRDUszhkXhLPQLWvbKE6AP3ku/tVoMM6KQYT+nwMbZ8IyDwx5TGWsG+6qEZev
	 UHxJv03FuGYqk5vnjM8G5wVmzkUplFmhJ9yO+ygNe5IpIWMqm2tPH4DmrLOOHYV+hm5Gj
	 hOPzBgEh0C6yc5L9U6zfL0yRlcLMnQO4TMkTq+sgx619N0hqfkx0++vP7bSBQs+Snw7V7
	 sYifiej0KYhR9cSanQMfOVaBuveJUKrJCRZf37ea1W0uAVtctw4DmF8ihynGjBdz8WQ7w
	 oD/jMDdRozwU9UqLmEMoRWYnnPP0TwYvjwmhCpaU6qg8XlB+AtEkrpZawNcmoi+siFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Po0tCxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06245606A31A;
	Thu, 10 Dec 2026 15:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Po0tCxD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3C81F00936;
	Thu, 10 Dec 2026 15:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915636;
	bh=iONZc2Hu/l1CCgiYfFkBpmP7pL+KChrjEWm+rMM+zyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Po0tCxDRZRAiuFSHDCzjgGifVPkz6TOQ7dDkNUq3U3tEQmhs3srzr75qC3dvXnAC
	 MMb5wOk0owEiUNc27PGdjPI4L51USDI6YMySscsZI++YL07j0hN8TLRRRgW1IeRGlV
	 VwE25u3CN+xb8Q9qiO2YbZbDcyp/cz5PD8gfkqvU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 066/502] sctp: use skb_set_transport_header_careful() in sctp_v6_err()
Date: Thu, 10 Dec 2026 14:33:34 +0100
Message-ID: <20261210134024.926898361@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 13391f1a8c584e7c1addaea3fd47105d92cc724c ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sctp/ipv6.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/sctp/ipv6.c b/net/sctp/ipv6.c
index 819930cc4207c..7f0081ec62f66 100644
--- a/net/sctp/ipv6.c
+++ b/net/sctp/ipv6.c
@@ -172,8 +172,11 @@ static int sctp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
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
-- 
2.53.0



