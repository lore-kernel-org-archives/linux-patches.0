Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910641;
	b=EPzbT4g7XkzmBs5a+eRmKZcsAjxTIE2wWRmFlfQM1qb3y7TTGOv6sFpbqKZ9J0eIXDJB
	 cxLNkYWIFlZ4u/Vv9m8G45XSLf36p9RB28YP+02Rbm1ueOYUNwFWFoSXjPwEJdMkiz0nf
	 XOX/eQQGaR+lfKReWAbEJYLXDj/TymRE9jUWlJTzRK/iU1lCtxXrMzFAQncrdqmqnUJqe
	 wFpIROy1MHj9x+GaFSe1qKQDSGOUm7V+mthIvTQA/EckTMIJfHIyJUTnlXa/z5z3A+NNl
	 HlpIg8Ph7mpPBxD8kyLa/XLO6O8Q0XYO28tYFVoqMgNVq6BuKJEx62Qa09P+B1dd9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/tgyAOHCZb3HUcM8kyhbFZ5vUGdtorOVxAmouWhEpY=;
	b=P3J8RpHUyZVhLvI4E3DexHKpdmP8vs5tS46CpXYT0d43TKWwd0eXO3NAbS2YxpAjHKYf
	 pwaE0qee9JtVLCaDFhwfEOJ2cqVwpv6/4w7h9GaIGaRhSmaki17RFEldUhgHslD2PE/68
	 cYrYHvVXvybMoejnPzh2IuyfyF+2xXpuOtgXbx79+yS5IXxyWUTHN76gvsBxJM0sXkkft
	 k6606xEV9+51b3J3xOunaBwo5xoM/4TIHrVMXmqEwjaf/ErQ1ENuebgUHHGhbx1QOz7pt
	 7DP7tDso05+SubZSnoRQJ0gK2EaDshhBi9IPKPqBTJZKuEw90FUhrTNSPb/UfmVG1ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bhLjW2b7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22DD606A31A;
	Thu, 10 Dec 2026 13:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bhLjW2b7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EFD01F0092B;
	Thu, 10 Dec 2026 13:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910641;
	bh=0/tgyAOHCZb3HUcM8kyhbFZ5vUGdtorOVxAmouWhEpY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bhLjW2b7HhjvVAnBZ+obD9m5JrAH9CBfx87iLxq71fotHRUdAa8lh4D2bI0hoPI8U
	 Dm5xHFdNlrJXUiHnfGJzNiM/3EEAwhH958vXTUw/9J0oZhLXbzeZ0wMAgxqUgoELKO
	 A62ggQ4UsBMOC1VoOm5qZ6Gnyy103lXvx1ci7K0M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yasuaki Torimaru <yasuakitorimaru@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 158/509] xfrm: account XFRMA_MARK in xfrm_sa_len()
Date: Thu, 10 Dec 2026 14:35:05 +0100
Message-ID: <20261210134027.553128783@linuxfoundation.org>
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
index 8858940205bac..69283cf78efdb 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -4053,6 +4053,8 @@ static inline unsigned int xfrm_sa_len(struct xfrm_state *x)
 		l += nla_total_size(sizeof(*x->encap));
 	if (x->tfcpad)
 		l += nla_total_size(sizeof(x->tfcpad));
+	if (x->mark.v | x->mark.m)
+		l += nla_total_size(sizeof(struct xfrm_mark));
 	if (x->replay_esn)
 		l += nla_total_size(xfrm_replay_state_esn_len(x->replay_esn));
 	else
@@ -4108,7 +4110,6 @@ static int xfrm_notify_sa(struct xfrm_state *x, const struct km_event *c)
 	if (c->event == XFRM_MSG_DELSA) {
 		len += nla_total_size(headlen);
 		headlen = sizeof(*id);
-		len += nla_total_size(sizeof(struct xfrm_mark));
 	}
 	len += NLMSG_ALIGN(headlen);
 
-- 
2.53.0



