Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382995;
	b=ZCKPTVxLbhku0NGjyC5+4CirBhdUqnumsSEbKVN6WS9Ku7kBq3WDzZHTHrYGPw8oGrlV
	 mRbJSd8ANgXZltbKPWZ9jfA5H1n1JlLy/ndti18bQS5kzw/7+AJcA87amplMT8xFKCNUy
	 W4kLslW9VNuow8pFeLdxjH5tsMDM6lE3OJIipA0g0nEaZMv1rfspEeyANi8vF+UC+MUc5
	 7IasLABBq0s8kqZ947BGzc6EmnpiIkFDX2V8204utueTxztv75Oj7HDDFzDLaKC4cAIOQ
	 kUmt4PN37SRUxTjnVi8Bb3oxewoxLTyZMwSwCdmIBwx84yF2yckVdmDKIboFkt3Uz1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZTLIUVvnSEQJGBat1sJfp1nmgvrAoDdpImJI3UCqYiw=;
	b=NT1Fcwb46FTogguQcXgeREIEvgpBCLzsGxiBU+uCueEtXZVUHRciRdaLwcOpNG2Dw4TN
	 PATnyAijk2tu5onIL6yIrf996h8xhjVQdIYAgTOhZjlnJkVvAOS7qQ/Z5ero6iCPaibLE
	 s/XAn/QY6Sgh+I8lEYWi+L1uRE8b6J8MjX54UWNoXZ8ma/zk9EkDnwl01kfS/C4sNyC8k
	 TZMFzfTsKEVTsS/pB57xXL/QY1XeGh/zm6BbuXR4cDjdkvrZ+fgXSbW4XboGfwhoU3kcg
	 ORm9YobvJbMwm2PaOXXsFsFhAeuiTsOJuVD9D2fyZeMYpz28QM/oDhi+EGheR4czo1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jw2Dw0bV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F4C606A322;
	Fri,  4 Dec 2026 11:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jw2Dw0bV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB251F000C2;
	Fri,  4 Dec 2026 11:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382995;
	bh=ZTLIUVvnSEQJGBat1sJfp1nmgvrAoDdpImJI3UCqYiw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jw2Dw0bVs/yy1W0DyxOvY0lQzmwCovN9EELR7UGK8CM7fsvRcqxc4YOJ3TMq3ieTf
	 r8plzBYz6/EsEB4guxXVcR2/iIM5OxQ+t0jD/7YmHupkBeAuouOOn7821oaqRHAmI9
	 lXwSwngAaUARZk3Bu3qXTqxw0ww7tkNGsRq3fxF4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Tejas Upadhyay <tejas.upadhyay@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 683/703] drm/xe/xe3p_lpg: flush shrinker bo cachelines manually
Date: Fri,  4 Dec 2026 19:09:42 +0900
Message-ID: <20261204100645.992348925@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tejas Upadhyay <tejas.upadhyay@intel.com>

[ Upstream commit 4e7ebff69aed345f65f590a17b3119c0cb5eadde ]

XA, new pat_index introduced post xe3p_lpg, is memory shared between the
CPU and GPU is treated differently from other GPU memory when the Media
engine is power-gated.

XA is *always* flushed, like at the end-of-submssion (and maybe other
places), just that internally as an optimisation hw doesn't need to make
that a full flush (which will also include XA) when Media is
off/powergated, since it doesn't need to worry about GT caches vs Media
coherency, and only CPU vs GPU coherency, so can make that flush a
targeted XA flush, since stuff tagged with XA now means it's shared with
the CPU. The main implication is that we now need to somehow flush non-XA
before freeing system memory pages, otherwise dirty cachelines could be
flushed after the free (like if Media suddenly turns on and does a full
flush)

V4: Add comments for L2 flush path
V3(Thomas/MattA/MattR): Restrict userptr with non-xa, then no need to
                        flush manually
V2(MattA): Expand commit description

Reviewed-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Link: https://patch.msgid.link/20260305121902.1892593-7-tejas.upadhyay@intel.com
Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
Stable-dep-of: 9de430b6fbbd ("drm/xe: Don't abort the shrinker walk on -EBUSY")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_bo.c     |    7 ++++++-
 drivers/gpu/drm/xe/xe_device.c |   23 +++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_device.h |    1 +
 3 files changed, 30 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -743,7 +743,12 @@ static int xe_bo_trigger_rebind(struct x
 
 		if (!xe_vm_in_fault_mode(vm)) {
 			drm_gpuvm_bo_evict(vm_bo, true);
-			continue;
+			/*
+			 * L2 cache may not be flushed, so ensure that is done in
+			 * xe_vm_invalidate_vma() below
+			 */
+			if (!xe_device_is_l2_flush_optimized(xe))
+				continue;
 		}
 
 		if (!idle) {
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1059,6 +1059,29 @@ static void tdf_request_sync(struct xe_d
 	}
 }
 
+/**
+ * xe_device_is_l2_flush_optimized - if L2 flush is optimized by HW
+ * @xe: The device to check.
+ *
+ * Return: true if the HW device optimizing L2 flush, false otherwise.
+ */
+bool xe_device_is_l2_flush_optimized(struct xe_device *xe)
+{
+	/* XA is *always* flushed, like at the end-of-submssion (and maybe other
+	 * places), just that internally as an optimisation hw doesn't need to make
+	 * that a full flush (which will also include XA) when Media is
+	 * off/powergated, since it doesn't need to worry about GT caches vs Media
+	 * coherency, and only CPU vs GPU coherency, so can make that flush a
+	 * targeted XA flush, since stuff tagged with XA now means it's shared with
+	 * the CPU. The main implication is that we now need to somehow flush non-XA before
+	 * freeing system memory pages, otherwise dirty cachelines could be flushed after the free
+	 * (like if Media suddenly turns on and does a full flush)
+	 */
+	if (GRAPHICS_VER(xe) >= 35 && !IS_DGFX(xe))
+		return true;
+	return false;
+}
+
 void xe_device_l2_flush(struct xe_device *xe)
 {
 	struct xe_gt *gt;
--- a/drivers/gpu/drm/xe/xe_device.h
+++ b/drivers/gpu/drm/xe/xe_device.h
@@ -179,6 +179,7 @@ void xe_device_snapshot_print(struct xe_
 u64 xe_device_canonicalize_addr(struct xe_device *xe, u64 address);
 u64 xe_device_uncanonicalize_addr(struct xe_device *xe, u64 address);
 
+bool xe_device_is_l2_flush_optimized(struct xe_device *xe);
 void xe_device_td_flush(struct xe_device *xe);
 void xe_device_l2_flush(struct xe_device *xe);
 


