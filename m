Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910793;
	b=L0zkzCRPaJaz1YV7hOVeY26r0fWZPDFxmQxqpmCM8HKPzrN/PIFWLYYHUaUBjjrFLIeg
	 /BG7UVuPAxIYfUc/qv1ni1zCWFAOu4rDevLZv3sZR5nSSsqOf8mUFkturJOEhMiI0wZw7
	 J6Heoo857mlZMRHtkjls4Q3Xq8l96gB0H93JI7M0WOBSMSFBVIlsihFMtrEoGcpJ7+6ie
	 rbGolxXW3XIK9uoD0xf3gsfMzEkghXZtZpillHVTdCz7LTmX2h7fAEvMV6on6dHECQuJ6
	 IEolJffjorISzofa1DLd4lphmxPm226+0o+R4Uj4Q1CXx03Nl5sEPro3kCDLqgfukrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o43F48t27+ddeXevt2uyEWieMYBafJrWDiNXLbpP/kg=;
	b=COPVP1bipGkoQG0IXGL1GXOEcimlLGVYg1F450CiK6qvykidL7nrznF+O4TJuZq2IaRo
	 AByuiOmFBWBXJ0K5S9iA/L4N9qzNDva+tKVuNvo5lf/3luny95HleLumySmN8yNeYef3p
	 FPIddozHP+JH9c6k8zsut0G93/Cp74OgWoRNMPcCdBRjdRvbBr952jqYlkrXRwA8D3UZ6
	 ZMn/0NPnITpBNkUrSHNR3IXOL+oCRpY+UpoJQYHy4jq2HW9JpQCvjTzwDf+JVGLlIElIT
	 3w11SXoLNm9BKgTCniuyhjZ+jMdqTuoVSccMl0XDc/ZnJb/1gtvj/mLoR0LWEdNQ8YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TBKUP8OW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDB1606A31D;
	Thu, 10 Dec 2026 13:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TBKUP8OW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8056A1F0092B;
	Thu, 10 Dec 2026 13:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910793;
	bh=o43F48t27+ddeXevt2uyEWieMYBafJrWDiNXLbpP/kg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TBKUP8OWAQZRTPOYBoUf6kxyAjrsdyU5Bse50IGzz3Ak3/65ZTNO2vY1cHNKpKSUC
	 XEMYTWN/7orM/phloc59EQ0mdho/66okn6P4T26oMeCDfcrSRocuQRbHxej3JYdnTP
	 W6TW87l346up8jE2O4qGLbcg7iREMDZFndMHKjlw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko AI review <netdev-bot+sashiko@kernel.org>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 237/509] sctp: pick the AUTH key by the data chunk type that is sent
Date: Thu, 10 Dec 2026 14:36:24 +0100
Message-ID: <20261210134029.652562581@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 1ca5a3b4c2350c7b5850d8c12cdb9bfad6f2c8ac ]

sctp_datamsg_from_user() takes the chunk key only when the peer asked
to authenticate DATA, but with stream interleaving the message is sent
as I-DATA chunks, and _sctp_make_chunk() marks those for AUTH when the
peer asked for I-DATA. If the peer lists I-DATA but not DATA, the chunk
has auth set and no key, and bundling the AUTH chunk dereferences it:

  KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
  RIP: 0010:sctp_packet_append_chunk (net/sctp/output.c:264)
  Call Trace:
   <TASK>
   sctp_packet_transmit_chunk (net/sctp/output.c:189)
   sctp_outq_flush (net/sctp/outqueue.c:1112 net/sctp/outqueue.c:1218)
   sctp_do_sm (net/sctp/sm_sideeffect.c:1826)
   sctp_primitive_SEND (net/sctp/primitive.c:163)
   sctp_sendmsg_to_asoc (net/sctp/socket.c:1919)
   sctp_sendmsg (net/sctp/socket.c:2086)
   __sys_sendto (net/socket.c:2283)

In the opposite case, DATA listed and I-DATA not, the chunks carry a
key but no AUTH, and room for an AUTH chunk is reserved for nothing.

Ask about the chunk type that will actually be built.

Fixes: 0c3f6f655487 ("sctp: implement make_datafrag for sctp_stream_interleave")
Reported-by: Sashiko AI review <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/netdev/179540440300.3135.8565987128928534228@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Acked-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/179542222978.3276016.1235014191109840927@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sctp/chunk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/sctp/chunk.c b/net/sctp/chunk.c
index 5b889e89e9f2b..0ed251421cdab 100644
--- a/net/sctp/chunk.c
+++ b/net/sctp/chunk.c
@@ -183,7 +183,8 @@ struct sctp_datamsg *sctp_datamsg_from_user(struct sctp_association *asoc,
 	 * we need to account for bundling of the AUTH chunks along with
 	 * DATA.
 	 */
-	if (sctp_auth_send_cid(SCTP_CID_DATA, asoc)) {
+	if (sctp_auth_send_cid(asoc->peer.intl_capable ? SCTP_CID_I_DATA :
+							 SCTP_CID_DATA, asoc)) {
 		const struct sctp_hmac *hmac_desc =
 			sctp_auth_asoc_get_hmac(asoc);
 
-- 
2.53.0



