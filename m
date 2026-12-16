Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439978;
	b=TmPnr6RLv/V4vOWA6RdRy1xPw0Zxs/L//8u8I8Yj4Rj+kBrkBk9M2nwqWCsUl/YavrJo
	 g+SzXGREBnuJBHkwYFOetqHM57GgnkzTpVdfxlVIdo4AeBspnp2YGj5xfFw1e9SzDXkyd
	 wXftigY4AR2AwRdMOh7cTqeHZHffoVO+z+4KIOaD2FKbZhr47YjjLXiZueHMeisaHb4QC
	 ObBiIVX+1BB+8BzwUluH0J6BbbSTOkgoYS/aF9HZ34aPdOIwMP7uGEFQAVWg0lNoWAqx/
	 QpYE4lworFUbxsOvhmDC5wU6nXbzy7R2y3WR4w6m0kpC7DHWtnlFJZe4o5MHUaGf0aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GqFScpjJnLoILSiNdFIaufFR9bfJ1R6TwGX/um3VTMU=;
	b=SsMl/dV1K2Yq1Z16jfqkVNQPtc/D5AZsnWDEk7GmE3SUNaTcplSEgpG5zVmbyB7sMcad
	 i3Wq5SmjY9eOs3fdm/J6ruA+woprS1ePnsBTogGRoD0FqiCl6MZgPHHcY1qYAHEZbdikL
	 qqFSjLVeetl6vQpUi+zwOPM4u/MlidfGGB/OmEhEPbnnLvAXfeRT5Bv1wkjlkk+mfTNWF
	 pdtQ28HNNinyrSELw6XL6Vgai0I7P4O2fUMKi5HlF2Cm2gVyTcCQymW6teCSTOMLcWB9V
	 S8PMAum/SbofHr8dl9SBc67bfnuo0ILUk/Use972K5ygl2ZyLC0KFMyn8cym2FN94JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BXJZ8Qwd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04891606A31D;
	Wed, 16 Dec 2026 16:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BXJZ8Qwd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DD001F00936;
	Wed, 16 Dec 2026 16:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439977;
	bh=GqFScpjJnLoILSiNdFIaufFR9bfJ1R6TwGX/um3VTMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BXJZ8QwdfQYsjSup80EPMRIbVnb3ycVmTK/t9sdxTsaJyHO8NJkabD/cYzSDHsLxC
	 AVc//edViIe29Ph3B17PNtz2NJ/yidjUwbeaotu3+e7weitZgM10ekeV3uQqUhUecE
	 2tD6YhDOl2PhVFxeDemZt9DXq4b3opfFqbb/0c8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Garg <nktgrg@google.com>,
	Eric Dumazet <edumazet@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Joshua Washington <joshwash@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 890/986] gve: fix SW coalescing when hw-GRO is used
Date: Wed, 16 Dec 2026 15:52:29 +0100
Message-ID: <20261216145350.292254945@linuxfoundation.org>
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

[ Upstream commit ea4c1176871fd70a06eadcbd7c828f6cb9a1b0cd ]

Leaving gso_segs unpopulated on hardware GRO packet prevents further
coalescing by software stack because the kernel's GRO logic marks the
SKB for flush because the expected length of all segments doesn't match
actual payload length.

Setting gso_segs correctly results in significantly more segments being
coalesced as measured by the result of dev_gro_receive().

gso_segs are derived from payload length. When header-split is enabled,
payload is in the non-linear portion of skb. And when header-split is
disabled, we have to parse the headers to determine payload length.

Signed-off-by: Ankit Garg <nktgrg@google.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Reviewed-by: Harshitha Ramamurthy <hramamurthy@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
Link: https://patch.msgid.link/20260303195549.2679070-3-joshwash@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: bda3c8381653 ("gve: fix checksum state and gso_segs of HW-GRO packets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |   23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -970,11 +970,16 @@ static int gve_rx_complete_rsc(struct sk
 			       struct gve_ptype ptype)
 {
 	struct skb_shared_info *shinfo = skb_shinfo(skb);
+	int rsc_segments, rsc_seg_len, hdr_len;
 
-	/* Only TCP is supported right now. */
+	/* HW-GRO only coalesces TCP. */
 	if (ptype.l4_type != GVE_L4_TYPE_TCP)
 		return -EINVAL;
 
+	rsc_seg_len = le16_to_cpu(desc->rsc_seg_len);
+	if (!rsc_seg_len)
+		return 0;
+
 	switch (ptype.l3_type) {
 	case GVE_L3_TYPE_IPV4:
 		shinfo->gso_type = SKB_GSO_TCPV4;
@@ -986,7 +991,21 @@ static int gve_rx_complete_rsc(struct sk
 		return -EINVAL;
 	}
 
-	shinfo->gso_size = le16_to_cpu(desc->rsc_seg_len);
+	if (skb_headlen(skb)) {
+		/* With header-split, payload is in the non-linear part */
+		rsc_segments = DIV_ROUND_UP(skb->data_len, rsc_seg_len);
+	} else {
+		/* HW-GRO packets are guaranteed to have complete TCP/IP
+		 * headers in frag[0] when header-split is not enabled.
+		 */
+		hdr_len = eth_get_headlen(skb->dev,
+					  skb_frag_address(&shinfo->frags[0]),
+					  skb_frag_size(&shinfo->frags[0]));
+		rsc_segments = DIV_ROUND_UP(skb->len - hdr_len, rsc_seg_len);
+	}
+	shinfo->gso_size = rsc_seg_len;
+	shinfo->gso_segs = rsc_segments;
+
 	return 0;
 }
 


