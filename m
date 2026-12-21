Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868944;
	b=aKaRHitJ3/jblmIgNmBRev0+W5XM/aucUu/NbD78rt/FtfGWn17sjytbsptnhuPwpJSm
	 VrJaP83ScGt8hVIa+4FuA1/zGUwCOJK4qkmbxu9SMB6TUwTMgHF/CU3EF4Dk5gnIx+vTo
	 ukahUgFqmBU53TSqSXoOB0ip0ibduPQ7vM4O/BddziLDuVUShNK1uDXbokWUb7r0OkKJy
	 pk8Gu6xG6X/4FNZsuFVzLFHWa29XWdAfFaLpZVyTkrv9LkPLEY5pxaHrRTT5553vWyjvO
	 2Aup8wJIBCgrp9IXvQZ3DEOCjpB5PrgtOifoF7HXWzqr0sFiz/f6xKUHiuki/3Ocm3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868944;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ctqo2geGB1nzkRGiDxJ9Qg9EtHC9tfijTy5/SlZTHp0=;
	b=eEIBHuLN99+5MSCo3fHZmw3xCrFJNJsW4XSHQsFG20d/jvXF5P9+0WY4WilXCyaGyF2o
	 QgSMtwSbHZhqCjfUV1LTyfnfSZBO4uGK737QRgYi1WmOgcjzq6seVaan/CAvwaAbLpYhJ
	 NijDdptwwAkQ5bfpnQs/fsKkY/9oizDMKaRRvI9eYYf1lYsWBIjceh7SYtZtZEVP6TibC
	 usdacmBgbFfWOO/H1ipk3lp9DMhR8/wTxW2DNZZHw1App4/QNgcqcNJ+iEdnW7sR70mmi
	 FnGG5QJvIjbzDfxVU2ACLJ9bvF2yaChKQnKZcO9aeNl3o9Y67/yBUkieusI0ayYcT5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=skf45vL4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EC9606A31A;
	Mon, 21 Dec 2026 16:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=skf45vL4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395261F000D9;
	Mon, 21 Dec 2026 16:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868943;
	bh=ctqo2geGB1nzkRGiDxJ9Qg9EtHC9tfijTy5/SlZTHp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=skf45vL4Q8InAtCyXpuBZuCI15xcQKVx/v/4Ib5AWeHBRQqi+Mct28oYmpYF2SPjp
	 ATBk5mmyEZdfgMo6mOE2qub5Mg19CBKl2yFdxPPbshFE//B5mxe6/O0rtY90Jh6ir7
	 SdPHl6yPovwAs3ix4gecUa6PCs3IhV2CAOcJMJhw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Kuehling <felix.kuehling@amd.com>,
	Benjamin Welton <benjamin.welton@amd.com>,
	Perry Yuan <perry.yuan@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 199/359] drm/amdkfd: Fix overlapping MQD update flags
Date: Mon, 21 Dec 2026 16:51:39 +0100
Message-ID: <20261221155110.690617168@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

commit 31a427afa2d1029935a911361f05231fd63716eb upstream.

The perfcount flags have values 5 and 6. On GFX11 they overlap the
debug workaround bits, so toggling profiling overwrites the queue's
CU mask. Give each flag its own bit and test the perfcount bits so
they also take effect when combined with another MQD update.

On GFX9.4.2 and later GFX9 devices, update_mqd() treats a missing
GWS bit as an unbind. With distinct perfcount bits, profiling would
clear FORCE_SIMD_DIST on a GWS queue. Use explicit GWS enable and
disable flags so only a bind or unbind changes FORCE_SIMD_DIST.

v2: Use BIT macros for the mqd_update_flag. (Felix)
v3: Add a GWS disable flag to preserve FORCE_SIMD_DIST during profiling.
v4: Test both perfcount flags as bits and group the GWS flags. (Felix)

Fixes: e3de58f8fd5b ("drm/amdkfd: update SIMD distribution algo for GFXIP 9.4.2 onwards")
Fixes: a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes")
Cc: Felix Kuehling <felix.kuehling@amd.com>
Cc: Benjamin Welton <benjamin.welton@amd.com>
Cc: Perry Yuan <perry.yuan@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 9320787d3da0d7130161ca39fcfa8729536740bb)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c       |    4 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c       |    4 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c        |    8 ++++----
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c        |    4 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                  |   11 ++++++-----
 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |    2 +-
 6 files changed, 17 insertions(+), 16 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
@@ -226,9 +226,9 @@ static void update_mqd(struct mqd_manage
 		m->cp_hqd_ctx_save_control = 0;
 
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
@@ -263,9 +263,9 @@ static void update_mqd(struct mqd_manage
 	if (mm->dev->kfd->cwsr_enabled)
 		m->cp_hqd_ctx_save_control = 0;
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
@@ -323,9 +323,9 @@ static void update_mqd(struct mqd_manage
 		m->cp_hqd_ctx_save_control = 0;
 
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
@@ -336,10 +336,10 @@ static void update_mqd(struct mqd_manage
 	set_priority(m, q);
 
 	if (minfo && KFD_GC_VERSION(mm->dev) >= IP_VERSION(9, 4, 2)) {
-		if (minfo->update_flag & UPDATE_FLAG_IS_GWS)
+		if (minfo->update_flag & UPDATE_FLAG_GWS_ENABLE)
 			m->compute_resource_limits |=
 				COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
-		else
+		else if (minfo->update_flag & UPDATE_FLAG_GWS_DISABLE)
 			m->compute_resource_limits &=
 				~COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
 	}
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
@@ -239,9 +239,9 @@ static void __update_mqd(struct mqd_mana
 			atc_bit << CP_HQD_CTX_SAVE_CONTROL__ATC__SHIFT |
 			mtype << CP_HQD_CTX_SAVE_CONTROL__MTYPE__SHIFT;
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -566,11 +566,12 @@ struct queue_properties {
 			    !(q).is_suspended)
 
 enum mqd_update_flag {
-	UPDATE_FLAG_DBG_WA_ENABLE = 1,
-	UPDATE_FLAG_DBG_WA_DISABLE = 2,
-	UPDATE_FLAG_IS_GWS = 4, /* quirk for gfx9 IP */
-	UPDATE_FLAG_PERFCOUNT_ENABLE = 5,
-	UPDATE_FLAG_PERFCOUNT_DISABLE = 6,
+	UPDATE_FLAG_DBG_WA_ENABLE = BIT(0),
+	UPDATE_FLAG_DBG_WA_DISABLE = BIT(1),
+	UPDATE_FLAG_GWS_ENABLE = BIT(2), /* quirk for gfx9 IP */
+	UPDATE_FLAG_GWS_DISABLE = BIT(3),
+	UPDATE_FLAG_PERFCOUNT_ENABLE = BIT(4),
+	UPDATE_FLAG_PERFCOUNT_DISABLE = BIT(5),
 };
 
 struct mqd_update_info {
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -160,7 +160,7 @@ int pqm_set_gws(struct process_queue_man
 	}
 
 	pdd->qpd.num_gws = gws ? dev->adev->gds.gws_size : 0;
-	minfo.update_flag = gws ? UPDATE_FLAG_IS_GWS : 0;
+	minfo.update_flag = gws ? UPDATE_FLAG_GWS_ENABLE : UPDATE_FLAG_GWS_DISABLE;
 
 	return pqn->q->device->dqm->ops.update_queue(pqn->q->device->dqm,
 							pqn->q, &minfo);


