Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437867;
	b=m8/zotysykdr3Q626BbaEl1KBGGjUEdrspgLzkK00CgGXTHvnh79de/OT0wqZAksHQMM
	 ZbxgtFNZE0Jgk+ZN0QAWjXFhUQbXe9oYl/d6Vc0AUDWIBrr8+dhBZxGMDEejIR7MLq9cS
	 8EFUmL2rlfZ4aqFITShwGqwI7Os0U00jbKr92FUp6kqTifr5tmJRl00M+VE694Fn2Qvne
	 Ej3cx/6rl865mMbcDvW31CQZzEscRioWHOMejlqmmy71ptbX3S49oXxofSTxc2DKmINWn
	 LWNTyrkFCYxiYYhTnWdCUCE5ofOzd3ESkpXzqxK5RZprV38Jj5uyuyG6kN20r0Nf9vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ChRqbhr+xHD4oD5pqgzBE+q5mZ5Fjgw/6I1wARmdA4o=;
	b=WYW49OR7xpsr1J9kN5rSdwVvvpyOQNkcdpAh8CEvqq1DdgadM6wWazvJ9l0k31p3GqCl
	 GfTsz+yGigQ8pmGZnF4YBOC1XKEBtWzVjy7zFOi8d5yDCCfw/Lf56hBc0nsoKwOHYSe9Y
	 9ArxTm3cjqAKz6t36oU4CuPjsTKTfrJde9atMrZ4X4hqOPV7hSdoUQoEge9xWSPF+v2lZ
	 TwJNzNVhzoM8RXirp3vUN/mliTwgOzrKWNn702Rh4F22dNxYsqzanQS7kS+Bz8zk9RkEE
	 0pODCcBqADiwL6M5BOKrypPLFJ5IKvJ8aa5s2msYX/PuMQdtQuAnuX+vd+JPCzJqs9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CrQCLhGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49810606A31D;
	Wed, 16 Dec 2026 16:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CrQCLhGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E2C41F00936;
	Wed, 16 Dec 2026 16:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437867;
	bh=ChRqbhr+xHD4oD5pqgzBE+q5mZ5Fjgw/6I1wARmdA4o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CrQCLhGuKtHZ1RfG1S9UP5GVSq2AezS7wn0FzgzdrA8/E8bezRG6E4N/r+oqVXAvx
	 tcHtbLUdcdkv75cdQk9B2evECWkkYjh/OQ1L1aaNMcmRAIZ0Dz+CSeflrcWkoEcLOM
	 LuEt5SvPzhAALbl1Px4JeIuBEbzmVZmrWsjg3IVY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 138/986] drm/i915/guc: Range check GuC-provided engine class and instance
Date: Wed, 16 Dec 2026 15:39:57 +0100
Message-ID: <20261216145332.891352196@linuxfoundation.org>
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
index 1308a1c9f4743..337816d6c4320 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -5308,10 +5308,16 @@ struct intel_engine_cs *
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



