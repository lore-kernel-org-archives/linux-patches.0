Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911490;
	b=bd2Ed3ZOKshBxE8fpwqS6pPDC+F82k/ztUmYv02CKjB63tCI4jiamSbPvF+SuPYT3v59
	 Rq2h4tJkxhJ/XCutloc5kRMgugFMSdpORrHCoRcyAQ+aTtXhNRHct/FtElnupzEutXB9Z
	 5E+RvmnvVFvMFuEehFibmbYJHrmaweq1t4voO8vo9jKLuFL0cerC1+pZ6/40Uf99TpcAS
	 Bvp/qp3TlhYf38AAzlmmOORmOxf76UmvQokHX2cNInkElJaRklT8rdGsia1/EFepMkwAx
	 bs3Con2d5lGRUlfhe+XKsPWmYnfTQhvhctIXeUaMoADxoXRQNvReFrtNOG8AwVyA4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yT+US5ueIylPlNnKplkYZpta6kZsK15K5brISkox+rs=;
	b=qgnC2a/un+DTElFnhoryOfvSJ1nK9bcCOPRwq7WO62m/UULuDgKZ43wAZS1qLVLuOiVp
	 ftaTKpNLOtpWHTpnVQDHfqCnjJde1oEMJedAbipfunLlaJqjW2uDDLGWe9d6jV8E4d7+e
	 OCTQS4VXSmKs1i2bC4UsYO0vpjFpyv9NUAfyfLhhQv2QqKFxeUto+eyLOKbxbloP6vtoF
	 8zxBfDQG8OiKiQ62Njcxr9unAU5pttotill8QVJbiTo6/XfZjUQwK0nm7KwYG4M9+f0D8
	 8qI0gKFSczGFl3Oxolr/8LR3YTfgVi3uu1TJkfZabbWbkSYMye2dotrPz9KiOV86iVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bZ2l/UH6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687CD60A262F;
	Thu, 10 Dec 2026 14:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bZ2l/UH6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB0E1F00A10;
	Thu, 10 Dec 2026 14:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911490;
	bh=yT+US5ueIylPlNnKplkYZpta6kZsK15K5brISkox+rs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bZ2l/UH6esw/NiZkUx+MxS38zprGawJV50KuLDTYBf+3lCZwL2nY9BfVPzfXMmfRV
	 kjBLpdV527fe3u4+thFw31kTXvPo7YzpaokBUUuenpDQjsK5JxuzjNjOf7Q/KGSNO6
	 yI7asIFzaiyCZuTMcI2aJLGacYk2VOtCfeBJaQiY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 7.3 483/509] usb: gadget: f_fs: let the request keep its fence
Date: Thu, 10 Dec 2026 14:40:30 +0100
Message-ID: <20261210134036.170470836@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -1447,13 +1447,12 @@ static void ffs_dmabuf_signal_done(struc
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
@@ -1737,8 +1736,13 @@ static int ffs_dmabuf_transfer(struct fi
 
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


