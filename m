Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868919;
	b=zH+iHMOYPWFfxMoibmlTsKXVLIIS1mpo1ehOjUIUYXMqZ/cR10lTjHbqa5xUEEg5YrhX
	 mSwqkPUKlFOPtx/y6lyFE6ZPCOz7FZsvLwinxAI4eTWRsoPHDrmCGKIAOORB/lk5Spd6Y
	 Fl5tW1Zvbt78qGiO9RqR1ZmX7+iUZ3u7Fmlr3W5NAqTLP9dkxcEkZUWH49qgG0IXfkmmv
	 twis45QLffyNZ3RLZkbwLcCkcOwI2XQb0+eZp0TH2E4oZMcq+5Gi0OQJ679uoxmGM/hwm
	 4Vj2AUqlBUyIIv6ORTHlCzULWy3JwjO0GyYOkDqma/G/qAdmuNqV8h8PKhgFHZmQTvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868919;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JpoZ/I2e+cHC9WX7Tin+1+Lg5g797slInyl99uN4EBs=;
	b=UOanmMWhDXv40cXcpDKdk+LTlqgeHlYGwERYRkzxA9xbf2lcu3oIdd2dRefPEC+m7Sx0
	 egPuk1zzk8Df+/H2m3Fh1Pu5DYxoZ6ApXIH9ljnrAZZeMuxmXALSubDQq0SCE7jH/v5in
	 0iS68p0DLyr3vA3XwNhr+NtetlThnkBFUtXRax/IOsEhfMUn6KP6ditnU/OpICB1pAXON
	 hKl33S3qn5TL+9q5jSIToa4rFbZPBTq8u/19RQRGPVVgCxGBDMYkxse2hg1FGoE2FKSQK
	 9r7TDvi0sJEJl9q6lkZmGUsBWx5Owi5kmQZV1eD1u2AKfwZyA3HofYRQL1b1gGih4mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UqL4dvWq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0129F606A333;
	Mon, 21 Dec 2026 16:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UqL4dvWq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1871F000D9;
	Mon, 21 Dec 2026 16:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868918;
	bh=JpoZ/I2e+cHC9WX7Tin+1+Lg5g797slInyl99uN4EBs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UqL4dvWqKmDFi7YDyoTCVeZANT+AkL3ihekabm/YBecxPikg0bdjXr/3jb9+hJ1TG
	 ig1B25xbZO2lH2edhPv+z75UOG4+vC0e9QCeKFMBkmwoqWXzxs5EaShI62uilFsfgQ
	 QGaZft6rcljb1P1CYQJkYa2GNr2v+Eus+IOqDFz0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ramon Meireles da Silva <ramon.meireles32@gmail.com>,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	Dave Airlie <airlied@redhat.com>
Subject: [PATCH 7.3 172/359] drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
Date: Mon, 21 Dec 2026 16:51:12 +0100
Message-ID: <20261221155110.068300934@linuxfoundation.org>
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

From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

commit 637a262b6596aa8e6fee44962fcbc3cacf8b66be upstream.

Commit 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer
from the BAR2 io_mapping") removed the overlapping UC- ioremap() on
BAR2 page 0 so the BAR2 io_mapping is now write-combining.

WC memory allows speculative CPU reads such as hardware prefetching
across page boundaries, which can now happen during runtime suspend.
Because nvkm_vmm_boot() leaves unmapped BAR2 PTEs invalid and unmapping
restores them to invalid, reads into adjacent unmapped BAR2 pages trigger
fatal BAR2 PRI MMU faults on GSP-RM.

Match OpenRM's virtual BAR2 setup by initializing bootstrapped BAR2 PTEs
as sparse on MMUs supporting NVKM_VMM_PAGE_SPARSE (GM200+) and restoring
unmapped BAR2 PTEs to sparse instead of invalid.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Reported-by: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
Closes: https://lore.kernel.org/nouveau/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Reviewed-by: Dave Airlie <airlied@redhat.com>
Link: https://lore.kernel.org/r/20261215193227.60877-2-mohamedahmedegypt2001@gmail.com
Signed-off-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c |   16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
@@ -704,6 +704,9 @@ nvkm_vmm_ptes_unmap(struct nvkm_vmm *vmm
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	mutex_lock(&vmm->mutex.map);
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap", false, pfn,
 		      NULL, NULL, NULL,
@@ -765,6 +768,9 @@ __nvkm_vmm_ptes_unmap_put(struct nvkm_vm
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap + unref",
 		      false, pfn, nvkm_vmm_unref_ptes, NULL, NULL,
 		      sparse ? func->sparse : func->invalid ? func->invalid :
@@ -1948,13 +1954,19 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
 	while (page[1].shift)
 		page++;
 
-	ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	if (page->type & NVKM_VMM_PAGE_SPARSE) {
+		mutex_lock(&vmm->mutex.ref);
+		ret = nvkm_vmm_ptes_sparse_get(vmm, page, vmm->start, limit);
+		mutex_unlock(&vmm->mutex.ref);
+	} else {
+		ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	}
 	if (ret)
 		return ret;
 
+	vmm->bootstrapped = true;
 	nvkm_vmm_iter(vmm, page, vmm->start, limit, "bootstrap", false, false,
 		      nvkm_vmm_boot_ptes, NULL, NULL, NULL);
-	vmm->bootstrapped = true;
 	return 0;
 }
 


