Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914315;
	b=Phx9VN0uAj2WtltirC1+XPXCrs58aFJ23wYkR8BzEZfZeLwuSeIv05OAZHwjvtIymdW5
	 N+fnxwZ6aCC0I1F+WhVwJpS2kN2bv7faHR68ds8l/ONIISwHyOgGAEDFYOpbakXl8VRmt
	 A/MZuUgGTmy/HYGQ2PQp/M4nDqPRipujCykTEV6oQwtZU2lDviZDixgtVTBycjCJIyzOk
	 ThsMavfMq59Kt/UdtxELb6xvFTin5mFpV3swqhRcUSC+zfjc8/hXZBpyytEJwyoUYN0Ts
	 kiQev/nicrInj6VqkRQ9D/fsG93lM3ClPPsig0eIoKvIjWY2LjcvAdOB8uxh3ZpxfMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zonJNaiS7sqqM9JCPpEiKp0KaO0FtULkQX9KHh8ifWw=;
	b=GxrM8c24CYBvq0lvx53CaUAcjHV2BXVeSJ/HkHI1X3yL3Pl7XmQLcvKyQRTA4YRGi5St
	 bh5iIXTm23EDeaKGkSwm5vL6BBnF0uQ1eLJG2zPpvUsig1IuXhCtweNpSJUANGG9+5dOh
	 6K3xnbvVUzQBrl91HJ7w/eUTTtKvF4Vr10T3SU0ksB+sTO5FngYF/ay3Mx0D5jJpwwfVu
	 LBrHIniP1Y5IYi5HOx7cWxO3zbxepub6fHAgCx27fHowMk/YO+8C9C6/4/nz3X8fIHiuM
	 Zft6b4LhQobCapvtI/DNLK30FkjrqvMEoGNpIfZk/qqY1jf4VuccA92jDBYk0ddqjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xE16qIBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA41606A31A;
	Thu, 10 Dec 2026 14:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xE16qIBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A164F1F0092B;
	Thu, 10 Dec 2026 14:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914315;
	bh=zonJNaiS7sqqM9JCPpEiKp0KaO0FtULkQX9KHh8ifWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xE16qIBRfw2D9l5SVP3vnofULLhlxCj2UAkYb8S7m55ak5tn0z74jLA7CJaj1/iVS
	 MySWsLtljHO0MHwc8Z8NXElkhtbbjzbH0tFT2I0BKoSNg/bJlVYsnzH86QLUR6w4vN
	 yFmLXy12yxdhaQP9hL+oWGRhX3vnBL5SgBmF9HzM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yasuaki Torimaru <yasuakitorimaru@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 185/592] xfrm: account XFRMA_MARK in xfrm_sa_len()
Date: Thu, 10 Dec 2026 14:34:16 +0100
Message-ID: <20261210134037.200348381@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 9acbb9a0b0b75..51859f94ab7dd 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -3563,6 +3563,8 @@ static inline unsigned int xfrm_sa_len(struct xfrm_state *x)
 		l += nla_total_size(sizeof(*x->encap));
 	if (x->tfcpad)
 		l += nla_total_size(sizeof(x->tfcpad));
+	if (x->mark.v | x->mark.m)
+		l += nla_total_size(sizeof(struct xfrm_mark));
 	if (x->replay_esn)
 		l += nla_total_size(xfrm_replay_state_esn_len(x->replay_esn));
 	else
@@ -3615,7 +3617,6 @@ static int xfrm_notify_sa(struct xfrm_state *x, const struct km_event *c)
 	if (c->event == XFRM_MSG_DELSA) {
 		len += nla_total_size(headlen);
 		headlen = sizeof(*id);
-		len += nla_total_size(sizeof(struct xfrm_mark));
 	}
 	len += NLMSG_ALIGN(headlen);
 
-- 
2.53.0



