Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913893;
	b=YjvufEZ2HurbAWq24IPZ9Aa4Rf5ardFWBuK0PMH3TkD9Z0BZEqauFu4vNyNCeI86Ds34
	 jYFwCdQlTMM6qNO5aGN8qR+UYFtLBpYq2VWru/eqnuDilb3eDPHKPxURasr1pP48i5CyM
	 3z2fzbl3xi46BuPi8yCJj77fAjPc3KAo15vBTgnVqSDTcocm8DuGbPk9XW8zX5b+eNeDa
	 QEHpIEEsWCwsZJ6VmHU9IXAW/PrmOFi26f1jFZD970C3fel6oL0Cb2gG9GixHprSKlDa0
	 57dIm1nUPlwCo9M6OzXzIplUGpob3NbPLpl/zXkMC3QJ9rZOwuJdrb7tDmpfLwvtrmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b+Za16XYJmxZsJYl9fDoNwNbyHEZnFLcA7UGmUyto9w=;
	b=VDkWYQQmrRYeTVUG/3cR5XrDMEQtHAQBAu7dWXVIJGfN8RaeoSqhbBF39vwyJHnTAot/
	 euTuQUmoflloe3nAHiSxgxf/N4H5wD0cCB7sUs9+IkyshvNtY10FREHdLAfBOkcIy5WOq
	 4hhh8ZXKAvPU4dZnnJ9S+CVHfHlrpJaEJoYlIws0QQtJfN8OqtUBKkiF95oX7AoNBtRZj
	 CEFu2Y6ZGqckWpg6M8XPdcoNkmLrlxxpCDF31NHyLtYkU39qhprPcAapMKdt2BYa/oht/
	 GfRzVepAopJqukNLLG95bcZvbCULCnmlG11gu/1oPn/bXLd8zYW+t5RFp3jOGFr6wuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oDzdX7oZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BC6606A31A;
	Thu, 10 Dec 2026 14:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oDzdX7oZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBB021F0092B;
	Thu, 10 Dec 2026 14:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913893;
	bh=b+Za16XYJmxZsJYl9fDoNwNbyHEZnFLcA7UGmUyto9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oDzdX7oZ+v2mf/Vp9k7HHL58sp8KU3zZIAfhP4oVgqZ/Ljy8TbHfY6ncYJVJEbPaY
	 RY+3pT9QVJRrFb75GpeEItl8ixtBiEEjuLalZAVqD+yFmw5a7ybMhgRrFe5NSvEWYk
	 m6TgRCcHnRBKJws1bHHhSPauEnvmvCA8SdH4IEgk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Louis Thiery <thiery.louis@gmail.com>,
	Pavel Begunkov <asml.silence@gmail.com>,
	Brian Martin <brayniac@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 074/592] io_uring/net: dont charge the folio offset to truesize for managed frags
Date: Thu, 10 Dec 2026 14:32:25 +0100
Message-ID: <20261210134034.277113159@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index c6512064bdda7..53773b0d52760 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1414,7 +1414,12 @@ static int io_sg_from_iter(struct sk_buff *skb,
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



