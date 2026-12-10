Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911922;
	b=HheN7WBwNnttYrgYmrtxVLc+X4s59DkqgxJffIH24QY3cJKYeSiqFiybn5nE33jEVzW6
	 wP7KpnxBHA4sGreVXqBa/62l37r9KsBFtu4Z7jTqGeu+g+Pfn6DNjl/mEee1J3R54m8bQ
	 /Sj4Ja0PEEhTH0a0Gxi/ux/1eHvrrktufiodaXSf0e0cqgeihhrzWcCpt3sb6X2wnxL7d
	 +p7CJDZc/12U/p5DDuIqZrS3qi4vkxwr3Bklo/BRg0BOxLJ+GHPULItVLQtlvRRyA9TzQ
	 T6KgooDHJPjCHKmAmhctuVTN03tvw+3G8rmFEc/a2UVePxHmwOsRWt1V1HP7CBEXjwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lN1iHEGD1IsKiUr7bgbiJO4o6PuhTf+mvmJ8McoIeb0=;
	b=isc0LWzzorIt5Jf3NMTIavmUVIacUD6Kw1wz9bueWxK672bhHaUF/ZiT2ZEwPyhZJOpH
	 vlGOLnYg8E4HcnINIi9EC4ZVUSyvcN/jXCso59bRf4AG0S0woaE9Dag5174hTK7lT54Bc
	 30oD9/KkMYyVLMOcUq+/SQbFq64rErCsrYjT/PY5lIJih7n1Pb4CIrjUcXgegIsdDO2tk
	 kmi6yE6mNoqc2cLEh70yhEWLSp2FEQxIGe2gmLZ7B8RWLCv1Ol5Cs+ysPhb0F6AVg+iM4
	 Y4uf2kNDS7F4wjpKRoJBLLvxT07ZjVQolWsUCEZrderkC4jMeKEpU5nwFySWNH3EjSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IGERPCK4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E86606A31A;
	Thu, 10 Dec 2026 14:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IGERPCK4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0DB1F00A04;
	Thu, 10 Dec 2026 14:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911922;
	bh=lN1iHEGD1IsKiUr7bgbiJO4o6PuhTf+mvmJ8McoIeb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IGERPCK4BC33MinieAI4DAtpJJt+qsgNPO9OFpshaP35vLCJjQvREW7MqAOkVFzW3
	 QUBiVnkVW8ugHVDuzYLG9WqwzkhVjXAwOUjWS+qHQyjZCsrmIalvOvZ6d90HJaS3OP
	 eiARMUJv+MQ+vOFT6GQ0pD5NTKvxcTxuPrpctEbs=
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
Subject: [PATCH 6.18 130/588] block: bounce user PI when writes may remap reference tags
Date: Thu, 10 Dec 2026 14:33:22 +0100
Message-ID: <20261210134035.415585271@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -291,6 +291,11 @@ int bio_integrity_map_user(struct bio *b
 	copy = iov_iter_alignment(iter) &
 			blk_lim_dma_alignment_and_pad(&q->limits);
 
+	/* Reference-tag remapping must operate on a private copy of user PI. */
+	if (bio_op(bio) == REQ_OP_WRITE &&
+	    (q->limits.integrity.flags & BLK_INTEGRITY_REF_TAG))
+		copy = true;
+
 	if (blk_queue_pci_p2pdma(q))
 		extraction_flags |= ITER_ALLOW_P2PDMA;
 


