Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917122;
	b=VxfV/BMSHCmylnDvTAA4yY4ENCkt8LnFo5zXlRonKoienZc2AeTwAYpjrPHH6LqKE9MT
	 hH1hP7AlCuRC1P9Yf2SRB8T/2ZO3BchTinVhzeSfCTn9gtD2fyVm/JHkzqFQBdnOKfMFL
	 7yobmrXhxI3G5qMGBboTGQc7ewvpqEad1kNB6tDztd4KwW7S6UWp8dV9GmyOICFLleN+R
	 1M1PztC4vA6UYJtlkH2LT/rU33SnfiEgPiG8YyvF5FFsmRmkiSbTgAkVgKaIj12zk+3+o
	 tKx3FVvvnqFFT1mA6xLJDQwj+jrm6QO7+aQCCG+8v052Gcu8xSap++kaSfjnlMvaP8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SqGLYSLCHqPSxYZY8wcCBJ4tAmImo4E18zHrTo7ATWk=;
	b=HhQdrFrsZQnqqUqD3Ja/hD0vF1UJJ4C4y2vjY7QKaGrcpkpncqHr/fMl0gdegcpy9ijP
	 tRuqnxu02Dp/l8S4S5q3uY8Jd2ZVRdBPwd6um95zuRvNVAFLWpYnGbjkSskBYwJlJY2mQ
	 BnBOPFy9FeFhOEICoS/QW3mOxyJ+Gw1cedN/1CWSOpLA2r/rwmre5fiYdA6tnF1+Zg1oN
	 cFbghZmakYsFoDsj7Z+XBmxXsCie/O4z3X+oJ5dnAsxlYq26Zj2Y93OXavYrzDkVyZCyN
	 ezKmwZM7HKYgui+0XOkUPiuG/mF8L9u23TkYeqrxKD5KK0ASLbg86uKXavmnd+tZPzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D8yfSSQH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D872606A31D;
	Thu, 10 Dec 2026 15:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D8yfSSQH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0DC21F00A07;
	Thu, 10 Dec 2026 15:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917122;
	bh=SqGLYSLCHqPSxYZY8wcCBJ4tAmImo4E18zHrTo7ATWk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D8yfSSQHtGnkyrkkJv6wL0fcTP1Im8h3KcUZBF7bBVIzHSlY10BBxAGm03Bep39fz
	 AXysFWQa73yTzmkWoWCEUZP07uvviYqAT+KC/N1P8Kwqtc/63tQ+nXqYtdw588tVjf
	 OUlYl1GpMoTGZ7IYVl1Fz41m01N+Aclv3vfGgGEU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 119/443] xfrm: serialize SA activation with state deletion
Date: Thu, 10 Dec 2026 14:35:22 +0100
Message-ID: <20261210134023.189301067@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 9041a9885854f..a5623ec400a43 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -811,8 +811,10 @@ static int xfrm_add_sa(struct sk_buff *skb, struct nlmsghdr *nlh,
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



