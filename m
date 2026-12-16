Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436696;
	b=acjEvSPDTb53XUeyuxY4o/gxYCtANI6KcYaJhaPCGYyVYSDC2xapN5WsPJHUsgqpQ7eK
	 3fvmjUJIXwOeag6JbeIqtY6eQGOl1xSVbmB5kc5PK8qga/HloOEeG7OCbv+0aSSaZ/on9
	 lXDHiMjxebbaQrWZGYJoMJPQBcH2vOM844eVTtjesdLS4E6ZciEFX+1ohfI3pHpK9jevH
	 U42Cld/HSEC7fBh4IFZgxg6maUlty+f4JmSkVIvs3nJEoZQyEVf28S/XHzbItA6vNzc1r
	 uirZQ3dJkZztVBnmORiKpSP51vxwKmzEvclbK+YZtWVc9xPyY5YcNpHQYwDqm1n+T5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iBXsjlKv7C7hZDHpRZO5m7JuSN1C7MkS3fiw3d6Rxno=;
	b=zqHVoknXUpBRXRRphkoNILBFFwp11pSf5/pjPHcf4aoJuNR1HKYSz4bmPgiV/p5r8/sj
	 mO062ViLsimpuWs3J8gtGSz0SerSoynxFOTcQcaqi2UBHxFlgyQolTw82e4X1P0tgRzpA
	 hP+xi1BHU1wvMvp0dhwccjjxfHYouhXRt7lKFvTfRH1jZ0hjWaVxEWoIIDg6PqoehGx1A
	 Pae+Wrcm6ToL1q7bVfH+ckt2GUMVHaoxJBo4oWr08yDPu+qWaSPV+ycdvLFgITWQ4M3Dp
	 Hc15hmEziCYqNiAn0FrSmvPtn7MS2eo/oM2t3DClwyY+uzQXXbxOU19yWlaydoo2vPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F780ukuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAED606A31D;
	Wed, 16 Dec 2026 15:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F780ukuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51051F01562;
	Wed, 16 Dec 2026 15:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436696;
	bh=iBXsjlKv7C7hZDHpRZO5m7JuSN1C7MkS3fiw3d6Rxno=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F780ukuZ05Q/ozFB+wxoXw7suJTijEXnFenrHDw56mUv+9QujEgRAzDiJts3Mwzop
	 3LKCppawak8pTwhV5Pfj0GAvxgKvXVKX7NbYFsccziMaZkmHKk0Wke20OZ5VlesqlT
	 +4S1bTyrc/kupkDg3MTYfqmYdafIQiKPG+ZTv4fg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanislav Fomichev <sdf@fomichev.me>,
	Jason Xing <kernelxing@tencent.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 027/986] xsk: fix use-after-free of xs->skb in xsk_build_skb() free_err path
Date: Wed, 16 Dec 2026 15:38:06 +0100
Message-ID: <20261216145330.110959154@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Jason Xing <kernelxing@tencent.com>

[ Upstream commit 0f3776583d282550dbafe6082a914efcf9094d59 ]

When xsk_build_skb() processes multi-buffer packets in copy mode, the
first descriptor stores data into the skb linear area without adding
any frags, so nr_frags stays at 0. The caller then sets xs->skb = skb
to accumulate subsequent descriptors.

If a continuation descriptor fails (e.g. alloc_page returns NULL with
-EAGAIN), we jump to free_err where the condition:

  if (skb && !skb_shinfo(skb)->nr_frags)
      kfree_skb(skb);

evaluates to true because nr_frags is still 0 (the first descriptor
used the linear area, not frags). This frees the skb while xs->skb
still points to it, creating a dangling pointer. On the next transmit
attempt or socket close, xs->skb is dereferenced, causing a
use-after-free or double-free.

Fix by using a !xs->skb check to handle first frag situation, ensuring
we only free skbs that were freshly allocated in this call
(xs->skb is NULL) and never free an in-progress multi-buffer skb that
the caller still references.

Closes: https://lore.kernel.org/all/20260415082654.21026-4-kerneljasonxing@gmail.com/
Fixes: 6b9c129c2f93 ("xsk: remove @first_frag from xsk_build_skb()")
Acked-by: Stanislav Fomichev <sdf@fomichev.me>
Signed-off-by: Jason Xing <kernelxing@tencent.com>
Reviewed-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Link: https://patch.msgid.link/20260502200722.53960-5-kerneljasonxing@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index bcb291e9f89d2..1b538600284c6 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -1077,7 +1077,7 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 	return skb;
 
 free_err:
-	if (skb && !skb_shinfo(skb)->nr_frags)
+	if (skb && !xs->skb)
 		kfree_skb(skb);
 
 	if (err == -EOVERFLOW) {
-- 
2.53.0



