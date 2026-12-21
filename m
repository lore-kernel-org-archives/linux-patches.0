Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869480;
	b=JVbeSxJiJwq0cHtE54x7KArRGvbAr5qWP00728to+K/CU/HtQTZFwS+tHs/3TMtnyJU2
	 OKnXAi+QiCNQ76VXh6AVliaYIzOU0p+xxLyzEddupf1boDe8QJI8TPRP0sUBywwSgpEmt
	 YCK/rvGB8t86AyU8OBOhWbz+fiav1/m4g7d/05TD8WnOnHoKc4gFmBAjex7zCd0irspz+
	 ee17cuVgATx80wyx8cPIvI1PMEhJxYzDKc5eLsPk+hUY6n0GRYa8R9NH5FyCF1VgZX1Ts
	 ZAOll9P9dDwuojIk2pa/lwLSck+OigzI8KFY+eJs/Efl0XzFuOpFTOtuWSI7qo/DTuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TQ80ZzNlJtqmqFqLa0I0cuErp8qNHgGlC8H1Jdm0a44=;
	b=4lTe8wn7mcCJsJ8McloKjOoY02ooKrTaNouVCGPXLlFzvtl1/Xi2Rf62PCCEZ29lhkmU
	 XU6jvEKf397QcdoVpwUunZl0EvmUrk8Bgf3BIZesALnk/aLSL+QEw7M68NC1NwBgQqFDR
	 EAT7gH3K1O/WM+qVK7lqMBRUggUyXWL5V5ZzmrjnHJ5XqPLvs1HuWiT8fH2Fq5Lc6UNw1
	 zBa5Ltt2yjBufdppl0FXBbq5hcegxXZF0xABv3iRZpnb3ZzXg8JBIg9w4cgHmBCyqFg3V
	 xF5RBsFh1G7zaYDn8UlZtyniSUd2sOr6cZ5OqCWKjCZzFasMD4m36QHJnc4IsAgxAnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Nia7dn/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35DA606A31A;
	Mon, 21 Dec 2026 16:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nia7dn/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32BA01F000D9;
	Mon, 21 Dec 2026 16:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869480;
	bh=TQ80ZzNlJtqmqFqLa0I0cuErp8qNHgGlC8H1Jdm0a44=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nia7dn/Rwu+uRsfij8VELE6SoSIVOkF7XGCDdH8aOf3xTEwHugir3+hQ9VaopA80m
	 iXN9G/WPnBgGnyteWXhI7zR19BdCqH4Fo0DwHutYqBp1jMq0f1cOeCbTgmwhgGcLn9
	 c+IviOhw0kmD5rfiattf+KToZvC3f957LUxmQ0Uk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Fang Xieyan <fangxy@xiaopeng.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 053/336] vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()
Date: Mon, 21 Dec 2026 16:49:54 +0100
Message-ID: <20261221155104.558559319@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Fang Xieyan <fangxy@xiaopeng.com>

commit bce99a83cb7e1165a2020bf8afcd1ea375d0ebcf upstream.

find_vma() returns the first VMA whose vm_end is past the address and
says nothing about vm_start.  When uaddr lies in an unmapped gap,
vhost_vdpa_va_map() uses that VMA anyway: uaddr - vma->vm_start
wraps in u64 arithmetic, so map_file->offset becomes a file offset
that belongs to no VMA, and map_size counts the gap towards it.

Measured on v7.4-rc5: a request whose uaddr lies in a gap below a
file-backed VMA reaches the parent as dma_map with
offset=0xfffffffffffff000, and vhost_vdpa_map() has already added the
range to the IOTLB at that point, so the address space ends up
mapping bytes that no VMA backs.

Use vma_lookup(), which returns a VMA only when it holds the address:
unmapped bytes then fail the request with -EINVAL, as they do on the
physical address path, where pin_user_pages() cannot pin what no VMA
covers.  When the first lookup fails, map_iova is still iova, so the
rollback calls vhost_vdpa_unmap() with size 0: that is what the
previous patch of this series closes.

Fixes: d8945ec41120 ("vdpa: Support transferring virtual addressing during DMA mapping")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20261126072414.97199-1-fangxy@xiaopeng.com/
Suggested-by: Jiaming Fan <fan.jiaming@hotmail.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261201091722.46805-3-fangxy@xiaopeng.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vhost/vdpa.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1154,7 +1154,7 @@ static int vhost_vdpa_va_map(struct vhos
 	mmap_read_lock(dev->mm);
 
 	while (size) {
-		vma = find_vma(dev->mm, uaddr);
+		vma = vma_lookup(dev->mm, uaddr);
 		if (!vma) {
 			ret = -EINVAL;
 			break;


