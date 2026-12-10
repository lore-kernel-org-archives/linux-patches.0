Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911942;
	b=dGkbKLJwbrnKlr01SUj0i54dstaB+Xncst/CxpTfDH9eP4YKcFBM1hHgYloJzRgkswez
	 nsTd5H2B1h+LTzLYff8jQFfxvC0JP2hpWJvDnYw+1ROakbr+JsUQTRo+Jr77H2L01ztHe
	 POzQcVsmAeAqPPKiUsGd/pinaN/S00E1IgtzAQSgvmhvW+Q9QnMziG5K6tDgOXQ6sERVX
	 vUwpZTCGPf91rW0Xmj5HiKGFHIAx8d7JpnPG66AabTXBTPwhWAkhdfzzVZvO6sElHccMS
	 mv8+io6uOwlp3zsZVOjwRujckBaXDuGCmxztyT+j25cIE83INgGfTaZ+dY5aHfd5XJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h7gmTwSWGdq8UMUhXaH0pb6pXWQI6FBm5jZToClcYxI=;
	b=1iDW0Ih5UkYs1NM1OUYsSdNGn/mwyc5mQOrbnn0cLbuaPGNSPlRyeKEaI45izhkviJbc
	 gvjyURa56ClSB/LpgbAj6reLkJ7zBxr9Y41dsRgPGJvtQW2HIMpCa5vdTEtGgUBEr6uNp
	 J1BQY0Bcjictde5vj5XgVB2h18xN5BKiVRxu1MsiTXz/zN3sPshHT6bFnajv3fsTza2va
	 5V9NdYtYHgL+TnwzIaJvBqnsUXSNB/o27hzrEiznDGYkXr379PDYDFDrLMMojL8vSP9/T
	 x8SqTLS57dKtBusN/gqQwSnS7UxdytKEFYfs68lkPNcRPAWKyl0CVeZMkYAaFOyr3FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bVrB/KLX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AEC606A31D;
	Thu, 10 Dec 2026 14:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVrB/KLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 765DF1F00936;
	Thu, 10 Dec 2026 14:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911942;
	bh=h7gmTwSWGdq8UMUhXaH0pb6pXWQI6FBm5jZToClcYxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bVrB/KLXjDQSMqwRgkwQ6+BccQqT2BopPBQSrixPgAfPC16evXGNGBYxemjZRSGyY
	 7esLa6AxB2kGdXnrMOwEHgTdVKo7kHqv67Z82yMR4aKtmM1ob5HLkY15fiIv83/+Ty
	 VaRWFAH3KcDUJwiji97/vCpfAcynbw0NY9S0Ohhk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 137/588] xfrm: serialize SA activation with state deletion
Date: Thu, 10 Dec 2026 14:33:29 +0100
Message-ID: <20261210134035.604972285@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit d393ddcdd7e9ee247718bce0e8530759a3b89c54 ]

xfrm_add_sa() publishes a newly constructed state and arms its lifetime
timer before marking it VALID. The final VOID-to-VALID test and store
are not serialized with state deletion. If hard expiry deletes the state
between the test and the store, the store resurrects the unlinked state.

An input lookup which found the state before it was removed can then add
it to the per-CPU cache after deletion has removed the cache entries.
Once the remaining references are dropped, the cache points to freed
memory.

Take x->lock around the conditional transition, with bottom halves
disabled as in xfrm_state_delete(). This preserves DEAD if expiry won
the race. The same protection covers UPDSA when it installs a replacement
for an ACQ state.

Fixes: cc01572e2fb0 ("xfrm: Add SA to hardware at the end of xfrm_state_construct()")
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_user.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index 2560f3653bd38..5926f2aa196a6 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -1047,8 +1047,10 @@ static int xfrm_add_sa(struct sk_buff *skb, struct nlmsghdr *nlh,
 		goto out;
 	}
 
+	spin_lock_bh(&x->lock);
 	if (x->km.state == XFRM_STATE_VOID)
 		x->km.state = XFRM_STATE_VALID;
+	spin_unlock_bh(&x->lock);
 
 	c.seq = nlh->nlmsg_seq;
 	c.portid = nlh->nlmsg_pid;
-- 
2.53.0



