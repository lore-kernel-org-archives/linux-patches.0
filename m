Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914719;
	b=0zG4HE/SJp4UsxvwPQz2+y3d58vWCs4u4HLuE8+ajyPFYZKh+1IQywOLXMCgrIPJI2gS
	 gO7FeCZbQ7N//KODajSBUmW02C5DroTkccCEBf6Expwi5epTwB9HSgLqooOvce92qEqMN
	 kQmnYD1pltVbrxYIpBIwaKOn4wOMiEBCtINxrsF/Dk/wB6qBKwFvI8HZ2rmi6mTOmisk3
	 xuemJP4GlZFdFpXQjH93nnwfKWMXqBS/pjJS2pyP0XOw1CgFP/kKXvDp95v/Q4VFj7Sl9
	 33dBvbza0MmFFZ53Ilnd74MnBxw7oJdWJm1GLmL0YGqL7Li3DAbPHPZLO10x3XdbNiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914719;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6zZ7Ncfcx55wKSUSSApCM4jNcyWSWsKsWyGWFVmt+RI=;
	b=xwr70zbXvMLjsTzpTqJBu5RBl4YdNPEkLEjpXhreempHW3JN8Ni0R/II6FUZFWeJayNU
	 XsrPZpgu5lYyf8KiV93BarzzUFav3KniwrYjSQOOXPvdh2hXgT6OaixCKXcNuNT6dnIZA
	 9JBT0PMLsiRVGGRJ7YFbcgGewgrctJwvaDbYEz1tx0/s6wwCX0sDkc6jnS2WuHGS4sD0x
	 TjFEex+cR/p53RQmvuLw335qZ2ROkbh2r1zj19d0TpGzH4+TnkGkDG5tmeAm/3veqRbBH
	 uIJVhCvKfHvsNQKS0gf2wx6mSBPpuAM52KyqH1GSnv7SHKQ0FRAYW7AqbtYRofJx7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fboSpxkY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE00C60A3810;
	Thu, 10 Dec 2026 14:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fboSpxkY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AFA51F00A24;
	Thu, 10 Dec 2026 14:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914719;
	bh=6zZ7Ncfcx55wKSUSSApCM4jNcyWSWsKsWyGWFVmt+RI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fboSpxkYedb2P9b9+b1QCRigQOXuo7khAPT3FMDiBL6ILMf+Yc6JnII7GyBGagaS8
	 Xzc4zEl5vyPf8cLWQagMhNVHeBHmbG2Q3cqb/sTSyqMATqIJZcY9KKzMQMxvnklRMb
	 2LFSGhNIkIJ7H10R8m6GeDwVI400WUrwzp0H342Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karthik Poosa <karthik.poosa@intel.com>,
	Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 368/592] drm/xe: Access GT MMIO after pcode init
Date: Thu, 10 Dec 2026 14:37:19 +0100
Message-ID: <20261210134041.681124494@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

[ Upstream commit fc0ba46fd8278ed3e3a2c111b25036cb62dfe078 ]

Allow pcode initialization to complete before we start poking around
the GT MMIO space during resume as these accesses go through sgunit.
We do write to MMIO registers in xe_wa_apply_tile_workarounds(), but
those are in uncore space. Those accesses remain viable even during
d3cold suspend.

v2: Clarify about xe_wa_apply_tile_workarounds (Karthik Poosa)
v3: Add fixes tag (Anshuman)

Fixes: 95d0883ac810 ("drm/xe: Ensure GT is in C0 during resumes")
Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
Link: https://patch.msgid.link/20261027174351.619929-7-vinay.belgaumkar@intel.com
(cherry picked from commit 638d116d755ed89628ad07bde33ae7d7658db834)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
[ sashal: Split the D3cold block around the C6-disable loop so D3hot still calls the helper before full GT resume. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_pm.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index cab80b947c755..bf2b2436c0917 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -167,9 +167,6 @@ int xe_pm_resume(struct xe_device *xe)
 	drm_dbg(&xe->drm, "Resuming device\n");
 	trace_xe_pm_resume(xe, __builtin_return_address(0));
 
-	for_each_gt(gt, xe, id)
-		xe_gt_idle_disable_c6(gt);
-
 	for_each_tile(tile, xe, id)
 		xe_wa_apply_tile_workarounds(tile);
 
@@ -177,6 +174,9 @@ int xe_pm_resume(struct xe_device *xe)
 	if (err)
 		return err;
 
+	for_each_gt(gt, xe, id)
+		xe_gt_idle_disable_c6(gt);
+
 	xe_display_pm_resume_early(xe);
 
 	/*
@@ -462,14 +462,16 @@ int xe_pm_runtime_resume(struct xe_device *xe)
 
 	xe_rpm_lockmap_acquire(xe);
 
-	for_each_gt(gt, xe, id)
-		xe_gt_idle_disable_c6(gt);
-
 	if (xe->d3cold.allowed) {
 		err = xe_pcode_ready(xe, true);
 		if (err)
 			goto out;
+	}
 
+	for_each_gt(gt, xe, id)
+		xe_gt_idle_disable_c6(gt);
+
+	if (xe->d3cold.allowed) {
 		xe_display_pm_resume_early(xe);
 
 		/*
-- 
2.53.0



