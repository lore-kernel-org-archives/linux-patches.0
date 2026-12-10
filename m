Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911783;
	b=B2ypMx4Dt9ax8kwAvYurbiTGn+twtnxhSYKNPc6qFJ4no180uc+SogX4X5Xcd+IqJ1Qh
	 2MWeK88B2+99k78akVzMeAWYlvjmhhhhdJSIXPZZroZXBS9BitSk3jnt2AwF8JIFKKEzS
	 ZVfXVsfoPpjHUJOonAN9uksdZ57W0Q5cBo8+rwooN8Q0E/NU2QpAmgLwODBmziDboHB58
	 lNMWGxwyEMUkH+4sMPj5zh+8EjAiYb8EdAoXuR5Am+6Kde+nzSCXBP7QSfsSPoDGCCJET
	 QI777b7NhwgXV/uPoX2CJgOfQ9v9bZDuoooePgAcZRU05e+OS18S/jE4O7kCZ2+smoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911783;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FH0yaBdc4UySKyVmmBuDLHWLSy6nyiBWkLxcX4xWfhM=;
	b=SPCTAq8Cq/Ezx97sDlhoIJvrgNINTj5fq8DVFOnG4fVPTsGdAsxElfL9oxWWUWQgE55O
	 4+u3XjObP0mfsLcXz9mU/VFcBMjfAfhx2A7HaEKT/y880ljwiirESl9PnGgHUpdwzT+t5
	 Sovff/1zvJ5rxCsqBltgZPD8E/VkPr1lVgJpHM2qUtNjGTqvF2PHXHaSBy2NviYgzlqOf
	 QUVCaMAF/b3/fMATYS1MYuhGM+Z/pjXnIusFV49SUBfwnIUWX989jC3GYU2QskpCr/0D5
	 XXeIrGPrtHdZ7HFsbLLLQMnWV+uM2XUr6o2S3oDpTUB/Xy23TqdBqxlkFav5WQcI2yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nrOrmrk6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0790C606A31A;
	Thu, 10 Dec 2026 14:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nrOrmrk6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CD0F1F0092B;
	Thu, 10 Dec 2026 14:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911782;
	bh=FH0yaBdc4UySKyVmmBuDLHWLSy6nyiBWkLxcX4xWfhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nrOrmrk6tlPLNZBFATSvT7+IxbxsnNW11SHmoq8UZchHXuECXWmtYY5qWoNDvMi+p
	 ogUn9K8TpkCsXXLyhaS3gvkB2LFiloUn+cHalmfmjvbAl/5A/eV5x9JwPWyDFgmkwa
	 BCdC+rxjz7pYP15i/thwSiwhWHG4HdreoZlPY828=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 081/588] nvmet: bound zone append to BIO_MAX_VECS segments
Date: Thu, 10 Dec 2026 14:32:33 +0100
Message-ID: <20261210134034.169706436@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit 7c1b4ba4988fb8c2f28a8d3ddc92686f25c24225 upstream.

nvmet_bdev_execute_zone_append() builds a single bio with req->sg_cnt
entries. A fabric host can submit a zone append whose data length
exceeds BIO_MAX_VECS pages, and bio_alloc() then hits the BUG() in
biovec_slab(), killing the target. Unlike the read/write path, zone
append cannot be split into multiple bios.

The ZASL advertised to the host is derived from the backend device
limit without accounting for this, so even a host that respects the
advertised limit can trigger the BUG.

Cap the advertised ZASL at BIO_MAX_VECS pages, mirroring the passthru
mdts cap, and reject commands with more segments than a single bio
can hold with Invalid Field.

Fixes: aaf2e048af27 ("nvmet: add ZBD over ZNS backend support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/zns.c |   13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -34,7 +34,12 @@ static int validate_conv_zones_cb(struct
 
 bool nvmet_bdev_zns_enable(struct nvmet_ns *ns)
 {
-	u8 zasl = nvmet_zasl(bdev_max_zone_append_sectors(ns->bdev));
+	/*
+	 * Zone append is submitted as a single bio, so limit the ZASL
+	 * based on BIO_MAX_VECS as well.
+	 */
+	u8 zasl = nvmet_zasl(min_t(u32, bdev_max_zone_append_sectors(ns->bdev),
+				   BIO_MAX_VECS << PAGE_SECTORS_SHIFT));
 	struct gendisk *bd_disk = ns->bdev->bd_disk;
 	int ret;
 
@@ -562,6 +567,12 @@ void nvmet_bdev_execute_zone_append(stru
 	if (!nvmet_check_transfer_len(req, nvmet_rw_data_len(req)))
 		return;
 
+	if (req->sg_cnt > BIO_MAX_VECS) {
+		req->error_loc = offsetof(struct nvme_rw_command, length);
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+		goto out;
+	}
+
 	if (data_len >
 	    bdev_max_zone_append_sectors(req->ns->bdev) << SECTOR_SHIFT) {
 		req->error_loc = offsetof(struct nvme_rw_command, length);


