Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384530;
	b=HkhVpeilDNFPi75MhRSERzhUCVpnnXc7A2gg1Ml0Y47KPIUWKFyx3vaSKyYXH9DfZNHc
	 k/OXpvr7nvtcwu/QmrVXzidSvnu6Ain8fNc4vI67E9W9WEIC541rsMQDpW+wUpa8oit4q
	 foJnXEpNzAFBoC8Igz3R6pbs/vGVnhX9gSFRnIHeapUGauNXzMc0cT2oAkBrW4ZrihWcf
	 aKqrUq8jmArm51ExsACUX798CJKA3n+JYWzbC4d5pu3d/9XARn9jhwT/RNGzffKd4ART/
	 jl+kmNj3alfwVQ2B80+Lp+WnIyAWt+sD9mgYrVaQKFb28gNNZHel5HZibD/kwRlqrmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AuZPKVdPfuKxpHiR0J48dOxIKMjTmryWMp9GAIoN2Bk=;
	b=a5XOe7qlAJO3eGSEUPune+XvK5XEDSDi5DtC/CGZimwdm4EQg+Xu9sPyoN/fv6elgbTX
	 OA0lp3+NsMqnTYRaADGKA9hSVAWs7AHxTx8ScNhJKmu0bsUnDIyrWdIId1HWrZ3qXjs7P
	 EHNGHhmGWsyZiH9PFqCo3eDaNcJNm5n85oom5TD1T1j9n4XvTodEoRDWhgqm4Yj/hrQMn
	 BC1x4y+TGpDmFgMEAnF4dhzK32hpepqaozD/3KEABWfknutf1wYlGDrexmdoOP6roAUAq
	 77bS/606cWxVCtBWhKYwN8hu6K+ojg65UPh4nCwguDC8DdoKPBW+ooP63U/VkYB3oWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V88N8yJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C9E606A330;
	Fri,  4 Dec 2026 11:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V88N8yJ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECA111F00897;
	Fri,  4 Dec 2026 11:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384529;
	bh=AuZPKVdPfuKxpHiR0J48dOxIKMjTmryWMp9GAIoN2Bk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V88N8yJ3HhzWdRsra12Gn1Oj9HWgI+h/jFexCv356Mwz34hICGYj+3aWzHZHNzECt
	 uTD/XVb2wmUSyeiDzN0c9vpavAxMnjJrzWMPGNJ4DHL28pdbNVbL/l0MQ8ganATwBk
	 QJm4gpTbIjqWUO+QTdIMp+VzMO5Q1GcF2mVfJOBo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Xia Yan <yanxia@cmss.chinamobile.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0152/1167] net: skbuff: reject zero MPLS TTL before decrementing
Date: Fri,  4 Dec 2026 18:52:59 +0900
Message-ID: <20261204100706.046690639@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 24614e72df484ad50ecba98aaa88c7df2448c122 ]

skb_mpls_dec_ttl() decrements the u8 TTL before checking whether it
expired. An incoming TTL of zero wraps to 255, causing the TC MPLS
dec_ttl action to pass an expired packet instead of dropping it.

Reject a zero TTL before the decrement while preserving the existing
behavior for TTL one and valid TTL values.

Fixes: 2a2ea50870ba ("net: sched: add mpls manipulation actions to TC")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Reviewed-by: Xia Yan <yanxia@cmss.chinamobile.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261031114135.3784868-2-thnkslprpt@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 74d24551fd8d0..ba3ed28fea478 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6341,7 +6341,7 @@ int skb_mpls_dec_ttl(struct sk_buff *skb)
 
 	lse = be32_to_cpu(mpls_hdr(skb)->label_stack_entry);
 	ttl = (lse & MPLS_LS_TTL_MASK) >> MPLS_LS_TTL_SHIFT;
-	if (!--ttl)
+	if (!ttl || !--ttl)
 		return -EINVAL;
 
 	lse &= ~MPLS_LS_TTL_MASK;
-- 
2.53.0



