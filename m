Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445288;
	b=ncccxiWI1aampygPgvHJSuNlkjjJYHjWBbRBqEtVd/kd2aGgY3MGrido8xPQQy87AHJC
	 5kPPaJHV9e3Nky3yW/iageI2cY5z/911llw0PrLCkLcVF4QvDNK3moKGl2sbRBiL9NvnG
	 1T5BR7dZA8bym6gbOTiMeWpNYh7pHR7Et/Wyy7152xrmhuvJ5i5LBFrQHea05q359Rjk5
	 AR/TnZ0BgRuu/oWAkOe6GKSARRGGrKbxrowr5b73ZgHt1Hpc0tjMeDAZDCQx3wkz7GHSN
	 /rJGAx/1HS06ATWtmo1GkMOWGsMPqmID2KfysIxb0pKhsxG8zVyjYf5YI6mcixEo7WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P5iLNWvQ/0/4Rgev3hMyXigTif2tjA7kfDTkkNmMov4=;
	b=BLlkY3QEvodUiXmHkSw2SbaiyplXalhT/YLIDw2h+r6ixAOQwnLpCSN37ui2+xO/YGlI
	 diVbJuOcSO/GeJbU6g4x7eJs9DV7jL32t9Y6hew5BpVomaAvGRBS3FUvJfIUnOzzLJfn3
	 SOeUNflv9izug0Hy8tEcC9mfpQMGQY6v8f1W4tE4ZPZtPHr1G57DIyk0AAzStzU+9RbPk
	 7AC5zJL/zxRyZl1FEhFcuMB4uB4WfjNvflGOwCKwigdw50ZQ39QPenF9Ma+WKjlGE7oFV
	 A/dGbumEF94IUADvOF79fWhAjiQNV8UPAeVf1P3+zY1tQT3LdRmCVTwCr7X9Spk9dKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OHZHapT9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B79606A31D;
	Wed, 16 Dec 2026 18:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OHZHapT9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CBAF1F01566;
	Wed, 16 Dec 2026 18:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445287;
	bh=P5iLNWvQ/0/4Rgev3hMyXigTif2tjA7kfDTkkNmMov4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OHZHapT9PPgCsVwkLTYzLYD32aetcFsq79RSEEOUXzi0kUbnIAaBKYJbxxATOVT1S
	 h7y0LBqx2A5bL6gbfpNjA1Cov/Ps6uwurS4Ft6VLPBh2hLDDlvE3ATX7W1h7/UWWH2
	 OZk8qkKL42FB0GT7jUyFbNMoFto1L/U3C9oRgPTU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko AI review <netdev-bot+sashiko@kernel.org>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 359/540] sctp: pick the AUTH key by the data chunk type that is sent
Date: Wed, 16 Dec 2026 15:50:16 +0100
Message-ID: <20261216145256.233330116@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
[ sashal: Adjusted context to match the existing single-line, non-const hmac_desc declaration. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sctp/chunk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/sctp/chunk.c b/net/sctp/chunk.c
index fd4f8243cc35f..546651049e0c7 100644
--- a/net/sctp/chunk.c
+++ b/net/sctp/chunk.c
@@ -183,7 +183,8 @@ struct sctp_datamsg *sctp_datamsg_from_user(struct sctp_association *asoc,
 	 * we need to account for bundling of the AUTH chunks along with
 	 * DATA.
 	 */
-	if (sctp_auth_send_cid(SCTP_CID_DATA, asoc)) {
+	if (sctp_auth_send_cid(asoc->peer.intl_capable ? SCTP_CID_I_DATA :
+							 SCTP_CID_DATA, asoc)) {
 		struct sctp_hmac *hmac_desc = sctp_auth_asoc_get_hmac(asoc);
 
 		if (hmac_desc)
-- 
2.53.0



