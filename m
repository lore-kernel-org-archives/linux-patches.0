Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915783;
	b=DgGxtpwH3FKU9cJY4jC48QCQ2i2scY6M+x4yeYA89K0IbbDy5hr/R9UZHLUvi3AkpC8I
	 eGIQhe+I8G3b5Ns9MlGkgyigHx7cDhY/Go35DJwxdsy2NA6CPBCfYZ5frgRTlwLs1w6JP
	 iNhPe30sAlzbTSvTI2TY5zLGQJ7Fi/Yx9zIJ0NPbO5czmY1GxykU/xB1qVKlRwSh8XfVA
	 w5Hmq0y0m16NMT/lBK1aF/mKbS16+miHPyNNBrHVJSdzW8GouiuIi7iDdbkh4kiXD/KCg
	 iQBhXTz+wo0AIk8UTtBMx3xngt695oVsFCVBYT6zGnu9uCy9JZk2AouFiZSOYIeZKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915783;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0o6GlW35+DpseeBpvbnThoP8vOSNP9ehOwZdbzsagoE=;
	b=KwJL/wuuO5qNVzzrG/zHK8/x3O+xET9bzyGTqWWx33YRh4kFt42/3EG99mNSAcZdO2dL
	 kLaCuAkJKL70eLis3c+Z0y1QZU85zN8nzOGxWmg8Hj5NnnW40YJE2mgfygFEhKPc0n7AR
	 HrINjEvrIZYn9TpXMJDpNr3uLn3BxXT+rNbgG1NJ9l5Si2iAeZInQIiHUyONRNraG9g/K
	 isueWlr1jwZxKaQHEGJblFaKeCOhWRIBeP1tz8u5OqPmDF00gLbV5J1RAa8KSkBvvhvWp
	 KcyLISJAxRSkk80l+KtkCtC7uitAF2xyNOLzMpIaY7o5ya3iGsc8fMebfgJLRkyJ0EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WIcSydhD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEC6606A31A;
	Thu, 10 Dec 2026 15:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WIcSydhD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24391F00936;
	Thu, 10 Dec 2026 15:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915783;
	bh=0o6GlW35+DpseeBpvbnThoP8vOSNP9ehOwZdbzsagoE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WIcSydhDEgluwPsaD0CsALhL1e2UUalgngEJzLFurWnVxIHQh1Xff+BvDvyRPUTOi
	 +oENdqTURUoLLTwBbEvfguoqNROzRwpYeuUZ+bXMFWFYRsCxegHdMVp/CalK/Cqy1L
	 +Qb4mwnn6PJGZpYFPDpzMStotn/LtcT+W9TVzGFY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 154/502] xfrm: serialize SA activation with state deletion
Date: Thu, 10 Dec 2026 14:35:02 +0100
Message-ID: <20261210134027.289848698@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 2f84d8ddc46d4..52eabac99d6d6 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -824,8 +824,10 @@ static int xfrm_add_sa(struct sk_buff *skb, struct nlmsghdr *nlh,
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



