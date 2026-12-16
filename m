Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439071;
	b=fUQlSjJ/0zKToWpw7Tv7QSNmstBwoPcFS3vNnoZ3jjMJvo8ncYb6mrNOnEYM+RFU1KyL
	 kbVsUavg9eQxHyvljuts22EOBRsiYiw5VWf/UECNjSyjDc2xvlLwZ6zvDajE4B9sGCX1w
	 YR3le5bka8Z6+TdZOJbKzGN0LXZGWwrRiRY6Y0bGHoX83YJWe2hrfvsQTHd97DY5GxRjV
	 zwGZ//wsQ1xYwrrAq6vDti1fMGmAMDDjkyJRCKMm3YTMm/sYC9XrH3qrDaDLHXAhrkIu+
	 bnc1VyZ202phGcbc4azhF0cdVOqnJfovp/9V2YYa6CH9S4PUmr9lHQUnnyIY4z9wLBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AO37SLDjM51LxaTIDrNNd9Rj5Mubm39sA8rXC0cMFZg=;
	b=os2Gdz3dqVeVCEitEpf5mEV08TQ4HUiGT9U6IP/JSGEjGkkAfgmbtr1jytOfMI3hhn2f
	 wNy4eWN4ygf2KRD4djMVB0aC8iWckLASok0GpDGbK5HQj4cHWi8L8M9m/E1N1zOZyZjHi
	 W3TQqrS+S5EfDiHVG5oC01vUavmDhCnAeXu+ke8TQ5ro+U0dZOCyAibknLFDLXJlaTqqn
	 bRwgwkqkMbWzeLORFP/O6raGxx6ItfwGtlSEo0M5+ggjnVt8qPoZZ3B63Y0iJyMXpGsn7
	 hGnSoSCINYUBopc+NY/h99bRY2hDhbMfqi4Fa5qC5WZb3EkVEMGw6g6F3JvqeYPsL+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SxRFtMXE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072E4606A321;
	Wed, 16 Dec 2026 16:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SxRFtMXE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045301F00936;
	Wed, 16 Dec 2026 16:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439070;
	bh=AO37SLDjM51LxaTIDrNNd9Rj5Mubm39sA8rXC0cMFZg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SxRFtMXEJ5d6g5Y0RIGcfJMHW+JQcpddUtaLxw0jZvc1A3U4Ufyc9zQX6hmRa9KYR
	 bXHvhfVY1Alc/6pDZWjant05pxk2MSvhdmWphYtWUnQHQwC3OmbacqzjShaaWyFwSv
	 /tjTc5h7VtrnZNpe79Uo15/2swNy0b1QSBtwuSpo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Krzysztof Karas <krzysztof.karas@intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.18 568/986] drm/i915/gem: Free sg table on failure to acquire second folio
Date: Wed, 16 Dec 2026 15:47:07 +0100
Message-ID: <20261216145342.532091631@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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


