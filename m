Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870185;
	b=AQFP9jkRHrCT8msOaz0q937L6xh/pOXbgjCF9P9ue+/RWHSa9EPwbAdKypxdxTQzp2O8
	 itdG0ph1fnyyHQhjypqUw2yWFPrNyE3nk5gMfNlKo4RAcIcsOY4A8c8lWrKH1LkGBkRNt
	 pMpZv9noIg61s7AJEbrmgBrzzm7US3/HTopImTKQHT/LCqoPEEMiWaBXnV3kCtxcnC2+a
	 r24nFCkvq1FbJQ+2FSZhAIlAVp2yVnTOF97RUe+SRqGKTKvtnQzqa0gLyR0gtrk+fPDBk
	 GznqU2f1j0SO2bF6WEG3YU/5KzvIjBnZ2mMssHIva56nxWTcyAei+ZFEjwiLsLKcWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870185;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7ouNallVP6hmMaAYE6HAMkNypWViVdmlF0rpU16tg8Y=;
	b=hvMW53eaexl8jGPFEaDEnFgHuyhy8qI3QrtRHl1T0KSIPmnwVwoOdD9QhACKatb8wUHl
	 vLZnAFlE4t6uoan8QDBIDjGZxKmFSLODVcpupNfSIF7EItWc+ambRWwiDPGNfHIK0IS7+
	 9VQSm1kJOswq9q0LYNjO9DuaFg0uNsG3zTF+S00FEqDByirF98KYcMVBnFcaLmUqflVn0
	 GQvObmj9tHt90p3R4TynaTEcVt/W0QH50oi8auajK4eBBMyeVEODtttNxa6YwoZu+4gtK
	 hW+0lmjDEWQGc0teeZP3q7rupqQUT1y2GPJbHp9/Fe8hXgBrZi/5qjBWN3LLbbH/qng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PXV2y85P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5F3606A31A;
	Mon, 21 Dec 2026 16:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PXV2y85P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB4F1F000D9;
	Mon, 21 Dec 2026 16:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870185;
	bh=7ouNallVP6hmMaAYE6HAMkNypWViVdmlF0rpU16tg8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PXV2y85PkblF9FYjRw8H3cH+8FWYIgzU0VwqTYPxpZsucz2Xhv0N9Q7iDvJ2KypeJ
	 cKXO9j4knVK0CWrzyMXx/1AZLgQoAYPhFRn9vVxgCoLqy+rmKPEAhH47l+i4i9yDzM
	 axj4f1gLZWbD3cuFDqDCQ5UFvxJ8wsZ/IHkF/un4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Kuehling <felix.kuehling@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 336/336] drm/amdkfd: Dequeue user queues when process mm released
Date: Mon, 21 Dec 2026 16:54:37 +0100
Message-ID: <20261221155111.198131526@linuxfoundation.org>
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

From: Philip Yang <Philip.Yang@amd.com>

commit 22d9e071e5028815accf26956ed0b9634a4c0b8d upstream.

Move dequeue user queues and destroy user queues from
kfd_process_wq_release to mmu notifier release callback, to ensure no
system memory access from GPU because the process memory is going to
free from CPU after mmu release notifier callback returns.

Destroy queue releases the svm prange queue_refcount, this also removes
fake flase positive warning message "Freeing queue vital buffer" message
if application crash or killed.

Suggested-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Philip Yang <Philip.Yang@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c |   11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1181,9 +1181,6 @@ static void kfd_process_wq_release(struc
 					     release_work);
 	struct dma_fence *ef;
 
-	kfd_process_dequeue_from_all_devices(p);
-	pqm_uninit(&p->pqm);
-
 	/*
 	 * If GPU in reset, user queues may still running, wait for reset complete.
 	 */
@@ -1245,6 +1242,14 @@ static void kfd_process_notifier_release
 	cancel_delayed_work_sync(&p->eviction_work);
 	cancel_delayed_work_sync(&p->restore_work);
 
+	/*
+	 * Dequeue and destroy user queues, it is not safe for GPU to access
+	 * system memory after mmu release notifier callback returns because
+	 * exit_mmap free process memory afterwards.
+	 */
+	kfd_process_dequeue_from_all_devices(p);
+	pqm_uninit(&p->pqm);
+
 	for (i = 0; i < p->n_pdds; i++) {
 		struct kfd_process_device *pdd = p->pdds[i];
 


