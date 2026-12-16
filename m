Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444183;
	b=kZDrJ1LIXyPMezfSmHh9qe3cP5ThZooKgp5tCbdW3exnfjQazoENWI8iYkF7DBUrz40V
	 rdTooYs3SNwbgrOfSBXpE/8R9wzR2RRU2B7AidtlV/gHw6CTwmwIfaWWcan9nkrdzucJk
	 FTjHwy4w1ZZ+/PTYiPpGgiryuddK3M4oUp5NFUkbmG+XTDTX/Ktp5XDtPtxBAq5XGdogJ
	 8K6/MPlUzsXipUEmJDjTI97c5DABWT94EUuH/pWNF53SyjTNqw/R/YGX1BvemXPgdsj9Z
	 b+vF1HvZIolKpgDKWfK/c4soPsAEfJThDJlHdDHqLXkc38WIrHBNfbzw0YSnAmgpR+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3cNUpVHYS311Qu4yjB0mta923Fkc6OOWAwLPAvdEhvw=;
	b=WMIH49Qwowih0TQRBBqcmowHR2uSKZH6AP+n4cHFSzNUbCrSn5kVx5V4cC/M/o6DR3ID
	 8DUGh4bFz1v6DLOw5COCwiATyoRMNv3BNFqY7zWKh0L2CyEZzPwQozWv9q/7+onskiAkz
	 vTF5mru99rVSQgeCJzrsY66pzBzuC6gHo1fBghVNaDGmRKrZarjkaYq06gVODNN3jGB5h
	 ZSnSe8vGmSxxStyVBiAmURLojCPZAHzS84MOeDbbXH9nXrOXmMGxvTpx8ykZ6cGFUD9nj
	 t+WWH5U9CRRZmTnK1kTGA9/X4tqz47T9H3VUA9p5H+CSW4QWIPz3MzNSaFkDzNtbNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FEuXVptr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D647B606A324;
	Wed, 16 Dec 2026 18:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FEuXVptr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 333491F00936;
	Wed, 16 Dec 2026 18:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444183;
	bh=3cNUpVHYS311Qu4yjB0mta923Fkc6OOWAwLPAvdEhvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FEuXVptr7hjWi8NtUPkJWRz1ukg1QAa6H0urnNCcByQO1EabXhy4/KYjeHEPCTugf
	 Agv+k01wpf/kNX0rhtT1sb7CZAL5AhSyiAbO65mExcLo8rmDVF8KC2+2WTMx8wbf6h
	 TDiO6Qd2qCUDnZab98bWruIaGaJ+nFab2Okypj0c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 005/540] nvmet: bound zone append to BIO_MAX_VECS segments
Date: Wed, 16 Dec 2026 15:44:22 +0100
Message-ID: <20261216145246.359957448@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Placed the segment-count check immediately after transfer-length validation because bio_add_zone_append_page() already enforces the byte limit. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/zns.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
index 0dad8102d45a8..51faff45ded50 100644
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
 
@@ -567,6 +572,12 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
 	if (!nvmet_check_transfer_len(req, nvmet_rw_data_len(req)))
 		return;
 
+	if (req->sg_cnt > BIO_MAX_VECS) {
+		req->error_loc = offsetof(struct nvme_rw_command, length);
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+		goto out;
+	}
+
 	if (!req->sg_cnt) {
 		nvmet_req_complete(req, 0);
 		return;
-- 
2.53.0



