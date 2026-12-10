Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911763;
	b=N4wU9xABRfDYezWKGqaYsPWYwrY889B39Vc0jediUkuD4Vi0PuvtY/g3co5heCwz6PIv
	 7BPQliT08RHtoy76tZERI1FYn+rZm7rPwvUaVpVcdrwsg+3Ntih/ZociTsBhGTdRin9At
	 E+NPFxTXjaUNQe4voHXsD79rSGPvcyEW4TsMVtQcK56sPaM2CoFxbOEQXKgI6p14zQQoU
	 wZ/fy540i8PsHreg3w6w3wRSS5+slLC6w54ksBll3IB6A9XnHj4klnr8Cl20/8kPWxoFr
	 Zg49cxfHTeoiT92TVQFoV/bWcHyhdRPRuxR6u7H44d9CaMFFsSggM729q3OlU5mNHlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZcmnRBIsNLMdVT0pDMKoXyrNMGJmb3kxcf3Exs1T32A=;
	b=eanbnLb2dgUknjXrYBdN92A0/lS9yrIyNZRZJRAFwuq9ipoex+mH1OY70L3ZIwPY9Lna
	 qZgRgDLSytEFD7m4AJG6z5Q/nLtSdMtNp/1y7txSjb/a3Y74ihVdwSRWAf4OzhfbME40o
	 T7YbR7zdLyXnJgXz0+7Nx/Ab2HxKCgsHCa2U5zdQxdi3xq6froFPDe9V7SwvSbCv3qqI/
	 r0XAgNtzAV/Yh8pfjQqsctwAakCHhxEoCQHs7HdiepuP9BRyXbzLWkcojVdsait+wdRo5
	 MHHgS8Ummj2d/KOuZxc61ywe9iW7Incmg9sdMSo9u6UDIB1cvd8upbT8HuKBtIz205g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i3FasP82;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02AF606A31D;
	Thu, 10 Dec 2026 14:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i3FasP82
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFCC81F0092B;
	Thu, 10 Dec 2026 14:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911763;
	bh=ZcmnRBIsNLMdVT0pDMKoXyrNMGJmb3kxcf3Exs1T32A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i3FasP82+N4O6R7/6FrbWP/BYBA8Fsvld7AG/iUhKrWu80/EvNmrfdc0Y6BkKPVJb
	 4aWo6BFgVS+uW7cNu651dSz3aDzrP41hLOpsShCCZcCzaIpPwvscA5ViqvIX8E4wIR
	 0/c1cb+xOzwdFAkUEVWFUJK1ERDxGvu+OvfADQGU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	=?UTF-8?q?R=C3=A9mi=20Denis-Courmont?= <courmisch@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 075/588] phonet: fix use-after-free in can_respond()
Date: Thu, 10 Dec 2026 14:32:27 +0100
Message-ID: <20261210134033.982141596@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Elkin Cruz <elkin@google.com>

commit 250b42eb17b7986e9a2cf7f1de6142aced72b64f upstream.

In can_respond(), ph is cached before pskb_may_pull(skb, 5). When
ph->pn_res == PN_PREFIX and pskb_may_pull() reallocates skb->head,
the check `if (ph->pn_res == PN_COMMGR)` dereferences the dangling ph
pointer before the code re-acquires ph = pn_hdr(skb).

Check for PN_COMMGR before calling pskb_may_pull() to avoid accessing
the potentially invalidated header pointer.

This issue was found while trying out new Clang static analysis checks for
kernel bug classes. The finding was triaged and fixed, and this commit
description was drafted with the help of AI, then verified by code
inspection and compile-tested against linux-next (not reproduced and not
runtime-tested on hardware).

Fixes: c3a90c788b74 ("Phonet: do not reply to indication reset packets")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
Acked-by: Rémi Denis-Courmont <courmisch@gmail.com>
Link: https://patch.msgid.link/20261125221627.1419412-1-elkin@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/phonet/af_phonet.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/net/phonet/af_phonet.c
+++ b/net/phonet/af_phonet.c
@@ -294,10 +294,10 @@ static inline int can_respond(struct sk_
 		return 0;
 
 	ph = pn_hdr(skb);
-	if (ph->pn_res == PN_PREFIX && !pskb_may_pull(skb, 5))
-		return 0;
 	if (ph->pn_res == PN_COMMGR) /* indications */
 		return 0;
+	if (ph->pn_res == PN_PREFIX && !pskb_may_pull(skb, 5))
+		return 0;
 
 	ph = pn_hdr(skb); /* re-acquires the pointer */
 	pm = pn_msg(skb);


