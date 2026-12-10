Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910929;
	b=tb0rD91ScqFeV2FeYGGBE5ShPTHsgfMsk/yOtEUFkilfIVk4+aIgN93cfj+vjPzT232L
	 Xh6470d1h4KIIgYFROGHnEzuu8CVEicKhsPMQ5Xjqm9QYtxUvcN1QziXMrGOHc5LjRLYz
	 hQ5UlhD6jfB/aLFx4TM+c2hStCLg3E52f20uqVduF+b/FN4Fz0i1ad7Q6Q1OQEQkVAC+c
	 2PRtmYXwWx7otJaJVBgao5sj/KjTsfOCeaBD+tpEVc5PQOyq8Oo6WjBMxTtFPR4k+dBDq
	 QF3qJChicSP/MTknWRQVoJ0uU3n5qD5NBVrTUO2oxEVz8kopxQMyhcVoKvz782P3mdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XGu73jd0uo0HsYnLs6ytQ6zNnlhXscbxdYvowni88hI=;
	b=HWPq/hmN8ZoG0FCKHjcm1+ViJN1GuCJLHyh3el8Dr5xvjh0RSCwnWHlSSmuE7vkJ+rsc
	 mefDY4jMerSt1+MTF/TIT4mp50pd33OmWy8c4s9qe4nGa5WzdIUhehJKvZOCw51v7W8Ag
	 +k6OyW70R/5CWBYSXOVGEx+/knuE+R0HKUdilm2cQq2M25L2F8+M95ocTHPaUYhdHy3T8
	 /aRq/21qyIIaI77ntZmf+PnC8J7kFVwzIlb8UDso9FVRQxBZn5R+3pgAILD9Mam8ggSMO
	 tPlKwj6+rvs3YxdytYdJNqnfC3xr8fIsgkzKgp++BsPeRsOpQIfg94DOYDuSoxtbS6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lgqffRwy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA12D606A31A;
	Thu, 10 Dec 2026 13:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lgqffRwy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AC861F00936;
	Thu, 10 Dec 2026 13:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910929;
	bh=XGu73jd0uo0HsYnLs6ytQ6zNnlhXscbxdYvowni88hI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lgqffRwyd1SSa4qEQiRmdUxzIVbbuS1QYMqIaHWRGQdXRabM7NCJmPAni0tUphq08
	 xYHgpwq0QGZPO6aZY5kiaBLHuayXw0h46kiFWthK3v4GwK2SKJYUi9nPuYKhW9ZS6J
	 ZBhKla8eWOJFkv/tybMXantiiwPlnhmx4aGtnues=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ryan Prinz <rc4d5a@protonmail.com>,
	Alexander Aring <aahringo@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 248/509] ieee802154: 6lowpan: validate fragment offset against datagram size
Date: Thu, 10 Dec 2026 14:36:35 +0100
Message-ID: <20261210134029.945638902@linuxfoundation.org>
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



