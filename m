Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441671;
	b=V0H7ltJxzMx5DyLwqzEX8k8HqVbiTKgA8m9SzHcGWiaCswl1D26X8Uveolh9cL6YQwJC
	 XDGP1OfQ7spbxIoLBcIHMM3wCUjIXFNKxq62Bt4j8od033ZMPoPck8v5vLhjIIKG6Smq6
	 w7adYJu74QIKNXiL3daRy3FCflELw1Gy+G70Ar3MVhENf2t6OqYHJsSZkJ2aoikSX1Ig0
	 NH2cdbYDndw1LTXjUwwEKvle5xMNBKAAkWfQYMNdv4/6OGNBeaYlFmoThm35pUBMkG/go
	 dA2d9uHDieKAuAHBlUdH0WGwE1HA1x/+yxJPJOQ9Y2q8kCpvocCbczusbaUnLr+vm6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N8ZoW7LWhBFcraebmDwR81X155AsAfrxtJlxRPRyXBU=;
	b=dnq4YCeGIPSX2KmlvfKQ6AtHPv2eWDhFPGSHktKEp+HRRa/Fz11i7A8K9fO+a9/OnT05
	 Sdp/PIkyEqrqXvsbJzGiRVt1+xRGDxdv3zfeUHuPkmVU1vDxhPdnWXK4cs2+Ag2z3w+wp
	 DJ8nIZXLFcfBQcNzbg75uTvSDcrP7Liejb1iHDUsVkl5c6Lo6AdlPBiKDe4BnLLTz7U2O
	 dBAVwRmyOAFrVKjZH/L6k8PgUGAu6YZWlsDAE3/mzDMLLaPh1ngo3y0gVij1ME6scal4Q
	 GqmvXvIFkDHXtZplJMUJkYb2710WLEBPgGDgJxnfqvgfOfGVyPXkupntcWqDxZ6ymMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CH2GYAI7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087C7606A31D;
	Wed, 16 Dec 2026 17:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CH2GYAI7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EF911F00936;
	Wed, 16 Dec 2026 17:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441670;
	bh=N8ZoW7LWhBFcraebmDwR81X155AsAfrxtJlxRPRyXBU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CH2GYAI7oTN9tIUHSYtqiTx7ORzANADGTmdnbWWBVNFK9k69D5b5hWX8nIxwocRFa
	 9kKXK7o1ojkSjqhlgxzdPtgBjG1ad1yCkklMpAIU4Y0KwOgG1OH0CtTJcDU1AXSRDc
	 QGLw2MXEMkmFfwwl61sZ+pPf3SsT7w5qBbIzAr24=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Krzysztof Karas <krzysztof.karas@intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.12 505/747] drm/i915/gem: Free sg table on failure to acquire second folio
Date: Wed, 16 Dec 2026 15:49:35 +0100
Message-ID: <20261216145319.555517202@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Krzysztof Karas <krzysztof.karas@intel.com>

commit 4d6c459103197d6a7fe77919b11cf2c682fdc0ed upstream.

We should release folios if the first entry was populated, but
loop failed before sg advanced (st->nents == 1 && sg == st->sgl).

Fixes: 957ad9a02be6 ("drm/i915/gem: Avoid iterating an empty list")
Cc: stable@vger.kernel.org
Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>
Reviewed-by: Andi Shyti <andi.shyti@linux.intel.com>
Reviewed-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Signed-off-by: Andi Shyti <andi.shyti@linux.intel.com>
Link: https://patch.msgid.link/20261109113758.1491891-4-krzysztof.karas@intel.com
(cherry picked from commit fafc6928a0626d637a2ff8f055c88534236838c5)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
@@ -186,7 +186,7 @@ int shmem_sg_alloc_table(struct drm_i915
 	return 0;
 err_sg:
 	sg_mark_end(sg);
-	if (sg != st->sgl) {
+	if (st->nents) {
 		shmem_sg_free_table(st, mapping, false, false);
 	} else {
 		mapping_clear_unevictable(mapping);


