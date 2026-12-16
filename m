Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445233;
	b=cWfIYKntb0aQwnQtVX/FG98QWYDqiMTrVNTItLG9eVbx4byg3GaQdwkldcx8EMOWrzy4
	 9WRH7bLynVi2fYL01533xR9MGa9YvhMxGEgRcCYpfx0ooY1Sjb/abn9L7a3GhcWFY/bU6
	 7iJ9Q/XXumam0ZII2mQBw4ZkwrfNUKFAbnipyLHuPTY9MZ24dRvjWZJkyKCIp5EJ9Em1o
	 VGMnMQRrEyR8URAfgWqd8NpXatXnQJiFGEmKdc1OuOXWTzXGYitg9qmAIxcVwMBekq6Me
	 p1UVR4ahubKPKR0qPCnye+AsaIz5qmCYXAxxa3IBgMeH3kujiV1lqBTcudTkMSB9Uhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445233;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fr87h4RhquVyqtb6IslW+9wk/oZ6PgJg+a28f5pAoYg=;
	b=cc+c87j2BuUsk6XPzl+isKQq+WkpeGFIV/2FGpaEBgVW9+fXZr/5MWzpbyzq0/fdOAP4
	 lQ8TGdFU1DrqWfws0bipHtKfwt6TW74AXtFdIe/UWJYrI5utyu9KBC24fL1dw4WJIpsSx
	 xtcgUG381Fnz5ziZusqwShGAJzSPziYcZ4N7M1GCETfbA7K1S55wXFs/TVPYzoMcCxeZX
	 i/ZSeMxC+vIK/05P6suApLpVXalP/v4Oc+OurMh67tpC3bhr9hCao4FYXzxun37b2/4ot
	 R6+EyShFnS6sh/PXoxxKR2f8uZHhGxGClG7FpNNSMwGaz0oESxa35fsHlFtL5fiEp3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TE2OvDXx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8B6606A31D;
	Wed, 16 Dec 2026 18:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TE2OvDXx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD91C1F00936;
	Wed, 16 Dec 2026 18:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445233;
	bh=fr87h4RhquVyqtb6IslW+9wk/oZ6PgJg+a28f5pAoYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TE2OvDXxMaGIkAii98uI6WzAW7R/eUa8CR1TlMpFBp00VJUSbm7fNfs/1bi0ZFDv5
	 yC1xm1RmtCZZJtUdyipO9X2O9LsGT+vtB7o08bcNu2YKQzs4jbQxzAzN+r6hiPZIN+
	 RIbB2MZDi+GsE2MaUjx9BmLj0HjQHbgltB3hKqdg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Krzysztof Karas <krzysztof.karas@intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.1 387/540] drm/i915/gem: Free sg table on failure to acquire second folio
Date: Wed, 16 Dec 2026 15:50:44 +0100
Message-ID: <20261216145256.991972786@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -166,7 +166,7 @@ int shmem_sg_alloc_table(struct drm_i915
 	return 0;
 err_sg:
 	sg_mark_end(sg);
-	if (sg != st->sgl) {
+	if (st->nents) {
 		shmem_sg_free_table(st, mapping, false, false);
 	} else {
 		mapping_clear_unevictable(mapping);


