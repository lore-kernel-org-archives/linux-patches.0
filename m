Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915789;
	b=soczUwtIJLvBfdDVORWrpRYg2bDq7daY5lAGqcIkVkJ7P64n0S8OKyndfXcx5UIIwNjG
	 eE9hJWpsblkP/56tyEgaNf8QByrYB70l9dc50OUZOU5MVzNOAbEydrst1DC0QKUPWSgmU
	 aHFUpzRocjyhv2NDBp8ckt3qhoDwPAecGqbHZG0OMDAmU2hkx4W07cL8RHLIIsqyUFkgt
	 8/fFm6c3o6KtwVnAK+F+heFxTeIXm9jf0lD2HuABC4eNCI2wGJV8loln6x1gHeBDL6ypr
	 bOSnNIO515V0CaQmztor95zs0TOrtp4GHfkbbg1UrU4WgP3Ka+3kmUxMR49xhHPljOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915789;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2h0fuT8MnXr7+0/NrLDdhx9yjizS6nG6ajHHog2wXv0=;
	b=hjxpDckujzppOToTeL+2scv2Pabilkg5lfeWE/O9jKyQs4AezvK/gPsEdBhCigR601Wk
	 1Kbvjm312g9e0MGsvujgbTp/1mdnhnIIS67rxp5RgnAOfazxxp1H5+zP5YhX1WV3gLMfy
	 NOMV/lEjGeX331JJblt+RpXvnrJ5JPttHGFDkedPTLL7oR5qfDhKx/EUwq6jcce1h4Il5
	 vj/JEYwjoyfqRUyNaK+eMTsLmH8NgdQUm2CXWz9KFwBgCXrwz0p9oX7UePVNZ+gjXwC4a
	 MMMd57gU5CIzuYP/F4n6yj2JmhM+ffItZfL7joQMtLi1t32F6odL59VxA4S308ZDuew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XWIaQdnT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDE2606A31A;
	Thu, 10 Dec 2026 15:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XWIaQdnT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9F141F00936;
	Thu, 10 Dec 2026 15:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915789;
	bh=2h0fuT8MnXr7+0/NrLDdhx9yjizS6nG6ajHHog2wXv0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XWIaQdnTFfd/T8ODjpApJ5jhni/i2CghZF6nmLShm4Fx8aIxcDINS7l4JhptASO+V
	 SEWvcch5m9BsyiSczPPNp546hwuYAWn+jJQCqBLlD5iV5nFBS++cuYuWaTFXUqEhen
	 PQCRO/+95XjF2e3EWRTRZlxUu8XhZySOB1wwLVsg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yasuaki Torimaru <yasuakitorimaru@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 156/502] xfrm: account XFRMA_MARK in xfrm_sa_len()
Date: Thu, 10 Dec 2026 14:35:04 +0100
Message-ID: <20261210134027.342444668@linuxfoundation.org>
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
index 52eabac99d6d6..f12813c43ba43 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -3308,6 +3308,8 @@ static inline unsigned int xfrm_sa_len(struct xfrm_state *x)
 		l += nla_total_size(sizeof(*x->encap));
 	if (x->tfcpad)
 		l += nla_total_size(sizeof(x->tfcpad));
+	if (x->mark.v | x->mark.m)
+		l += nla_total_size(sizeof(struct xfrm_mark));
 	if (x->replay_esn)
 		l += nla_total_size(xfrm_replay_state_esn_len(x->replay_esn));
 	else
@@ -3352,7 +3354,6 @@ static int xfrm_notify_sa(struct xfrm_state *x, const struct km_event *c)
 	if (c->event == XFRM_MSG_DELSA) {
 		len += nla_total_size(headlen);
 		headlen = sizeof(*id);
-		len += nla_total_size(sizeof(struct xfrm_mark));
 	}
 	len += NLMSG_ALIGN(headlen);
 
-- 
2.53.0



