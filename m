Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433426;
	b=LOa9/IrHcDB5Y4ersjhva2ZTE4AvHXTgwkx+qAJzRo1OhVZW+174jtSZiQ/iQ0mtaBii
	 yXqboU8hIiO/9AYuk93LdVvZdDwR+pidXESWzTgSNyuE0zovImkOuPa+/D8eqGpL5SLqH
	 KOKiJ5jDeoW6buERsaeBIS1xJf5pyTvHvDu6uvbyET7mJDbS8fvLXOZLMIXGaG2exIOLV
	 nktJnq+CsGfOFx3V3Bg2f4KGl9ggri04qcPkgewGP9eTnbDEd4WQHJ81zCqtyCd8jK8ow
	 vfU4B6E+jTNPdYViDxFBe/gTXQUIQPXrFvtlhYfNOuinc46UN9w6i5QdiH0k1ngAMuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NVY1SHULyvpVqbtY1sBMvTzJ3c+2IpKo7hC9pokkU40=;
	b=wX/jAvB4rRCDE+Xgpk5KEv6HnjPKDKez5XZNSUz2gUykN+7X62KAe9qQCauwEAkvH8pf
	 BYzmjlXdSWR9OJnwds26FKo6n8qk7WXGa8daaz/3qD3X5zRvQXjVRwAp7Ky3FVbirrZ1b
	 qL0JtR62uzj0TaM8oQWjvmBbkNGoSLKYrvWn/vWDYRd/MHRDCIzc5uBOusj4sG0hO0xaP
	 8FT3oQmDopS4L7NOotuYXKj7oRByyPmqay0T2SsOY9gGCjgR3oI/9rrxlLxJ4rxbs105h
	 sIevFWCkeHkQ8lYOHTK6pKYWNwI/g/8SHteu4khorflT/hyeSg/I8hRgPHV1mRCA/aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wr8Bjh2g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B3D606A320;
	Wed, 16 Dec 2026 15:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wr8Bjh2g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D165F1F0156A;
	Wed, 16 Dec 2026 15:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433426;
	bh=NVY1SHULyvpVqbtY1sBMvTzJ3c+2IpKo7hC9pokkU40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wr8Bjh2gwI9fejg1C6lGdfyF/2dViLJARTEoPLXpQDTKYt+N1z+iFffO246xhpaPZ
	 0an2Od69PLogfVVD2ltDzcgNodGcf4yL1bxEp9IKE4svQ3GNhljIXAJSYF8iyEO28c
	 44KZa/LegG3bAMpUc8hbU+Te9Vu1DfQHkBG4nRJA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0162/1124] sctp: use GFP_ATOMIC for ASCONF primitives
Date: Wed, 16 Dec 2026 15:38:23 +0100
Message-ID: <20261216145346.628910435@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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



