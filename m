Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869297;
	b=H7++bCroVaMDnt8WolnoZ2EbdZUKAIVx08fSzJoYtjwwNDFcIN+2gORWJhG9R+p39+sD
	 MS4Bjxi8vv865IhePkh1vsBOsN9m5lHmLLzXOU4DJfrVxDhGq0jRNUuuJjMvWaoVRVRo/
	 T72r+BJjdqXV5rnBRNZ7y4Auw3tY4VUnCdIBbeG0R1tdOKdviagoaGMa1h9Zni0B5xMRK
	 cJogEq6YeYIa2JZH4sxB3HDyhUVFEFVVTNoGx7UGu+2UQjQssi/40jz/cWBEu5z6aOnK2
	 KI8pxBc3Oc3i6IE5jBGEdWEsg+mymJCSsql1tTVLGawV0yNk/Hpg5Ous3NBumVegd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fL4AVHn5NCilXMpARbTmksclP4KvP6SbIcMti01ASYA=;
	b=WmXfuiVPXGUAclFqlwV4Ln2yGRMCG3rWZCnsAko7CXg7X7d9pKKjIEsvgV/VLpneqkv+
	 V3cd9lvPJE6lV3J9H+HzlOdiUniaYmmPnfyd5tNO6nuTSfBKvxljZohXO+2vimyc994KA
	 aWl4m34T2F2y/f0gwJ3pbkYs37M55/mrUXFKG5IcY+yyVyNHLFCByy1gDfkD4/40LDf+l
	 AbCDPVhhW3zpgePoeSTbuqHWc1cR8jPNHiIJWkagDRL/kaNm4oElDlUIkzLZZ0ZVeYTf3
	 f/VVrAYgAjEyMHAuENoUyxdStBnMbZYOJadGfl3c2wk+qvCLsY588nFT/Kp1WYTptBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=afv2wjYa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88605606A31A;
	Mon, 21 Dec 2026 16:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=afv2wjYa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8031F000D9;
	Mon, 21 Dec 2026 16:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869297;
	bh=fL4AVHn5NCilXMpARbTmksclP4KvP6SbIcMti01ASYA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=afv2wjYabl8ZFm719yrl3futHyfCJnkCb58F52Rst9BVwfpBbmD1NgDxzFYNdFq6L
	 4cRl6chHm+1fB8vtCCXmD8xlNr1PkK0TMnmRlNDlvB/n7Mm2g0E1z/RgfnHgU3pInj
	 w7quMEcMvgAORq4524wnbGrFNz1vhd3gi8x9T6VU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ryan Neph <ryanneph@google.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 340/359] drm/xe/guc: Fix chunk boundary overrun in crash dump check
Date: Mon, 21 Dec 2026 16:54:00 +0100
Message-ID: <20261221155113.919475225@linuxfoundation.org>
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

From: Ryan Neph <ryanneph@google.com>

[ Upstream commit 49b0fcd994ead6795883be7839128eae3fe39913 ]

xe_guc_log_snapshot_alloc() splits the GuC log snapshot into separate
GUC_LOG_CHUNK_SIZE allocations stored in snapshot->copy[]. While
xe_guc_log_print_chunks() walks ranges across chunk boundaries, the
all-zero check in xe_guc_log_add_crash_dump() starts at
snapshot->copy[chunk_id] + chunk_from and reads entry->buf_size bytes
linearly without advancing to subsequent chunks, causing out-of-bounds
buffer reads.

With GUC_LOG_CHUNK_SIZE set to SZ_2M, the current GuC log layouts
happened to keep the crash dump section within a single chunk, hiding
the bug. However, if the crash dump section crosses a chunk boundary
(for example when using the smaller SZ_16K chunk size), an all-zero
crash dump reads past the end of snapshot->copy[chunk_id].

Walk [offset, offset + buf_size) chunk by chunk using memchr_inv(),
matching the chunking logic in xe_guc_log_print_chunks().

