Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914074;
	b=5bW+fho3Adc23zFPYdyI7pGKgMBdKuTwKSchLd1zqNc2aJlOYjz5AnBkkmhtMd1yIP3S
	 EXs4pRUSAFBQQ4WcRK0quYHhVJFnd90iOei3YoQflF1hhzzfc11UQhebw1tYFBCRmJRAw
	 0dzgqh8tM4HYYQWs5MsCuDAs+lIGNo6/f1gLT+jY//3ej0im43u2ueDO4/VloIHUY6IH3
	 ym99pYtnf3bJQ/XuZxcyiB37d1UQEYUYLd4K962fUI8q5fiT1hB5AD+7ZXm0Axn5wIgcW
	 xY8k1VSL/Ag6ToA0UBdtFbixjOJ00hSRlnE4HtORVZdzC4LAdVlFGc9mjg+fs/XAPNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KETFy0Av1t2CGQsldFvrHJ/zIC4BRJWJjZiiqBw6Xkc=;
	b=j4W5TNR+Xs8O6GZNgOFjFMZcd4sMdr3aXKL3pvLds2ag1ZL6kl8nMbQVvmlyirWipYuZ
	 sXlw0BhjNK8S5FNSGPmbx89Z5otwHLEZtxi/T/VY1kYNnLousUTkJ7LPSlDHzM5vkik+W
	 9okOW8TAvHgGADmWjqK/L5c17/T4QSJYU+BclkaZrEgPQ2vVBrawDR0p1kJ+fxkn/DkER
	 fp7ka3MkOsaCSHhIENWTF8Qsuh0KMwUphqyJkQEwju/NgcZCP/8//VdUY2KR5C19d4s2s
	 Bdl/ADwg2aDoPxQoa254Ro0WRMEN8Wdk/uubTd2T2o98UxpAEiKZHSr8AvVJRHjeI4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qfJGd8zn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D19606A32F;
	Thu, 10 Dec 2026 14:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qfJGd8zn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CC771F0092B;
	Thu, 10 Dec 2026 14:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914073;
	bh=KETFy0Av1t2CGQsldFvrHJ/zIC4BRJWJjZiiqBw6Xkc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qfJGd8znA7f88hE9mLkIZFwEpefN6f48/fmdX1WbM0QfaEroCkFDOY58Zlr7YSiki
	 P63igcfJ7etUNAXdoq3lAOhyFy1oL10dtI4VCN0culjIyYwwYGkIUUzMoP68Ckj8Xp
	 NCleZ0OzFHJEjhUMIi+diFryep7JyoulmTR5V9R8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	=?UTF-8?q?R=C3=A9mi=20Denis-Courmont?= <courmisch@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 136/592] phonet: fix use-after-free in can_respond()
Date: Thu, 10 Dec 2026 14:33:27 +0100
Message-ID: <20261210134035.898430094@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


