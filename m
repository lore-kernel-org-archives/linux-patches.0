Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917130;
	b=FtyJKJUUNs06ctQbR+liuo5LPWejlRRBBBL3zX0yBnE0G1P4Mb1MbLuCetvijB3d3eL2
	 fA8j5MJ9jnxtAvVFbWxQBW5b0UsUMVpJNMuaceey4tRxTZZ4NC2sxHzJSspoq08aJFMoE
	 AIow9qPNPNUXtlF90+ogosnFVS3uFb4vAKydl2CdS0IuuXpujXxOPk754qmnD1xuqnCXC
	 P93a8Omsu9TOKHEBgaMxlRxMuSzGi2C70fuX3CA2AtJgeNe33SQKqS+5XmRz2KsaZ7G2l
	 pRbUD1y0muZosuln1kcMcmBpL+VV3QweTDsepA6mAfza0LEN3BIV0WOo/jqDtz7vmmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917130;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xgjYQVK5xYmyarIM59tHjK5Giak6VzlleVPw2Ed83n4=;
	b=lFZQEwFYHUFvh8rSMMxzmuAnhKTTPnn2t8+ICi2FzMAdsCULo9ZCtY3xuVZI5re3X3cb
	 6NPGkeofPdYE3jPr/9zbyuxW3vVthRiMqzRyo0ccrighWxa2POQ8L/+R47uy0X3ZfgTRZ
	 sBnsyq0PujeXaUok1WOzSK+6cdstObcKsDVpqOu3zP1G6tY/tMyHrednOheryKVqloN/A
	 g5Aw9z1/VXk59R48naVCx75rN11o2A0nBMJubw0uUNKAiJWIZA9dv8twLepyT8xOApYB3
	 Z10crtIiavEdp/XfncQxZaZi7obllzlvYg4KKTv9GynYwrB8IJCCEy5DWE4H/LBxUrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iDO9lDE6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBDE606A692;
	Thu, 10 Dec 2026 15:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iDO9lDE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD761F00A17;
	Thu, 10 Dec 2026 15:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917130;
	bh=xgjYQVK5xYmyarIM59tHjK5Giak6VzlleVPw2Ed83n4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iDO9lDE6YOOLfi3jseBtfwExO7aSrDkGBRvrcgGRWE92WCY6ZS4L1UmOTAXN6wrJz
	 Y5DAAZXPsmscE4JuaKhgRgKFaKs+hJsMh7PRSUFzBZY3rSM1AbUbwni+CmH+sMnWrz
	 YIk8kEVArHQp4HSr9nYr0MHZkkw/rSBxpZlPpAdA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yasuaki Torimaru <yasuakitorimaru@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 121/443] xfrm: account XFRMA_MARK in xfrm_sa_len()
Date: Thu, 10 Dec 2026 14:35:24 +0100
Message-ID: <20261210134023.244950066@linuxfoundation.org>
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

From: Yasuaki Torimaru <yasuakitorimaru@gmail.com>

[ Upstream commit c5236b0f752149e2a537f4a1ca81e8f2043399f9 ]

xfrm_notify_sa() sizes its netlink message with xfrm_sa_len(), while
copy_to_user_state_extra() appends XFRMA_MARK whenever the state carries
a mark.  xfrm_sa_len() does not count that attribute.  Only the
XFRM_MSG_DELSA path adds it to the length separately, so for a marked
state the XFRM_MSG_NEWSA and XFRM_MSG_UPDSA messages are sized short by
nla_total_size(sizeof(struct xfrm_mark)), 12 bytes.  The other length
calculations in this file already account for the mark; xfrm_sa_len() is
the only one that does not.

Instrumenting xfrm_notify_sa() on an x86-64 KASAN build under qemu to
print the accounted length while adding a marked state confirms the gap:
accounting the mark raises the computed length by exactly 12 bytes
(348 -> 360), matching nla_total_size(sizeof(struct xfrm_mark)).

Whether the shortfall is reached depends on the skb allocation, which is
rounded up: xfrm_notify_sa() fails with -EMSGSIZE only when that slack is
exhausted.  km_state_notify() discards the return value, so such a
failure would be silent.  This was not reproduced.

Count the mark in xfrm_sa_len() for every event and drop the now
redundant addition in the DELSA path.  The message content is unchanged;
only the computed length changes.

Fixes: 6f26b61e177e ("xfrm: Allow user space config of SAD mark")
Signed-off-by: Yasuaki Torimaru <yasuakitorimaru@gmail.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_user.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index a5623ec400a43..024ec9e6c94c1 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -3255,6 +3255,8 @@ static inline unsigned int xfrm_sa_len(struct xfrm_state *x)
 		l += nla_total_size(sizeof(*x->encap));
 	if (x->tfcpad)
 		l += nla_total_size(sizeof(x->tfcpad));
+	if (x->mark.v | x->mark.m)
+		l += nla_total_size(sizeof(struct xfrm_mark));
 	if (x->replay_esn)
 		l += nla_total_size(xfrm_replay_state_esn_len(x->replay_esn));
 	else
@@ -3299,7 +3301,6 @@ static int xfrm_notify_sa(struct xfrm_state *x, const struct km_event *c)
 	if (c->event == XFRM_MSG_DELSA) {
 		len += nla_total_size(headlen);
 		headlen = sizeof(*id);
-		len += nla_total_size(sizeof(struct xfrm_mark));
 	}
 	len += NLMSG_ALIGN(headlen);
 
-- 
2.53.0



