Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914337;
	b=qflF8yxUunhwwXGxHPi3VUnWJL/LTN3sGDcFhpG/01545wHFw1cKaWEXoDQwlLsNHO/k
	 8wBtNqCVD/oAZ7bqiDMwZdPra+m43BfbAcmV9PMMw8udl491WtJHKNp2FdYancZUX+c7z
	 wcQNFGbuzAdxQFt8zmnUKIIkpgKLgEHPMaUzm6+42JRgXKiV/82543DSm85AwWimGINj6
	 h9KLFhd+1p+4E7BBJEu8VXIK3eSmV3ry40aDkr6N2Lt96D+pmNJoSRrncBdcz2yNaQLjK
	 JGes/cPx1ZUZCPHdISKglwqW8dTAf4YyWpv6AM78pwkRUN7Q+2wNM/H79IWIkC5W2jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xj0x53I6BBLmhcIAsmi23vMXkxkqwJoPeuTnDjKqS5A=;
	b=Nh4um+tO/b2vBwHY5jxWFrJ51YL0NIWUagDexuDF3vhOgb74gmdvcaa/kjPoZ0OlFS58
	 pTLLi6B9EZ9axTcF/FlZPYY8e6kk2Zd5/lY0c5tJLCoJy/X6lpO8gTUwHfdAueMcM3WMe
	 jc7IjI5pEE5xFQArH9Q5ZpwjrkA/54HGwYUmFPt+eyJQq1GiUhuQ5zVK/GB+X9KbdmYlh
	 RpqnMJYQRTv+Y667f7gcpsX1eMr8ubrCQ7pVHC8YKzhG0Gf82MUuYfpsltE2aLAnMgrli
	 ow/A8cz6Og1y7cUdEcihnDF3uvGm4xIkqxhPOcd3/Sffr0Q4GyA9MRLGsnoQozl4BBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lUhxWR8h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72405606A31A;
	Thu, 10 Dec 2026 14:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lUhxWR8h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50E61F00936;
	Thu, 10 Dec 2026 14:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914337;
	bh=Xj0x53I6BBLmhcIAsmi23vMXkxkqwJoPeuTnDjKqS5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lUhxWR8hsEUdWzGpWxi/LeR5uZlXWoFKuTdqXdXBjjHJmi8bjvKk+eJJwmTD1KX6K
	 fVckggmqR+ghIuez77gm21pV/cYWXoLXEztNBCk7BmAY2pHQiHCmns/ATvZZh6IfM2
	 lZ9LGi0VaguTZ6uGeRftIdctHsZRdXia8ukpf0LQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ryan Prinz <rc4d5a@protonmail.com>,
	Alexander Aring <aahringo@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 233/592] ieee802154: 6lowpan: validate fragment offset against datagram size
Date: Thu, 10 Dec 2026 14:35:04 +0100
Message-ID: <20261210134038.384254891@linuxfoundation.org>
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
index d4b983d170382..ed8e5ee5e9cc4 100644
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



