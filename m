Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911969;
	b=FmaPy0Gq1Dgmhv1anfl3Px0Ba1wYUXXqeWDouGvdvHa0LJI76Hlt1Ze9/CFdcHI5fK3A
	 uvbbRI9Kjo01WqGeOPZSBYqzefzR3IYeuHvV+afl9vO7WYfHmurbcghzfuntCZblDF5Gy
	 qIN+nmYltA2xq0AIMcakUQwiXTEdzEdGBEJEDTY2yc4c7ONMg2ELhIFZgt2cq6VgBNpcm
	 zT63T1xUr13MIGJ5VYmW89+FMVQgzRdwtS0f7h4JNHX5d8+ndNofJZVHNU8RRkyFrswQs
	 gXbcFuZiX7j8OvI/HBGFbs3n7QQVuN+pxXLRPAsI9cNl+TH1FLsDWVqhSPwL4BTFzrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8gQvOFmKZWgbKq97CsVU7xZ4pTP1rCwhFsIXi6tZYLo=;
	b=QLCFkrrS+BI2M25kVn3StcGAHeH6iH7RtDHdGHkHl4w/92vWvnkctow6wpp1lTmcygD8
	 k0BppSXaHeryEkJ8gQDt+RJilbD3zHPjtUyXaSpdgflUa2IqD+BhCUSqvP9hGB22/rgl0
	 gNZ/qIoNvgEKc8bjFhcvp2d8D/cIDnnXX+r/2TYF07Yz52djxnG9QMUSvuMq9eILt0I+G
	 gBFjfXP3VFfxaZW3dOUY2ULt5L9vdWzJDRwZ9EhWGyK3MR3tV7CufoFazip1TzPQYOW2h
	 masbubWQVstNQQs1b2+seqDhM3OQMqf9KqPcVKvxL07DX+FXUWNEmrM2jrbe/AzH+fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kgtdX0JR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD063606A684;
	Thu, 10 Dec 2026 14:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kgtdX0JR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7291F00936;
	Thu, 10 Dec 2026 14:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911969;
	bh=8gQvOFmKZWgbKq97CsVU7xZ4pTP1rCwhFsIXi6tZYLo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kgtdX0JRIM1ieCilSabCGxPMvgsNcOKm90brn7Sq8rc72W7sjxE2QzgBXypJKZrLC
	 0o5aL6cjMttp1YpsiyFiNReZKPI+5QVUo1Snt9Us8B35x9FZy8w+Rv87GgQg7pkxp3
	 5A1JJmXfLSVvYrJ94BMbKmOSNHmlEqthxMscls9E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yasuaki Torimaru <yasuakitorimaru@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 141/588] xfrm: account XFRMA_MARK in xfrm_sa_len()
Date: Thu, 10 Dec 2026 14:33:33 +0100
Message-ID: <20261210134035.711682139@linuxfoundation.org>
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
index 5926f2aa196a6..2646ac6e7a1db 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -3661,6 +3661,8 @@ static inline unsigned int xfrm_sa_len(struct xfrm_state *x)
 		l += nla_total_size(sizeof(*x->encap));
 	if (x->tfcpad)
 		l += nla_total_size(sizeof(x->tfcpad));
+	if (x->mark.v | x->mark.m)
+		l += nla_total_size(sizeof(struct xfrm_mark));
 	if (x->replay_esn)
 		l += nla_total_size(xfrm_replay_state_esn_len(x->replay_esn));
 	else
@@ -3716,7 +3718,6 @@ static int xfrm_notify_sa(struct xfrm_state *x, const struct km_event *c)
 	if (c->event == XFRM_MSG_DELSA) {
 		len += nla_total_size(headlen);
 		headlen = sizeof(*id);
-		len += nla_total_size(sizeof(struct xfrm_mark));
 	}
 	len += NLMSG_ALIGN(headlen);
 
-- 
2.53.0



