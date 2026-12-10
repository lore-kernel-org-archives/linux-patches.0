Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913830;
	b=QI3k0kP4TfvDoTkjrQN01BAQyy1czkPfX8UKev0rSZHpGMyXlPS+O7O1wj2T8XafhR1/
	 ngwocWw8+Vo2Hvhy1wun1GJEPkOm4nqSLjNFpPdbGSFGOg051Du6JQSfbbIJb0oCgyH7a
	 L14UJH0qXk59SlvqpAfBCfi+qe1s6wiAWBBrq8FgsRGUAZ9jnRIhNwfISHUAjbiRfGz30
	 ey9Ztk0RRv94T177nbh4Qnhg/GXdPyqglKVn8Od56WUptOTqVQE3pxjl9rwA4tYNu0coT
	 HQMtuLw5Y+XhMiTXKiHVynlMZfousBQfaewV9yrBAZmjWff1Sul2z2rJa3G7TAaiZiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nPxFyk6PtME530eolUWJLcmADZvMRXteS5g2d21YtUc=;
	b=4/nTtEHVa//qB+ZYRxJczpwhQzFAMTICz5SV0nuW2TrXcU6PrWjQ+4ssPoayef3e+7vj
	 sft3vVrS9pUNLcbVIwMyWWqHucCRlpv/c64+ozj1ZIsIBkkUEnF3uiI87GxKvbhw6p7ba
	 XHe0riQLTwVRYyeVzK68zJn2XTTYOfsPYOuMJ/Ye1Iz2GbEc8cY4nz/hnG8+6JqB04cpS
	 R+EMzMLSyKePEEONOnRRs0T1WeVloK80fcVrx3vNX3lr+t0wkvCZZaKref8SkB5YA8qfk
	 jZVcHVoQz7EYUErTPVs1ebQY3AMUhwZuWtt6ZKVzzmNXmF9gPZ+7cxRKb9TnP7NNgpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W9aBgMDd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866CC606A32E;
	Thu, 10 Dec 2026 14:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W9aBgMDd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBE011F00936;
	Thu, 10 Dec 2026 14:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913830;
	bh=nPxFyk6PtME530eolUWJLcmADZvMRXteS5g2d21YtUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W9aBgMDdeNZN51Rh1chOacm83q0wBeUALbzO3FxHv1ie05KSjSu+KsDTNhqkZmjHC
	 y/n19NhKbCeeBmuA6eWzl9ErKLkKDY2FghFzzhf8q/k/ucmXm7CvLgTXzOsqL1ns2Q
	 mL2ojfzk/sjOXPNRx7v6PLGOUqeRxiFahWGhVzeQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Melissa Wen <mwen@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 050/592] drm/vc4: Use DMA Resv to implement VC4 wait BO IOCTL
Date: Thu, 10 Dec 2026 14:32:01 +0100
Message-ID: <20261210134033.618686290@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maíra Canal <mcanal@igalia.com>

[ Upstream commit 21bd85f82ec20ddfc65ae999f49356c86fb68a8d ]

Since the BOs used by VC4 have DMA Reservation Objects attached to
them, waiting for seqnos to check BO availability is unnecessary.
Instead, `drm_gem_dma_resv_wait()` can be used.

Signed-off-by: Maíra Canal <mcanal@igalia.com>
Reviewed-by: Melissa Wen <mwen@igalia.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20241220134204.634577-3-mcanal@igalia.com
Stable-dep-of: 43b85636ea0d ("drm/vc4: Drop BO usecnt before releasing the old FB")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_gem.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_gem.c b/drivers/gpu/drm/vc4/vc4_gem.c
index 663426844d16e..c2977adfbbc03 100644
--- a/drivers/gpu/drm/vc4/vc4_gem.c
+++ b/drivers/gpu/drm/vc4/vc4_gem.c
@@ -1112,8 +1112,10 @@ vc4_wait_bo_ioctl(struct drm_device *dev, void *data,
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
 	int ret;
 	struct drm_vc4_wait_bo *args = data;
-	struct drm_gem_object *gem_obj;
-	struct vc4_bo *bo;
+	unsigned long timeout_jiffies =
+		usecs_to_jiffies(div_u64(args->timeout_ns, 1000));
+	ktime_t start = ktime_get();
+	u64 delta_ns;
 
 	if (WARN_ON_ONCE(vc4->gen > VC4_GEN_4))
 		return -ENODEV;
@@ -1121,17 +1123,18 @@ vc4_wait_bo_ioctl(struct drm_device *dev, void *data,
 	if (args->pad != 0)
 		return -EINVAL;
 
-	gem_obj = drm_gem_object_lookup(file_priv, args->handle);
-	if (!gem_obj) {
-		DRM_DEBUG("Failed to look up GEM BO %d\n", args->handle);
-		return -EINVAL;
-	}
-	bo = to_vc4_bo(gem_obj);
+	ret = drm_gem_dma_resv_wait(file_priv, args->handle,
+				    true, timeout_jiffies);
 
-	ret = vc4_wait_for_seqno_ioctl_helper(dev, bo->seqno,
-					      &args->timeout_ns);
+	/* Decrement the user's timeout, in case we got interrupted
+	 * such that the ioctl will be restarted.
+	 */
+	delta_ns = ktime_to_ns(ktime_sub(ktime_get(), start));
+	if (delta_ns < args->timeout_ns)
+		args->timeout_ns -= delta_ns;
+	else
+		args->timeout_ns = 0;
 
-	drm_gem_object_put(gem_obj);
 	return ret;
 }
 
-- 
2.53.0



