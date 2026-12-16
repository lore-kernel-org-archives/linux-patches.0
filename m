Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440705;
	b=YHVl2KlxJHWpqKM7Xb9zFTFsG8t6T8xFL4j9wB0NIqBMCklRITz5k2fWxGOmTh+fLXgi
	 JsUDDPgFrS+vH1Pd4fv8acFuACG1lv+QNdnGJYaAn8IzDeifF2Ug6d0Hg5KXTljxtAkCC
	 yY6R6NuewvAS2XwvcF2nYr9zwlyx87x56NiErhBO3BQf9Bf67ko49wp/bFGPnIXMe2WGR
	 NTYCt8jFjfL5CNvw4bmcRyFuNe8LAQeGuDI1sZYRyKA+Ql4Aow2G5dE6cjwdK9uftl/LQ
	 Ub8Mo8WoBe639M/nv9ZrZaE4dYfvY+/UP+UjtnSVGEBEf3HyF37DE2R8m9wAdtL+ZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oMVpXqpQiIMCKfp6lABTugSGxoGWYlCZH7m+tHXbAOA=;
	b=cBP9DZx3yisAXjJ9i37c/RleAoWa4mPYzu7yAhmtYBgHPd21Fxmxj0gnfbrgYkuaVBl5
	 +3YYcLcjc7T1dIJ5MpGAlUbQ0bJo55vtUfk1hdhv4cs1Wu6bNHDiuogwfeSf5PyXXnChI
	 sTJXKhOEdz+daj52ZHnWe+2sGXtjkqILI8GsVXN/D69YT+EXlt/J6CWNPIURfzkng2hGX
	 kUHpGrjBA/STArASjYXYs/nOqWll8HPwDVx+bn0oaaK4PzLIZOQkks4kytkwPdrxmCoHX
	 2wac3BBT54MpH16GgdYW8tyjcmT/z/QeaRcr6cwm3BGHICKte8rsuXW+RnsoPyr0oJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Woovneyf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276FA606A320;
	Wed, 16 Dec 2026 17:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Woovneyf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A50B1F01565;
	Wed, 16 Dec 2026 17:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440705;
	bh=oMVpXqpQiIMCKfp6lABTugSGxoGWYlCZH7m+tHXbAOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Woovneyf42ComFL+CkhL2KvJnNsqul+d4Pl6+g+d9yZeEqfpD6qOAN1c3AF6K9uzC
	 xIjx9moute3yYfT3kNZ10evrHAxs/i2qwAAsvZCUJyNNaG67m30OhcPGbkNzQnHtOU
	 En1OLfVREJ+FIpWbCsMM67q+7fZLh/9php2jZUlY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 163/747] drm/i915/guc: Range check GuC-provided engine class and instance
Date: Wed, 16 Dec 2026 15:43:53 +0100
Message-ID: <20261216145310.084661199@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit 8f8c07d1eeaac8e41f41b2acc86f48d7d8a8b7cd ]

intel_guc_lookup_engine() indexes gt->engine_class[][] with a class and
instance pair that originates from the GuC, guarded only by GEM_BUG_ON.
That compiles out on production builds, so nothing validates either index
at runtime.

Range check both indices and return NULL when either is out of range.
Callers already handle a NULL return, so no caller changes are
needed.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: f7957e603cbc ("drm/i915/guc: Handle engine reset failure notification")
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Jesus Narvaez <jesus.narvaez@intel.com>
Link: https://patch.msgid.link/20260908232323.1220407-5-umesh.nerlige.ramappa@intel.com
(cherry picked from commit 10ebb61d287d80200f637a80ca3c98c755aeb671)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
index b7fa751f8cf3d..46b428fcc72b9 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -5303,10 +5303,16 @@ struct intel_engine_cs *
 intel_guc_lookup_engine(struct intel_guc *guc, u8 guc_class, u8 instance)
 {
 	struct intel_gt *gt = guc_to_gt(guc);
-	u8 engine_class = guc_class_to_engine_class(guc_class);
+	u8 engine_class;
 
-	/* Class index is checked in class converter */
-	GEM_BUG_ON(instance > MAX_ENGINE_INSTANCE);
+	/*
+	 * Both indices come from the GuC, so range check them here rather than
+	 * relying on the debug-only assertions in the class converter.
+	 */
+	if (guc_class > GUC_LAST_ENGINE_CLASS || instance > MAX_ENGINE_INSTANCE)
+		return NULL;
+
+	engine_class = guc_class_to_engine_class(guc_class);
 
 	return gt->engine_class[engine_class][instance];
 }
-- 
2.53.0



