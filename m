Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440184;
	b=Xt6XiPrdLuOOuVSHT4HROivQHGtBz4pqhLIh8ADAg41H99kb2KCS9Rg/UMgjtkN9ZePo
	 JZ1kOlM6S86xj06ghuYqc2bCzPFYbmuQ0vPFwj7N5bKv+W9w1xdXtrKel3mPq73BkRnEJ
	 6III5oxccOxjbwxzDLg8fQcmthcL5sK6KWsQ/iiKbBeidOnpd3UuYzFCYMegCKIii4qat
	 neAvPnonyOySh2ja1r2oPSMjy3NH//coDkcSxJxnt+Qj+qGX514TGJsK1TyR8OymsCYXj
	 uelsxCfyiBP+5o6+oWZJiRhzdB/OIPkv8jflrwNJuNDgBtqiYmQ53q1XWmhl0GaMICQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440184;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LzNPsBTAGIYtioJpbKw5j7vOgL3oen5nzFhe+Mn7L60=;
	b=ZqHRd9y7Q4Cs376Vboj4ugWK1kcfO7LPdtoBAVdWxgvUNnmmYAiZT5/sIioFFcNv3yTc
	 a1kIAOvpKCN4dxdf2SjnsuLL/XKvkEQfjYRRgv7/8aQ3+rNljzY7J1OYDm1Oa8uUpY2el
	 //6esbFt1moLE4MT7RU92WoAYKwGPAlUegAi9hh0YWsmBy/hpilxAL/dc1J+oLmJp+qCm
	 /e5L9aZwVBDZPjBASIxWS05Qyn94pfbKbtVyqCLv08F6bdMCQVHeWv34QYoBLukRAVMWl
	 W3o8613TI93d094zz5qojRtRjm6H/HS5zl3xQeygq+7AUm4vn69b8A7Xur1FZAPOYqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pZCAveoL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1091606A331;
	Wed, 16 Dec 2026 16:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pZCAveoL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E70631F01562;
	Wed, 16 Dec 2026 16:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440184;
	bh=LzNPsBTAGIYtioJpbKw5j7vOgL3oen5nzFhe+Mn7L60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pZCAveoLn/3I3FG4c4sX4GgKf4dVQKrArOqgbR/pQKTiZ67KQZ+64qcwXNu3KPh4D
	 nlEcJGi4YDyqbbn9bkWfnVMv7axctMWWzKansX78jbhEc5NcdRfvVEpRY67BrErL4e
	 5mJ/8nV9ptOhA81kKvbf1FLXTfRIlMwA7zmWmC0A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 925/986] drm/i915/gem: Use simpler versions of min*()
Date: Wed, 16 Dec 2026 15:53:04 +0100
Message-ID: <20261216145351.148789940@linuxfoundation.org>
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
@@ -151,11 +151,8 @@ int shmem_sg_alloc_table(struct drm_i915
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
@@ -166,8 +163,7 @@ int shmem_sg_alloc_table(struct drm_i915
 			st->nents++;
 			sg_set_folio(sg, folio, nr_pages * PAGE_SIZE, 0);
 		} else {
-			nr_pages = min_t(unsigned long, nr_pages,
-					 (max_segment - sg->length) / PAGE_SIZE);
+			nr_pages = min(nr_pages, (max_segment - sg->length) / PAGE_SIZE);
 
 			sg->length += nr_pages * PAGE_SIZE;
 		}


