Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913155;
	b=1Grkjo1tnF8GAenfxfeG+CaSWtgmTjkyAuHWzornmhHhyXP3f+sMosEdu00cSoDsdioY
	 4Czw7ezvY/IHfZIShfGD8nkjqZKKczLDbRQK1UIj3TYwK2N7B5BOAnq4jCtQhF9ngPoGi
	 66JcNFLh59KPqqqTheIhb4c6JbX77PXGBykRMRSdeGdSfIARCVpVqz82q9qnHsredjlnz
	 cPZTo9TDO9/sJQHrvtPHb1y67ckFAceDEgqKQ/F9q15MBCi30KYyIrDTLIdP7xUBhg2FF
	 ThjN25Nh05zhZudMd8thvjD5xGsfEZOQd4ezDa9ecXNVL72vUXJi8YPzaqpursEzVkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ctxVPAWbvSGQAEhOdXeXJhUUHabjWAFibx4NWp2lSHA=;
	b=uAdOd6ZcYr6Ky1C6PWvEF5KH4iI9H3rrkKA0fC9rpQtzcgIefRpd45Ou461GRkkVcrOx
	 VBr1Dx8K1xQSN7GVIUlvEGJDyG6SOrcHKWZ8pSq5J4reKIqu6rI9XkdC339qVok9K+AuE
	 CSxw4UzzEJ7b8eXIczErUjy4nZxuyIN240mG9xl5+hY5bWHjD0QuutZgSyEBC/WnvIyBS
	 TOoc+UhVQsxAUIrKn5qbXs8cRJ+rY9iLlVnNTDkX542vwoTgHOMwPoF1esRm15w386+6e
	 UZkeUkcGL3u/kuKuHyHZOC8rl6VdZuYGAzi+G6hehBK6/p7ko0WSmLZGSBo72DAAMiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hjyRToPp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99388606A331;
	Thu, 10 Dec 2026 14:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hjyRToPp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBDDF1F00A04;
	Thu, 10 Dec 2026 14:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913155;
	bh=ctxVPAWbvSGQAEhOdXeXJhUUHabjWAFibx4NWp2lSHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hjyRToPpIn4IFmPpPtOtPnGyBcJ7a8Q8amg05qY38WKWFkBbGK77OGOLDGBp5RtYl
	 z53jo28JmyP0rHSXfq/pV8eOAJLiqK2D6LeFmMntQ9WTi7hc8IM+fhZ4lyHEvCyrgq
	 3eEgbRzg3y8awslWN3Sam6nplrF5SpV44+Dvfm4A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 413/588] bpf: Fix slices behind the end of an XDP packet
Date: Thu, 10 Dec 2026 14:38:05 +0100
Message-ID: <20261210134042.469125274@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 2fc7a1733992e28d4c89f57e2c237b85b236d83c ]

A dynptr keeps the size that the packet had at bpf_dynptr_from_xdp().
When the packet has shrunk since, bpf_dynptr_slice() takes the error of
bpf_xdp_pointer() for "not linear" and copies from the frags. A linear
packet has none, its skb_shared_info is what the buffer held before.

Return NULL. Don't look at the frags of a linear packet for a length of
0 at its end either.

Fixes: 66e3a13e7c2c ("bpf: Add bpf_dynptr_slice and bpf_dynptr_slice_rdwr")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-41-alexei.starovoitov@gmail.com
[ sashal: Replaced buffer__nullable with buffer__opt in the bpf_dynptr_slice() hunk, since this tree already renamed that parameter; offset stays u32 where upstream uses u64. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/helpers.c | 4 +++-
 net/core/filter.c    | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 1fc94928ca2a6..3af043f2d8d9b 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -13,6 +13,7 @@
 #include <linux/sched.h>
 #include <linux/uidgid.h>
 #include <linux/filter.h>
+#include <net/xdp.h>
 #include <linux/ctype.h>
 #include <linux/jiffies.h>
 #include <linux/pid_namespace.h>
@@ -2760,7 +2761,8 @@ __bpf_kfunc void *bpf_dynptr_slice(const struct bpf_dynptr *p, u32 offset,
 		if (!IS_ERR_OR_NULL(xdp_ptr))
 			return xdp_ptr;
 
-		if (!buffer__opt)
+		/* the packet may be shorter than it was for bpf_dynptr_from_xdp() */
+		if (!buffer__opt || ptr->offset + offset + len > xdp_get_buff_len(ptr->data))
 			return NULL;
 		bpf_xdp_copy_buf(ptr->data, ptr->offset + offset, buffer__opt, len, false);
 		return buffer__opt;
diff --git a/net/core/filter.c b/net/core/filter.c
index 5e535bfb8dc07..97c190ee0f83c 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4182,7 +4182,7 @@ void *bpf_xdp_pointer(struct xdp_buff *xdp, u32 offset, u32 len)
 	if (unlikely(offset + len > xdp_get_buff_len(xdp)))
 		return ERR_PTR(-EINVAL);
 
-	if (likely(offset < size)) /* linear area */
+	if (likely(offset < size || !xdp_buff_has_frags(xdp))) /* linear area */
 		goto out;
 
 	sinfo = xdp_get_shared_info_from_buff(xdp);
-- 
2.53.0



