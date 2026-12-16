Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439014;
	b=gpoP1UI+ScW8YZJvnDyK12cJt3zg8G0Y5h55pcXHr8VAauEB2pu8dnAMVu8nJJOzsWV5
	 Ew1wuuiuFMFNBHc+Dk8wC70fSsXEu3c4zyBeLmWbq39KbgVhDahy9ga6ooudZRqctSH5w
	 YVb/CATcINIgmdZ/th0hU7MlS0Y2gebev1Z70jh3A28U53pRzYV9T9YxpeagM/iRuIaVJ
	 r7k0J+uvqI8EqfFUqsPsn71P+27Pfd5CjdbkRI44tm2nn73NgCykAUFfVc+OQKWxTIC4F
	 XJZiEFsJVlA/PpNEv36ziW/8SQOdyZQi25xn3aJMZm6RNqPCe09/HR8XP5/URZg1iyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iqtM3mCnOlQf1jlYyBipkoaOx818ODKONePNbiYfWGI=;
	b=tZXK6gyfyO++HjhWTd694u+qkcBFlkHAcJZK4xDbypW7Gk+Oaq2IdoS+etcAekUK+DBq
	 TC0wbmqIzX4zSUZfpVtGZQv+HbeoZj3CrcA5Eo473aycZlNCYhaDue+rqo/+LUHb0AeZG
	 95WnNVCrTJoAC/6N8TfDUcaZ2Osll5mSx/L9RFO+SDQo/FQAiRXISbLRbuRveB+IH/gAL
	 f+nQhd0RKIzu5WhC+u/meWvnHw0BlciMHViKpgBouzG/zpFcFVbo83lJrM1qjRB8Xpyr5
	 izdwAhyvBtGb+ccacykkBWS8941xNyNmMUnB7lc3Hq4zfkUJKSQLwVIKxmhORkTJ9Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I5CMLPWY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1813E606A329;
	Wed, 16 Dec 2026 16:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I5CMLPWY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9EA1F00936;
	Wed, 16 Dec 2026 16:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439014;
	bh=iqtM3mCnOlQf1jlYyBipkoaOx818ODKONePNbiYfWGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I5CMLPWYZkmVUijswLpwd6/5wh8TpBRq0uUhvSLgK7zY65Nb3zE9SHhQqtexXm5I0
	 k3vVrpd867qZaEYcn2pDqIRTU3jNc8zKwybDZvzuQoFHhe2ObnY0XtCVwTJfFvgk3q
	 kNXcjQLfZFlVj7QouJYG6ASXZPSu3kBvng7VoNIc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhigang Luo <zhigang.luo@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 546/986] drm/amdgpu: align the sysvm GART start to 8GB
Date: Wed, 16 Dec 2026 15:46:45 +0100
Message-ID: <20261216145342.038880232@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhigang Luo <Zhigang.Luo@amd.com>

commit 210a6405c336075a9eb8d22b6db7a3db0a90e156 upstream.

PDB0 block size 12 covers one 8GB entry. A GART start aligned only to
4GB can land in the middle of that entry. Align the sysvm GART start
to 8GB, and use SZ_4G and SZ_8G in place of the local size constants.

Fixes: 2f405eb45c55 ("drm/amdgpu: enable pdb0 for hibernation on SRIOV")
Signed-off-by: Zhigang Luo <zhigang.luo@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 2cc1f3d70a84d0aff789f4c53866ec8576f752b1)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c |   13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
@@ -25,6 +25,7 @@
  */
 
 #include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/sizes.h>
 #ifdef CONFIG_X86
 #include <asm/hypervisor.h>
 #endif
@@ -38,8 +39,6 @@
 #include <drm/drm_drv.h>
 #include <drm/ttm/ttm_tt.h>
 
-static const u64 four_gb = 0x100000000ULL;
-
 bool amdgpu_gmc_is_pdb0_enabled(struct amdgpu_device *adev)
 {
 	return adev->gmc.xgmi.connected_to_cpu || amdgpu_virt_xgmi_migrate_enabled(adev);
@@ -258,8 +257,8 @@ void amdgpu_gmc_sysvm_location(struct am
 	u64 hive_vram_end = mc->xgmi.node_segment_size * mc->xgmi.num_physical_nodes - 1;
 	mc->vram_start = mc->xgmi.node_segment_size * mc->xgmi.physical_node_id;
 	mc->vram_end = mc->vram_start + mc->xgmi.node_segment_size - 1;
-	/* node_segment_size may not 4GB aligned on SRIOV, align up is needed. */
-	mc->gart_start = ALIGN(hive_vram_end + 1, four_gb);
+	/* Round up to a PDB0 entry so GART starts on the page-table PDE. */
+	mc->gart_start = ALIGN(hive_vram_end + 1, SZ_8G);
 	mc->gart_end = mc->gart_start + mc->gart_size - 1;
 	if (amdgpu_virt_xgmi_migrate_enabled(adev)) {
 		/* set mc->vram_start to 0 to switch the returned GPU address of
@@ -301,7 +300,7 @@ void amdgpu_gmc_gart_location(struct amd
 	 * the GART base on a 4GB boundary as well.
 	 */
 	size_bf = mc->fb_start;
-	size_af = max_mc_address + 1 - ALIGN(mc->fb_end + 1, four_gb);
+	size_af = max_mc_address + 1 - ALIGN(mc->fb_end + 1, SZ_4G);
 
 	if (mc->gart_size > max(size_bf, size_af)) {
 		dev_warn(adev->dev, "limiting GART\n");
@@ -316,7 +315,7 @@ void amdgpu_gmc_gart_location(struct amd
 		if (size_bf >= mc->gart_size)
 			mc->gart_start = 0;
 		else
-			mc->gart_start = ALIGN(mc->fb_end, four_gb);
+			mc->gart_start = ALIGN(mc->fb_end, SZ_4G);
 		break;
 	case AMDGPU_GART_PLACEMENT_BEST_FIT:
 	default:
@@ -328,7 +327,7 @@ void amdgpu_gmc_gart_location(struct amd
 		break;
 	}
 
-	mc->gart_start &= ~(four_gb - 1);
+	mc->gart_start &= ~(SZ_4G - 1);
 	mc->gart_end = mc->gart_start + mc->gart_size - 1;
 	dev_info(adev->dev, "GART: %lluM 0x%016llX - 0x%016llX\n",
 			mc->gart_size >> 20, mc->gart_start, mc->gart_end);


