Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439981;
	b=hib9pG0YEV7w0K8M3u678Bar4oGOqmcZejWA80F9z4XucmEkECNOPZokdmJEUkx1t9Ij
	 KsqRlVP1X838SC1feCjD6GUIU6DspVFqzSXGknTF05yRXBUGtKxzQfXcnMcIzSlAWbwuA
	 yfyTHT+jcA3DIkWXCHclgeze8uy67MlPQP2jxT2cqTUfQaq2NyzRwPe3NdPakJXrQNoUb
	 mmsNnvL8cFdqx8zEksxpjiTstdV7Oe8q7bDuuE2eEvZh2SFr4LVvp4xTstBq2mWlV0fW+
	 aPIvvDtN/7+4Xjd0dCbu3RobljG4Jwj5PQi/F+eaK+fknM1d08mzV6M7dJxq4ZhtRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IGHVpi+0kuZrDugQh/ozX/wxelkAiJlHggPm0hXsqf8=;
	b=xCB8ZCsciXs9SPEJmI+qqElHmfq5EaCm9son7nl+ENpNjy7Zg2LmZLefFw5A3US8Sj7m
	 sg+znrhlm4m3aq/Ff02RDSJioqfjZlBkHY3d7A/0xJRA9Y6LRNe4Nf89hB6AhdvbBVTPr
	 2Umfo6wX0CZfAd30eRFoPKRpzeMqwe6CBitdrSTMa0vMlq8dBOlzf3SWy8lT17Nex4udj
	 JjkU9nlv+gYg8lcFCqIZRW45C4zUwr7YRc+dFIineKJYLjVpQ0B/lvSJPCVlIKHsghQ7o
	 rbRbfOw4rFCBso2n4PYp1pPr25t4N6oqNtl7yXNkYmfjX+36hfkQUv+e43R9940PcNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XVDR6uFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE7A606A31D;
	Wed, 16 Dec 2026 16:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XVDR6uFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265E61F00936;
	Wed, 16 Dec 2026 16:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439980;
	bh=IGHVpi+0kuZrDugQh/ozX/wxelkAiJlHggPm0hXsqf8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XVDR6uFD358Q1vR2S4R9MYBnscmvFCgCeVEoEWVNZ6wP1mXJbzbLqhV4e+NrbGDOo
	 8hOs3aJMNrXfcyGQWcwqpE6oeur5i3OpqysbynfHI0UBYGTSz6QboFuHpZ8yE9y+PX
	 rgK4lE0FcxSCuOSVAJB9S3bG+08JwT1pbQmZ6mWU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Garg <nktgrg@google.com>,
	Eric Dumazet <edumazet@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Joshua Washington <joshwash@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 891/986] gve: pull network headers into skb linear part
Date: Wed, 16 Dec 2026 15:52:30 +0100
Message-ID: <20261216145350.315697260@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Ankit Garg <nktgrg@google.com>

[ Upstream commit 0c7025fd24db5b2f8cbd2e1f0050c033b923fd48 ]

Currently, in DQO mode with hw-gro enabled, entire received packet is
placed into skb fragments when header-split is disabled. This leaves
the skb linear part empty, forcing the networking stack to do multiple
small memory copies to access eth, IP and TCP headers.

This patch adds a single memcpy to put all headers into linear portion
before packet reaches the SW GRO stack; thus eliminating multiple
smaller memcpy calls.

Additionally, the criteria for calling napi_gro_frags() was updated.
Since skb->head is now populated, we instead check if the SKB is the
cached NAPI scratchpad to ensure we continue using the zero-allocation
path.

Signed-off-by: Ankit Garg <nktgrg@google.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Harshitha Ramamurthy <hramamurthy@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
Link: https://patch.msgid.link/20260303195549.2679070-4-joshwash@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: bda3c8381653 ("gve: fix checksum state and gso_segs of HW-GRO packets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |   20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -971,6 +971,8 @@ static int gve_rx_complete_rsc(struct sk
 {
 	struct skb_shared_info *shinfo = skb_shinfo(skb);
 	int rsc_segments, rsc_seg_len, hdr_len;
+	skb_frag_t *frag;
+	void *va;
 
 	/* HW-GRO only coalesces TCP. */
 	if (ptype.l4_type != GVE_L4_TYPE_TCP)
@@ -998,10 +1000,20 @@ static int gve_rx_complete_rsc(struct sk
 		/* HW-GRO packets are guaranteed to have complete TCP/IP
 		 * headers in frag[0] when header-split is not enabled.
 		 */
-		hdr_len = eth_get_headlen(skb->dev,
-					  skb_frag_address(&shinfo->frags[0]),
-					  skb_frag_size(&shinfo->frags[0]));
+		frag = &skb_shinfo(skb)->frags[0];
+		va = skb_frag_address(frag);
+		hdr_len =
+			eth_get_headlen(skb->dev, va, skb_frag_size(frag));
 		rsc_segments = DIV_ROUND_UP(skb->len - hdr_len, rsc_seg_len);
+		skb_copy_to_linear_data(skb, va, hdr_len);
+		skb_frag_size_sub(frag, hdr_len);
+		/* Verify we didn't empty the fragment completely as that could
+		 * otherwise lead to page leaks.
+		 */
+		DEBUG_NET_WARN_ON_ONCE(!skb_frag_size(frag));
+		skb_frag_off_add(frag, hdr_len);
+		skb->data_len -= hdr_len;
+		skb->tail += hdr_len;
 	}
 	shinfo->gso_size = rsc_seg_len;
 	shinfo->gso_segs = rsc_segments;
@@ -1038,7 +1050,7 @@ static int gve_rx_complete_skb(struct gv
 			return err;
 	}
 
-	if (skb_headlen(rx->ctx.skb_head) == 0)
+	if (rx->ctx.skb_head == napi->skb)
 		napi_gro_frags(napi);
 	else
 		napi_gro_receive(napi, rx->ctx.skb_head);


