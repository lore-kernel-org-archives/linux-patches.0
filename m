Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444259;
	b=M5YYn58bVkx+2xAYdV3hZVAGFugfnVP616ZXl4XGNW4JrMlLxUPfhyPsNdAlEwVyVFDQ
	 oHrly3pBMjvpTvdnvu1kH52ZT7DVVAx0Ohw1FTrJicoCLmQcvvkNp61UpCc1MaWFUY4rJ
	 WwqF/5YKNSfdC+jnPs80TMhs9oaagpNEZzZLkQfc/tUfGlixO0mZwDPa/zji3xcnMiWEz
	 uQmK5iOIE8UfaTVxUBD4uEzxA4iwcuFriFvp2lFWAiDazAyRj4Z72WxlsY12AtYLRmYQU
	 uqApzUc3Q929vdONKBj86cl8DhlOYDB4MqEWa/3JXfiw3/iBRnMrgvLvYwgph5qqQug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+sg0CE7rlXxp7ZGqCBLVhl11Xq8y8iOVA41AkED6ETs=;
	b=rn5N0D8eoYClG4aWRJlkxkfLHB4DUrQP4MbJMoNTPWiWIaqAdCii8x6xthxGtVLu9Qr9
	 Bv+Z60Z1H+FmI0V0PmduCD9II6e/0y0TADaSRS4CRrHGzelPo4bCdd9iqSSItfAJErtOz
	 NPvJCalC0JkeZDLXms+Thw0UooSN0PV9lYXzajiZfV1AslrQk7V14f5Nl+CiVvqNzttMk
	 zp+eQuInhGXmWqh3e4e6Zi93Y+0XFZ5jf7CpqmWVpMbBlb1dHoHfWdcIkiJa4iryiyhCM
	 vwN7v23LBmSrPjqOuw2coHBTjwafFmtr5AXZoOx6MVIoNbWEi0R2p69lDnTjM8UKYnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DDcX3gWq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9262606A6B2;
	Wed, 16 Dec 2026 18:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DDcX3gWq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBE8B1F00936;
	Wed, 16 Dec 2026 18:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444259;
	bh=+sg0CE7rlXxp7ZGqCBLVhl11Xq8y8iOVA41AkED6ETs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DDcX3gWq2MvMrF2cFhVoox01F7ZLToRf1Ie+KO7mRnqhpbgBwFeb1DAFqLHx3V98P
	 Jsc0M2nwsWYT3g49Swi1J85TXs7XJ+reAika/5qkF4nWvET76jiG49ALfMUdmgnDB6
	 4UWqAsN8e2xd7HboRbZTapZWW9w6llioLmfIb1ZA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Huan Yang <link@vivo.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 050/540] udmabuf: change folios array from kmalloc to kvmalloc
Date: Wed, 16 Dec 2026 15:45:07 +0100
Message-ID: <20261216145247.551534513@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Huan Yang <link@vivo.com>

commit 1c0844c6184e658064e14c4335885785ad3bf84b upstream.

When PAGE_SIZE 4096, MAX_PAGE_ORDER 10, 64bit machine,
page_alloc only support 4MB.
If above this, trigger this warn and return NULL.

udmabuf can change size limit, if change it to 3072(3GB), and then alloc
3GB udmabuf, will fail create.

[ 4080.876581] ------------[ cut here ]------------
[ 4080.876843] WARNING: CPU: 3 PID: 2015 at mm/page_alloc.c:4556 __alloc_pages+0x2c8/0x350
[ 4080.878839] RIP: 0010:__alloc_pages+0x2c8/0x350
[ 4080.879470] Call Trace:
[ 4080.879473]  <TASK>
[ 4080.879473]  ? __alloc_pages+0x2c8/0x350
[ 4080.879475]  ? __warn.cold+0x8e/0xe8
[ 4080.880647]  ? __alloc_pages+0x2c8/0x350
[ 4080.880909]  ? report_bug+0xff/0x140
[ 4080.881175]  ? handle_bug+0x3c/0x80
[ 4080.881556]  ? exc_invalid_op+0x17/0x70
[ 4080.881559]  ? asm_exc_invalid_op+0x1a/0x20
[ 4080.882077]  ? udmabuf_create+0x131/0x400

Because MAX_PAGE_ORDER, kmalloc can max alloc 4096 * (1 << 10), 4MB
memory, each array entry is pointer(8byte), so can save 524288 pages(2GB).

Further more, costly order(order 3) may not be guaranteed that it can be
applied for, due to fragmentation.

This patch change udmabuf array use kvmalloc_array, this can fallback
alloc into vmalloc, which can guarantee allocation for any size and does
not affect the performance of kmalloc allocations.

Signed-off-by: Huan Yang <link@vivo.com>
Acked-by: Christian König <christian.koenig@amd.com>
Acked-by: Vivek Kasireddy <vivek.kasireddy@intel.com>
Signed-off-by: Vivek Kasireddy <vivek.kasireddy@intel.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20240918025238.2957823-3-link@vivo.com
[ adapted to 6.1.y: use the page array as in the 6.6.y backport ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dma-buf/udmabuf.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index 3ba3574510743..1342037420f1e 100644
--- a/drivers/dma-buf/udmabuf.c
+++ b/drivers/dma-buf/udmabuf.c
@@ -118,7 +118,7 @@ static void release_udmabuf(struct dma_buf *buf)
 
 	for (pg = 0; pg < ubuf->pagecount; pg++)
 		put_page(ubuf->pages[pg]);
-	kfree(ubuf->pages);
+	kvfree(ubuf->pages);
 	kfree(ubuf);
 }
 
@@ -205,8 +205,8 @@ static long udmabuf_create(struct miscdevice *device,
 	if (!ubuf->pagecount)
 		goto err;
 
-	ubuf->pages = kmalloc_array(ubuf->pagecount, sizeof(*ubuf->pages),
-				    GFP_KERNEL);
+	ubuf->pages = kvmalloc_array(ubuf->pagecount, sizeof(*ubuf->pages),
+				     GFP_KERNEL);
 	if (!ubuf->pages) {
 		ret = -ENOMEM;
 		goto err;
@@ -305,7 +305,7 @@ static long udmabuf_create(struct miscdevice *device,
 		put_page(ubuf->pages[--pgbuf]);
 	if (memfd)
 		fput(memfd);
-	kfree(ubuf->pages);
+	kvfree(ubuf->pages);
 	kfree(ubuf);
 	return ret;
 }
-- 
2.53.0



