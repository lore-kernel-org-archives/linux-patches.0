Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433229;
	b=JYwZchKxR+sKlC2lhhF1gkxFZbRldDwb6msjLCeR04iSkiYfs03x90oTUAQ5nMAXkQGC
	 Jy1/TXzTBlOQkfUJp86sfiZ/LNsD5OysIg8NLlkpPGxYXtRu+IdpiyHI+mKofQgjHxhLm
	 U/QHOqPqckPmoBuQllOpsTSriJR25iSudU4MyQnbe8bePGMLm8SBfW6YEy1bk6Ab6jhvg
	 fT10cGD+noW/ci1f610J09CnoCO+cy7JCwvd4dPtFmvra30d9yV+XoGmjXyP2kdFFmMuL
	 9Bzb9ujRg91cQKdhTUerZZ/70apUNldPyI9g51CIChylSjOvXKyYpzyTDrIhQgPLbJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vv0C3rpEu1D4we6lP2hyTwMYk9PS3pRD5dvL1B57Cfc=;
	b=tBB+jZArxxDUlTiXKP5hGTIQPHsyWmO/QhSZzCkwJE8AmG5W2efpqcRbC6g13vIXLnf2
	 HK5b9i05XuDYSVEV4zVYiBy6Fxv9EQIznhXdeF++IbZkrGqGW9PcnR6JaXmWzHqHM6IwK
	 FR++eKgd907eCzE4FSMkHvTJQGcwNTxcNyAQnCy9GMZWoomkTH0jkozj1SGbcbDX0QLl6
	 GyjGcgK2CSMxEUBpZCqqtWvdlSZ4cZF32kF2c4rjzR1u1/VtrdgtbJgWOundgriybD9HS
	 kS4Ug/O0zYa/upEcq7lF+cF9Vct9mxlQWpb56f07PPaugG053HVVOLvY3OsJ72ZfV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KL9dUx72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E8C606A31D;
	Wed, 16 Dec 2026 15:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KL9dUx72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9050A1F00936;
	Wed, 16 Dec 2026 15:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433229;
	bh=vv0C3rpEu1D4we6lP2hyTwMYk9PS3pRD5dvL1B57Cfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KL9dUx72iyd1NEF6o9dq0UDnXfXiMRmm4MPBWPaWxGjJg3pH3l9Zf3+lLVsU3K7kw
	 cAFVaYLb2UWLnRnUrnPS0FI4Oxe+7FgxJgPWpeEdRqiNKGjgyetArZFJNA3PYGBzsj
	 iw8wbSClK8a+Ru10RG2T1XniI+6CBGYxH11UR77E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0131/1124] drm/i915/guc: Range check GuC-provided engine class and instance
Date: Wed, 16 Dec 2026 15:37:52 +0100
Message-ID: <20261216145345.880790543@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 32d722c378e84..04c2a356f0a83 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -5306,10 +5306,16 @@ struct intel_engine_cs *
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



