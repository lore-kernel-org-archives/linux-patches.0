Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913059;
	b=FrWesjE4vTlSIKGwyJh3fdc2lurCuWJ2f9+S6FZ704qHi0e5ONqZFDWNlc4jvknGoHE8
	 xCBJD6Q2Y64KGxWAabAtcKQ1vnBT3Od6K8s4o2QfAwq7MF8IXO3KVF/Ih/eKHPWwMP4WC
	 kdat5hhLzGvqCYj2pwqCv1lqQDb5ijkXPiN5vFKyTR+auM30v/9u3ssM+FIy5rU44DWah
	 cpl1D2GWIdNVzmI/9DpqYl9mdyERWLhKqZm14ypxg34DOmIqFjBkIXjPWraKKzIQCv6Zc
	 lx74FnQCKkYW3Io/kzY1rZ2uBPKWn/MM0sJi5+GvPEmWPDJevKSt6jRal6qSDEfhFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pxG93z6T896xaRlQpzwMX8oGVfIHPW7/pecJcF1QDZU=;
	b=Xrcz33UEp1pMXT3kNIwKy/osDu5st2jh1Bk6YbCinaYmQUBYGToy2UG6nbn8vBQLSICm
	 G8qlTvRvy8W8i/iHx/j5M5plPLsWMKrOcdIKbYJ/gv7Zc1mrnip7KwEPXuGn+3PMMHMzn
	 khjxe+jqhbAPSkO0bU7FQgBf5lKFVEqlFGs+d17HsWhazR1OXTLYMzMawUmFpz/nqCkIP
	 LH+8dDXTyklZJsM+zeuG2rxTzQ+s9q/pAleyKhhPp1sFInowF/c5+8fJTkDHsRcBFSHgw
	 85FT8G+Ym6pYpbHSOHtzGyLNrCL2VP3DhdG3QBoXaPYoTFQLX8ZK+SaCEPkWhUq1LbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ljHlQVAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B66F606A31D;
	Thu, 10 Dec 2026 14:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ljHlQVAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A1F51F00A04;
	Thu, 10 Dec 2026 14:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913059;
	bh=pxG93z6T896xaRlQpzwMX8oGVfIHPW7/pecJcF1QDZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ljHlQVANMWJYphS996knDbA2qAP4EU9BHtmeItNwxcL7ocoN5M4Xkx85weM+5LhKV
	 AIj1UOK4uYf0Zqh/+JzqoysKZ5LrB0dUK4/AXaK+uUetSfCa1MXAXyoQExgVreAInD
	 VLtOEuGohUQsaGl0HOstKJd5E4EviKCQYFW88u4c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karthik Poosa <karthik.poosa@intel.com>,
	Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 352/588] drm/xe: Access GT MMIO after pcode init
Date: Thu, 10 Dec 2026 14:37:04 +0100
Message-ID: <20261210134041.017700391@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
[ sashal: Reordered the C6-disable loop after xe_pcode_ready() in xe_pm_runtime_resume(), splitting the d3cold block and keeping the loop unconditional because the older base lacks the conditional placement. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_pm.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index a74e800846ffa..a18f2ef94d3f2 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -182,9 +182,6 @@ int xe_pm_resume(struct xe_device *xe)
 	drm_dbg(&xe->drm, "Resuming device\n");
 	trace_xe_pm_resume(xe, __builtin_return_address(0));
 
-	for_each_gt(gt, xe, id)
-		xe_gt_idle_disable_c6(gt);
-
 	for_each_tile(tile, xe, id)
 		xe_wa_apply_tile_workarounds(tile);
 
@@ -192,6 +189,9 @@ int xe_pm_resume(struct xe_device *xe)
 	if (err)
 		return err;
 
+	for_each_gt(gt, xe, id)
+		xe_gt_idle_disable_c6(gt);
+
 	xe_display_pm_resume_early(xe);
 
 	/*
@@ -574,14 +574,16 @@ int xe_pm_runtime_resume(struct xe_device *xe)
 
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



