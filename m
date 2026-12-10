Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915289;
	b=lEg7cx3V1no5wqhGg13xz6yV6bQLemue5xp7A3LMsnUs6eTZa+i4lc03ODjCPWnKyo8D
	 gZACKtYutoizeRnGvSi+n214DMQ0xgSjtG9oTCAICq7QPlrXrJaiZE40AO9BygRw71ywU
	 L7lH/aF7tZhlgtY9NAsGUj1kmlUO5UgrcUzKRFYAF6vgP2/MzJPeiioygJKWBcrw3Ctc9
	 wXMP4azH6R1HRCHomXhAbHYHMjY+KMpc8I0pPsvx+evla8J3W9SGTcJ7Q7rzYhowe2vDT
	 tN4qyTk15F6sRhauFlWu/ctX4vF6Affc5QHoubfFoPmbt7+Mg6gw9hHgXYP0sFduiWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N45Jjq1nj4uBu5O04oBM6OX0/Y2ZboMUjaZdvmXxqPE=;
	b=qWdzMhdPSuHf045XiYZ9eRXJhXiLWsnOzh7/EqjR3jijVkzIAtIfaNLhjjXiBMpYh5TC
	 aOmKEb8bu4jzE6kb6iiP7RP4gAOUyE/OJvrQtDbPWSZJkjC4OmoSdLZ1jA1Pv4vY7PHcn
	 SVCZ85zN3iWBk733DtVvyjal81VgGud+do0oA4+GfhIHMGD/GtzNDQZs1EmVopVZJxhMl
	 ZZgIjC31kkCfvGN/XgedAOTxx9z5tuyklCXbF8lNlyEl0xLSu/P4SUHAj8N4xDKLJO5+v
	 jdqONZf+JATe66r6ByZzyhQ3YVrbLxxtSH8z83caYKBEHchwwwOllTOToi4zswAOIZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t0zrxjO5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B584606A31A;
	Thu, 10 Dec 2026 15:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t0zrxjO5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DEE61F0092B;
	Thu, 10 Dec 2026 15:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915288;
	bh=N45Jjq1nj4uBu5O04oBM6OX0/Y2ZboMUjaZdvmXxqPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t0zrxjO5kFRWZ2FGSjlfV0rkFMcWjEh39PB8vWDEDfKmx7+SgCXsyTlCqVvgpm84N
	 I784SFsYNetZladNLrBi80M2+GrpiMyPrzKWHj+vvcJrMG5UF8/iHMQ1onpyzMvRc5
	 umzeDHy2TziiV5vvIkEj+P0rchF9cZgNXiPVq948=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.12 571/592] usb: gadget: f_fs: let the request keep its fence
Date: Thu, 10 Dec 2026 14:40:42 +0100
Message-ID: <20261210134046.614021965@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit ac78c8297a09ad31fae8020fbe8b51c0416c5a52 upstream.

ffs_dmabuf_transfer() stores a plain pointer to the fence in the context
of the USB request, and since the fix for the fence leak it drops the
initial reference right after dma_resv_add_fence(). The only reference
left is the one of the reservation object.

That one does not last until the fence is signalled. dma_resv_add_fence()
replaces and puts a fence as soon as a later fence of the same context
and the same usage is added. All the fences of an attachment share a
context, and a transfer on an IN endpoint only waits for the writers,
not for the read fence of the transfer before it. So the second
FUNCTIONFS_DMABUF_TRANSFER of a buffer which is still queued frees the
fence of the first. When the first request completes,
ffs_dmabuf_signal_done() signals a fence in freed memory and queues the
work item in it.

The leak came from the reference which ffs_dmabuf_signal_done() takes
and ffs_dmabuf_cleanup() drops: with it nobody dropped the initial one.
Do not take it, and leave the initial reference to the request until the
cleanup.

Fixes: baa6b6068a3f ("usb: gadget: f_fs: Fix DMA fence leak")
Cc: stable <stable@kernel.org>
Cc: Neill Kapron <nkapron@google.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261027-llm-usb-v1-9-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_fs.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -1455,13 +1455,12 @@ static void ffs_dmabuf_signal_done(struc
 	struct dma_fence *fence = &dma_fence->base;
 	bool cookie = dma_fence_begin_signalling();
 
-	dma_fence_get(fence);
 	fence->error = ret;
 	dma_fence_signal(fence);
 	dma_fence_end_signalling(cookie);
 
 	/*
-	 * The fence will be unref'd in ffs_dmabuf_cleanup.
+	 * The reference of the request will be dropped in ffs_dmabuf_cleanup.
 	 * It can't be done here, as the unref functions might try to lock
 	 * the resv object, which would deadlock.
 	 */
@@ -1745,8 +1744,13 @@ static int ffs_dmabuf_transfer(struct fi
 
 	resv_dir = epfile->in ? DMA_RESV_USAGE_READ : DMA_RESV_USAGE_WRITE;
 
+	/*
+	 * The reservation object takes a reference of its own, and drops it as
+	 * soon as a later fence of this attachment takes the place of this
+	 * one. The initial reference stays with the request, which points to
+	 * the fence until ffs_dmabuf_cleanup() has run.
+	 */
 	dma_resv_add_fence(dmabuf->resv, &fence->base, resv_dir);
-	dma_fence_put(&fence->base);
 	dma_resv_unlock(dmabuf->resv);
 
 	/* Now that the dma_fence is in place, queue the transfer. */


