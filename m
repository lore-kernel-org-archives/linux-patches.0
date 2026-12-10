Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912206;
	b=j1F83VaKsy7c8mAqXQh3So2INEPLE+9mGRnlsU5e6Fv4g8glCYN0GNg05PYvAwe95rH3
	 7W0m0rcpYJ1w+oFZ0lCApj5rTooDgNZjy2srA7QxWT5syVeXsWzfasM6oJFkqEKVslMgG
	 B5QiacnCEyl1OmGAJTkmPrPO2gUoo9nFBn9fu/4kLzUNfUgykiSHEDRHD1Uhy3sBY2CTd
	 Zh3I20BncKNMSeT7fti6JDO3uwEJXwDQMGOxeyNrcsLKYCBSu3zD7A0k9jrK1J9qvauws
	 596MpbOuVvHfYWsUjXb9wu8o86ocjld/I/teAWeugdC9rpfrRs9YW5MQRcZiJKqjS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iMUddiu+uJRz9onzugHTFRbEbUoQITvRWhYi9EfCPnY=;
	b=Q+5MMHpipp8+VIQHjfWVvgQN3ucog9JTxYf3DdKqstLqjlv+UxD86NHFAJ2j0sj92gLn
	 cByu0dXOcl9XoCZcfAFMvguCi5MBsAthVxVZc0KVNU0w9HzqfjLsmL3HMQ5nk8KnCFTEH
	 5b4/oj7RD9PAoU0Ybr0JHr0VPviNwzLdxLIeXxoPjtf3N+hn0mF1JOAT16CMaczTiCcwj
	 MhddYSQjcJ8gA9i91XWX4aeQMKBaZsRJQ6TjD0/KsXBSBTQmEScXTtKJOC+Mroupr1hPC
	 nOgRfOkSy6MKSsJbbGs6z2U94PGdlEaM4+gOHZeE0mW+83o5Hyeb5hxTJKR5805oefQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DA3IVLRS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC582606A31A;
	Thu, 10 Dec 2026 14:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DA3IVLRS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52231F0092B;
	Thu, 10 Dec 2026 14:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912206;
	bh=iMUddiu+uJRz9onzugHTFRbEbUoQITvRWhYi9EfCPnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DA3IVLRSXw6X0dQdvO5iQ6PGlPzBe5s+0T4RGbE/iWor/KDMDbNxPpOlZpsny9oTk
	 BXq2cCoW2fZbZLlf4ZlyLy8It6cqTryaqSLKI+Cl+CSPLX6mdrRJ3JFHef7Uou9FQV
	 xCSyzTzTDVbDnPimY1uiKDBG7Suuf+XKkFgfDG2Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ryan Prinz <rc4d5a@protonmail.com>,
	Alexander Aring <aahringo@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 225/588] ieee802154: 6lowpan: validate fragment offset against datagram size
Date: Thu, 10 Dec 2026 14:34:57 +0100
Message-ID: <20261210134037.877721452@linuxfoundation.org>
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
index ddb6a5817d098..4edd307000c88 100644
--- a/net/ieee802154/6lowpan/reassembly.c
+++ b/net/ieee802154/6lowpan/reassembly.c
@@ -103,6 +103,9 @@ static int lowpan_frag_queue(struct lowpan_frag_queue *fq,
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



