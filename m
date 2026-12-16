Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442449;
	b=UmsgMwVtRhkGGxN3N9RgsQTq+Jzvtzwe+EWFq0o4V0LWUp/KpTRCPyfi6SMNq8GAsU2U
	 tsnmtRNnPCwXLZmLdQDk08sC+E1LNAOlD5xJ6MQlucCAEBn76ljTAnyAjS3YnBE/D7Ebx
	 G29BaTVPQS1yvBwq/mNP5G/HZZA6nEDfYH7m4asE0DzwbzXA2OUSzDhYewcGjWJ2KVI8h
	 VKiCl6bMAmy/vmn7luFfw2qcAj0vtqbQVPgkC0lSKUuFDRvcMYl5ir9SWqAB/7jKyl+px
	 GC0L/G5aBKNxnVgnwZkluyOlNHMIu6JmupI8puNfxy4RrA8E4Bm0KjzOqHutgMkMS4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OoWZ7OsMzypR2SNaCs+sgKGl+MytEuxf8VOjSTAUSk0=;
	b=X3x7Ai0monaEVuySJNh8LOHfFtfoBowsq2S2GFko2aXZgsmr0BYFp5gkdHSCid80Pgpa
	 8Q2uSSHULdia/F5o9HA/GnIqt/AzvZKugGUZsI6aRVTHtGpOi3o3ZSkLicsXnBY3XKUw/
	 WwX6UbMewy2+HgJWRmJvUDpsEiVDmOfsNqFz/vhq5lbZwtglbj+eDSaa7/YSk7Bv6jlYm
	 +JLNMffhgm73h6Jipjj9FQ+vfK0Z1uHyZKh+QF3DEczA3sNXbvEMbvAH/PqAS/amNXmNP
	 Os20gC0U1AhHb/K6r9r/VGZsT7zqzHkYHEV4JM6EufJWkuerzjjlx4CZ/EuMDjPRT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aQ+PC22n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C742A606A33E;
	Wed, 16 Dec 2026 17:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aQ+PC22n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20E7A1F0156A;
	Wed, 16 Dec 2026 17:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442449;
	bh=OoWZ7OsMzypR2SNaCs+sgKGl+MytEuxf8VOjSTAUSk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aQ+PC22n+9JHld7QAYYqSsOxq7y6rYvsNaFFMBrhCvC459D/rUvjUfqFupf3a+YBS
	 WDsdtgBFDdnDnMXyQ8iSmfoRLrgkiYWIbV3oVxrv4Atp67kRdY17lrE1F6rTJb0dn8
	 S0kTtmy7qn74979iaDsJNje2mzAEVX7i9aCog2OA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 003/631] nvmet: bound zone append to BIO_MAX_VECS segments
Date: Wed, 16 Dec 2026 15:42:59 +0100
Message-ID: <20261216145253.931890355@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index f25f53c5e6de9..3fe475b5e8f76 100644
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
 	if (data_len >
 	    bdev_max_zone_append_sectors(req->ns->bdev) << SECTOR_SHIFT) {
 		req->error_loc = offsetof(struct nvme_rw_command, length);
-- 
2.53.0



