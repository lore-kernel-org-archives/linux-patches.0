Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442685;
	b=EQYbM0fyfsF3gLIRUkI+1/looxXPbVVpdMGq1UQtJViMK6IzXZeQXIs2Vwz+HNF26J7m
	 4CANa3grwjwg7Q+0CrzeardjuQi4sZe5wm0h2TTaUgWSYTM/H6y6uS9ctwkFHvvQM0I8/
	 7Dx/Tt0/q87PPMHqJ6FAETZNIjt1h0h38izpkHXDtB7BpLegk0rtWYcrslcd930c2j/do
	 x/euhvn0Kajp9zhLQJPLB1yz7h4CJqOiOJEO5KlEAoKrmzQ2PLaIX+P/ONM82ciKHwh57
	 +bQmd8xStR4pq6nNiR6F7ztDw2QjUtfE73xlmwUHLZvHg7vUeBHWtrzE7JirVB2d39A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xuyM6OD7TTPNo4CKXRqfMCkOgL9VQRb0qW/ZOP/dHcQ=;
	b=ECgfrlDljQeGACMfEVqo3GyNELK7E5PbZJSV5Vghi9ZonwGSKb+bqXt8epWrIiADKTMh
	 9klL9WlAVIe8EQ9QG5QV0/xMqoS2HQybzksVe9mtvpICgw5mpQUInXHl3TheKra7vlFgN
	 egPS418lHpg7PNb0V5Zl2zGcERwyr838baCz+0sibsDe7XfFq+KwZkxo0c4Ly3KSyB8Wn
	 RznodhUwZPy4nv5uBl10LcYs14MZzcKoRYbJFPeehpsRiY5a401lRb8TpY6QGaBDW15pg
	 W7vvb8npP5ZmTZiV8ZWsjjhthKPFYpkH1ZGnleZtmI3Iqfjo1lSNRjDbCBczM7cMWyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tXL1gbLd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26556606A31D;
	Wed, 16 Dec 2026 17:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tXL1gbLd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BBC51F00936;
	Wed, 16 Dec 2026 17:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442685;
	bh=xuyM6OD7TTPNo4CKXRqfMCkOgL9VQRb0qW/ZOP/dHcQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tXL1gbLdO73vRflOX/rg5/qa2bywY373vO+Y1GRwkyVQrUbj8p1VVmK8FyLZTFwEt
	 Fg6uKMCaNyHrPIu3y9DTlWHqaww2nyu2KQ65roveRcwfZlynCFkBqCeAf4Ta0BqGbv
	 eGRnyFLbC6YXmVzFWYc2TAtWe87mLAmyN1Q5uCe8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 125/631] drm/i915/guc: Range check GuC-provided engine class and instance
Date: Wed, 16 Dec 2026 15:45:01 +0100
Message-ID: <20261216145257.413218087@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 9f8afffbfccb1..e61db18787945 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -4914,10 +4914,16 @@ struct intel_engine_cs *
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



