Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444581;
	b=1q9vIv6/83MKhQ3RTt4fBHuWXC4PX5ZF8rJkRmkpS+eejPddsmo28n1FqeLG17isPTmw
	 yhe9x122lUCwv3MVzEOwlMw5pjl70QjtSruS3ny9t8AnmlA3clh9debSJwJ05636Wc6Fq
	 vPGYXX7pSgvhMUSRmMtYbhti+z6rwLkh/6xy0eAlHdOz3It2As+8GBxBiKj+/NLpVzLPi
	 w/JbEUAfZAoHgHzOiGmCp7gt2wvMc2NUQ3/dzhP4TAAn1PW3bYscta4h4InXZZM8maFCI
	 Qpqum3CRhOYbEC6d7kGWGIyljYVBS5qkC3FkWkIpE1XLEdgoTv4DP8I9vS6XiDjzqaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=w8WGecDPL5fVRZ+y3q3Y0QJHZ2dNE4IFfVGndiHDimw=;
	b=F0Rw4FK+6JDvfj+qTYCcl6dNZvz6ZLUKzo3IdnXCPOlk2dUCxrP82WsScRkWZhWlL07f
	 xDBs8VJd6K8UxyQmaCWk2z6de4OX7ZRuqeqJIpi4x2ATbd7nkScJpxX/DdjYDxvxvlbUj
	 Hc1v6mnzmVGUqJAvJgq0C/BNpbffR9AnvqO7zxXZ+5euf1fQHxKJSEqZrh6YqYbAWlnL+
	 MdSAwL5TkUftwQWr0gFSihBE081obJIRbllCZzsU8OQz8/1NUHqul5Z6/s05ei9YcEVId
	 +X8pwSUC7Vsl+boEJF2BEU4DpL3cvVsivTutZA4mcpAWQS3kjPlhpQGi7datBLpcEQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B2byLBSh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226D7606A699;
	Wed, 16 Dec 2026 18:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B2byLBSh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751471F00936;
	Wed, 16 Dec 2026 18:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444581;
	bh=w8WGecDPL5fVRZ+y3q3Y0QJHZ2dNE4IFfVGndiHDimw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B2byLBShE+49mSpPdbzMaLbHsX09CzV8xp9vSQWibCYAzLXwN7uaIH3TsDCWKEfLM
	 /K00rKVdA8hcHT+rEH96E2EQSyVpZWw6nmg8Xhdn1fzSU+/Y9ScH72YQJc5tnyvrda
	 oTICO0IxuhUb8n+cFAZN3jS4ZzkxTf3jEXqz2zg8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 122/540] drm/i915/guc: Range check GuC-provided engine class and instance
Date: Wed, 16 Dec 2026 15:46:19 +0100
Message-ID: <20261216145249.388247206@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 4047b01060d83..f3f6f962dc4d5 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c
@@ -4538,10 +4538,16 @@ struct intel_engine_cs *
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



