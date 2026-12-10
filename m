Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917548;
	b=xtVGAlhYRhddNtvtqYRbAeHH86rbGR5uwZyMtgnLMsdbVXGXnzl3/VKjXOnbwz8NTKQ9
	 cfL1sETAehKyCxB4n3SywzK67kNIDil/z9ft38CfBI8EgWVqkyW8NJ36IeE5u6LB7hj81
	 6Gz/blYQ+MjjIcfRPUz83DdV778cbHHRGvaJ0jPAGwx97kOtdO0sb76HjX/1zYpUTGAMg
	 6BKyJRIv69DufN3pGXboRe9jSsGn+ujF4f8LUNEGjZmaTO3Hpvn5DQITif+rU20vYpBWc
	 lXElju9BsjOGYaFRwXK1akvwoJBq7hoXPSK+8Faz38ycA6UIvgkOCqm2QQHzO9KiKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5QlWywXZ8hT1favwu+E/CZUpIbgASXsATbV5+7wiHRI=;
	b=eBpPeHfbBg5nwz4CZVtUT7FU/e3Y21YhvStmO+7hU9pnvkGlecUqOiv8PeI7HLu2Qahq
	 xsUMsXlFbdCFF3uE1mGS/YXssjEgCB4e1Cqxtgzi52yTxLyZ81k9ecTxJFoAcP22OHiIl
	 nmwH3Wk3bLhZX2tLkWlEYKOrYCy5ejf5bAS9qiggMflM0ZJbJu45lRKudRBuwMVDS926O
	 wRokSzBPzwS/WrRfGAvzuKfbwH7RsTwVtMlKvTl1TrYMotxqASZhBOijV86iqJpk2A7js
	 HdcCIwdN+pi21AEc8SIQQHXu+nRdKFs5USdIDxId9eZ6c/TYRX9AZ4q0wEl4LMSfx5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sFY1MGGx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC93606A325;
	Thu, 10 Dec 2026 15:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sFY1MGGx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08FC1F0092B;
	Thu, 10 Dec 2026 15:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917548;
	bh=5QlWywXZ8hT1favwu+E/CZUpIbgASXsATbV5+7wiHRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sFY1MGGxXY64e0sHlq6FfnWUk7vtSVUx2sWBvi+zt6vgp/Pm2oxD56FEQZ7T4xlOE
	 RjYNX+wiA6E5k+Y1wGskewmG2loxZDL4RAfeIXwlS0/795uwBiMZheCFy1g32QdMFJ
	 VqIAtyhQ/Y0JqUUQQysIJosCjLK2AK8/c7VBTsvs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sabrina Dubroca <sd@queasysnail.net>,
	Chuck Lever <cel@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 267/443] tls: Consume empty data records in tls_sw_splice_read()
Date: Thu, 10 Dec 2026 14:37:50 +0100
Message-ID: <20261210134027.213239431@linuxfoundation.org>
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
[ sashal: Adapted to the older tls_rx_rec_wait(sk, NULL, nonblock, true) signature and kept the tls_err_abort(sk, -EBADMSG) call after a failed tls_rx_one_record(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tls/tls_sw.c | 50 ++++++++++++++++++++++++++++--------------------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
index f474a471c1f25..c3f154deffbde 100644
--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -2401,34 +2401,42 @@ ssize_t tls_sw_splice_read(struct socket *sock,  loff_t *ppos,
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
 
-		err = tls_rx_rec_wait(sk, NULL, nonblock, true);
-		if (err <= 0)
-			goto splice_read_end;
+			err = tls_rx_rec_wait(sk, NULL, nonblock, true);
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



