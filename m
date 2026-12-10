Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910188;
	b=Rjklb94K2598ehMIVk+OBJi6yyLCQtGwudLZ5w5X1f3by9lfsDx5mbmzICznpkp8uz+Z
	 F+6ZI1A4dIKtXh4ftZ9LGrlU/iMvWxoi9vRpNR6YjplcOkAk1KTyFbibnNSsYObZ7FKl+
	 vxmc5dcHdTOxJ+hvr+QAEMPQS92tCQGIHti7UY7ltudzN9+6xl3GvqSpNKG41+9xgOLMz
	 fl5ngecgn0fgTJECCWZ8p0G+EhPRSp5usJ/kpFbEFEc6X4G3EKJpS95dvyHKHDw+ZYvgo
	 nh71wSuOFwwLQGj/8wKYIZLLtPSfCyTrVaY+b9k3Uvb5st9/EeBLp28RCBhyRX4Z2kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ynadGbdS3QGDo+EPYFFhybr4orxCxzv3xsorLKTwpQs=;
	b=UQUKz7UbnFZlmdl8/+b0thZ/4SUw2DBpGj9+X7WJixwmaIykq07I/DSqe0F7nJZFRAUD
	 hnopBQrewTvTz99J1QF9c3Xf33wHIQ0TtMAT3C1r8hAQ5lkQ0S3CtN50FpakXyuU2cvr0
	 9X0+v+zs3cK1kkWueU7+yXUXja6GV/irJA/sR5xSzBqBOqdkPGquVLueGWVpTMcfZ0R8S
	 MdshIN9IleL9z7TficBPr12v/87MV6nHqUyx38e0djX0Q/iPRi8vvyaDJOzkTG+NO6kPu
	 Gb6dtNHCVeQ5/rtnO/VqJWLP0J0vOfuEOZ0Q7V7eM5k0ot3bEkuNjhf3xKY51i1qm0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t2gRvleg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760B7606A31A;
	Thu, 10 Dec 2026 13:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t2gRvleg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27171F00A10;
	Thu, 10 Dec 2026 13:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910188;
	bh=ynadGbdS3QGDo+EPYFFhybr4orxCxzv3xsorLKTwpQs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t2gRvlegeuG3dxM9E6FMmXAoRpihfTdXz6U7AAPnhHYK8kPcAx/xQWyVHm2R4B+H8
	 etS1Phsubyx50tzNMFma3TN/8ACYFuaWSGMqiIxMxeByr6OwkNF9E7ARgxUuUBTWHD
	 5LpeJ+lXjeSd7O1T7FntJ4zIEHDJhK59842qfsSI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Louis Thiery <thiery.louis@gmail.com>,
	Pavel Begunkov <asml.silence@gmail.com>,
	Brian Martin <brayniac@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 024/509] io_uring/net: dont charge the folio offset to truesize for managed frags
Date: Thu, 10 Dec 2026 14:32:51 +0100
Message-ID: <20261210134023.913411536@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/net.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1501,7 +1501,12 @@ static int io_sg_from_iter(struct sk_buf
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


