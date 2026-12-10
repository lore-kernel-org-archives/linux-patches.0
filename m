Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910123;
	b=SQdGeiH2hSuug5YOBbP5F+deuHhb63DrvwrcoewXJzbe8qxEZf1GMVTfMg7KbRdqkQ+y
	 BaWUk549Y29bMQzu0MoJkCxgry1C0B/1rQUMpin7BpHk+Yf2LeSrMlkSYSxiFz+LpvI1E
	 GG1WNC8mCw4nLclcufM7+DXvJHuzJAEj6yG0a254kfAYhXaIHY5a/X5TJjyNKDJPCOEua
	 +2+/UiHtX8Hb1YSOHTF6OJpx7Ar7zwD05B+eUCws8nGy8bOyKbGfbEThd9r9Iy95I/oUy
	 wYSsMqbq6a2oAUD6AhI3GSCWHRRsnqJpj7giOkWwy8gCR51fD1X7fyS5CoGTZO3kc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EVYw82ssX95nN1bOopRjPAdS93ZXnpawUptHBOPVobs=;
	b=TIf9K9Vg8W0oy9W6i3mQE5F9vCQMlfP3ItyWtGFZtzLP/oWfvOPHD6tIdCgUfESPP7w3
	 +OOp+tAkjPDvYTWT+5ZN0JWEpg/pkKyG87d8Lz1hpxp8WjoKZV9IsJUJ2bMoBV1hgcXyx
	 YDiA/n1u9AC9uSTf9cN/QbHYK+8IOSNtvSmLOLdjOOjg7pLojfjV2nFqAKD6qdX2lhMbM
	 TY6b+14UHihAuLmbNZUQ3oNaBULwmRXDSPCg/kw5wbTSr/eB/4YKq9429ZE6m5tDt8nI7
	 xDXtptM7nTJNPYT65CRBzeO551AJ2BzUKwQWH+U8obV4QEAJjiyHl/R1jRe9Ra32ANw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=skv2fuEj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42F5606A6A1;
	Thu, 10 Dec 2026 13:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=skv2fuEj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443751F00A13;
	Thu, 10 Dec 2026 13:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910122;
	bh=EVYw82ssX95nN1bOopRjPAdS93ZXnpawUptHBOPVobs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=skv2fuEjqzfCCSVA7Fy125yuBRYjU9HTu1pport+ljG/o8hLxxjxvLp44rZGJaq4K
	 p+ZQTrUEaXT5dz3feU1bzQW8BwXqQzubSDOUHw1DlglI5nykXcjo6jX1h/kpzIyzh8
	 +luRJgyvS5pucPhj4RWBdSDnEncDg1ZSSTOW6WNg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 001/509] drm/amdgpu: clear the entire mapping when partially unmapping
Date: Thu, 10 Dec 2026 14:32:28 +0100
Message-ID: <20261210134023.272366679@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>

commit 8b899b15cb3f210f476e044760f0208f3182f9a5 upstream.

When we partially clear a BO mapping, we only add the partially unmapped
region to the freed list. That will update the page table to clear that
mapping and leave the other endpoints mapped.

However, we move the endpoints to the invalids list. When later closing
that BO, it will simply free the mapping and not clear the GPU page
tables.

Drop the optimization and clear the entire mapping from the page tables.
As the endpoints are already in the invalids list, when that BO mapping
needs to be accessed, the page tables will be updated.

Though that may clear, then write page table entries and even lead to
new page table allocations in certain situations, those would already
happen in the clear path.

When measuring a given workload, it was noticed an extra allocation in
less than 10% of the cases, but no noticeable extra latency. In any
case, correctness is more important and this fixes the scenario
described.

Fixes: 387f49e54672 ("drm/amdgpu: fix clear_all and replace handling in the VM (v2)")
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 3940c19c6371c54a2a503431a4ad736c75cc56ac)
Cc: stable@vger.kernel.org
Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 33ed753276871..16222c294dac7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2114,12 +2114,6 @@ int amdgpu_vm_bo_clear_mappings(struct amdgpu_device *adev,
 	list_for_each_entry_safe(tmp, next, &removed, list) {
 		amdgpu_vm_it_remove(tmp, &vm->va);
 		list_del(&tmp->list);
-
-		if (tmp->start < saddr)
-		    tmp->start = saddr;
-		if (tmp->last > eaddr)
-		    tmp->last = eaddr;
-
 		tmp->bo_va = NULL;
 		list_add(&tmp->list, &vm->freed);
 		trace_amdgpu_vm_bo_unmap(NULL, tmp);
-- 
2.53.0



