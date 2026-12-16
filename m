Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435387;
	b=rWgMslHSyoryHUPH83Z9dbl+QnrD2y+SnC9uqwvPOVWoRWHvS3s5fdFU+EbSG+0Cx2D9
	 7vNnIPSjMMqOijql+ISm3naqlljml3bmUqEK+wI7QawQgG49c87lR3s+fxVD/2lP+wFEZ
	 120UHShQLV5NReBFRh9s3zMQSyZAGSR/bLazUT9dLSwP6v1v6fvNlopaIvVOH7YJ/MZAQ
	 vRG9BdMC/X3mJsTH/8JmjgGKfDf5nqkvCfkHc/GvKEUfb6GHKubpss5shjRgb0Edody11
	 cPkc8Gc0TPJDn9GckQHwFra2BPYu5GfxOV53QaaK4eyd0eiv7R7acAaqdvL578+D7/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nV56Hp2RcSFm243IOZ3IYtEX45Zu8f7u9bgWJPsLpO8=;
	b=P3+QRu3c1+DOh0y8cukDO+CFe0vX/VjZYx4jH0PBwgF41tTjxsOpxPCMX91ww6gtGMed
	 kPB226dogQfUndmtPAKxE6KtdunH2i/BNb2ThVviYUz8vT+OqAgTymDefF2DCNK6J0y4X
	 wruxONx8x4Qth2oSWtnz3OTJEYtd9cdUFuNmnTJ5D+h11alLMMOem28zCmY9b3bW7vRMN
	 kK2p81jZdIYbr5fE2wrh/CWU09CZ7clbrwHe1a1tqd1Gohekgz/GAlQY9+JoIMieJoJn0
	 4MQGsVKlIsAoFfVsVE6fUytc4fqXyCfDzFrN5XfkCj9/Oxzay75FfXZgDEgRzAV5soA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JCjLl9jM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EC8606A31D;
	Wed, 16 Dec 2026 15:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JCjLl9jM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126EA1F01562;
	Wed, 16 Dec 2026 15:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435387;
	bh=nV56Hp2RcSFm243IOZ3IYtEX45Zu8f7u9bgWJPsLpO8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JCjLl9jMzG5ar76tjBRafL6uYwBCBtqvLUxxo2lmhOhqp1dUwDa32wvd7BNQw9oK2
	 ktAF0YdrYaR5XhO96bxqUUWCiSjCAoEpxSs7qkbg2sasoTOcYFy7ZAcUnCf+ojFOVo
	 9vrEccuXh/enrEJkVIPqK3RVoVk+sttMKxI1zfuY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	Rob Clark <rob.clark@oss.qualcomm.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>
Subject: [PATCH 7.3 0682/1124] drm/msm: Check drm_sched_entity_init() return value
Date: Wed, 16 Dec 2026 15:47:03 +0100
Message-ID: <20261216145359.813627610@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

commit 91de241e22f52a3ac44634e68133306444587231 upstream.

Check drm_sched_entity_init() return value since ever since commit
fd177135f0e6 ("drm/sched: Account entity GPU time")
drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
the input parameters.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
Cc: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: freedreno@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v7.2+
Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>
Signed-off-by: Tvrtko Ursulin <tursulin@ursulin.net>
Link: https://lore.kernel.org/r/20261203143807.7404-1-tvrtko.ursulin@igalia.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
index d307cdd17d90..4bcff9ba02cb 100644
--- a/drivers/gpu/drm/msm/msm_submitqueue.c
+++ b/drivers/gpu/drm/msm/msm_submitqueue.c
@@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
 
 		queue->entity = &queue->_vm_bind_entity[0];
 
-		drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_KERNEL,
-				      &sched, 1, NULL);
+		ret = drm_sched_entity_init(queue->entity,
+					    DRM_SCHED_PRIORITY_KERNEL,
+					    &sched, 1, NULL);
+		if (ret) {
+			kfree(queue);
+			return ret;
+		}
 	} else {
 		queue->ring_nr = ring_nr;
 
-- 
2.56.1



