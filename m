Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379967;
	b=cejlytndi2mE5ju8s1jQx/OCqvWLpwPRzeWCJgZOYI3J81xVcj6ooFt0wMLMzoaocIE7
	 WKCZ3kIZbG7baMcGAw0F3T+i5tqG3U1ug6w7pp0qY2yXA6hIGwkLhy4Ngg5LYWzMBNAlN
	 PyO4/ObkcibkQFcMoMVRBoIPzdjDvmhqe3i3KoaS033t1icmbvFaX2HUqMBWfNwTBH5ip
	 8R49kpe0i4JG/RnL7ct/tlY5ulfS8ZK0cv15fDSUkLxJEiI7qI42WR15ul5Qn7gji+CTO
	 eaI/+Aw1VrmTH9BuqwpMY/72cOjx7xyGzbJ2BOSD9cs5M8q7OFlRbqm6or/WswrtgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e9X4yyutxHjZLCdjstrjOV+xwCYoOsltaPxa3DodRc4=;
	b=QLLLOFt4o8AFvrlYtzOwh0vM/wqkyuv9WFcZEtIG3xaivh8l78NGWrOz2VWWf3hRGl2l
	 w5FNFRToubY3ZQ312tRaHynIf7seLggz49qzAP4lBVBCYps8iXKzx1NzyCNE0IqtvNTtt
	 2mKC3vJgTjtxLR7MJbbeGN9onfmOhfoNUwkfP76SRVApdxc8nobFXB8DpaRA1cAQrBUod
	 ciWtM4KC2NYjiQzdmv8lb9lj3VvN/HlM4erFCvoFt1s6uzN3ckrFILSa2NBsApx/zNR7r
	 7+9RfW0l+jpxSanSMY72EX9/NY7bUbHVdNlVYZucduwi8sE8QSdVF4nn7/AvpdwoyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tXhovRJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E0F606A322;
	Fri,  4 Dec 2026 10:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tXhovRJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F14971F000C2;
	Fri,  4 Dec 2026 10:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379967;
	bh=e9X4yyutxHjZLCdjstrjOV+xwCYoOsltaPxa3DodRc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tXhovRJTtlTay4DxXz57L+Rvf1p3b+mspJ1igFjDta2Pd8SKwjVHHsPXhrZY5n1bD
	 ZYgS68jP1rktXOQl6gRUbHakOm7mj5kClPtjIW9RyKyphbLAkr166L0hBzjujCK/qF
	 NejwBRYhbtFnN5q6/jQsWukj+gsiokq8rT3x8TLc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 072/742] drm/msm/gem: Fix VM_BIND range check
Date: Fri,  4 Dec 2026 18:58:56 +0900
Message-ID: <20261204100636.994476340@linuxfoundation.org>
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
index 1badec3caa7b8..67de27c3ae550 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1012,10 +1012,10 @@ lookup_op(struct msm_vm_bind_job *job, const struct drm_msm_vm_bind_op *op)
 	if (invalid_alignment(op->iova))
 		ret = UERR(EINVAL, dev, "invalid address: %016llx\n", op->iova);
 
-	if (invalid_alignment(op->obj_offset))
+	if (invalid_alignment(op->obj_offset) || (op->obj_offset > SIZE_MAX))
 		ret = UERR(EINVAL, dev, "invalid bo_offset: %016llx\n", op->obj_offset);
 
-	if (invalid_alignment(op->range))
+	if (invalid_alignment(op->range) || (op->range > SIZE_MAX) || !op->range)
 		ret = UERR(EINVAL, dev, "invalid range: %016llx\n", op->range);
 
 	if (!drm_gpuvm_range_valid(job->vm, op->iova, op->range))
@@ -1118,7 +1118,7 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 		op->obj = obj;
 		cnt++;
 
-		if ((op->range + op->obj_offset) > obj->size) {
+		if (size_add(op->range, op->obj_offset) > obj->size) {
 			ret = UERR(EINVAL, dev, "invalid range: %016llx + %016llx > %016zx\n",
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
-- 
2.53.0



