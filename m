Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440878;
	b=OdAiQGyJ+t9u4qJzw8/Px86/jh6GJZeh1Z3y2dRw7kItZVFAM3/ZAZ4EjNNjx8t4AU0D
	 yAQYk3dGPyAbggggohej9qb70z/JVrE5oL4iMgjSysltYfM1qxe+U5g6/ZKhgI7yg53Xl
	 h3imam+3/Nfd3LcfY0hhRnefZ+oc7mLJnxcknff43HhjXHZ0LDhJoKx9Z25x7er93e2VV
	 505Lp8oRJ/+mDPLL7siH07AGuOL7R72jXix5HhdjuBAIGuJJoTAqmKh5ErOvpFTi8nBkf
	 oV9sxkYMFqWp4bx9SnSoOUqH50bEe6LU4YwOmLxhq/lbLu4fA0ISPmSUWdbSwr5B8cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lkZ9MEhY8Bfx2kMzlznJMIqbW4pCvKn1/K25txXpDTQ=;
	b=ZJXR+uxOHmhlLMoRfYlmurS9ji9q1iPwRzabtvMZnZvF3dMo8oJbGsbKMOwod8QZXj8q
	 8AP1aAhRhbOaUzpoGvt8Hdvpykb5hBEbLH+lu2IUUMhnyvZ744KLkGurxqKDQ3YJgLLy4
	 GAQhLd/DqjHSg14QBpkilDI5rbjhkeSKA8SGr00qmPsUnEK0oYNpilFKxZS9lzOKyf57A
	 /HTHuM28Yfzk9wRKcWltER/pkntZea8G4GoMaEDpszdKej7HD7NdCoUaP95qGfvlc/Kso
	 ARaq1fPK3op/0ZTzevn4jOWuBJO8BLjO9LFPOZb9662uoFHjvPnW5LptQd3Ib2sD3NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CW9gyjLh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71E0606A31D;
	Wed, 16 Dec 2026 17:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CW9gyjLh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149941F00936;
	Wed, 16 Dec 2026 17:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440878;
	bh=lkZ9MEhY8Bfx2kMzlznJMIqbW4pCvKn1/K25txXpDTQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CW9gyjLhE6gyy5GAKwBN3RD1NkFXSRG/pXxDietUROjPTC+ZPP9GMpQ2oUyQrd4gX
	 5MA4ZZeo0lJpr8o+XoKMBZ1uW6TvRbNmADMIJPfHzE3H4V8TMka8B4zNelkRtt4v8j
	 mzTtHhkUSalgv+HdGFwOjqZZUTF5Ndlh8N3Ioa1U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 187/747] sctp: use GFP_ATOMIC for ASCONF primitives
Date: Wed, 16 Dec 2026 15:44:17 +0100
Message-ID: <20261216145310.755151389@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kyuwon Cho <kyuwon.cho@skku.edu>

[ Upstream commit c6200c8035ef341800264128530210056f498f15 ]

The auto-ASCONF address work queue invokes sctp_primitive_ASCONF() from its
timer while holding the address work queue and socket spinlocks.  The
generated primitive wrapper passes GFP_KERNEL to sctp_do_sm(), so transmit
allocation can enter reclaim from softirq context:

  BUG: sleeping function called from invalid context at
    include/linux/sched/mm.h:322
  Call Trace:
   <IRQ>
   __alloc_skb (net/core/skbuff.c:705)
   sctp_packet_transmit (net/sctp/output.c:604)
   sctp_outq_flush (net/sctp/outqueue.c:1177 net/sctp/outqueue.c:1225)
   sctp_do_sm (net/sctp/sm_sideeffect.c:1826 net/sctp/sm_sideeffect.c:1211)
   sctp_primitive_ASCONF (net/sctp/primitive.c:198)
   sctp_send_asconf_add_ip (net/sctp/socket.c:695)
   sctp_addr_wq_timeout_handler (net/sctp/protocol.c:648)

Use GFP_ATOMIC for the ASCONF primitive.  Keep GFP_KERNEL for the other
primitive wrappers, which are not called by this timer path.

Fixes: 9f7d653b67ae ("sctp: Add Auto-ASCONF support (core).")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Acked-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/179634185399.673697.10672277502364413487@skku.edu
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sctp/primitive.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/sctp/primitive.c b/net/sctp/primitive.c
index 782d673c3fba5..fb35db7122024 100644
--- a/net/sctp/primitive.c
+++ b/net/sctp/primitive.c
@@ -48,7 +48,8 @@ int sctp_primitive_ ## name(struct net *net, struct sctp_association *asoc, \
 	ep = asoc ? asoc->ep : NULL; \
 	\
 	error = sctp_do_sm(net, event_type, subtype, state, ep, asoc,	\
-			   arg, GFP_KERNEL); \
+			   arg, SCTP_PRIMITIVE_ ## name == SCTP_PRIMITIVE_ASCONF ? \
+			   GFP_ATOMIC : GFP_KERNEL); \
 	return error; \
 }
 
-- 
2.53.0



