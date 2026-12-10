Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910552;
	b=c+pNTtHwxqSM1NDlBIUNn4Srt6YMgEVgjgnwKOLmRJm3ub/hMpdTanGHc/2mRWfDs9qV
	 3VDyEK3X+zCCicQaR//VDCvRJ+5X/MPDO5ov/VZCKR4lievhMnnZ72D8zVge/fLFVczsD
	 0qMKIHC0fs6JdhrWFb6aaGg4roxPO7olSkapp8u6kijp8LBNVu2q/dKqLtmTLEpfxEpJc
	 mggZfAeJOXZptduClsvQk3lMoOPAwLwWsP54l+PDrzdIFxHP+IVzj4QKhqadTqrtjw0/E
	 +E6fGLzYb9LfMtyuxm7R033uwhLKLGuG65AiV3Jkp0MwgsFQcbS8p8qULyVr2qbqoaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dwx6GIy5okba4r+3r+3W1qTur9mf1wuSgcqf6bXyFxc=;
	b=uPklcWj5n9t1CV4sQQRbHQSqBgBd9yjqz/AUchv/A7+sKyRNkUGaEp1T2z13j/ktxmFZ
	 rk82Dgs++GImLwcLXPk/Ll7z6CTM4JkcvokIMY8sMked5qsmxMU3IxuOIus1uFJX+yZCW
	 DEWY3nlk2cWOiQXsAIL55QCRJsG8B3ZpWkVTpVa2267GTruk6dTepQK8otA/pX+XfUJM0
	 pLUmsO2s4JCPtM6RYS5seqolkgUMQalYIyK3vTPfvy4gW1ew9QeUHX5JGN/FP+kpq0MfT
	 mUchhxY9O8YQv94ez+UU9HXpaczjkzkI3POeG4Czf088URWFoS8+6EOiiLXuaYcn8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tTd5CyLA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DDC606A31D;
	Thu, 10 Dec 2026 13:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tTd5CyLA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7AB81F0092B;
	Thu, 10 Dec 2026 13:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910552;
	bh=Dwx6GIy5okba4r+3r+3W1qTur9mf1wuSgcqf6bXyFxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tTd5CyLA8fY5Bo2Qg3+8JZm/ccP1vuT6SH+e9djp0sZm+4EEFZmZXXKqo70YLGP2o
	 h5xvPa1onOsmjI2SpTG7ThOndepNMoi47DweytJ8iVY0pTVGu5sj2zB9pqdukoFEO5
	 0RPqmbA5HtFv2ttscqYrMa8p95TceW3xB3AUVu6Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 152/509] xfrm: serialize SA activation with state deletion
Date: Thu, 10 Dec 2026 14:34:59 +0100
Message-ID: <20261210134027.396755321@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index f8c2b17c6f2b7..8858940205bac 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -1068,8 +1068,10 @@ static int xfrm_add_sa(struct sk_buff *skb, struct nlmsghdr *nlh,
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