Fixes: 09fb6bccef82 ("drm/xe/guc: Only add GuC crash dump if available")
Signed-off-by: Ryan Neph <ryanneph@google.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Link: https://patch.msgid.link/20261215-guc_log_chunk_size-v1-1-5e9ee67f0db0@google.com
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
(cherry picked from commit 61c712f17b0870dc0b77068f6137136c5e3c8559)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_log.c | 66 ++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index d713c7de846b0..fe11be61b2c9c 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -7,6 +7,7 @@
 
 #include <linux/error-injection.h>
 
+#include <linux/string.h>
 #include <linux/utsname.h>
 #include <drm/drm_managed.h>
 
@@ -499,47 +500,54 @@ xe_guc_log_add_log_event(struct drm_printer *p, struct xe_guc_log_snapshot *snap
 	return size;
 }
 
+static bool
+xe_guc_log_has_nonzero(struct xe_guc_log_snapshot *snapshot, size_t offset,
+		       size_t buf_size)
+{
+	size_t chunk_from = offset % GUC_LOG_CHUNK_SIZE;
+	u32 chunk_id = offset / GUC_LOG_CHUNK_SIZE;
+	size_t remain = buf_size;
+
+	while (remain) {
+		size_t len = min(GUC_LOG_CHUNK_SIZE - chunk_from, remain);
+
+		if (memchr_inv(snapshot->copy[chunk_id] + chunk_from, 0, len))
+			return true;
+
+		remain -= len;
+		chunk_id++;
+		chunk_from = 0;
+	}
+
+	return false;
+}
+
 static int
 xe_guc_log_add_crash_dump(struct drm_printer *p, struct xe_guc_log_snapshot *snapshot,
 			  struct guc_lic_save *config)
 {
 	struct guc_log_buffer_entry_list *entry;
-	int chunk_from, chunk_id;
-	int from, to, i;
-	size_t size = 0;
-	u32 *buf32;
+	struct guc_lfd_data lfd;
+	size_t size;
 
 	entry = &config->entry[GUC_LOG_TYPE_CRASH_DUMP];
 
-	/* Skip zero sized crash dump */
-	if (!entry->buf_size)
+	/* Skip zero sized or all-zero crash dump */
+	if (!entry->buf_size ||
+	    !xe_guc_log_has_nonzero(snapshot, entry->offset, entry->buf_size))
 		return 0;
 
-	/* Check if crash dump section are all zero */
-	from = entry->offset;
-	to = entry->offset + entry->buf_size;
-	chunk_from = from % GUC_LOG_CHUNK_SIZE;
-	chunk_id = from / GUC_LOG_CHUNK_SIZE;
-	buf32 = snapshot->copy[chunk_id] + chunk_from;
-
-	for (i = 0; i < entry->buf_size / sizeof(u32); i++)
-		if (buf32[i])
-			break;
-
-	/* Buffer has non-zero data? */
-	if (i < entry->buf_size / sizeof(u32)) {
-		struct guc_lfd_data lfd;
+	size = xe_guc_log_add_lfd_header(&lfd);
+	lfd.header |= FIELD_PREP(GUC_LFD_DATA_HEADER_MASK_TYPE, GUC_LFD_TYPE_FW_CRASH_DUMP);
+	/* Calculate data length */
+	lfd.data_count = DIV_ROUND_UP(entry->buf_size, sizeof(u32));
+	/* Output GUC_LFD_TYPE_FW_CRASH_DUMP header */
+	lfd_output_binary(p, (char *)&lfd, size);
 
-		size = xe_guc_log_add_lfd_header(&lfd);
-		lfd.header |= FIELD_PREP(GUC_LFD_DATA_HEADER_MASK_TYPE, GUC_LFD_TYPE_FW_CRASH_DUMP);
-		/* Calculate data length */
-		lfd.data_count = DIV_ROUND_UP(entry->buf_size, sizeof(u32));
-		/* Output GUC_LFD_TYPE_FW_CRASH_DUMP header */
-		lfd_output_binary(p, (char *)&lfd, size);
+	/* rd/wr ptr is not used for crash dump */
+	xe_guc_log_print_chunks(p, snapshot, entry->offset,
+				entry->offset + entry->buf_size);
 
-		/* rd/wr ptr is not used for crash dump */
-		xe_guc_log_print_chunks(p, snapshot, from, to);
-	}
 	return size;
 }
 
-- 
2.53.0



