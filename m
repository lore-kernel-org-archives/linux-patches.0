Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916460;
	b=uHghVqMgoiQU5rxuxqAkzvA9R74FqtcThnO48adj8n4LrpLBSaicXIBrVWNfg00poxvQ
	 cukEbHYQLPSWn3Zy9+KmX4doLCkhkSlSfJdCpp9mJDAvghgCEyIrByshMemxXD7NfZwO1
	 fGdd3OcMKQJZm39Sf6YjO4xq/qKN4CdH8t7gx4OL12x3EhEUq0naspczHu0qkeCx0geuV
	 KyW7wev8J2uCdNWTy/nKx+q1qTGbRSUJkKCmj25ErOic1lPy8OwBCv2NB39HSpcjHq5Am
	 MkhNmzX+pMqKBTaVIORK173+xlyrnjBYzrdVSTDC07dS6D6rQRQscfmolJrTJ6S9Etw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xDeJvqRPBN0XMitDVU4pU3XdylI+qp2SOXtCa5y1TJE=;
	b=fwXhaA7Q8O1Q6CygxYmlXxylu71YfgYu/DYwL13zbvb1bUypRjAAquorKOAU5BYPASGU
	 A/1vHCjKqJeAn9+sQFSq4myE1yZFMTl5FM79y+zFpUHzQ4OD9FMLgJma2cfTsPPyQZwDE
	 HK2EwnuYOffNK/k5EzqSfYu7FKGXCjvrk2pRQ3bnEerfdMaXZTPxEivpAcFjwbwksdWs8
	 yjd1R/UhcH51r+qA/UEx52cVX+jGKJ/aIeeb5UsohZUugSLTCGBmo+BcTgaOUEeMuBdP7
	 qrRc4aLsjqk2lnxvDcb8Njfa4d3Io7RVBSMbAj2gx9uVB3egI1tr8nHDwnKsQV82UNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aP28V51v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00631606A31A;
	Thu, 10 Dec 2026 15:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aP28V51v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510E61F0092B;
	Thu, 10 Dec 2026 15:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916459;
	bh=xDeJvqRPBN0XMitDVU4pU3XdylI+qp2SOXtCa5y1TJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aP28V51vd3RTgPEI3sP/2wcUlH0uTwkDn8oMmGo3P+uKQFW2m7X5rIaJNfCV+7reV
	 YGgFCPxCn+b1kr8wrabZEiCYHe1JOPgdyHhliSVN30jB98MIUcovm0AenhHv3MoWSt
	 +ZiWy5e3nRh7tuo9qaWl1ZOq9BFbz1GwsUAFHeAQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 382/502] bpf: Fix slices behind the end of an XDP packet
Date: Thu, 10 Dec 2026 14:38:50 +0100
Message-ID: <20261210134033.290763441@linuxfoundation.org>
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
[ sashal: Used the existing buffer__opt parameter name in bpf_dynptr_slice() in place of buffer__nullable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/helpers.c | 4 +++-
 net/core/filter.c    | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 9416ce326467e..a7d1d31a3c790 100644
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
@@ -2454,7 +2455,8 @@ __bpf_kfunc void *bpf_dynptr_slice(const struct bpf_dynptr_kern *ptr, u32 offset
 		if (!IS_ERR_OR_NULL(xdp_ptr))
 			return xdp_ptr;
 
-		if (!buffer__opt)
+		/* the packet may be shorter than it was for bpf_dynptr_from_xdp() */
+		if (!buffer__opt || ptr->offset + offset + len > xdp_get_buff_len(ptr->data))
 			return NULL;
 		bpf_xdp_copy_buf(ptr->data, ptr->offset + offset, buffer__opt, len, false);
 		return buffer__opt;
diff --git a/net/core/filter.c b/net/core/filter.c
index d845f2ab8503c..354e91a5b5ba4 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4160,7 +4160,7 @@ void *bpf_xdp_pointer(struct xdp_buff *xdp, u32 offset, u32 len)
 	if (unlikely(offset + len > xdp_get_buff_len(xdp)))
 		return ERR_PTR(-EINVAL);
 
-	if (likely(offset < size)) /* linear area */
+	if (likely(offset < size || !xdp_buff_has_frags(xdp))) /* linear area */
 		goto out;
 
 	sinfo = xdp_get_shared_info_from_buff(xdp);
-- 
2.53.0



