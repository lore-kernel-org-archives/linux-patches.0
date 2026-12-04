Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389621;
	b=bGHfz8WtYqFmmC400uiKZfXEZuIZ3DvgSCG3RJoIlif8sNHEoNcYe9SjkYlP8aC/p2PS
	 JkxVJtHkxC4tv1zc2XQjwZu7qg7nv2s2WBWeR/xZT2vds9h4OMA49gQPlw+X7cZr4esor
	 I2Za+Rp/FXC2a+takQzKO3W1y/MYas18wSOY/8dIaZ8WP2R4DZb+o+UaAiegkqQuB7/aB
	 0i/j2VkQhxAJRHWAfUN/St78DTTMp4fEtXi5Bh4XIiwKrTx+Jej0sxl0r1z9Jd3uF77Hh
	 OQc1N7dlITAxLE4fvGOXCmP9L+7bW4rZAIbPWVtPN0v01uximpaIxj7eFwUmIF43VYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g4zqYdzVZi1C2+BmuJLpHuv+XCI+3UtuVhCwHf/BjA8=;
	b=UCNV3+oNRw4vyTd3rDs2RpN7iet9AOsE1yM8O3avKe1nVFXU3krHSo5ywAe6G4eCwuht
	 0ecs+YR0WrK2RE61CHTmelVLKGnKOH5Nup7xS06Zfvmckv0fBDjUNHNMPgURkcUGlUwOp
	 bpAKUAY2vG16voIOV+nkocMgyOc+aPgnBZTh3MQyjpVcQgpygHbrJ2WaRU/KChD+FpycW
	 dFTeG8K3rnxCSdoW5jOE2EAGl/3d00sMlWRqcZsqqwblqFDPixkLk5Fe1Z5U3Gtum5Lgt
	 i9K6Fzo93l6JU/irzK8eivSCBPxExIZiQx+byupTk9DDTxE/vMItnfOs6p/ALVjYf0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="I5mPr/oV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C2E606A322;
	Fri,  4 Dec 2026 13:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I5mPr/oV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCE11F000C2;
	Fri,  4 Dec 2026 13:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389620;
	bh=g4zqYdzVZi1C2+BmuJLpHuv+XCI+3UtuVhCwHf/BjA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I5mPr/oVIPrumXYC+uf4+vJzNDEB0APOXjMgcNrOwwYYVcs58YzAH1Ien2i8qd55Q
	 XqoGVsT/sj6zZ2WLs9ukEWwhSGjf0NipYpGSOI7mCWH3mGBh0KVuBblv7woXT2uYQc
	 42ru5Lq5NCxdj5jr6L8E7RuNWZmYGcXouac6L+pg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunwoo Kim <imv4bel@gmail.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	David Howells <dhowells@redhat.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 1023/1059] rxrpc: Also unshare DATA/RESPONSE packets when paged frags are present
Date: Fri,  4 Dec 2026 19:09:14 +0900
Message-ID: <20261204100710.470520914@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Hyunwoo Kim <imv4bel@gmail.com>

commit aa54b1d27fe0c2b78e664a34fd0fdf7cd1960d71 upstream.

The DATA-packet handler in rxrpc_input_call_event() and the RESPONSE
handler in rxrpc_verify_response() copy the skb to a linear one before
calling into the security ops only when skb_cloned() is true.  An skb
that is not cloned but still carries externally-owned paged fragments
(e.g. SKBFL_SHARED_FRAG set by splice() into a UDP socket via
__ip_append_data, or a chained skb_has_frag_list()) falls through to
the in-place decryption path, which binds the frag pages directly into
the AEAD/skcipher SGL via skb_to_sgvec().

Extend the gate to also unshare when skb_has_frag_list() or
skb_has_shared_frag() is true.  This catches the splice-loopback vector
and other externally-shared frag sources while preserving the
zero-copy fast path for skbs whose frags are kernel-private (e.g. NIC
page_pool RX, GRO).  The OOM/trace handling already in place is reused.

Fixes: d0d5c0cd1e71 ("rxrpc: Use skb_unshare() rather than skb_cow_data()")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunwoo Kim <imv4bel@gmail.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Acked-by: David Howells <dhowells@redhat.com>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
[ adapted to 6.1.y: copy DATA at input; RESPONSE already private ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/rxrpc/input.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/net/rxrpc/input.c b/net/rxrpc/input.c
index 721d847ba92bb..2c9da0978f757 100644
--- a/net/rxrpc/input.c
+++ b/net/rxrpc/input.c
@@ -1313,19 +1313,21 @@ int rxrpc_input_packet(struct sock *udp_sk, struct sk_buff *skb)
 		/* Unshare the packet so that it can be modified for in-place
 		 * decryption.
 		 */
-		if (sp->hdr.securityIndex != 0) {
-			struct sk_buff *nskb = skb_unshare(skb, GFP_ATOMIC);
+		if (sp->hdr.securityIndex != 0 &&
+		    (skb_cloned(skb) ||
+		     skb_has_frag_list(skb) ||
+		     skb_has_shared_frag(skb))) {
+			struct sk_buff *nskb = skb_copy(skb, GFP_ATOMIC);
+
 			if (!nskb) {
-				rxrpc_eaten_skb(skb, rxrpc_skb_unshared_nomem);
+				rxrpc_free_skb(skb, rxrpc_skb_unshared_nomem);
 				goto out;
 			}
 
-			if (nskb != skb) {
-				rxrpc_eaten_skb(skb, rxrpc_skb_received);
-				skb = nskb;
-				rxrpc_new_skb(skb, rxrpc_skb_unshared);
-				sp = rxrpc_skb(skb);
-			}
+			rxrpc_free_skb(skb, rxrpc_skb_freed);
+			skb = nskb;
+			rxrpc_new_skb(skb, rxrpc_skb_unshared);
+			sp = rxrpc_skb(skb);
 		}
 		break;
 
-- 
2.53.0



