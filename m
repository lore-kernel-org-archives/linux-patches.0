Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868629;
	b=MK3mcWGO4XDt+/7vKbjdwRqF6sgxCk2qzSnvDI6HKESCUQ5pU7G7PXu9+BCDz3HRzAdj
	 StXnU9+u87VAWOIfq0M4dJ24F6bvMbAJbjNr1NzYfJy3gmTRSFq0wXd0GWYK3IJYMlaDv
	 uBwseLPuuWbGG+ArqX/v8zGdhAEpoOMg8b00OJo4DNjx+HrRCO08LAtwHidZAC3MsjKDH
	 Dp0PvjaV0fLW95I6n/SRj5gIo+WMoNOQkDegmYx64TXTK/rwsM5EU99ONEA11VNfk0fP6
	 aaWkj8vgp9+ojCnRwo8StNkNEDvSDTyB1pJRb1CMQBOzs0mpRwjB+yVY1d67CedxEMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p6elDQopUyHuEkq5EAD8CbXVrZh10PPt7wUq7DuErr8=;
	b=vpCZQXBIK7bNB6b4cisiI/vogqPhvOinIW7EVIj5KQYWkYI16m/GEWLHxG3rM+mK9uqo
	 gIYr4HeULh36uKU5PQUpu2364bcXl5Ifh4n0blWRzYsHMtOPAjk17ZnsAggQaCgDU0ui5
	 Jy1s6AXT0vj7enmYVCgwRAMR25H9yE7RrGygRsyTT7fVk+TTYsNu864pc4KLdHMfTVyVn
	 wb3P/EjgDDffa6arbxeKqH/V7u/mpyoscSoNAEAx0itNBsxmGSvYvp/GO9V+arq/9dDOY
	 kdzCgF9WSPxGWOyZiqUrVHnZBjYlz/KKTHUXxkVf4kPSeqLVH7aH88eHaXHvcnJlNFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="q/qsTAS9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07EE606A31A;
	Mon, 21 Dec 2026 15:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q/qsTAS9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E9081F000D9;
	Mon, 21 Dec 2026 15:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868628;
	bh=p6elDQopUyHuEkq5EAD8CbXVrZh10PPt7wUq7DuErr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q/qsTAS9EKUGYStLIxFdaurmzQLUo7h87iE+Bdk9hc7cb4V0UTJk0Od4yuwJqkltp
	 wLVxTPTSTIRHFztFYobyDyeZqSnZwQVtNZgV5JjXYe8xRp4t3WbS5DrSiFjExkeNvu
	 W6QeTzuqiIfFlrAYUBw9IMihdwmkJnkp8Xv5l2LA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Fang Xieyan <fangxy@xiaopeng.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 7.3 071/359] vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()
Date: Mon, 21 Dec 2026 16:49:31 +0100
Message-ID: <20261221155107.659997256@linuxfoundation.org>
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
@@ -1156,7 +1156,7 @@ static int vhost_vdpa_va_map(struct vhos
 	mmap_read_lock(dev->mm);
 
 	while (size) {
-		vma = find_vma(dev->mm, uaddr);
+		vma = vma_lookup(dev->mm, uaddr);
 		if (!vma) {
 			ret = -EINVAL;
 			break;


