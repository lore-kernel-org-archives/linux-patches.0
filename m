Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443439;
	b=PJltE58P58+zpZMn0ZfUDcmHegyPyGBXdPsCaZnf12bE2uJyqgn7P4Ccv8vm76ggCGF+
	 keVJEafzofD++PBafRWzYWe//Vh4gu6xCJ1NufIn2wHtZdkRaKJTooUm/nkmXQgYUEemv
	 MHRDQePzYKmURMvVPzYyoHiS6sWMWe1ae2NmWksQKL93nxyT/yrwMtGmNNBWimZMt8lpL
	 BVyQCoCh4rt+Dp0T32gHFuG0hqdzCqBXIuvPdS2DwF0AF1xMI8/tmZuTLMKGyTKnkI/Fq
	 MJsoacfBQfaBF99ho5/mugUFEtblzhkuBUTezqTnEWbrvvo+liSYxj0Nb8IGQxxgpnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XvdD82U1xHxA0UW3LfPbY0hfAPriTXqFzenha3ukEGM=;
	b=L26PDMnc02boGIz1Q6kQ0g1M/zMHxGeOTU+E6HHP07W6qe6fmI9uToxfiQA8YxZ2xYgN
	 N91UDyVNrToIPsSSwg2NVvUTR9vYuag6MK0bJkHZkjOBtaJSUR6MgRjyxxBtCYli0v9kh
	 km70UGdxYbFQUzCDavq2WR44J2b2nw7iySbjWpBUTBBJWDbpFMfRvNR8unjcSXZoe4D/4
	 Uc3nDv/GAcBMsnKmZqX9ywC/DqdZm2OMe4cPww2IuCMk0TSD3Y0NRjuxEFPKtXTwQKbOZ
	 L6x/TKu74YgrcNSX0pSV9Gi+n9X8I+z92Jy3n9uKzWC7c5Ia4YSF3osYd4GB6CfYvxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CGfTgYhk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021F1606A31D;
	Wed, 16 Dec 2026 17:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CGfTgYhk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5887B1F00936;
	Wed, 16 Dec 2026 17:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443438;
	bh=XvdD82U1xHxA0UW3LfPbY0hfAPriTXqFzenha3ukEGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CGfTgYhk3o/fYbVn/Fv4j/9bp7jEjpT10dFIDZi6HwHzUtNgfHn8awI83A6llOtWM
	 ioocuMBcrQd59BU6U2/W202yT4RA0ID1kn8h++8xT0gJV+I+PQzFDAT0fo9V/bgm9i
	 uNfrrYbAgNJAgDE2f1hRELUF6wZDzMmXw/N0k8pQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko AI review <netdev-bot+sashiko@kernel.org>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 386/631] sctp: pick the AUTH key by the data chunk type that is sent
Date: Wed, 16 Dec 2026 15:49:22 +0100
Message-ID: <20261216145304.301738079@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
[ sashal: adjusted context to match the existing non-const hmac_desc declaration ]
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



