Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868756;
	b=5lQUC1j3iI7qSTPA4uiA0UcqoBTRMEFzjV8st4u9WgxnKrnUVRhA4t4JuctV3CkheV6e
	 Qfr3ji0krP5GzkdRiW2oLeppOxI1IZSHdRMtAHBdUKC4Y+7xZl1QiQvmXmj+THeVrfXxG
	 ac12BXjDed4YUb/sw0MZDT6SArDg/48BBy68KI6HUDlt9uhjoA3rVBAcGYCG6ffx2+MQP
	 2Wn4uLWYoGHRFqLi8DcTJgd5koECSznfi14pi4ZGfF/pXVVWJ66O74mICYj45oIA6z1CY
	 W/zkaM1QV+XrsRJD5X1K86DckqlQcveLxbMnY01xQQ9ucKo3QlDWQBYrKFNrTnSt5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AHld3C3HJu/Bxm8eW4Z+CrO7lANd7oeLwZyUbHlvBnw=;
	b=FGFLTwdF9GenTLG4qqTNRLsQUPrn6mZqXoqSOMXrl2dxtkJsbjKQjdn0ZkSlhCMTkDI1
	 Y3lk3o6oyHtgbg5D9I8wozo0Qr8W4KbSGQJYRxbn4rA80DNAvaCYn4h3vfuNaOH8o+73M
	 xW6BaFJVV87E64JwJOO3w3Q7IyI5F2lU7vJlLlK/xZO711brIbQfEzAWb62fG5KdDowEI
	 iF4GJFvVhiaeM9xxyII/l/4CwSAN2V67Ff+Sm47z/A/j9IW8H4ESTSZ5ULnXFZBYOSb4J
	 3b/wu7C9ArasRVAbDyKAocMLReUpr9xB+/Ijva2l5ET1UQARxqEMB1CUM8hm4dIIFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VCiXsO+g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82068606A31A;
	Mon, 21 Dec 2026 15:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VCiXsO+g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFD0F1F000D9;
	Mon, 21 Dec 2026 15:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868756;
	bh=AHld3C3HJu/Bxm8eW4Z+CrO7lANd7oeLwZyUbHlvBnw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VCiXsO+gy5q9S9we5IKVSkPZqWD4jXogF1W0aHbsahEq8pVG1ZmxxBQT2MFaeWcEw
	 Tm3q2OIeaAHxl9ZyMf/p2QH79qrhEy03xrkZBpPBK5fSQrEcP09epLCsKfKM2WLgvH
	 XKcoO72cIzd63Fd3c1O0hZDg9c/mNJiac/J6LMCk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Janis Edvarts Lacis <janislacis06@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 079/359] tun: reject iterators that are not user backed in NAPI frags mode
Date: Mon, 21 Dec 2026 16:49:39 +0100
Message-ID: <20261221155107.878213810@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Janis Edvarts Lacis <janislacis06@gmail.com>

commit 892a4baa8285125e7463f40e462979e17063cdcc upstream.

The fragment allocation loop in tun_napi_alloc_frags() assumes that
the underlying iterator is of type ITER_IOVEC. However, an io_uring
fixed-buffer write to /dev/net/tun uses an ITER_BVEC iterator, causing
the loop to interpret bio_vec entries as iovec entries.

This can result in an SKB where the sum of the fragment sizes does
not match skb->data_len. Consumers relying on skb_frag_size() may
access uninitialized fragment data, potentially leading to kernel
memory disclosure. The length mismatch was reproduced using an io_uring
fixed-buffer write to a TAP device, see the reproducer code below.

Reject non-user-backed iterators in tun_napi_alloc_frags() with
-EINVAL. Route both early rejection paths through the existing free
label to release any skb cached in napi->skb.

The bug was discovered by looking through patchwork and seeing Willem's
response to Sashiko's review. Tested on an x86-64 QEMU guest with 4 KiB
pages.

Fixes: 90e33d459407 ("tun: enable napi_gro_frags() for TUN/TAP driver")
Cc: stable@vger.kernel.org
Suggested-by: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Link: https://lore.kernel.org/netdev/willemdebruijn.kernel.3587ccd7685e2@gmail.com/
Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
Link: https://patch.msgid.link/20261209164314.12382-1-janislacis06@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/tun.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1505,9 +1505,16 @@ static struct sk_buff *tun_napi_alloc_fr
 	int err;
 	int i;
 
+	if (unlikely(!user_backed_iter(it))) {
+		err = -EINVAL;
+		goto free;
+	}
+
 	if (it->nr_segs > MAX_SKB_FRAGS + 1 ||
-	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN))
-		return ERR_PTR(-EMSGSIZE);
+	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN)) {
+		err = -EMSGSIZE;
+		goto free;
+	}
 
 	local_bh_disable();
 	skb = napi_get_frags(&tfile->napi);


