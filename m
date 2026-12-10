Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911376;
	b=XPySHaA4qMSTmg+Ir+aSY0rsVQo7KhdrpOBO4CEaywC2Pm6PignZHXM/tP+6SV0VgRM7
	 j400L1LCRrVogbW4KyLh7uU7ybgNNTvVPh4TNOFgLoJLDVe0KcEHSw/I7/LckC1/KFN+3
	 6AshShn0n4N6sYR32asIekkTUZGobtmyIVluhFfjsU697dZ6Nx8qWoJ1d683m0o7ww+UW
	 vVsKW46fKywIuC0XvtHecV27Op4/hSpnVHy8iBNx/iX9blXjBMRLolZG0CsPgR68bKluJ
	 74m6QHLm9MR7WYWYD9+tkVSQcPngua8slN941OgVEdbvJsX9xvPWkvSBGtsszZpoTtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=772ElUaekZLPRnUO/jIgi9XT8cOatxflyrnmdFiAABc=;
	b=aX+GROG9ggBQ/IZdPw3KHmntGMuUN3PoOqd4EsenGUROSDFnCKM9Mgz4Q3oGEiNFkVBd
	 /s6Jo6dRT1eXpu0a+PrCIzUYGWlhwToSgTJLKNR/vSJfik98s9X3ZmEBadeyCuC+WcgSI
	 etSXGjodNXeJ0Sd9ENkacvXk5VR9YEqbMcUQ6npaeR9YlRMWsdORnTG24MKVtgpdfJ0pB
	 7W4tMrn6xwULOpo1WbENNQfIicSOsf/9GkCzC+B3wPq8GY+LCjckGUGaq+sCPrqCtVS7d
	 rwhwx/7qyoP1avWuf3VHaByDalcW5vEQ8jIohpR1pHhrhg7Z2D+lv93DIvE3YeG0hpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rnF1U2A2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BF2606A33F;
	Thu, 10 Dec 2026 14:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rnF1U2A2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03B2B1F00936;
	Thu, 10 Dec 2026 14:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911376;
	bh=772ElUaekZLPRnUO/jIgi9XT8cOatxflyrnmdFiAABc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rnF1U2A2xIEEpyKG+21i/9sjW2254eGftHKdWLjjERADHZGPRf/ZFde+EVvfkmsrS
	 um8rWYhXHP7P1meqvfUSq1QfwoWDWThE/jXHyfQPNxcdeQFJ0X9cyrddxoekUIHmHr
	 nzlOsFSeMuXTh/iQfXxmKvoIAFQR9osjezg9wpYw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>
Subject: [PATCH 7.3 443/509] bpf: Dont use an unset inner transport header
Date: Thu, 10 Dec 2026 14:39:50 +0100
Message-ID: <20261210134035.085585437@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit 90224f13bdc7046a0ae1ead05253bc096c13ef10 upstream.

A decap with bpf_skb_adjust_room() corrupts skb->transport_header if an
unset skb->inner_transport_header has wrapped around.

An unset inner transport header is in front of skb->data, so
bpf_skb_net_hdr_pop() resets it. But its offset wraps around if the skb is
copied to a buffer with less headroom:

    tcp4_gro_complete()             /* fraglist: inner_transport_header
                                       stays 0 */
    skb_pp_cow_data()               /* 64 bytes less headroom */
      skb_headers_offset_update()   /* inner_transport_header = 65472 */
    bpf_skb_net_shrink()
      bpf_skb_net_hdr_pop()         /* doesn't reset it */
      bpf_skb_clear_encap()         /* copies it to transport_header */
    qdisc_pkt_len_segs_init()       /* SKB_DROP_REASON_SKB_BAD_GSO */

The fix used here is to treat a wrapped offset as one in front of
skb->data.

Fixes: 33be492c2e23 ("bpf: Use the inner transport header after a decap")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261205012513.15379-2-mason@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/filter.c |    7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3467,9 +3467,12 @@ static int bpf_skb_net_hdr_pop(struct sk
 			/* It was in the removed bytes or before skb->data. */
 			skb_set_transport_header(skb, off);
 		}
-		/* Do not leave the inner transport header in front of @off. */
+		/*
+		 * Do not leave the inner transport header in front of @off. If
+		 * nobody has set it, its offset can have wrapped.
+		 */
 		if (skb->encapsulation &&
-		    skb_inner_transport_offset(skb) < (int)off)
+		    (s16)skb_inner_transport_offset(skb) < (int)off)
 			skb_set_inner_transport_header(skb, off);
 	}
 


