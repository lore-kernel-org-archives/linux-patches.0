Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917529;
	b=5gqbx2I/LzTgvXBpmGf7w/UQnRQvYAUMFq6KYwucedo9ZNNibPOXRdv0JnxeT4hLySCa
	 +sitWTVp0isaqQTWT/K3jItklD4OEAk3E+mAXEfFop4BnqJBUlYry0R5F/ZYOFJq/EueN
	 KJft6JxOWS83ff6rEJLcF+9K6/YzUK/cQYg/X/nCh4wZKPnvkuzITsbSZb/OQFmvepdN+
	 rMSpMzSYix3Riro/ZywBqRNh5ZA4GYV24Xzb8jN0ZpxEwkNz8DDkV1CJ3lfcTpdL+rQgI
	 sp7ej+1oGy8xkwHBL/tqrrsp9lw7YOdSyH4Z/YRIenvJ+0icizsm/wsKgaLRlmt5a0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v/gmz5vdxPxJbkn06LuOUMeladGAxJSKH9MifCbPa8c=;
	b=KMol9g+q0V+zmZXlP7wQghzrQHRrAfINm47RO+5aTuHl2u5iOpUTx+RLtUVpGhO5LxKX
	 UuSFnRRVChxNfcEWcIp+ArCdztoHOQmIztPrZx/BEq/aPltxarfYdsLwBo8QYYvH8THgk
	 iUNV5dW9Gm8aPdINkYq/6GlbVNI8egzFCMbCNFUdA2IXnZN9DinNNloLUZ32I5alqFfsx
	 /zGSVt3s679uHMW/iGMDi3PpcMM52CzpZpP6rsotiU7DvRHGA2tncuRoKh+Cx6hN3VWSS
	 9AwqPNFm0Hm5Z5jEBYJS46fAKPYRsqYGWlAMbqJ8oyjOwEDNgM6mYhL2dSDocm4sv3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UObj7KRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEE0606A31D;
	Thu, 10 Dec 2026 15:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UObj7KRy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739A11F0092B;
	Thu, 10 Dec 2026 15:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917529;
	bh=v/gmz5vdxPxJbkn06LuOUMeladGAxJSKH9MifCbPa8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UObj7KRyXSJhGEEiZMFD+qGR0JfBjbeVpdSslPwwjh59Qi8x1Cf3A4OXS9x1Gbinr
	 L8T44cj7OpnkVd3LffE/Afp9iQnLrodrMRWYwMVGMQbjPGvAOZbnxqXK7OV1Nu4c33
	 yus8jNhd6171Q+6YwYL3TnZNL3OsXvqkhjyV5a70=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Chris Mason <mason@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 261/443] net: skbuff: uncharge trimmed zerocopy frags on error
Date: Thu, 10 Dec 2026 14:37:44 +0100
Message-ID: <20261210134027.055585473@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 8b67debdfbf6b370312ebec5c9e0a1c39b5c7733 ]

__zerocopy_sg_from_iter() accounts for the frags that it adds even when
it returns an error: it adds the growth of skb->truesize to
sk_wmem_queued and, unless the skb is pure zerocopy, charges it to the
socket.

On error, skb_zerocopy_iter_stream() cannot free the skb, as it may hold
data from an earlier send. It trims the new frags, but leaves
skb->truesize and their accounting in place.

Repeated failed sends to the same skb accumulate this stale accounting.
This can inflate TCP memory accounting past tcp_mem, and can wrap
skb->truesize, leading to a use-after-free of the socket.

Undo the accounting after the trim. If the trim fails, the frags and
their accounting remain. The trim only fails if the skb is cloned,
which is not expected for the unsent skb at the TCP write queue tail.

The issue was found by an LLM.

Fixes: 52267790ef52 ("sock: add MSG_ZEROCOPY")
Reported-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Chris Mason <mason@kernel.org>
[willemb: revised commit message]
Signed-off-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261105223512.3647504-1-willemdebruijn.kernel@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Context adapted for the older skb_zerocopy_iter_stream(), which has no link_skb branch or binding argument; the new orig_truesize is added next to orig_uarg. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index f082a390e7320..423b329161df2 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1479,6 +1479,7 @@ int skb_zerocopy_iter_stream(struct sock *sk, struct sk_buff *skb,
 			     struct ubuf_info *uarg)
 {
 	struct ubuf_info *orig_uarg = skb_zcopy(skb);
+	unsigned int orig_truesize = skb->truesize;
 	int err, orig_len = skb->len;
 
 	/* An skb can only point to one uarg. This edge case happens when
@@ -1489,12 +1490,18 @@ int skb_zerocopy_iter_stream(struct sock *sk, struct sk_buff *skb,
 
 	err = __zerocopy_sg_from_iter(msg, sk, skb, &msg->msg_iter, len);
 	if (err == -EFAULT || (err == -EMSGSIZE && skb->len == orig_len)) {
+		u32 delta_truesize = skb->truesize - orig_truesize;
 		struct sock *save_sk = skb->sk;
 
 		/* Streams do not free skb on error. Reset to prev state. */
 		iov_iter_revert(&msg->msg_iter, skb->len - orig_len);
 		skb->sk = sk;
-		___pskb_trim(skb, orig_len);
+		if (!___pskb_trim(skb, orig_len)) {
+			skb->truesize -= delta_truesize;
+			sk_wmem_queued_add(sk, -delta_truesize);
+			if (!skb_zcopy_pure(skb))
+				sk_mem_uncharge(sk, delta_truesize);
+		}
 		skb->sk = save_sk;
 		return err;
 	}
-- 
2.53.0



