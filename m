Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914806;
	b=NWhHcCNdNhifY8v8ZRuXr5ZVZmkPyLV8VT47ODEzqXujnYNVTT4aVuw0Jl13gSMaAAO1
	 OcLlfkE4PSwiNARC999yEeMOLg2f9kIoPF6My7fmoR66AVANxYfFqQfQvMOk/7uQPOdgW
	 rEgCPAdZODqXACVvPXCRf+hhPsWeNkDedCdAvcMCsYNoHqbzaULNZPVUuafNkmmg3LGt/
	 egIyJmf2wJQu8O9NUjVXGP3JTyfPp6k9ybg62QQqE2AWUbRPK1Q3dZh75VpbTBN/TlZnw
	 ghXwfz597pAwLrtHkMPcIgnBJ1WUGACW2mjJjdpA4tJpWCj627L6FcSCe6K2QDklbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/okl2N4NcsRyjksbHWmDB/yZcMjYRVFQAH+8d+3Rck=;
	b=aMn/24E6omKjU/QvhtJF03Yly31Rb3bR9ZUnjJoJqNmPSMBV+idii8ipYrFTbwtlXTPx
	 taPc3cmW3xmxpkXuWexx6t4BkQTizQ4alGggY3Oz55sLS66I2uXoYQx6TNGMwEBAcuu4l
	 l0tglVLX6ChlwO4ofEboha9nYHWstMugIn/D2O1bNTaaKcYBc6gyl+bjn0vhzxzVtwuws
	 DTKNF/MwH4SePYLVYy3gryYWL1ZXC2iY3j5sSwnKBBG9410x4JS/CBY159XJQohaOpoSS
	 d53kgqOeMljJ4TGN6ROFfjPc+QaFk0JhRWN2ITK3a05PN/up2kQcTXIb4WKG2sY2LoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qXPHu+b5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFAE606A335;
	Thu, 10 Dec 2026 15:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qXPHu+b5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A12C1F00A07;
	Thu, 10 Dec 2026 15:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914806;
	bh=0/okl2N4NcsRyjksbHWmDB/yZcMjYRVFQAH+8d+3Rck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qXPHu+b5s+1KbIdwethBxIkybFu5ZqqNGh4rYdqNeQ8H58xTuRCIEp7VYyA7BV1PC
	 Mn2P/2v3eHf7RbjE+PCRGQTyM8dmdn7BcB4yOvww/Nm8jD1ICCU59f6gcGqCJwbsgb
	 1E2unjCRm+dsmP14yTwHNlVN4/UYxxsNnFvamN3c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sabrina Dubroca <sd@queasysnail.net>,
	Chuck Lever <cel@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 399/592] tls: Consume empty data records in tls_sw_splice_read()
Date: Thu, 10 Dec 2026 14:37:50 +0100
Message-ID: <20261210134042.422233766@linuxfoundation.org>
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
[ sashal: Kept the extra NULL argument to tls_rx_rec_wait() and the explicit tls_err_abort(sk, -EBADMSG) call on decryption failure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tls/tls_sw.c | 50 ++++++++++++++++++++++++++++--------------------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
index e2da6550453db..e528f5d62e393 100644
--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -2346,34 +2346,42 @@ ssize_t tls_sw_splice_read(struct socket *sock,  loff_t *ppos,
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



