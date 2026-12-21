Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869313;
	b=a2Pbwdj17PFNlroUvpZaUbyqFN720Rzy38gnXHyFbJyimb0RAYrPR36nYJdjrCmBFiT4
	 9a0ok0eDVDjfVZV1YSQRDeT1brVNfaAR7/QsliPDJTLmedkLxPdjfRJkFHwqFCGM/C7k+
	 fxXRIN3MkXYDliiax0z9fM7CvrIDOrGyV1YqPKkHY/3IoQMV0HmfmmOQaKpMhwonUv9Kt
	 36ei5hIVRpvzwT+SeIBK25AALNLJpZ3xLVltaCuaoKeyKC1zFKkr6xWYDFfQhBes4D8hF
	 RBG97cAVzGH1PphlVDXvCcQX6xCpt74B0glChTLsbG2OFWwYRykdb3mda4rJ5vdGMmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=16Obz1V01c0fWRkxPlXOMlPWtA8gYZyLEnte6P4G5sg=;
	b=rwIBdcFTtNg1KpAyl76b5tKZkrFNFWcBeghVzCmRkFopYqr4jYP1a8qO5eJ4IfokvT5G
	 dhcoSS7PFQzj9UF66r7FTNgufdyWkvwG6Qxi2p6C4i6au9xPO7lw3MOeYVn8iU/K5d+KO
	 Mz+5RMiS9I9jmwt0f1PKG7irxoh+d4tIpzxJSp2HyTuJsqNSKM2vnOCELI0QVIzbCR/0k
	 I0FKUTRv58JMur/U5fdOGAno8WB/qA1amvCJRGMYOQtNklqrz0Icc0zgCHAXxj/49Tz66
	 5F99+6xd0qxHof2rrUUMVPq8AXGZkAYsDEyNvhVymifmeSKyHax6rnJcTmjTWyp0EqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A3rhI0Jx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF367606A31A;
	Mon, 21 Dec 2026 16:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A3rhI0Jx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1314F1F000D9;
	Mon, 21 Dec 2026 16:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869312;
	bh=16Obz1V01c0fWRkxPlXOMlPWtA8gYZyLEnte6P4G5sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A3rhI0JxgzhxvJMiffwwXDirGkONrqGtKBfsBsxWyaP3KknPBuw1Kn5zVakjj9grC
	 nH2lFtaNgsyS+2mBnmPcJlheIoVyumObZlVssO38F2Wv47li1Hq8rLxr7+Q51jNCzT
	 QqP3xfJBGHO8DDmx5p8uKFKvYvgBD7AQdbYZ7FHs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel von Mitschke <hello@danielvonmitschke.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 345/359] firewire: sbp2: use coherent DMA for the management ORB login response
Date: Mon, 21 Dec 2026 16:54:05 +0100
Message-ID: <20261221155114.032343138@linuxfoundation.org>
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

From: Daniel von Mitschke <hello@danielvonmitschke.com>

[ Upstream commit f8e7e34610a3e32f849ff30b4781902f1cd5c529 ]

On systems where DMA is not cache-coherent, logging in to an SBP-2 device
over a PCIe FireWire controller (observed on the Raspberry Pi 5, BCM2712)
fails: the management ORB for the login completes, but the login response
read back by the driver is corrupted. The response carries the command
block agent base address and the login ID, so with a bad response no
further ORBs can be sent and the device never becomes usable.

sbp2_send_management_orb() obtains the response buffer by calling
dma_map_single() on &orb->response, a field embedded in the larger
kmalloc()'d struct sbp2_management_orb that the CPU accesses while the
DMA is in flight. On a non-coherent platform this is unsafe:
&orb->response is not a cache-line exclusive buffer, so the required
cache maintenance can corrupt the DMA'd-in response.

Allocate the response buffer with dma_alloc_coherent() instead, copy it
into orb->response once the ORB has completed, and free it. This makes
login reliable on non-coherent platforms; on cache-coherent platforms
the behaviour is unchanged.

The function also runs for a reconnect, while I/O to the device is
stalled, so memory reclaim must not issue I/O from it. The ORB was
therefore allocated with GFP_NOIO. On arm64 with non-coherent DMA,
dma_alloc_coherent() remaps the buffer with vmap(), which allocates
internally with GFP_KERNEL regardless of the caller's flags. Enter a
memalloc_noio_save() scope for the whole function instead, which also
covers such nested allocations, and allocate both the ORB and the
response buffer with GFP_KERNEL inside it.

Signed-off-by: Daniel von Mitschke <hello@danielvonmitschke.com>
Fixes: 9ba136d0fe5a ("firewire: Add SBP-2 protocol driver for storage devices.")
Link: https://patch.msgid.link/20261218085740.86012-1-hello@danielvonmitschke.com
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firewire/sbp2.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
index 31ee94ecb892b..7a55cf047cc17 100644
--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -31,6 +31,7 @@
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/scatterlist.h>
+#include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
@@ -551,22 +552,30 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 {
 	struct fw_device *device = target_parent_device(lu->tgt);
 	struct sbp2_management_orb *orb;
-	unsigned int timeout;
+	unsigned int timeout, noio_flags;
+	__be32 *response_buf;
 	int retval = -ENOMEM;
 
 	if (function == SBP2_LOGOUT_REQUEST && fw_device_is_shutdown(device))
 		return 0;
 
-	orb = kzalloc_obj(*orb, GFP_NOIO);
+	/*
+	 * A reconnect runs while I/O to the device is stalled, so memory
+	 * reclaim must not issue I/O here. A scope also covers allocations
+	 * nested in dma_alloc_coherent().
+	 */
+	noio_flags = memalloc_noio_save();
+
+	orb = kzalloc_obj(*orb, GFP_KERNEL);
 	if (orb == NULL)
-		return -ENOMEM;
+		goto fail_alloc_orb;
 
 	kref_init(&orb->base.kref);
-	orb->response_bus =
-		dma_map_single(device->card->device, &orb->response,
-			       sizeof(orb->response), DMA_FROM_DEVICE);
-	if (dma_mapping_error(device->card->device, orb->response_bus))
-		goto fail_mapping_response;
+	response_buf = dma_alloc_coherent(device->card->device,
+					  sizeof(orb->response),
+					  &orb->response_bus, GFP_KERNEL);
+	if (!response_buf)
+		goto fail_alloc_response;
 
 	orb->request.response.high = 0;
 	orb->request.response.low  = cpu_to_be32(orb->response_bus);
@@ -633,12 +642,15 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 	dma_unmap_single(device->card->device, orb->base.request_bus,
 			 sizeof(orb->request), DMA_TO_DEVICE);
  fail_mapping_request:
-	dma_unmap_single(device->card->device, orb->response_bus,
-			 sizeof(orb->response), DMA_FROM_DEVICE);
- fail_mapping_response:
+	memcpy(orb->response, response_buf, sizeof(orb->response));
+	dma_free_coherent(device->card->device, sizeof(orb->response),
+			  response_buf, orb->response_bus);
+ fail_alloc_response:
 	if (response)
 		memcpy(response, orb->response, sizeof(orb->response));
 	kref_put(&orb->base.kref, free_orb);
+ fail_alloc_orb:
+	memalloc_noio_restore(noio_flags);
 
 	return retval;
 }
-- 
2.53.0



