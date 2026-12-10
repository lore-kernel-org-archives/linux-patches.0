Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911652;
	b=Rp48wYfa42MVX5r6O1FYWgf3nmLHCQPeqW2vNqvy9kcJIYFgq/xnMuGA4Xp5TT7SE0+F
	 emhTC6E6SCOvBgwCo2d5no7ZWGsvaTRp6I1CEFE8RS9bDcJNs/KytpDV0c5XGm5/SUXlp
	 zE6HgVDzQxaJe34LhBidcptlcPPCuDPQtUbzJJGdItSgpMcClmg5RRal8MPwpqMqXNDUu
	 2rA3FB/3P74yxqQkSK3miCNotqvK4FmCvlrqDAzrZf65EAScTiAXAtP8hxgW/RiFHckcp
	 DrTjA0OOXCMpE5Wkv+skV5qDYnhzA6gBKPKRBXhlfeR7+z+ArLiAxqkH5/D0flx4SqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gG42n9lUMCJIwWPFi/V3zuXMiyutc3h1oMKM55aoMvo=;
	b=L0A8KeFKb4uWkDRd9W9txDR3UKxMXDv/uekROAAK4PuaaaNM3T5j2QkY10lFcIHtNLPS
	 CXoN6P6h6L/ceCVNu4a1YFkez870FGao9jKQuCz3qJ7ySu6lmqcom2l5EW3bnhEb80Qki
	 gAPPCdZVDQ55v9OM/ikvhas/QHAYN8BzGZbEE2FAKaHJFMMCMy1U4hG54e2HCs1vU9Qe7
	 0pNekMBWQCGpvgqSK+ky6DCYJFmIt6As8qJS/bJzmdjbQNYKc7TEO8Ndrfh0G/4sGRKUm
	 mIU/4C/cFuomq7l6hYweCFQXn2VcP7GNIHUEHbvpn9JUaakkmfCNvd/8BxWJAmKW87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="afKkKwX/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2F3606A325;
	Thu, 10 Dec 2026 14:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=afKkKwX/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9C71F0092B;
	Thu, 10 Dec 2026 14:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911652;
	bh=gG42n9lUMCJIwWPFi/V3zuXMiyutc3h1oMKM55aoMvo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=afKkKwX/2Rm2rIbYWVXhEcRXMUH1FY3a66B57giWf5SdZAifVda68TFAW6V8i1Xsw
	 67x3G1YMWvQIx09TxQUalLihHTjvMQ4H0x9VAgY7LGtCYhM22Z+AowOJdljbRXN/B5
	 cRI0WaGR6DtMUrkHxafZeSgTnY4+cdiOL82U/5OE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Louis Thiery <thiery.louis@gmail.com>,
	Pavel Begunkov <asml.silence@gmail.com>,
	Brian Martin <brayniac@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 035/588] io_uring/net: dont charge the folio offset to truesize for managed frags
Date: Thu, 10 Dec 2026 14:31:47 +0100
Message-ID: <20261210134032.915533442@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Louis Thiery <thiery.louis@gmail.com>

Commit aaa55c8ff9147b1ce1ba50267aa9f080d469a963 upstream.

Registered buffers backed by huge pages are coalesced into one bvec per
folio, so bv_offset is relative to the folio, not to a 4K page.
io_sg_from_iter() adds PAGE_ALIGN(bv_len + bv_offset) to the skb
truesize, which charges the socket for the whole run-up inside the
folio. A 64K send from 1.5MB into a 2MB THP folio adds about 1.6MB of
truesize, and sk_wmem_queued fills long before any real memory is used.

The visible effect is a socket that looks full: with a 2MB send buffer
only 4 of 128 queued 64K sends complete before the sender blocks,
versus 30 of 128 with the same buffer registered as 4K pages, and most
pipelined send_zc requests come back short.

Only the in-page part of the offset matters for how much memory a
fragment ties up, so use offset_in_page(). This matches what
zerocopy_fill_skb_from_iter() charges for the same data.

Fixes: 57bebf807e2a ("io_uring/rsrc: optimise registered huge pages")
Cc: stable@vger.kernel.org
Signed-off-by: Louis Thiery <thiery.louis@gmail.com>
Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>
Reported-by: Brian Martin <brayniac@gmail.com>
Closes: https://lore.kernel.org/io-uring/CAC+fX10wVVSqGnfCg+aazorsCxB34sUDV-XJiBPd6R3Kuqc-7Q@mail.gmail.com/
Tested-by: Brian Martin <brayniac@gmail.com>
Link: https://patch.msgid.link/20261119232935.1708458-1-thiery.louis@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/net.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index e8d5d17fc754b..f9ec1e709ef82 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1484,7 +1484,12 @@ static int io_sg_from_iter(struct sk_buff *skb,
 		struct bio_vec v = mp_bvec_iter_bvec(from->bvec, bi);
 
 		copied += v.bv_len;
-		truesize += PAGE_ALIGN(v.bv_len + v.bv_offset);
+		/*
+		 * bv_offset is relative to the folio for coalesced huge page
+		 * registrations, so only the in-page part of it matters for
+		 * how much memory this fragment ties up.
+		 */
+		truesize += PAGE_ALIGN(v.bv_len + offset_in_page(v.bv_offset));
 		__skb_fill_page_desc_noacc(shinfo, frag++, v.bv_page,
 					   v.bv_offset, v.bv_len);
 		bvec_iter_advance_single(from->bvec, &bi, v.bv_len);
-- 
2.53.0



