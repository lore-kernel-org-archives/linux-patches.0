Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915666;
	b=IQ6PjHUJW907RsAZEsoa9bBwD+Uiauvl6SbZwfjcVT2rTfMC6301aXb1MPT8xiKun1gq
	 /ldgYjvuT72TtWI7wXl+2kTTHxCRVX4/mR3R4+Z1bi52ZitjljW/E8uoA7q6HwWZCehD5
	 +EcaysU3JQO4WDn6DfIF7psXvgrO4z6aIzIdSntcDpbjKdGmRy/j+7cp9RCHuESBvXmkx
	 M/1tXMxagJYpTzZHxemLFET2QJOFg93yHaXt2K6hmqkJkPonkk+qTSCY4h+ub3OfeFqcp
	 uThKAWDTuchhDpY7pf7maNFxM53fUDjB+i0Plq2oz/TtfN9hDGbq5aIKr5KNNv17IDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=w6OyYT/Pa4OrDeORsZeqvn73TgG3MednxsS4Mzy98Mw=;
	b=e9ULniOkZkakN2+UoCh3tQr2TTAJnDh2BmRStTSRMNZpRUKQ8YUjKm1Dyo0BR84wR7OT
	 tkrYN/OCS6zLVpE9lUqi11f9qN70nwTF96Tqjg6VrGtq+FBs+WGR9M8D6me74Qtw1XD5k
	 NvbCyl/r290ntCM6WAQVQJHE2O649lz37QcwLrabLUKKDx4+aKUIBp9BzVHB62IAlGhpW
	 wYiD9yIrwIR28C0KBwSOXdkB1S9ye2739QzIVsDVpNlurKwPCuhLqEixHIJ9Ih1RKg/Gq
	 RyEvDO+Mzr33kX2lWyPG4udEKjDyN0YW72ocjEk2i7d5e/6eJLL8AW7zZn0Dw2tS8+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UIjoJZY1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E65606A31A;
	Thu, 10 Dec 2026 15:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UIjoJZY1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0CB81F00936;
	Thu, 10 Dec 2026 15:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915666;
	bh=w6OyYT/Pa4OrDeORsZeqvn73TgG3MednxsS4Mzy98Mw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UIjoJZY1T414d9FZvXaNptmh4swHQhYPbzAM4FdBI19UMbnJej6vPnwIg3c+ahVWL
	 v7U2bOyghalkb3zAuLvmf98SCi2/He9Q2I5lfCWNW8ngFqYTpSYZMsybf6WP635Kk5
	 8WfN8ulYTlQEXHDnR5l7gHxK1izglQwr/MGAk3jg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	=?UTF-8?q?R=C3=A9mi=20Denis-Courmont?= <courmisch@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 115/502] phonet: fix use-after-free in can_respond()
Date: Thu, 10 Dec 2026 14:34:23 +0100
Message-ID: <20261210134026.258042319@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


