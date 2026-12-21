Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869300;
	b=1aaqjitSPzChS7GuFB8awFDU6ZiCou7VRHOxEiC8hxAI2e2d3z/DSv5wCJyg+36nnGNf
	 Bo3zOLf8zhaK2OFpcvPh6DeEhBYbgekCn8ipuown3lg2XTB1842Box1FTJSCRR4dsKt1d
	 g3wygzeb5C9LuiYOAwMoNRq3zX3TQCwAilxvlLQ+KluD2Ao+eAnCMpVdUO0pybrWxlWsP
	 Xnys0v9M6PSeuqbB+PvRWH/1oazBj2lKWfTlV9+Hmg/xOWtZQvuT+5/io08pMEm8yrb4u
	 PilHh5T2WDG7S3JNyrxYX2YmLqpv3ycafTZ/sB9axfhIiPLEberpyrU+jPAMpWbIF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869300;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vPnxO6dxaHsWx4q4a+xojzxbQ4U3Rwlgkz+GVCiu3sI=;
	b=mNtFnKhIMdTolN27eUWIhamB8vGRWFqIIECM8w3MYHNQWsXWFMDR/bFZbucGwUPzanXA
	 y5cdi8/O63OASdct8BXazGREoUkfPRTbGelZNuRcqbw7a8p6jp16rw2uf44d2J3JAoOuY
	 txvzE94uayzwxGLcc4hOBN97xdDINL2RY4S5M3fAtr55JCGUhIhXIjmS5/EfdCnDHCFtj
	 oZTBMuA5spSmdHaJvXgvGU9QZMNefNDpcIRYAJ/tvGLprVOQWjdWp7T9TxFZZ1m3jmDVE
	 XuisaYcb/pLB8d9rZlm+nCqUNiW9M8cHDvwgi8Y+cQPRykAnCWmKuBrFmYMzc4PMvyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m02kvWTu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A8F606A31A;
	Mon, 21 Dec 2026 16:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m02kvWTu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66A9E1F000D9;
	Mon, 21 Dec 2026 16:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869299;
	bh=vPnxO6dxaHsWx4q4a+xojzxbQ4U3Rwlgkz+GVCiu3sI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m02kvWTudo8hB+g7H5Yi72VzDXnTi7/+6CUdWvCWb/4fIVv3ft/l1Z/VguN3L3FZn
	 K4wfvTKvxmP3UaCtsVZEE5cpPzHPCMCvqV9ndw8A/Nu98RLO20Uwy68PmbtoInt5CI
	 Pwzkd+anDoMSIaWMQeedonFb2LZy1M8Q1OgtDivo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ryan Neph <ryanneph@google.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 341/359] drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB
Date: Mon, 21 Dec 2026 16:54:01 +0100
Message-ID: <20261221155113.942537821@linuxfoundation.org>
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

[ Upstream commit d0147a1e569aabf0a50efd2df05ad276b45ff52a ]

xe_guc_log_snapshot_alloc() allocates GuC log snapshot buffers in
GUC_LOG_CHUNK_SIZE (SZ_2M) chunks. During GPU hang devcoredump capture,
this runs in atomic context (GFP_ATOMIC), where order-9 (2 MiB)
contiguous allocations frequently fail under memory fragmentation
because direct reclaim and compaction cannot run, resulting in lost GuC
logs in devcoredumps.

Reduce GUC_LOG_CHUNK_SIZE to SZ_16K, keeping each chunk buffer and the
snapshot->copy pointer array below PAGE_ALLOC_COSTLY_ORDER (order-3).

Add compile-time assertions ensuring GUC_LOG_CHUNK_SIZE remains large
enough for the 4 KiB GuC log state header read from snapshot->copy[0]
and stays below PAGE_ALLOC_COSTLY_ORDER. Also pass __GFP_RETRY_MAYFAIL
for non-atomic GFP_KERNEL snapshot allocations so diagnostic log
capture avoids invoking the OOM killer under severe memory pressure.

Fixes: d8ce1a977226 ("drm/xe/guc: Use a two stage dump for GuC logs and add more info")
Signed-off-by: Ryan Neph <ryanneph@google.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261215-guc_log_chunk_size-v1-3-5e9ee67f0db0@google.com
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
(cherry picked from commit 484e9abf6add74fcf8612cddc91862e18189ecdb)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_log.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index fe11be61b2c9c..b0d8f6fb5ed55 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -7,6 +7,7 @@
 
 #include <linux/error-injection.h>
 
+#include <linux/mmzone.h>
 #include <linux/string.h>
 #include <linux/utsname.h>
 #include <drm/drm_managed.h>
@@ -23,8 +24,6 @@
 #include "xe_mmio.h"
 #include "xe_module.h"
 
-#define GUC_LOG_CHUNK_SIZE			SZ_2M
-
 /* Magic keys define */
 #define GUC_LFD_DRIVER_KEY_STREAMING		0x8086AAAA474C5346
 #define GUC_LFD_LOG_BUFFER_MARKER_2		0xDEADFEED
@@ -43,6 +42,13 @@
 #define GUC_LOG_BUFFER_STATE_HEADER_LENGTH	4096
 #define GUC_LOG_BUFFER_INIT_CONFIG		3
 
+/* Keep under PAGE_ALLOC_COSTLY_ORDER to improve reliability of guc log capture
+ * under memory fragmentation and near-OOM.
+ */
+#define GUC_LOG_CHUNK_SIZE			SZ_16K
+static_assert(GUC_LOG_CHUNK_SIZE >= GUC_LOG_BUFFER_STATE_HEADER_LENGTH);
+static_assert(GUC_LOG_CHUNK_SIZE < (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER));
+
 struct guc_log_buffer_entry_list {
 	u32 offset;
 	u32 rd_ptr;
@@ -114,11 +120,12 @@ log_to_xe(struct xe_guc_log *log)
 
 static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *log, bool atomic)
 {
+	gfp_t gfp = atomic ? GFP_ATOMIC : (GFP_KERNEL | __GFP_RETRY_MAYFAIL);
 	struct xe_guc_log_snapshot *snapshot;
 	size_t remain;
 	int i;
 
-	snapshot = kzalloc_obj(*snapshot, atomic ? GFP_ATOMIC : GFP_KERNEL);
+	snapshot = kzalloc_obj(*snapshot, gfp);
 	if (!snapshot)
 		return NULL;
 
@@ -131,7 +138,7 @@ static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *
 	snapshot->num_chunks = DIV_ROUND_UP(snapshot->size, GUC_LOG_CHUNK_SIZE);
 
 	snapshot->copy = kzalloc_objs(*snapshot->copy, snapshot->num_chunks,
-				      atomic ? GFP_ATOMIC : GFP_KERNEL);
+				      gfp);
 	if (!snapshot->copy)
 		goto fail_snap;
 
@@ -139,7 +146,7 @@ static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *
 	for (i = 0; i < snapshot->num_chunks; i++) {
 		size_t size = min(GUC_LOG_CHUNK_SIZE, remain);
 
-		snapshot->copy[i] = kmalloc(size, atomic ? GFP_ATOMIC : GFP_KERNEL);
+		snapshot->copy[i] = kmalloc(size, gfp);
 		if (!snapshot->copy[i])
 			goto fail_copy;
 		remain -= size;
-- 
2.53.0



