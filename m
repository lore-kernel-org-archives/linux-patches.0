Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379970;
	b=JEefBXC+/bsXe4u3JYP6OV9vPl9vhKYuO3jBwqyePhLSOhcbo/tXiBI0uL8ldrScSRap
	 DKkfDuCSP99VIwaVoKHMuQxMq1mSC14WuCHWc9pyBrvgBazIVdV+I1ZFUboQmXHMioU1v
	 aexXEqfQLZ3kUn3avTMueUb5WbBUBxUHUTLnlhdOWp2LcJdZQ5XG2JLjax8NixKWGfmT+
	 5i8zkewcCae2sdBz6ujg6ZKWUZuqqo/FPgrwWoyrYfaInK+QkIbmcKu3ZxPgecEP9Hhrg
	 XYlA3ULBUXZmb8ZJqMDw9e3btUyX4Z0rYE8ARkYNciWVLV/k2mt4AbaFJiGBxbOmigg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I/bqYR9YsFWAZ9A2yy6puwrR7XDHjsBt380oAmMpBlA=;
	b=0CuqogmvRNqFApxRmkhJBxHuJXHVUlNmN9tovWkJvMeYxMCsKvJ3c1Al7NyVmC4SnN0a
	 Re0bwU9TAw9J20UKqIEtj4nVlYpo6us11Ys9DmIbvunMUsZUZsPbswp6z8UiwT495ldtW
	 fL9t2csVUePVVtsVzZbHZmFpVGUqP/pdVL056YROriD3TtMzK5PMElYD35iAVx9hWDLWe
	 yYTuQC95rp3buxbVEoj0mFHUGpJqogXMCqSJH3OusZtPOchuLTVdRLIGp2G07QOeCIKpS
	 iv8/qTmtUPmdSeai3EGi6VpSMOf7AiN0zuq/kbutqvlP5Hb9qsjdu0jKulAa7COcFJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hIQcxTlo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3649B606A322;
	Fri,  4 Dec 2026 10:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hIQcxTlo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A506B1F000CE;
	Fri,  4 Dec 2026 10:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379970;
	bh=I/bqYR9YsFWAZ9A2yy6puwrR7XDHjsBt380oAmMpBlA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hIQcxTlorWLz+rZF9T4nQIvG70u5HDpuu1HiYbZGqeeknVGyOY4jdr/4kwHfWnOrh
	 dFVPJnfZl5mjvuxkh6iKuhSOv/dkyiU/X+T/bdy0C9SOUsAfydwXI0rppoGjkep4f4
	 S7QHYHsB0Xu/L51p6zupqflZ/mIPaPOtVIrFrcMo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 073/742] drm/msm/gem: Disallow nr_bos for VM_BIND contexts
Date: Fri,  4 Dec 2026 18:58:57 +0900
Message-ID: <20261204100637.022339736@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Rob Clark <robin.clark@oss.qualcomm.com>

[ Upstream commit b3b44f7508c7f01273ba773595b7787883ceb4e0 ]

If using VM_BIND, it is invalid to attach BOs to a GEM_SUBMIT ioctl.
Only the VM_BIND ioctl should be used for binding objects.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/765330/
Message-ID: <20261102172001.508440-3-robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/msm_gem_submit.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_submit.c b/drivers/gpu/drm/msm/msm_gem_submit.c
index 5862db05297a7..c03410c568a5a 100644
--- a/drivers/gpu/drm/msm/msm_gem_submit.c
+++ b/drivers/gpu/drm/msm/msm_gem_submit.c
@@ -272,7 +272,7 @@ static int submit_lock_objects_vmbind(struct msm_gem_submit *submit)
 	struct drm_exec *exec = &submit->exec;
 	int ret = 0;
 
-	drm_exec_init(&submit->exec, flags, submit->nr_bos);
+	drm_exec_init(&submit->exec, flags, 0);
 	submit->has_exec = true;
 
 	drm_exec_until_all_locked (&submit->exec) {
@@ -589,6 +589,9 @@ int msm_ioctl_gem_submit(struct drm_device *dev, void *data,
 			return -EINVAL;
 	}
 
+	if (msm_context_is_vmbind(ctx) && args->nr_bos)
+		return UERR(EINVAL, dev, "invalid nr_bos, must be zero for VM_BIND contexts");
+
 	queue = msm_submitqueue_get(ctx, args->queueid);
 	if (!queue)
 		return -ENOENT;
-- 
2.53.0



