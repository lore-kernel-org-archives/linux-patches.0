Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870147;
	b=AQ1g53dD3ts3/T2w1gl2ZU/OqhIZiN1nXzRKd4dhSxt2uDRWG5vFoThw2+adCdsvYghG
	 Ry4+ow2G4bM5qnaPTSa/kek1DX8qm3sdVZ178f1ej4vhFMlo6Rq78HrtTMP83c8fD+NKn
	 6ciBb9K/SZn0h9Fz/7TKaNAmI9IQnlxOL3ZPtqJNVlpm4243MpWmG6WppGDuhrxK+QwrC
	 NhKpGPNdGGi8z8+o4OTLLcq7S/x+QjWeCMJS3QbX+sBD8gkU2nLn95R8O+j5lt0V0aiPw
	 UBnaaOKK3YTJe1mn4y+xF50pmSHTa6sX4InuDEGef0nFypo3fHXkxcShnfRPqcStxTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iXvYOCeFeaXlTInkvr8YdbQS+GWWACsFsvwq71ZuTr0=;
	b=mgxaZAcyARgEKr55tizOyEaxx0iecHtAXURr2oHTbRtdG0lVFe1dHz0Np2i8kvaTIurk
	 zMmdGFxNweXJ+KpgNpx6mnE9ZBw0OkExGP/SHML3EqFuVmOwVmE/6qQ4dJ1ciJtzGw/D5
	 JuK/KSJ4IthgvNKOQwtsjgKVqZUiyp/qtTIUd9fxXL1LkiZZCi6ame1NfrrLrxoJ+WTqi
	 dbJcATZ/jHgrLFjaU99GFItShK6gHPity2+c4bJBdZ1/3fd0t3O0+z7pLBWKOfE93RVuU
	 kpkaOMdEp+yqizNUYfXTesLvCGEuesCw00waTyDNao9SMyGfxoM6Re9hKONCBZuMAWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cS9KYSE8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35BA606A31A;
	Mon, 21 Dec 2026 16:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cS9KYSE8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BDAC1F000D9;
	Mon, 21 Dec 2026 16:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870147;
	bh=iXvYOCeFeaXlTInkvr8YdbQS+GWWACsFsvwq71ZuTr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cS9KYSE8Ty9r9ZpwxNyXryIBTnHS+sBkjtGURVwltrjZKkOdXon1NxZ2e/Bf15PWl
	 seYYFgZOK/mb0r5GJ89YitOC8tJjHqEXdY8PVNqoOy3BdEfvchCKOrGG4fFIvdzAgl
	 tznwWgsD0ma9KECeHtV8WL1hDoJMqMmqHztSECq4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Willem de Bruijn <willemb@google.com>,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 275/336] net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()
Date: Mon, 21 Dec 2026 16:53:36 +0100
Message-ID: <20261221155109.771808494@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwon.cho@skku.edu>

[ Upstream commit a219d9ce3b857f5ee15fd9c410213d24e78a56e4 ]

With a TX ring, packet_sendmsg() hands the message to tpacket_snd(),
which sends the frames queued in the ring instead of msg->msg_iter and
returns the number of ring bytes it sent. That can be more than
msg_data_left(msg).

splice() to such a socket goes through splice_to_socket(), which passes
pipe pages to sock_sendmsg() with MSG_SPLICE_PAGES and then releases
pipe buffers for as many bytes as sendmsg() reports. Splicing one byte
to a socket with two 64-byte frames queued in its ring returns 128, and
the loop releases an empty pipe buffer past the one it handed over:

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:splice_to_socket (fs/splice.c:827)
  Call Trace:
   do_splice (fs/splice.c:863 fs/splice.c:1304)
   __do_splice (fs/splice.c:1386)
   __x64_sys_splice (fs/splice.c:1583 fs/splice.c:1565)

MSG_SPLICE_PAGES is in MSG_INTERNAL_SENDMSG_FLAGS, so only in-kernel
callers such as splice_to_socket() can set it, and the ring path never
uses the pages they pass. Reject it with -EOPNOTSUPP. The non-ring
packet_snd() path is unchanged.

Fixes: 2dc334f1a63a ("splice, net: Use sendmsg(MSG_SPLICE_PAGES) rather than ->sendpage()")
Suggested-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/179703552431.3535708.10498891985402384778@skku.edu
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/packet/af_packet.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 186f35f9006c1..02bd93fc4f9d8 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2792,6 +2792,9 @@ static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
 	int hard_header_len, hlen, tlen, copylen = 0;
 	long timeo;
 
+	if (msg->msg_flags & MSG_SPLICE_PAGES)
+		return -EOPNOTSUPP;
+
 	mutex_lock(&po->pg_vec_lock);
 
 	/* packet_sendmsg() check on tx_ring.pg_vec was lockless,
-- 
2.53.0



