Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917044;
	b=XXD9PtNOCElme5z/jIOxzTe9Uti/Ws+lJ7HzA0jXMX05+patksyuf0i/jjq1zfYHJoxQ
	 Jm3B3PN9++v3/6OF8fK6WpR26USN9oJxh1iLpvS8SzCLwqBsTX5kiftmTupAn+gq8qHeC
	 2s9i7lQkDfiAljJLkglzGbPYhpSm6c+JF24ny0L2cV5buMYSnP/qdYhoud2vaIbqO2WMx
	 yEFsNpN+9RCt+phhbjpzLqMq74+pA1Tspw4F6eAD+jjDy2nWNPNprDcdlYPcR1PKFvUNP
	 b4fyCRzYWA3MwLLIXgArmvQNc360D+q0mAg8igFOZGCJV/nJfP6txBxfIaNtDTu29/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CMogWIwGjctO5cqZK9SFLy4L3ZA0ASoLlnk5cm88cc0=;
	b=KPSfeqxfOFAfZz7ZkESWPFh2A1jjOaNKZvioflH3a6rI7herTBdDb5VF9At1dW3h8aXm
	 ES/JNIbzv0i5HDuVS0UYSKPdEQK+9b27cxNROEG1gntN7uBZ94BUrk4Q1nagW1pKLuiEE
	 d8Cnfhs1IPtR597feQNozkza42kHYZtSz5NvcOB3QvtbYBEtt3BM5K6+DB+lK3ZgbhYNx
	 efWpApJckHDV2kj354SSvwwA7gWL2Bg18Uho+LGtfIS7VgobuEkY4FdudUdl3rx8xTxmG
	 HnlTop1layoWrXUQj3Bmi+k898qax/TRWsFcBCzc94eg0JtX6cYYONwkhXz9nDudrvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1T6APZh8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ADC606A325;
	Thu, 10 Dec 2026 15:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1T6APZh8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F4F1F00A06;
	Thu, 10 Dec 2026 15:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917043;
	bh=CMogWIwGjctO5cqZK9SFLy4L3ZA0ASoLlnk5cm88cc0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1T6APZh80/bRFUN5rWW/ZahF6qQUUWA9b84nTLY4pPnSFLBt8zqwo65d5sTInPu+s
	 kpuULKQ9tLGtfoJUapwx8W8+Th/FALc30YR2Ny4Omy7Q3gDFVJ9AYUfmXvns5Vd5QI
	 qhhVpDBEBztqbu0u7qCV3MuvWc1717eCp6SMFWo8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	=?UTF-8?q?R=C3=A9mi=20Denis-Courmont?= <courmisch@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 089/443] phonet: fix use-after-free in can_respond()
Date: Thu, 10 Dec 2026 14:34:52 +0100
Message-ID: <20261210134022.339315412@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -291,10 +291,10 @@ static inline int can_respond(struct sk_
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


