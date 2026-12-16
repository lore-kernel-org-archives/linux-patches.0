Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437942;
	b=vpXYn6cOpSjKKIAoTJIDYtnnal4dx8Jsjq9y7voEBGutfQVfLJ2ZiLfFXM6NgJlR2JES
	 ZMjDttwhM18unyFZ9oclqNmpDTC91PIgHvHVTW2oxvM6ZlLdjePKf/DOgYJ5vVMoqbSkd
	 o9hNnSJaEkCB0r8zXZag755cjh0Vm2xPBgZyp35AcOrxMW1sbdUg2CwvlrZjEFYfqnY4M
	 scjz2jT0kibbxbRKQKqYA150Am/0kFgRkXX/DMz9ckAyzBjqkvuuJNBB13GK3GQp6pgUd
	 Co/oVvSyz+Qdeh+w+NRgpfp9KeG0HhW80DNuyop2F+Iz/XajMt/i2KI8KToDLm5CuRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7kCvK/SG9S7lUXE62P/66vPh5gxEXPixJY+2UPMkKeA=;
	b=5PD9BSbOxBpDMVSmeu7+RRn5GT4UKSeeEsGVHzhBVbflnY0cSpgBEiX5ulgKO9X6otsc
	 gbLq35GdrvXQQ56HprUXiiP145QrDEJxxqv9AgH4RBPGLIyrLpHh3lh0GjDfJcHIR3zij
	 HH4mnRKs9c3eAiMwYO1pz8eMlyI3ca5ej+0XC+tY6WJiqTVPpZEovzQdGzFjeGlWUBqQr
	 oYbAUyM8ah6/HW1JutM6OUypF00hurEILdFWZtV4K+/Z4Iq74l28hwbXf9+DBXc4+mr42
	 Nd+lPSbIu0nDmmhfk5vcGU6uUXMMH64IHrxiAdspGCvOiFcMRICQlMoG2mJyG+JlL7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mwCBA0PX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07B9606A6AE;
	Wed, 16 Dec 2026 16:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mwCBA0PX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40BB31F01566;
	Wed, 16 Dec 2026 16:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437941;
	bh=7kCvK/SG9S7lUXE62P/66vPh5gxEXPixJY+2UPMkKeA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mwCBA0PXNAhByCTHq7zTa7sOJ1zPncXrUtz4cL3EIb9pDElAX0elullLhYHJAHipH
	 L/rWYTX18YyQl1tM2p49g8PLozvZIROhnfrQpVI4ATtBFxFeirb5im8OBntHdGgraL
	 NBbWG3Lh00wuHjBTar5Lysex6fwe8i31Q50Lu/zc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 165/986] sctp: use GFP_ATOMIC for ASCONF primitives
Date: Wed, 16 Dec 2026 15:40:24 +0100
Message-ID: <20261216145333.494680754@linuxfoundation.org>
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



