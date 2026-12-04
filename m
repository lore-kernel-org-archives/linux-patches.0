Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382841;
	b=mvZ4tpIFWXg0vGheviL/UAyMBHMskDW4cxaI9/utqZa4n98RYHHwhsOwbcayLejee2rE
	 ZHkabWHt9MIJbsVXC+HRUY2qBiuW3sXHCAvWPKtLE2yaFmRhbndOCyJbHi3iOcWwHkbgn
	 CfTxLhiTjFVWf42/Gleyk9CSPxxt3UTADeL/19R7AiOV2oPUYGAr4WDADBz01C5ME3Blt
	 EUrFH0n6Z+TP3CHhHmAg6eLdUs/76B4el0YKbOdN54ZS6OIb1zEcR25l0mE+mTmzLyXCH
	 OFgTxLhZ78bsLJHRBpnqFwWBZrXCewLnljvY2HU6cIrnsnvketYvBZ4/Paa8sM7i8vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jJNFwfzFKIKZZzoT3+Gi0cLCPgcP73oPrxO5tl/uWCw=;
	b=dK9kWOmVeWov/Jt88jp85rFBguE0EkFc2yVc5tc8VePH8fkuuP1fiTDrEJkPuUCVv/El
	 LjFOlQuTqFtZbykE2w0h2Ih0cFd6xc1zSGhAYUzlnLt600VFOTcInEQtL/v+PPmqw525M
	 cXf1wCE1Odkm8wWdt5biKcUJYknNyWcKq7OdkwEj1wQOijO8fBoL22KpSxEipDmFNplVM
	 XmBQXQxDUNrU3lBGpdy+yKKqeAFn+XVPOHnYBsTJtBLUmOyqU0i+vzq4IVUMpkvM+ZEQd
	 cOtA7aIsOsjH1lFdisGl+6thXpul//S9Wh7dkgwYS2pGVWZ5xpR/jSnswAZj2uhXVjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t+VdCAYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CB8606A330;
	Fri,  4 Dec 2026 11:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t+VdCAYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 845451F00937;
	Fri,  4 Dec 2026 11:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382840;
	bh=jJNFwfzFKIKZZzoT3+Gi0cLCPgcP73oPrxO5tl/uWCw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t+VdCAYkI8lFjGhpfWdP0czAlFonUnlmwCqkTPx3sxh7C9i1emUaQRFlya2vuagf4
	 9cTGVuSEagimcP/qumaOpopYS2Tg+DmNP6dHbInvdz8ONC0cGOHDMkI52ydCYr1HmO
	 pmYnF7Q1qNq9ayTRlQ6pN605UJSyO3nrJEu4Qm04=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 618/703] Revert "vhost: split out-of-order used ring batches at every wrap"
Date: Fri,  4 Dec 2026 19:08:37 +0900
Message-ID: <20261204100644.225680580@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Michael S. Tsirkin <mst@redhat.com>

commit 9842e945a0991c81993ce50926cc5a277ec1e5ba upstream.

This reverts commit 5570a998b884c988dbe105430d7e2d8e9411e37e.

Commit 5570a998b884 ("vhost: split out-of-order used ring batches at
every wrap") addressed completion batches larger than the ring on the
out-of-order path, but did not cover all paths (such as the in-order
dirty-log replay loop).

Revert it; a follow-up patch will address all paths in a more consistent
manner.

Cc: stable@vger.kernel.org
Fixes: 5570a998b884 ("vhost: split out-of-order used ring batches at every wrap")
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vhost/vhost.c |   15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3110,21 +3110,18 @@ static int vhost_add_used_n_ooo(struct v
 				struct vring_used_elem *heads,
 				unsigned count)
 {
-	unsigned int n;
-	int r;
+	int start, n, r;
 
-	do {
-		unsigned int start = vq->last_used_idx & (vq->num - 1);
-
-		n = min(vq->num - start, count);
+	start = vq->last_used_idx & (vq->num - 1);
+	n = vq->num - start;
+	if (n < count) {
 		r = __vhost_add_used_n(vq, heads, n);
 		if (r < 0)
 			return r;
 		heads += n;
 		count -= n;
-	} while (count);
-
-	return 0;
+	}
+	return __vhost_add_used_n(vq, heads, count);
 }
 
 static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,


