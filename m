Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382198;
	b=UFpJib1RohONL2I2dyD4coWJaTGDOrz3v0Nji+LaEpHNzx6P6NuqN46Wu4bLf/6+6wwE
	 hcMTiSMwfpM9bY6QQSdwSe09+Odh22KdUg0LJS37WGwhC317JS2VgOCQZBh1brJLzbeH0
	 1KdjRHaNEb1/Jj+Q6q896VrS3rKp4uE0bkwidQiykrqhlkRLE/ih0eefioQoxU1OQidhe
	 78Idq/WSlSJTt2nwqCq7229CBvGaXC4eHv1hBM/WXKchfkc0Q1EoOO5j6KFMInAWpe6iO
	 ok0ndnGYDxwUQO3wq6xpzcbExTRrsi+2513b52R/VyncVJoSkhj3dO3+jlDNrCfzjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X30ZH13dXhOpFrExyUXXTNNRTL1AZW9UoreQ21/u85g=;
	b=JeTM5cCnFWP0RM2jJ7fl2PcEMBmE6j09a+1Ofc1DQxImE4KzU9XaiGbNfcGDtj2CUiCU
	 HkZk0qioq1C+upByKMB5YvWSfy+olDqNvFY3kcZP77r5MWKFCGYo0A3zpnoPv+BcCtdzP
	 LuQym7re8FF1VTAqR2FxEMY0Sv5u+DQwPFY8dVlz8YexCOuiim6n6LPHatgzGo7wD5Nf8
	 M9xPZBXrolUnoJs2x0i52Jn6dfl0U0wjrskX9Duj3cOOuJCyqx7alkYVq+ZHEgJE9rDKh
	 DEtU4MxnhYGvqLT4fq3+crntMBycESvYz8nW/MNYWeA0x0msynkGPp0/w0rZpyMeolQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NsLxsSTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519C2606A32C;
	Fri,  4 Dec 2026 11:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NsLxsSTH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC79E1F000CE;
	Fri,  4 Dec 2026 11:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382198;
	bh=X30ZH13dXhOpFrExyUXXTNNRTL1AZW9UoreQ21/u85g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NsLxsSTH4ydR1xMXKZx9fD7W0a1Go2n7mMdDIHLg9BcXt/HRGr16RQa/H6XhMT561
	 LNjoukjCJ7tLNSq1dpOe/ndWDy+CnAg6FQz9Pz+08gAP1qqsk4X/2Xual//eoV81tj
	 Myhb/J1061lPqwENkHfOIUWu8hosbdIbm2Jvc6eY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	Zongyao Bai <zongyao.bai@intel.com>,
	Shuicheng Lin <shuicheng.lin@intel.com>
Subject: [PATCH 6.18 350/703] drm/xe/guc: Treat CT-disabled TLB invalidation as cancelled
Date: Fri,  4 Dec 2026 19:04:09 +0900
Message-ID: <20261204100637.106801233@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Zongyao Bai <zongyao.bai@intel.com>

commit b865310c41f5b68c7de3bec86f205ba8cd284fd1 upstream.

During a GT reset the GuC CT channel goes through two states before it
is enabled again:

  gt_reset_worker()
    xe_uc_stop()              ENABLED  -> STOPPED    send: -ECANCELED
    xe_tlb_inval_reset()
    do_gt_reset()
    do_gt_restart()
      xe_uc_sanitize_reset()  STOPPED  -> DISABLED   send: -ENODEV
      GuC load, CT enable     DISABLED -> ENABLED

xe_tlb_inval_issue() treats -ECANCELED as "undelivered, report done",
but -ENODEV is propagated to the caller. A userptr invalidation from an
MMU notifier (e.g. munmap() on a fault-mode VM) issued in the DISABLED
window thus trips the XE_WARN_ON() in xe_vma_userptr_do_inval() and
taints the kernel:

  Tile0: GT1: GT: reset started
  WARNING: drivers/gpu/drm/xe/xe_userptr.c:133 at xe_vma_userptr_do_inval+0x340/0x4a0 [xe]
  RAX: 00000000ffffffed
   xe_vma_userptr_invalidate_start+0x4b7/0x7c0 [xe]
   __mmu_notifier_invalidate_range_start+0x247/0x370
   unmap_vmas+0x1af/0x1c0
   unmap_region+0x91/0xf0
   ...

The TLB invalidation ops contract is that the backend returns
-ECANCELED when it is mid-reset. The reset invalidates all TLBs, so
there is nothing left to do. Map -ENODEV to -ECANCELED in
send_tlb_inval() so that every GuC TLB invalidation type handles it the
same way, instead of only send_tlb_inval_ggtt_full() as done so far.

The CT is also DISABLED across system suspend and runtime suspend. On
resume from system suspend the GuC is reloaded with all TLBs invalid, so
nothing is lost there either; user space and the MM kernel threads are
frozen by then, so such a request is not expected anyway. A request
issued while runtime suspended violates the PM rules and is still
reported by the "Missing outer runtime PM protection" warning in
xe_tlb_inval_fence_init().

Fixes: db16f9d90c1d ("drm/xe: Split TLB invalidation code in frontend and backend")
Cc: stable@vger.kernel.org # v6.18+
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
Reviewed-by: Shuicheng Lin <shuicheng.lin@intel.com>
Link: https://patch.msgid.link/20261116192220.3872267-2-zongyao.bai@intel.com
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
(cherry picked from commit c17474e39028c7fb5cd6b2fb0f0413d07b1bf232)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_guc_tlb_inval.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
@@ -26,12 +26,22 @@
 static int send_tlb_inval(struct xe_guc *guc, const u32 *action, int len)
 {
 	struct xe_gt *gt = guc_to_gt(guc);
+	int ret;
 
 	xe_gt_assert(gt, action[1]);	/* Seqno */
 
 	xe_gt_stats_incr(gt, XE_GT_STATS_ID_TLB_INVAL, 1);
-	return xe_guc_ct_send(&guc->ct, action, len,
-			      G2H_LEN_DW_TLB_INVALIDATE, 1);
+	ret = xe_guc_ct_send(&guc->ct, action, len, G2H_LEN_DW_TLB_INVALIDATE, 1);
+
+	/*
+	 * A disabled CT can't deliver the request, and the GuC is reloaded
+	 * with all TLBs invalid before the CT is enabled again, so there is
+	 * nothing left to invalidate. Report it as cancelled, like a stopped CT.
+	 */
+	if (ret == -ENODEV)
+		return -ECANCELED;
+
+	return ret;
 }
 
 #define MAKE_INVAL_OP(type)	((type << XE_GUC_TLB_INVAL_TYPE_SHIFT) | \


