Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381703;
	b=QwFTVdDK0FTMbUaqKj2Mdzb3jDPUPt8fKPGJ0dVo8QS9IbT2OLFJA7//ND5Pa4CqnNtY
	 i1MM8xjAnxnLipqRupYznPwHJ9dJtHQtfUVbX67DHDZnEMY+fUb+ygHfuINIjHQUARFJQ
	 vLeJVsbSvKZKGs36zCJxzwzKEjaEp2Dc0VnpAvivYrAg+b+/rNJEpx7VHb1QxMlpKyvPw
	 DZsMC5MvJ8x4wzgL7uy1csqvvYXw/YJMEUnNb+RWqtTPyXG+QRPEzbl7bhV0hCP5axUcT
	 u/8+UeyAdrdkca9CnoLrXXA2BJ2XKmmRMUZr7FtDnqjzr9kqDQck3JSD8ddFr2qQ2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xdp0X5Mu09Uw7AK6pgcfYTfzA6GbYsd5MkNG51zpdyw=;
	b=n5Q3eQ1y74oK8pcczz91Cjb+/o2MqXik/atZ61Uvtigc1hLcflWtNqrQ/uEHAmmJJyEf
	 TfLZ8jpg2dZSJw91GBwpQTtmzmrK4pinuwwUn7gA609DI/Ok10ME4QWk6ppZlUwdXu3de
	 oJgtOEfrrH9y+04ARmS5TWlysVi6QAKVxwajWC06SHwHXjRqbL2/cO/EHbRpx75qZM8aK
	 GZeAMMhJcMZ03ZxXyJl+r+00fK2CCPHFgxDh2vRKzTeSpc9VgmsC9hINv0usxs1jN9L2a
	 G8rzS6Gkn+zUJ9AarmJX4cy87AdyW0hgkdBGwfp7EyIjtprlBASpTiWZY9GeogzJbHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qYlnpbi1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C823B606A322;
	Fri,  4 Dec 2026 10:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qYlnpbi1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4129C1F000C2;
	Fri,  4 Dec 2026 10:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381703;
	bh=Xdp0X5Mu09Uw7AK6pgcfYTfzA6GbYsd5MkNG51zpdyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qYlnpbi1lZRFVm+h0mCC+A9wiTIvx3sflSIn7MRtIJOS4x3tXkQvvLIienTI52Vlm
	 YE9H9iv1I8k3GpPs0sp3Uu9RtLI704jPbgj6lXFNwmltmmLuA5yIT4r8krNCFAdT4N
	 NrIH8BzZCPFbquF+wIBeDeiongLKuD5ZRVmBvPOE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bart Van Assche <bvanassche@acm.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 136/703] drm/msm: Fix a lock leak in msm_ioctl_gem_info_set_metadata()
Date: Fri,  4 Dec 2026 19:00:35 +0900
Message-ID: <20261204100631.484777719@linuxfoundation.org>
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

From: Bart Van Assche <bvanassche@acm.org>

[ Upstream commit 1e59855738454b14021b64115f0090eafc7526ae ]

If krealloc() fails, msm_ioctl_gem_info_set_metadata() returns without
unlocking the GEM object. Fix this by jumping to a new label that
unlocks the GEM object before the buffer is freed. This bug has been
detected by the Clang thread-safety analyzer.

Fixes: 1c8c354098ea ("drm/msm: Add error handling for krealloc in metadata setup")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Patchwork: https://patchwork.freedesktop.org/patch/763272/
Message-ID: <9671164f87138a0caf5c69b66129bbd6faf932f8.1793044688.git.bvanassche@acm.org>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/msm_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 8094e5e7e9a54..2eb5a8520e0eb 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -493,13 +493,14 @@ static int msm_ioctl_gem_info_set_metadata(struct drm_gem_object *obj,
 		krealloc(msm_obj->metadata, metadata_size, GFP_KERNEL);
 	if (!new_metadata) {
 		ret = -ENOMEM;
-		goto out;
+		goto unlock;
 	}
 
 	msm_obj->metadata = new_metadata;
 	msm_obj->metadata_size = metadata_size;
 	memcpy(msm_obj->metadata, buf, metadata_size);
 
+unlock:
 	msm_gem_unlock(obj);
 
 out:
-- 
2.53.0



