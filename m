Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379979;
	b=CRb9xBxLBtVgp2EEr8HDh2EmxK1fbREirNgDhJKLY2Bzy4QxfNderTRH5Ee/ozFpfpeU
	 7PBAVdYN795uMjrcZBj23yvynL/8FPh90edzjT6PWQSmycZx5PsPVKdvzUQr/an2LgiNM
	 7wyOrOoAk/2tXx5EQWodzL9hCmlluVdDSMVRzDgrHNJ8BKkP7sPXAYMOuWtEeTyhJSlnq
	 bCwpM58Rpo8Hotym4EPMUo/m9fwbzEoT0CyHWdwMgl8cTF0Q+GVXlaFqRZcveWMrv+/BE
	 f9z1w8S1pKyg2hxJuRw4O+BqGNSYp/rNT2m3V4wk8rm+lJxxLb+cuv/Ff8gcDGuhhcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hxZxPsEGf0LoolLOtkNx/bArUi5/2MXpDkAwHFezrds=;
	b=q9uoGqhe9nchb+7tDNuoxkFB9bDx4rHoQiLJeIyg/dBss+kUBB9Bnt4PBKhPvPB29iZF
	 Wkq/dcLHpG16JCWDok8i6RANOpuDJiD/PzckOMjGWhoZcTi6v2nflm/UOKIuRq1yBbtCg
	 YfPU7q8LLZcL4k7jbcjIhIZwxjnvouR9hcYXiOVEleIxYi6eFOcosFhAsdAaZBYVkfgvj
	 fuyyCj75m6zbCdORJpI39B7283UV00X59H7yudI9DthOE5D3btxmPAp19rDeal0///AtT
	 OTV7xclz0bZ9Bp1BhPbYtyQ3jtWu3lHTORpqvBH7FyAtJfSWJxzI4ivD9+IOmRqPOCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ueT74Ioq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD26606A322;
	Fri,  4 Dec 2026 10:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ueT74Ioq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5461F000C2;
	Fri,  4 Dec 2026 10:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379979;
	bh=hxZxPsEGf0LoolLOtkNx/bArUi5/2MXpDkAwHFezrds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ueT74IoqMBVVpqWUiRGVba2V7SFI4a4K3HYk1i0Rr2Kmfn7i8n8Fr2vDnXvLYI1FG
	 V46Pn3Gx5kQXmNCMasvV6ZsLwlY1bbTqSxq/OJ/5wk2/wwnjzmSDdEwn6vFUQJri88
	 2XPLYDi2A+pe5vcLfwsKqquRli3iV/xBL3eNpAG8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bart Van Assche <bvanassche@acm.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 076/742] drm/msm: Fix a lock leak in msm_ioctl_gem_info_set_metadata()
Date: Fri,  4 Dec 2026 18:59:00 +0900
Message-ID: <20261204100637.102444007@linuxfoundation.org>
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
index f3d2eaa04f142..0227f46a4963a 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -498,13 +498,14 @@ static int msm_ioctl_gem_info_set_metadata(struct drm_gem_object *obj,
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



