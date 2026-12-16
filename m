Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436551;
	b=KYvPGcfLfqE36KejWG1cfvlh00UE8R2roPwmNulM6wiZlWePWPB0/wgJdFFa2TJLULQA
	 TpaFTh4wfJBpJW/dXvBZ9Bvzy7vlahZlAQqedElsmfDK7Ca6xKE3N3KtyN5smMI3PpPfJ
	 bXUvpJAu4py5nICIXGi0LKvo0rmU4YaeK422VismBgtItqrEAkxSrMFNR4sy4vbOFiAqg
	 eqLG061t4eJGaQCi2jNOEEikdh5TWemH6pcomh/TGZlp9PVRiKZMeQcpQzJL//qfv9gbu
	 L4pbbgU7lueg8BWQWDY1OHaEg9YohZdEfaJlPBsxD4DHJfsrJpNXje3vOi7fZHzPrbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GU/0LIhZLpLbD6EouebT6/AwbhJHm2MStv97CVrgzs4=;
	b=BVhv6aJz+7EFDVhDlhAwOLakDQ8SwlIr1jjpMdIhB7L7rq/wcgbP5jM4HfVZblK/cba1
	 9LhKBI7WHwX6ZxOPBE0F7b6PMwtLMeZd0ZMQZwKQRAzfJHTOTrNoQ6JUYlZyWHqTc2dvX
	 NcxcJPubQOkDM6kTiAysHtzp+gHPOZu9kBPSaR0J3q+pEn4uEpnhuUP7bzSRYYMWfJbl/
	 1Io9oC2qXAVResnxzyzKJ70I7NJayU6DWhqemf/fitoAjxRM1HUFZXi4JWN7AIKSo0loT
	 oklroz0Y51Nv2wRPGOD95+ZAo9/Ws1A+h7CXMHie92OsQ7c/qMWmLWGCGG5XApR/Jjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SFrtZi9I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67949606A320;
	Wed, 16 Dec 2026 15:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SFrtZi9I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1E761F00936;
	Wed, 16 Dec 2026 15:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436551;
	bh=GU/0LIhZLpLbD6EouebT6/AwbhJHm2MStv97CVrgzs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SFrtZi9I469O+g1SEPfiLAHdpRnLApJNQsbKQ4GkhUQnWt9ovETHbw2boUF1pv9hN
	 n5dDl/tF9PqJ6yC25j5rxgiGCxMgxqo3fn9ixv8NmTjDMwqaqY0FU3y3E8TWoGoXPO
	 uBraP00bupV3ya9tOQ8rXF6Js9g6pMDJsRhwPG8U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1095/1124] drm/i915/gem: Use simpler versions of min*()
Date: Wed, 16 Dec 2026 15:53:56 +0100
Message-ID: <20261216145410.267701409@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

[ Upstream commit 7536eb9ea9058ce0dbcce7c862e586c2034a4c6e ]

Instead of harder to read min_array() and prone to mistakes min_t()
use min3() and min(). No functional changes intended. The types of
the values are unsigned, no side-effects are expected.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andi Shyti <andi.shyti@linux.intel.com>
Signed-off-by: Andi Shyti <andi.shyti@linux.intel.com>
Link: https://patch.msgid.link/20260825093552.4088094-1-andriy.shevchenko@linux.intel.com
Stable-dep-of: 30a4416d49b0 ("drm/i915/gem: Count mapped pages in a folio")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c |   10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

--- a/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
@@ -153,11 +153,8 @@ int shmem_sg_alloc_table(struct drm_i915
 			}
 		} while (1);
 
-		nr_pages = min_array(((unsigned long[]) {
-					folio_nr_pages(folio),
-					page_count - i,
-					max_segment / PAGE_SIZE,
-				      }), 3);
+		nr_pages = min3(folio_nr_pages(folio),
+				page_count - i, max_segment / PAGE_SIZE);
 
 		if (!i ||
 		    sg->length >= max_segment ||
@@ -168,8 +165,7 @@ int shmem_sg_alloc_table(struct drm_i915
 			st->nents++;
 			sg_set_folio(sg, folio, nr_pages * PAGE_SIZE, 0);
 		} else {
-			nr_pages = min_t(unsigned long, nr_pages,
-					 (max_segment - sg->length) / PAGE_SIZE);
+			nr_pages = min(nr_pages, (max_segment - sg->length) / PAGE_SIZE);
 
 			sg->length += nr_pages * PAGE_SIZE;
 		}


