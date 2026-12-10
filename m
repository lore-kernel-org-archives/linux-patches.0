Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911703;
	b=RlqVxtRv/f+/VDRbRPJgWuj7SuSFRpX8BBqh91ew7sCvvP9EXgLngeBoai6QWziF3SJL
	 TAQmT84Q/G1rBcd8tm0hqZ/JgOAYC44KXyKs8KHaa/naYhkmirL9SyovCE2wZrJWpuWz4
	 pDdpfjeJTjqnZKnO5SBJDwrUa08JLOHFwt0quFgTa52VYXF8ckdbh5/3fMKSUch+F20b4
	 xG+icLAejlCUGE8D44alVJet0o4hoEFT0il5k2dBu5JLeZ75b1wUZxMmW5AdU3qFvRHFQ
	 IaL7/kzCbfyXxZMg8TWQS8p2v21OSMtBYCb+Hw8SUv0zzkXM+ENClMbMba4Wo7T266A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OebidCVuIP1BGCsBpituBBiVeUTurtIxp7wjxog+Y8w=;
	b=n6XzNa+5uHKpQ9ZEn/qK3TJCitA+C5Q4ONmhi6kndrREyvKDc+PAkjx6auRIQZaQ7t41
	 zTcHq6/J0hACHsvWGEFsbwNygiUZWuyoWUIIyC04IvtombiXRfnZFOdincDS/j1eJV1Xp
	 JdtbjgaXUDrHjB5XYTb3HVun51C/KrV/7A9iT24IEgVo+hxJsJVhPSFRvCni2Yx/vEpHY
	 K0sF/5KkG2cnTlukEiGRoyjLTR/C3rKtIWvYbbSXBwLHXHu0jCM/vEyNRmjHTDVNB8Q6T
	 1PS1kMrZ8Z0NhRar5+K860pwNgxyfXMull7BsC+lFPWHOOkl0pzS6siwrXFBTWefJYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RjPmqVus;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DD5606A338;
	Thu, 10 Dec 2026 14:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RjPmqVus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55C701F00A07;
	Thu, 10 Dec 2026 14:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911702;
	bh=OebidCVuIP1BGCsBpituBBiVeUTurtIxp7wjxog+Y8w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RjPmqVusVOUtlCgpiqqSiSCkmlJAF9N759z03B488FhKCd8Li5c+NlDjUOEHwNKca
	 xniND7TUQ29M3PT8AjVM/LOSpW+KtG85bW/Vrr2Fghpd4fYvTRmJJ5WaC8ieuN4fMD
	 TGcGzY9QpsH06z4lGZvV+Ekuh8vfd5neL/ivzgQE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 052/588] drm/pagemap: Fix folio allocation fallback and use-after-put
Date: Thu, 10 Dec 2026 14:32:04 +0100
Message-ID: <20261210134033.370118969@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Matthew Brost <matthew.brost@intel.com>

commit df72e55e754c8d449321ddddad19a8bd3cb8d032 upstream.

drm_pagemap_migrate_populate_ram_pfn() had two issues when populating
RAM PFNs with higher-order folios:

1. The higher-order vma_alloc_folio()/folio_alloc() calls did not pass
   __GFP_NOWARN, so a THP allocation failure under memory pressure
   would spam the kernel log, and there was no fallback path despite a
   TODO comment stating one was needed. Add __GFP_NOWARN to the
   higher-order allocation and, on failure, fall back to order-0
   allocations for the entire range originally covered by the failed
   higher-order allocation, leaving MIGRATE_PFN_COMPOUND unset for
   those PFNs.

2. In the free_pages error path, order was computed via
   folio_order(page_folio(page)) *after* put_page(page) had already
   dropped the reference, resulting in a use-after-free/put when that
   was the last reference on the page. Compute order before releasing
   the page.

Introducing the fallback in 1. also requires the source page array
handed to ->copy_to_ram() to be built differently. Both callers only
populated the entry at the head of each source folio, relying on the
copy callback to derive the rest of the folio from the order recorded
in the matching drm_pagemap_addr. Once the destination has been demoted
to order-0 folios the drm_pagemap_addr entries are per-page, so a source
page is needed for every one of them; leaving them NULL makes the copy
callback stop after the first page and the remainder of the range is
never copied.

The source folio is only split later, by migrate_vma_pages() /
migrate_device_pages(), so its order cannot be used to detect the
demotion - test the destination for MIGRATE_PFN_COMPOUND instead. Factor
the array population out into drm_pagemap_migrate_populate_src_pages()
and use it from both drm_pagemap_evict_to_ram() and
__drm_pagemap_migrate_to_ram().

Fixes: ddeda6136038 ("drm/pagemap: Allocate folios when possible")
Cc: stable@vger.kernel.org
Assisted-by: GitHub_Copilot:claude-opus-5
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Link: https://patch.msgid.link/20260902063504.3024362-2-matthew.brost@intel.com
[ adapted to 6.18.y: only the use-after-put hunk; no large device folios ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/drm_pagemap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_pagemap.c b/drivers/gpu/drm/drm_pagemap.c
index 4cd5182f82051..59459adf84cc3 100644
--- a/drivers/gpu/drm/drm_pagemap.c
+++ b/drivers/gpu/drm/drm_pagemap.c
@@ -532,11 +532,11 @@ static int drm_pagemap_migrate_populate_ram_pfn(struct vm_area_struct *vas,
 		if (!page)
 			goto next_put;
 
+		order = folio_order(page_folio(page));
+
 		put_page(page);
 		mpfn[i] = 0;
 
-		order = folio_order(page_folio(page));
-
 next_put:
 		i += NR_PAGES(order);
 	}
-- 
2.53.0



