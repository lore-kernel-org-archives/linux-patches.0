Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910285;
	b=oB8iGVp/q7APnYfQpyOrI4cllFL8imKt5JpdsJF2SDAi6sJJEvbIbcX/Pmn4zn9Epyv9
	 ObMTVPh2AR7qdQFay/w3ziwpXF/TxzvG73MYX3AvZ04JsyMscaqR1Vydp8qqIJcLlz7UD
	 3KhJPmKVUzFI5Fa5kFf/smjweoEZ13naFEbDo3uPsRioqGSCjZBUovmQux776aqxO/Acz
	 7k25VG4GcvE9yTjODzX7af0Ryzf7eDV7LvEdpVzEQkyAVHqRxhOHhwEq3fMRvvGyUAGQC
	 fT5MPceuobyjHlsVnSBqUM/2ymm+/CSv24QbD03FD4+MMa9CROVd65p8sJfLfKGrsAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iJX14pn3Yal8gyXaxvnQYh9RS5NHB5aNwVQZ0mqYM48=;
	b=L+rsO39E/1mDIWOOxL3xsygf1l8/a0C7LSbqgzVROyWkQscSycOCxLXzZDXM0DDvJMXq
	 x68dbZC72gUGCBaw8tvnu44U9atR5DaNxnI48zNys1HR1daEB3DvWNjdZ70tPPIVPZ2Zs
	 us8CKh5vgtdTqUq9V3GUkh+2MMe2DT1+BB02671KzWaTKUpjhb0RaHFiDjnE316Di3E5r
	 qR1xZzdfv4MM6Mj94wSsUiJsUT8lFfKHBmO7KI2zb2INTTQVcssO69ODilFajaApTM6J8
	 69DcNbNw5xMFNQJFTkC9T/S2LoBmvvySEblve+0gi1vRej1rY/XQe3axHEStgON2InA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DA9fx9zM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4C3606A31A;
	Thu, 10 Dec 2026 13:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DA9fx9zM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E7D01F0092B;
	Thu, 10 Dec 2026 13:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910285;
	bh=iJX14pn3Yal8gyXaxvnQYh9RS5NHB5aNwVQZ0mqYM48=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DA9fx9zMvxIO0HwGHhddAGXixMR9UgmwPYwSnQpRdUAabaQXWUA/MQJzTYFlMq/tz
	 VRL0ojMd/KNElT5zQ8A7qWcrdfb3brUrO4GEytXX0iIVoBPSgMXpawyQFFFZREvXfk
	 6xJBEqYjn6fn2p/ZeUmjAONmMtMEnkqdybfmGcJU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	=?UTF-8?q?R=C3=A9mi=20Denis-Courmont?= <courmisch@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 058/509] phonet: fix use-after-free in can_respond()
Date: Thu, 10 Dec 2026 14:33:25 +0100
Message-ID: <20261210134024.851921102@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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


