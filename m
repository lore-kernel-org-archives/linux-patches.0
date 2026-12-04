Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381701;
	b=2ay6VLavswp1L4wkohSlQs77JJcidrYm3dhQ7FNl1s1opfz1QAEtIWXzByY4uw4t2JZ/
	 JLElTYJoW5mu/PWdESeDq5mI9voQn4gE1PBQrRbkalLoEL9/i+aW5zzb6j3rjNJ+NX1oX
	 N+BsLupdBREMdf4be4SrPTeQRqPm9DZRC1tY5S/5inkMtVjP5SsHWcywWtBUXcIrjX+DT
	 J6KY0rZ5xHOmnkrbAHzKNU57lrO+3BgBChsJ54XoiP5XUX9F7gj8wm8VCZR0vsSJ1gXQ0
	 3+C2Vbsr1N1yrtAptpZRC86FTPsCMwCANgM40C3REw1OhLf17SBWMbDLEF9dRXP8J0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YrZ4izrsOKstRWYHU/VsWhxwdnvLKWAuvI6Oq+kEL3w=;
	b=C+PFQvXomBjYe6FGi9JeKnsGW/ZubTD78PJmT3rOIopiUVZQx9/FL0qLqGV8uKfgBVl2
	 nt0U0uDNfhzZgpLtLLSgLLbx2OfXmn8VeNlOitfm+ntskuPXv+0cgERl4j/a2U2Vo39Ps
	 ZG3ydYVvBOBvOwQsqy7tnF6A1iiRfh3wuT6nSZEKxiIruH39W2tqhU+CDpabtFYmyX473
	 BK7ppokr5uPF2+lNoJvQ+KtqjolyuHOt6BOQbvlSOOa3SUsEVurl/jBvC5nfmZh+eMker
	 gDQoWFY/VkPqY5zpRMJ43lEv6U1ZQ+M73KA+S0OTWorFzQJfo2i57Lsg2upOmkBlapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FUNcbWdO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B45A606A322;
	Fri,  4 Dec 2026 10:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FUNcbWdO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C328B1F000C2;
	Fri,  4 Dec 2026 10:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381701;
	bh=YrZ4izrsOKstRWYHU/VsWhxwdnvLKWAuvI6Oq+kEL3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FUNcbWdO5bov+yj4M4+p9A7EY1dBSuzsbJDLMxffS4wF2J8S6vQhPXsEYo8Vr+9Ad
	 ON49PuGNxv1LanNzlpmJpGuVvksy2utUHlKpJyKvxk2HNxKkhmbM+J3a12hrJpthT0
	 sZGCWC2/mPrH7g0ecBcFWQkecEAOw8RGKKkm977o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 135/703] drm/msm/gem: Clear nr_ops in lookup_ops() failure path
Date: Fri,  4 Dec 2026 19:00:34 +0900
Message-ID: <20261204100631.441120021@linuxfoundation.org>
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

From: Rob Clark <robin.clark@oss.qualcomm.com>

[ Upstream commit b22f5d783eadbebe90481db0c48cecf719e71dad ]

We've already dropped the references taken in the handle lookup loop, so
we don't want to drop them again in msm_vma_job_free().

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Patchwork: https://patchwork.freedesktop.org/patch/765324/
Message-ID: <20261102172001.508440-5-robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index c4dc0ad036b66..bd3408fcb241d 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1069,7 +1069,6 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 	}
 
 	if (ret) {
-		job->nr_ops = 0;
 		goto out;
 	}
 
@@ -1124,6 +1123,9 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 		}
 	}
 out:
+	if (ret)
+		job->nr_ops = 0;
+
 	return ret;
 }
 
-- 
2.53.0



