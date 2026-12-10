Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913844;
	b=D0yNenWAGIQ2wb8LOUVp7LpbUr4J8FFpqWRN10EV92GvIcFS1eWG+VdpkgeOLTqo9/3S
	 IIsRPEJAzE45rDp3zlSCdcOZ0hilV4IlFqsOOzpvaV9b3gH76+P6SULGONFLji4ZHYBBu
	 rCxK2yqfEDfwb6JSlc9ThRO45wPjp4/MUULXCRl16fQ2dkeSwPiEwBPvABBysEKXUv+Zi
	 +Y5SdqgvO/NcfHfKZ48/yyKFw9yLq9CdoDhrRGuQPrUK/EmkDn6/c6XeOn4nEh3cfXgmQ
	 020hPsKosFmUWfqn6eho1d7qtm5vw95H1hnOdJWd2DITqKt8OtDB8I1bvtY0Os0VYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xNER37oFftRD4pmmcmY4l6Z1hyXH0OzijAHDNUYuWvA=;
	b=1z7rmnqEqBvxM7sYcI7XAvrVx7efYJESbwFvs/KImcLVCosdUmIO9RBlS4yBsMfq655z
	 xxxwrvb+tdqqMwYAHfiOhzOCkhk98gkvmk4tmfbACxJY4dxqrKkwEROg4XCd8QR+mUUxW
	 OZuVovkH40lo6bbn3ZX8cJfdlubk/bqbG72HWpPeBe5O3PJ7YcxhyaGYpfvFU6Y1IlB1j
	 EudMrj0FtqRE4pxVUa+3mFqWoUDwZj/FohzbAsvzflJbN7N5Hw8HqWEYB1pdg9pOMpQki
	 IaE9AWUThyTQUtpTK6/V1cvWGNrn9NlYnEOvmKnyjbVhGOgKrZ7rHrsiuqCRtW60Hiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MDiYEwc4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4C6606A336;
	Thu, 10 Dec 2026 14:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MDiYEwc4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2AD81F0092B;
	Thu, 10 Dec 2026 14:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913844;
	bh=xNER37oFftRD4pmmcmY4l6Z1hyXH0OzijAHDNUYuWvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MDiYEwc4qLYueIOYOGHpAlG2Uu4dHrv3rPEvwGisV6ElXgvCUoCxRdxTAqwqUbRI2
	 mFnLhP7TcXRvVsA4YDPbiezKeDXtB+DW1/WlJNPWOOBsKbMwfrQWhlEPny6W27Zo/B
	 IS2ZEsIDHG+12eEHTXZYsu8Prv9nOXSCe/WD3GZM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 054/592] drm: Simplify drmm_alloc_ordered_workqueue return
Date: Thu, 10 Dec 2026 14:32:05 +0100
Message-ID: <20261210134033.726456386@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Matthew Brost <matthew.brost@intel.com>

[ Upstream commit 86c947b363f003153768d879ee15f8358cbf29c5 ]

Rather than returning ERR_PTR or NULL on failure, replace the NULL
return with ERR_PTR(-ENOMEM). This simplifies error handling at the
caller. While here, add kernel documentation for
drmm_alloc_ordered_workqueue.

Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Link: https://lore.kernel.org/r/20250702232831.3271328-2-matthew.brost@intel.com
[ sashal: Backport omits the vkms_crtc.c hunk because this tree's vkms uses plain alloc_ordered_workqueue() rather than the drmm helper; the drm_managed.h change is identical to upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/drm/drm_managed.h | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/include/drm/drm_managed.h b/include/drm/drm_managed.h
index 53017cc609ac6..72bfac002c062 100644
--- a/include/drm/drm_managed.h
+++ b/include/drm/drm_managed.h
@@ -129,14 +129,25 @@ void __drmm_mutex_release(struct drm_device *dev, void *res);
 
 void __drmm_workqueue_release(struct drm_device *device, void *wq);
 
+/**
+ * drmm_alloc_ordered_workqueue - &drm_device managed alloc_ordered_workqueue()
+ * @dev: DRM device
+ * @fmt: printf format for the name of the workqueue
+ * @flags: WQ_* flags (only WQ_FREEZABLE and WQ_MEM_RECLAIM are meaningful)
+ * @args: args for @fmt
+ *
+ * This is a &drm_device-managed version of alloc_ordered_workqueue(). The
+ * allocated workqueue is automatically destroyed on the final drm_dev_put().
+ *
+ * Returns: workqueue on success, negative ERR_PTR otherwise.
+ */
 #define drmm_alloc_ordered_workqueue(dev, fmt, flags, args...)					\
 	({											\
 		struct workqueue_struct *wq = alloc_ordered_workqueue(fmt, flags, ##args);	\
 		wq ? ({										\
 			int ret = drmm_add_action_or_reset(dev, __drmm_workqueue_release, wq);	\
 			ret ? ERR_PTR(ret) : wq;						\
-		}) :										\
-			wq;									\
+		}) : ERR_PTR(-ENOMEM);								\
 	})
 
 #endif
-- 
2.53.0



