Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381690;
	b=ob44m30ZHsb7Imuwawf5GbSHTrHMWDw2hwjSPMhfNnoCsBMGHctj0GDy8Cd1Wywk5SAT
	 5Vts2+wrLqkn6P+gw6ME1ZFW0JI1K0u3oluykrvuCsBi2iWtV6gT0hvwae0RTMuvTem5S
	 Mu4wPnDBIADuTGc9wGI5QnK049g2r0cCoOq+OI7ERQ03OXkGjSPBx3zyf9h688mQEUbUc
	 BK9m2Xn2g4uXNrLD/CxThWnTdy79ktoE/SpXgxTAnD9PjbmHGMantdXSClf2y3lgn6tbG
	 kcaXJT1aN9mt+sgLnxHk1sPlv5ZxDexNuv90c67WepiNcF3XKnM+xh0DW3Y5WBOJAmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E36rG2AJ0KyOoB1CEaexoK1RHqgmAh+ZsOLJr5LqWrM=;
	b=aRfeBk/b4VtPVTSTKzPf0tqDOdXZzvYhe/z9Hwmn3y3wrbr0Ciu4eluiKETBeACV6Ua2
	 LX0PYcfLng1pSXBi83UnssM5LrSLn5/WN8KS2PYVPqERoIQahxlG8AEt4aZWf28Ean7CP
	 LRndqJJs+HvnmL1fmQ6TCIqYpUdO+bJzaPsQxyxS91ZbHQDbDE9JxJfyIKXusSb2NnJLA
	 vdQ4Mt3yRvFLLoTmVCO/Q3pHdv1d4OIO+H8ceBnIrjLaw1isj+a8Cn3DgkeMYzGIrjY/H
	 errbb1ohPB2UWPXI0/Z/eE4kW8i9OKo/1Si2N65LHp+zEpEKhcujR4wGDv2Z4ZYsHBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uK76ygfm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312C0606A336;
	Fri,  4 Dec 2026 10:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uK76ygfm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655B51F000CE;
	Fri,  4 Dec 2026 10:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381689;
	bh=E36rG2AJ0KyOoB1CEaexoK1RHqgmAh+ZsOLJr5LqWrM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uK76ygfmlqQcXGdqnjAgFwNoLo+TQwX17Kq9fi/b4JLNvZ7vbXgfRa+6NQToOQwve
	 LJyzG0B3++dbXa0wFdzB4/Jkm+TcOPz1+SgxzAh3lx/jwUyH5kE1D6LOlncoGEaNCr
	 pEqFCdttoVcUR1mUKoQ4EQYUOF+mBuU05bXCz7HI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 131/703] drm/msm/gem: Fix VM_BIND range check
Date: Fri,  4 Dec 2026 19:00:30 +0900
Message-ID: <20261204100631.279940872@linuxfoundation.org>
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

[ Upstream commit 4f0af27c3aef5a9480712cbac4bee14f7509ae5f ]

Use size_add() to guard against overflow.

Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Fixes: 3a3bef68a6c1 ("drm/msm: Fix missing VM_BIND offset/range validation")
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/765329/
Message-ID: <20261102172001.508440-2-robin.clark@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index faccb9a77fbe6..d00b4ffeb23f6 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -993,10 +993,10 @@ lookup_op(struct msm_vm_bind_job *job, const struct drm_msm_vm_bind_op *op)
 	if (invalid_alignment(op->iova))
 		ret = UERR(EINVAL, dev, "invalid address: %016llx\n", op->iova);
 
-	if (invalid_alignment(op->obj_offset))
+	if (invalid_alignment(op->obj_offset) || (op->obj_offset > SIZE_MAX))
 		ret = UERR(EINVAL, dev, "invalid bo_offset: %016llx\n", op->obj_offset);
 
-	if (invalid_alignment(op->range))
+	if (invalid_alignment(op->range) || (op->range > SIZE_MAX) || !op->range)
 		ret = UERR(EINVAL, dev, "invalid range: %016llx\n", op->range);
 
 	if (!drm_gpuvm_range_valid(job->vm, op->iova, op->range))
@@ -1099,7 +1099,7 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 		op->obj = obj;
 		cnt++;
 
-		if ((op->range + op->obj_offset) > obj->size) {
+		if (size_add(op->range, op->obj_offset) > obj->size) {
 			ret = UERR(EINVAL, dev, "invalid range: %016llx + %016llx > %016zx\n",
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
-- 
2.53.0



