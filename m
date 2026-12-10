Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911379;
	b=R8mW22eR4k4pssIRyAnHDLHUnPTPxcIsLvlk/Ysv8SgPaWLbH18bh/zcMg/cbQrEPFo4
	 26nuKJQe80Iq1goXDHydYFzBGiP/I0l4eGsw7xyBZWVd/ZlX/s6gqbVSvSd2esOu61EH6
	 KLtPs6+TwOPtEmtoIgjO73GRgr6KMmHLLJAJ9YUlqkklW2fWVacQd4labcKvcldbNtv3/
	 y4fEowaLy7fvDjc459cP9EJthzLSCNfef6RmvkK56gfRqegHXWi8st5Kg+yT9jzBxTOPC
	 kgoxzThy/etxbpawmTlIMTY/woTH8HYw19oVb61q2sd4NOv4p3LDvOeik+W+2WaLArg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J/spEwMc9VkMM62sULQkLq5AFJtMBYMbr5F1z7EcAyo=;
	b=zmbmFk5qK6tIukkfB3D6HoB16ekFSWau8irqeA6UGNtzc7pBfE8nKeTrO8ecub8w4cko
	 wYt3ZxE50h4Qyv+Afsg6gYLdWzQnxXHem8EqOun4hGk4quvkxWCFLdrktFmcN0CqgCib/
	 0Fw3XrbA4wxTL/yp9iLYbo0MZ3TJs7TqxPDr0T5Nm7xZmTDheIgi/iLi+FArozAHq4hMb
	 6z8SWtU0lFNbDwWCoECOtGPYlRDEKPhIt9dYi2WmimxOg904BC8bEofU+1xCjTs6zrvhT
	 +jX4NtQQ+8h93QhQThplpyNwuyZshhokhUm15R7GEGWPRt91JqjbtOyPWhYqKVo5EzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RPn7y06Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAD0606A31D;
	Thu, 10 Dec 2026 14:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RPn7y06Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11951F00A17;
	Thu, 10 Dec 2026 14:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911379;
	bh=J/spEwMc9VkMM62sULQkLq5AFJtMBYMbr5F1z7EcAyo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RPn7y06ZFqjwoi+P2YfKVfxG7H6nxdxMaPLHUEC0OoMTIc9M42TDdkDdfWtSdtG19
	 SHHp03aTCnPMi/IfeWvrEgajD8oRf9NIT2PiB8SC7rD3egPQ8vGUYcPr6QjrUEi3c9
	 bhjqi8Aa568+abDFwkhvKOgh4vHD/AElIhPiOf/A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>
Subject: [PATCH 7.3 444/509] bpf: Keep skb->transport_header for ESP offload
Date: Thu, 10 Dec 2026 14:39:51 +0100
Message-ID: <20261210134035.112318986@linuxfoundation.org>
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

commit b9402346df887f453f5d2f3993a8addfe5b6c0db upstream.

A decap with bpf_skb_adjust_room() corrupts a non-GSO packet if ESP still
has to encrypt it.

The transport header has to stay at the ESP header until esp_xmit() runs.
bpf_skb_net_shrink() checks for ESP on GSO packets, but not on others:

    sch_handle_egress()
      bpf_skb_net_shrink()        /* decap of IP | IP | ESP | UDP */
        bpf_skb_clear_encap()     /* transport_header: ESP -> UDP */
    validate_xmit_xfrm()
      esp_xmit()                  /* writes the SPI over the UDP header */

The fix used here is to check for a pending ESP offload on non-GSO
packets too.

Fixes: ec20dee2f2c4 ("bpf: Clear decap state on skb_adjust_room shrink path")
Fixes: 33be492c2e23 ("bpf: Use the inner transport header after a decap")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261205012513.15379-3-mason@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/filter.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3891,9 +3891,15 @@ static int bpf_skb_net_shrink(struct sk_
 		shinfo->gso_type |= SKB_GSO_DODGY;
 		shinfo->gso_segs = 0;
 	} else {
-		/* For non-GSO packets, clear encapsulation if decap flags are set */
-		if (flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
-			     BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK))
+		struct xfrm_offload *xo = xfrm_offload(skb);
+
+		/*
+		 * For non-GSO packets, clear encapsulation if decap flags are
+		 * set, unless ESP still has to encrypt the packet.
+		 */
+		if ((flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
+			      BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK)) &&
+		    (!xo || (xo->flags & CRYPTO_DONE)))
 			bpf_skb_clear_encap(skb, off);
 	}
 


