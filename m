Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917306;
	b=1jL8eNSfSfRkpR5aQYtMI3Mp4FJG2E7nBo9sgTUT097rs7/GbL6Os/yQT7oVZwjRlnmP
	 i5SW+V3Ga8M0K68gQ2jFSjKm19Nk5pnrRAiP3bJfBJ9XFLqNUjSwtOAJa9hACNWukeNE3
	 h90/1YNhwWe48oDLOJ0QMFPzDpUlbOiolpTB0gvP0GzC2z1ZMZyHa+SBUCIe8amMZNw8e
	 P89zD5in6wr/OG+BqKfzFWmxlp0Oh+Qx4TPnuRP/1PP34KumL/IVPgPApasVwN0dy0iVU
	 MF0LmoW/Gfo+cwMXRqrVY8UEMTesONhNS0XER4jpAkNb/PNsfEZu6kM8LsWBkCh+Flg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=17Sb3Kct5+veslQG8x8oX1fFpjolp5NfOGeUniiR7Uo=;
	b=zdocsbmSx65+hoHcwth5jyUGDgk2S2k9fYilsdNyyNsAk97SCvOCifQpIHoUa0bxqq8d
	 q4NiqHHYJLF0P2C7hW2kal6mjTsRLmRih18XjeI7eQhO4RJSZq7oXjvVJ3vGr4uUyM3Rf
	 qtA7zk7IKhffDlCJMTD0O041EL6yP969F4gFTj7j7cqFMjP7nxq+ZLsK84c+Zjx8EjvcW
	 6d5pbzn4TNm7rIWKiTfhsrK1GzatSZBW7Z3VQ0wEilqsTKeP8Itx0IOjiW+Nt+86eYmcr
	 siJalA2QeiOvFN2cEtRYxO5fg5CVtrxPGYS+k1E4dQJApeJSShTXLHpVqU1W367reLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g4mx+oSE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02DA606A31A;
	Thu, 10 Dec 2026 15:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g4mx+oSE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B6E81F0092B;
	Thu, 10 Dec 2026 15:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917306;
	bh=17Sb3Kct5+veslQG8x8oX1fFpjolp5NfOGeUniiR7Uo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g4mx+oSEQ19YvTE5FSldH13a1pWV0YLof19bxxKx6pKD13Z3bfs3Xm7BACwKhCGmS
	 thl+9v8+tCPQfnwq/HOKmjUdm/ZZdX0ayFj9QJfNS0iKdYxWvD8X01ugRpaD6chn0u
	 Hhdsjkt4wLmFVcObmDpswjf5bEKn3/Tg2w0CQVN4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ryan Prinz <rc4d5a@protonmail.com>,
	Alexander Aring <aahringo@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 146/443] ieee802154: 6lowpan: validate fragment offset against datagram size
Date: Thu, 10 Dec 2026 14:35:49 +0100
Message-ID: <20261210134023.936097697@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ryan Prinz <rc4d5a@protonmail.com>

[ Upstream commit 9e16b3557ceded4a21ceee30ab8d39cefed3ee6b ]

A 6LoWPAN fragment carries the datagram's total size (d_size) and its
own offset within it. lowpan_frag_queue() never checks that the
offset, or offset plus length, fits inside d_size, and never rejects
an empty fragment.

A datagram is considered complete once enough bytes have been counted
(fq->q.meat) toward d_size, regardless of whether those bytes actually
form a contiguous range. So an out-of-range or empty fragment's length
still counts toward completion, even though it doesn't belong anywhere
in the datagram.

IPv6's ip6_frag_queue() already bounds each fragment's end against
IPV6_MAXPLEN and rejects zero-length fragments; 6LoWPAN had no
equivalent checks.

Fixed by rejecting any fragment that is empty, or whose offset (or
offset + length) exceeds d_size.

Fixes: 7240cdec60b1 ("6lowpan: handling 6lowpan fragmentation via inet_frag api")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
Acked-by: Alexander Aring <aahringo@redhat.com>
Link: https://patch.msgid.link/20261124074531.1701179-1-rc4d5a@protonmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ieee802154/6lowpan/reassembly.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ieee802154/6lowpan/reassembly.c b/net/ieee802154/6lowpan/reassembly.c
index a91283d1e5bfc..6fc6368034461 100644
--- a/net/ieee802154/6lowpan/reassembly.c
+++ b/net/ieee802154/6lowpan/reassembly.c
@@ -100,6 +100,9 @@ static int lowpan_frag_queue(struct lowpan_frag_queue *fq,
 	offset = lowpan_802154_cb(skb)->d_offset << 3;
 	end = lowpan_802154_cb(skb)->d_size;
 
+	if (!skb->len || offset > end || skb->len > end - offset)
+		goto err;
+
 	/* Is this the final fragment? */
 	if (offset + skb->len == end) {
 		/* If we already have some bits beyond end
-- 
2.53.0



