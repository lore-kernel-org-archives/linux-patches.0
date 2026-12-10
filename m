Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912167;
	b=hERqKESDOtIblF8wFi/Mr591ICZq2XgAUNn0+ExEpVZHtAC3G6XcGToB4AqHM698n1wn
	 xgKk1A1rFUsqXwZGrtcL+rOAzvPwTuDeHfFEiTenY8DHzEN1QttxeDaWKPPccISZfOV6n
	 CSgt2rVSmJOegagvg41djvOpUjBbU/Xwg5bcFrbibbn1ydFhhuQIlNeCTGEQCq/GuGLGu
	 5oYqD24O4xQS/kZctD5DNA15oAONvl1trY+phQgTZO+RV8NMgd1zfuyjhD+1pHX2IOW41
	 58LwJwjbDWcPjKUh0JSbUq/RuwBrC71kBIEbgMsA7HMdApJO85kRxsL45pODP2vVXjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AvV4JTRoWGB5OKNw0wBjxzZWhV03rp9S/9l7G73LIM4=;
	b=qtDQHfNkBDWpKZoISvy+YVi9yN5p0y6pHgMarFZmm+WgauI2RrxUnD1cNE7ruVCb+HRl
	 0L3kKcEwYlfIrpCqmJB8HpHOvqtit+bTNpIeXtBt6MNU28ihPQaQJZT5Ft7WxIWChCct/
	 8wBDLDkmEdJfk4O2BkbwD7d5c+kuRMi0zjERev9plrPBMfX1LRoy/DFk+YHqzE6YH5tyr
	 eLxHeJcFtZ4J5pA2AFeMxOslKoiyF/nzNrzDdHNfsUVgEQRxUzLBJg8O6dwpTgACEwjGM
	 GtkQMc6xXrA/VPJLpNjPM8w5LRB1zhtiEh22njIRSGIhpXvBo6m/fOtjAUMFo2/Gt5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vkppcZA7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5580E606A31A;
	Thu, 10 Dec 2026 14:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vkppcZA7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAE561F00936;
	Thu, 10 Dec 2026 14:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912167;
	bh=AvV4JTRoWGB5OKNw0wBjxzZWhV03rp9S/9l7G73LIM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vkppcZA7puJcctyIvp/ucEvHe2r/7bFDAobIMVkg7CpG2enCzHRPF4G8yAHi3Ks+Q
	 z/jpTLpaCq/j/a1oJ+Gnex0WpnF5kCAt8UY/bl7tmkOP+regPfg2kfFkIrKSnSX/Jg
	 w4JqAxk4RXGRmUZZeY+oseG/zfC0R0E3rhO8GQ4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko AI review <netdev-bot+sashiko@kernel.org>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 217/588] sctp: pick the AUTH key by the data chunk type that is sent
Date: Thu, 10 Dec 2026 14:34:49 +0100
Message-ID: <20261210134037.688771369@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index c655b571ca01b..4a0904e40d6f2 100644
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



