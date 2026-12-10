Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910522;
	b=asrXWozylI8GdiktL5qK+7XXqP2yFsWdF1mH/61N1uyJNBUARpp2eLmtsPRXHJgl2JWH
	 iEoM3xDB6ZufsLmZefRynDDtHWTccPfNmtsJji8gerwzBHmhw3O+nzejUTpD/5N49WO8Z
	 HtuR2BlfnATn+QvZJUV6LH9nqD2SfXD5O2mNyW7vt01AcOzHvDf9osnQITdQOdCjWtpGU
	 KAj9TxqNgxU0baj2a5yvzZ41fp22b8bmyKcPUNuCoLfVPVWIeT2LS1i8U6BbOpxpESZ86
	 LJkJ1OL/ndv/GCh2xf6TAVmv+NxZ4mlP0PnGg304DAa90BKj6V2qN83Dwh2E7buhSeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cNmex52l5F1I05CSSBXjEiVx5rxAIMky1eKV2W0GOs0=;
	b=nnJqHe2PbijfWMWdXR3uDFt0Z55UiqmFTGCUswpAT8QI+ykTKzFdUcSWyFUYTD1+vYU+
	 eNKs45CRcNfF81gg+xitckd8udRFIU8Yl2IGFbCQkg3yJbhOVfrX34njs0eJ0Czc9Zst4
	 RFq8e7srjjW3sVsh9D+9/6g+LAbLoDtGLAmPFuhykBPEvK+XuT086zHQzMlSrTqKANOyu
	 OrhsDN+Ny2lY9ReU7l2BWhcCVsHBnfG9+PuVv59Y0DFvkfgGFwCSTkIuYruWIbecDMxVi
	 T/zVL4lug7ZB2wGkKrRxP9asvuXNH4iXGLDqWzeCXjfp5vEk8Npda02JqV+ieUBtauw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3ZnXzLh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3DD606A31A;
	Thu, 10 Dec 2026 13:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3ZnXzLh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33CD41F00A10;
	Thu, 10 Dec 2026 13:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910521;
	bh=cNmex52l5F1I05CSSBXjEiVx5rxAIMky1eKV2W0GOs0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N3ZnXzLhQa9L0Z0EagL1IvyOLx29ABZHYX+PlOu9NCzrRUQhi42ZB7P8zm6cldDL/
	 YK9mG/FlsqHGlxjNIsiJuHiIDfts9sbkp/Td5YKKtIcA8IxRKX1P93ZDN3B7IGNEB4
	 koEvx0FX578MYyoCfAQPL+tSIfvVi5dMJP9cBbEU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@infradead.org>,
	Zakaria Belkadi <zakaria.belkadi@inria.fr>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 142/509] block: bounce user PI when writes may remap reference tags
Date: Thu, 10 Dec 2026 14:34:49 +0100
Message-ID: <20261210134027.133935501@linuxfoundation.org>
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

From: Zakaria Belkadi <zakaria.belkadi@inria.fr>

commit 348d25516523c3edfec477d56abde2b2491dbf9d upstream.

On an io_uring O_DIRECT write, bio_integrity_map_user() can attach the
caller's protection information (PI) buffer directly to the bio. The
block layer pins the pages for reading, but reference-tag remapping can
write to those same pages.

A caller with write access to a block device whose integrity profile
enables reference-tag remapping can therefore modify a page it can
only map for reading. In testing, remapping changed a tag in the page
cache of a read-only file. With a PI buffer backed by the shared zero
page, the kernel faulted during remapping.

Use the existing bounce-buffer path for REQ_OP_WRITE when the queue's
integrity profile has BLK_INTEGRITY_REF_TAG set. This copies the PI
buffer into kernel memory before remapping, so the caller's buffer
retains its original reference tags.

I found this issue during a source review assisted by an LLM.

Fixes: 3d8b5a22d404 ("block: add support to pass user meta buffer")
Cc: stable@vger.kernel.org
Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
Reviewed-by: Martin K. Petersen <mkp@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
Link: https://patch.msgid.link/20261120195644.19511-1-zakaria.belkadi@inria.fr
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 block/bio-integrity.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -393,6 +393,11 @@ int bio_integrity_map_user(struct bio *b
 	copy = iov_iter_alignment(iter) &
 			blk_lim_dma_alignment_and_pad(&q->limits);
 
+	/* Reference-tag remapping must operate on a private copy of user PI. */
+	if (bio_op(bio) == REQ_OP_WRITE &&
+	    (q->limits.integrity.flags & BLK_INTEGRITY_REF_TAG))
+		copy = true;
+
 	if (blk_queue_pci_p2pdma(q))
 		extraction_flags |= ITER_ALLOW_P2PDMA;
 


