Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914987;
	b=zyblYGj2HtasW2Y9x5rTgg0E4PwKC9zKN4LRPBNCJ8uvssZUfk/2dj3MmaXMX0fYfkGO
	 UsLaOxGLq8NMskY87D+U7pkGL3l52hkrzzoBPiR27+bARjLlKZ0fy0lop806kpmbnzgii
	 i/nR+hffmwFkq+DCqSPUmDL6TD+wzNPX+HcqW35X8iKSKKskPbO8RwVGr7oDR7okdNccV
	 xHno1u1OLUBIkNhgFDDI+rlVkHNVARwkiw1CWtYKkDnX/GyJVP1HXiTBpVpOsc08ZVVVB
	 9v+0k5PBonkOlclwbZy141ZgdrH5iWXqVAuTrjmVNtx7NON6ns/FU8T3whtoUTIM7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1bAslmjYvtuhnftrtyTFbizZhyyivCZpVpaeP6oLkoM=;
	b=u9z0fAqhRrpsmEA3P5gHHr0AiRyxeJB7Ih956k7SeNv+7HEP6VVLqOf67hKtr6VsgZaM
	 SvLo3v8dRIHIQ8Sve5tWTzAD3woNJPfW4EY34fuqKoA6LyAU092FjWWRo7tg/HAsTJLK4
	 I9+KAcPfF+TRMFxSgHaAMtan24Fr8YdYPNQld0B9YNGs/Nb232vqRFnrd025P0MHBbkZD
	 /S/iJDLj5mZKzzOSio/Xe1feMOsb8dab/bQqlovc2djoyxbisqrYIWBapleBlVwW93HAI
	 FJ/YXn2s3N/d7tMIm5Gl/obpchZrCDE1Yyr6wDFdz4mU/niQk32Qi/y40HLcNEHXrrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sTE6G1fg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84590606A31A;
	Thu, 10 Dec 2026 15:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sTE6G1fg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D42C61F00936;
	Thu, 10 Dec 2026 15:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914987;
	bh=1bAslmjYvtuhnftrtyTFbizZhyyivCZpVpaeP6oLkoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sTE6G1fgfPKTA+bxBfHa6WWLtnxv3DMi2x+bVr7tjaex4wLQGS3Ov8TbZwm2OxDvR
	 qIAGt/e+9l8QIHTT8pK9Du3B8mt/BTFdvJoB5Hbj9gYpkcGhdqIPmCT/hiRDXInTvo
	 rcCSkzRvk9nvvdfuPr6Ui+IBqsRbSQFcJBjv2CyE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 462/592] bpf: Fix slices behind the end of an XDP packet
Date: Thu, 10 Dec 2026 14:38:53 +0100
Message-ID: <20261210134043.977911284@linuxfoundation.org>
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
[ sashal: Used buffer__opt in place of buffer__nullable in the bpf_dynptr_slice() bounds check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/helpers.c | 4 +++-
 net/core/filter.c    | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index c2f526752a674..f6b6974ca7755 100644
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
@@ -2638,7 +2639,8 @@ __bpf_kfunc void *bpf_dynptr_slice(const struct bpf_dynptr *p, u32 offset,
 		if (!IS_ERR_OR_NULL(xdp_ptr))
 			return xdp_ptr;
 
-		if (!buffer__opt)
+		/* the packet may be shorter than it was for bpf_dynptr_from_xdp() */
+		if (!buffer__opt || ptr->offset + offset + len > xdp_get_buff_len(ptr->data))
 			return NULL;
 		bpf_xdp_copy_buf(ptr->data, ptr->offset + offset, buffer__opt, len, false);
 		return buffer__opt;
diff --git a/net/core/filter.c b/net/core/filter.c
index 3f1b0c528e705..a24b0dc05f892 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4189,7 +4189,7 @@ void *bpf_xdp_pointer(struct xdp_buff *xdp, u32 offset, u32 len)
 	if (unlikely(offset + len > xdp_get_buff_len(xdp)))
 		return ERR_PTR(-EINVAL);
 
-	if (likely(offset < size)) /* linear area */
+	if (likely(offset < size || !xdp_buff_has_frags(xdp))) /* linear area */
 		goto out;
 
 	sinfo = xdp_get_shared_info_from_buff(xdp);
-- 
2.53.0



