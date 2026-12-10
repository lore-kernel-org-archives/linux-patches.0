Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916272;
	b=JaT5GwkKQ9GtPP48/jnaPhRw6CSxfr01HLpbC7KVdufK8937CvHJyD6rPjN0IG0E2sxW
	 PPfEJB81a+z19tRyx35z1KribKXRFC85JjLChigCJEKSsw0zcDyuinTCEzafJijqe19af
	 Js0A2KdNUV3f3vYc/zXlIstArou8GWx9KLeQe+3F/XvqwY46ez+CTNxQ9RTvticXpkWSp
	 1ZilI3qDG8FXD96rEEvBB43xM7Tm/NmJBXLf+YF3yqgdYPOrUv89gQ2SBt3nGHsgmMBrX
	 nq41GPvjfVkr+9OfbOoIQEqFPF1giBYLFuyPyrGoBtcJZjxTCguCu9tJNIL92Jdi+IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Os8PEQnqnljMs62MUyi2ALJtrKqa15jBhc67DFme/+s=;
	b=xDYF0lWWBiGJwvDD62EcikxhefZwmUjvkSisGhSvpgcOwU4+Jkl2R/zic+PHmX3EaROG
	 9No4MCGC0A8XvoXq/c6Ah5/tuDT5hIInHP+6eDZ3yStIeuMGkyI2qfM8mMQIweeq1ao88
	 hGV18ac7kAr5rFrZaqkjmkojrpbrNuJ/waNAyxFgYoUsi2jRLvXpKrEEk8OYb8bnkyNxJ
	 xjHNbOf9x5kzV0jEYBsL3JKlDf8kmt86z/E/Os3ww+b06GbqmdN3vi+iBxoUi33iR7yNU
	 fg0qtUbhpmjzhJOn+TU52OuLGneHEvL5j631JGhEEA/NUXYrbx69xHpLqhH63DU4iNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wNbjglgb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780F0606A31A;
	Thu, 10 Dec 2026 15:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wNbjglgb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C89501F0092B;
	Thu, 10 Dec 2026 15:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916272;
	bh=Os8PEQnqnljMs62MUyi2ALJtrKqa15jBhc67DFme/+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wNbjglgbfmXHLU4B6TeuT3jt1MyxDcoR7HEb4QoBqdIdaZ8kHOID/H8+acsd4k+QJ
	 cRbkjmsQ87XMOXN7waUImQvpdGlZH8Ekx8v+27FC74UFImxnHEB5qiDk+hcYG8Wk1Z
	 qEUnaY740AhSf/OMof7T5jhDfepgUzhUAF9kMoqk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sabrina Dubroca <sd@queasysnail.net>,
	Chuck Lever <cel@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 320/502] tls: Consume empty data records in tls_sw_splice_read()
Date: Thu, 10 Dec 2026 14:37:48 +0100
Message-ID: <20261210134031.668118050@linuxfoundation.org>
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

From: Chuck Lever <cel@kernel.org>

[ Upstream commit db6a6c6863bd22b2543e313cb8e4807fdd33778b ]

A zero-length application_data record decrypts to full_len == 0,
so tls_sw_splice_read() splices zero bytes and returns zero. A zero
return from a splice read means EOF, and the caller tears down a
connection that is still live.

Consume the record and fetch the next one, as tls_sw_read_sock()
does. The cap on consecutive empty records bounds the loop.

When an empty record precedes a close_notify, splice(2) now returns
-EINVAL from the control-record test instead of a false EOF. A
splice that reaches an alert record already reports -EINVAL.

Fixes: c46234ebb4d1 ("tls: RX path for ktls")
Reported-by: Sabrina Dubroca <sd@queasysnail.net>
Closes: https://lore.kernel.org/netdev/akaoXcfamBp8_mYe@krikkit/
Signed-off-by: Chuck Lever <cel@kernel.org>
Link: https://patch.msgid.link/20261111185522.2859004-3-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Adapted the loop to preserve the NULL psock argument to tls_rx_rec_wait() and the existing tls_err_abort(sk, -EBADMSG) call on decryption failure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tls/tls_sw.c | 50 ++++++++++++++++++++++++++++--------------------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
index d27778744e377..c719b4ae81ea9 100644
--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -2347,34 +2347,42 @@ ssize_t tls_sw_splice_read(struct socket *sock,  loff_t *ppos,
 	if (err)
 		goto splice_read_end;
 
-	if (!skb_queue_empty(&ctx->rx_list)) {
-		skb = __skb_dequeue(&ctx->rx_list);
-	} else {
-		struct tls_decrypt_arg darg;
+	for (;;) {
+		if (!skb_queue_empty(&ctx->rx_list)) {
+			skb = __skb_dequeue(&ctx->rx_list);
+		} else {
+			struct tls_decrypt_arg darg;
 
-		err = tls_rx_rec_wait(sk, NULL, nonblock, true, false);
-		if (err <= 0)
-			goto splice_read_end;
+			err = tls_rx_rec_wait(sk, NULL, nonblock, true, false);
+			if (err <= 0)
+				goto splice_read_end;
 
-		memset(&darg.inargs, 0, sizeof(darg.inargs));
+			memset(&darg.inargs, 0, sizeof(darg.inargs));
 
-		err = tls_rx_one_record(sk, NULL, &darg);
-		if (err < 0) {
-			tls_err_abort(sk, -EBADMSG);
-			goto splice_read_end;
+			err = tls_rx_one_record(sk, NULL, &darg);
+			if (err < 0) {
+				tls_err_abort(sk, -EBADMSG);
+				goto splice_read_end;
+			}
+
+			tls_rx_rec_done(ctx);
+			skb = darg.skb;
 		}
 
-		tls_rx_rec_done(ctx);
-		skb = darg.skb;
-	}
+		rxm = strp_msg(skb);
+		tlm = tls_msg(skb);
 
-	rxm = strp_msg(skb);
-	tlm = tls_msg(skb);
+		/* splice does not support reading control messages */
+		if (tlm->control != TLS_RECORD_TYPE_DATA) {
+			err = -EINVAL;
+			goto splice_requeue;
+		}
 
-	/* splice does not support reading control messages */
-	if (tlm->control != TLS_RECORD_TYPE_DATA) {
-		err = -EINVAL;
-		goto splice_requeue;
+		/* Splicing zero bytes would read as EOF */
+		if (rxm->full_len)
+			break;
+
+		consume_skb(skb);
 	}
 
 	chunk = min_t(unsigned int, rxm->full_len, len);
-- 
2.53.0



