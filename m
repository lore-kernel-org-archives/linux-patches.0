Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432856;
	b=4rcrkfvHKvfq052AKtg9ESXT9QgZ1xxrnMmopVTh8QV9Dw9pMsbD+PPCdnPX3MZVhz7Q
	 RhD3dqqhMloyH9OXvisAwc0EG3axGuR2vQrhhjQBgkbChkeADNALidDwJE+CR5t9D82Yf
	 85CBgC0+ICPTybG059oqNqiJBFC45JqIrdT+/29ve9laAss73zLXyTL5St2RCar86RDsX
	 o6i+zFeFq8TFSrfMS6vDfsM4hPaa+QViaL4YkwDJAr2Eo8N5EO+Vzzavd08ghy+ktrRaU
	 guSccqJph5koKvgK/waFx1Cn3sXwynstYw4htqctbnzNvuWu2O6+67kKxZHFEOEY2HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TFfvvRhzMdl1NDcnmbQvtulLuCJF9JfehJIc8Utx0cg=;
	b=f65M2K2y0Jk1OXdPwEHm9Qhrd0iEwyokTK6ry1WKeH93v1UNP8HjCg72JH/S9z1CO5oe
	 vTja3ZySYsmd6/PK5z/lfV6TpbDuo++3ZiJbTJKHFktWwK83m+v10J/xLrBJB8Ln3HBlv
	 Xm9HdeaA+CJYpdYeh3ZPqH15JP9YoY+wffcdoK6qJyIjwVvEX/5244JSGiSAF7bwF7CX0
	 wT52KhKUoys6LmqIYo428e9r89i5q8xV2NNwwAhr8pmlzlGeHsisYYKHNt955uUu9OUg3
	 2kwaf9xmS8+nS8t+WL6fnA3poUwWEEnxtYknf9HhWGYKTFWuqEn3vFYJ5pzYxtx0DtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J1KLB+ln;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D2B606A68C;
	Wed, 16 Dec 2026 14:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J1KLB+ln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EFC11F0156A;
	Wed, 16 Dec 2026 14:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432855;
	bh=TFfvvRhzMdl1NDcnmbQvtulLuCJF9JfehJIc8Utx0cg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J1KLB+lnHAsgz0EkLXBCxFoVM6tq0EhgMHZMQkNGzKpCCdBvc8EDLIWTvERSgEvRD
	 jIvu4fqOfuYE+WOTTM/Sdd5GcyXWDv4qd9zmtj7YK7aOynjJ7hBt1m9QtHJcBk/OsZ
	 6xJkdejkBMvmn/7TX/5KUIlwLrlskgk9YDkWMfFA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 002/747] nvmet: bound zone append to BIO_MAX_VECS segments
Date: Wed, 16 Dec 2026 15:41:12 +0100
Message-ID: <20261216145305.583353304@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

[ Upstream commit 7c1b4ba4988fb8c2f28a8d3ddc92686f25c24225 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/zns.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
index 90eb3337c9c4a..079cf6dc8cb70 100644
--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -34,7 +34,12 @@ static int validate_conv_zones_cb(struct blk_zone *z,
 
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
 
@@ -562,6 +567,12 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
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
-- 
2.53.0



