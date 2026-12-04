Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382632;
	b=rzGkajrvwgKg9nAJuIaV2hynLbHPx4JsdRGx8/EDQ5Czksa0RjaxsDlUWNtJ7LGy6W6q
	 cdNmB8I//VK1KZL9OO3WtLwK4tlvj5zKL3u1HT62ICDtyejmXG2ezNQzHV8N/nNb9uqXG
	 vtO2EX0i7IU7DNpPU6GsUZmKmHniFIGEWPTw93Yw8Net7M7DMfVARX7ISXfcFWDtCjU3q
	 YGuvSQdtchkx0zUShLPD7bIzlR+utLiImVeUuskZ4r+4r92ZBlUF3vdb+cBzatW2Dgecv
	 6B4T9lp5Ddm6GxkroeZ+MJGZRXwMuwqLinMf4CtK3j7/NVPgEOXUt1APkm4rw63ba8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7seMHIsLuVGRT9VTp7ssmGYLxfUDT8W+tid1OwhR0p0=;
	b=uwmFlqNphCuiW9qo2kWGn2u7pDDeq8hhUhYm6mU7oEZNGTeb5/x8X5egXEIOAZi04oum
	 OjkyZU3NC6G1KYD1g9A6QVuolNY0v0p3iM3+nqLp1phETr6/BpOYxeNmIVaynUZiVaFIG
	 rTOnwC2i6PyBVoL08tY5NvIYPVgpOGQA9qxS0AhyfiVWdTs31TnTw0dVy04y2gAWOMfbD
	 4iej9Q786iL5iZTKXf/IX9EFUE3vit8kfYb756prQXaJICMEt0zlyBJos5o8nI+KA3U/F
	 C46qUm4mymOR4X+3U3A5TqJ73A1v2LCTyrl9KASx0PQAlf0UuoQwQ74rMx5y9YeJpWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cIMMxcTQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C157606A696;
	Fri,  4 Dec 2026 11:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cIMMxcTQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75901F000C2;
	Fri,  4 Dec 2026 11:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382632;
	bh=7seMHIsLuVGRT9VTp7ssmGYLxfUDT8W+tid1OwhR0p0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cIMMxcTQuEFZ6XiQDInLFXkWqYdpLVvUZ4VkTYKraJChgb+BxHWecm6QhXubW0YkH
	 r2EMWjCj3Cq9wmWf2pZmO/Nu9ycO7fnOQ5Hda2BbHXEf5OM8vrhnl7JEC57IMYwukE
	 +aTMV0Yqtk1o4nWppOK8QNKMIa2Yj7A+lZGijcHs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Seohyeon Maeng <bioloidgp@gmail.com>,
	minki@morningstarsec.dev,
	Jason Wang <jasowangio@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 535/703] vhost: split out-of-order used ring batches at every wrap
Date: Fri,  4 Dec 2026 19:07:14 +0900
Message-ID: <20261204100642.021140341@linuxfoundation.org>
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

commit 5570a998b884c988dbe105430d7e2d8e9411e37e upstream.

When a completion batch larger than the remaining space in the used
ring is added without VIRTIO_F_IN_ORDER, vhost_add_used_n_ooo() splits
it at the ring boundary only once. vhost-net can batch up to
VHOST_NET_BATCH TX completions, so with a queue smaller than half the
batch the tail of the second chunk runs past the end of the used ring
and into whatever follows it in the vhost owner's address space: with
a 32 entry queue, last_used_idx % 32 == 3 and a 64 entry batch, three
used entries are written past the ring.

To fix, keep splitting the remaining batch at each wrap until it is
exhausted.

Cc: stable@vger.kernel.org
Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
Cc: minki@morningstarsec.dev
Fixes: 2b3b35eb989 ("vhost_net: batch used ring update in rx")
Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
Cc: Jason Wang <jasowangio@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vhost/vhost.c |   15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3110,18 +3110,21 @@ static int vhost_add_used_n_ooo(struct v
 				struct vring_used_elem *heads,
 				unsigned count)
 {
-	int start, n, r;
+	unsigned int n;
+	int r;
 
-	start = vq->last_used_idx & (vq->num - 1);
-	n = vq->num - start;
-	if (n < count) {
+	do {
+		unsigned int start = vq->last_used_idx & (vq->num - 1);
+
+		n = min(vq->num - start, count);
 		r = __vhost_add_used_n(vq, heads, n);
 		if (r < 0)
 			return r;
 		heads += n;
 		count -= n;
-	}
-	return __vhost_add_used_n(vq, heads, count);
+	} while (count);
+
+	return 0;
 }
 
 static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,


