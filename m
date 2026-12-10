Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910117;
	b=I3QYz+gtPeaT7EPfaPa74LTa40FpscdwocYWdYKQFM6LFyAU0FkhMEN7BEynFdr4IU2y
	 +zqR4pmEvRgYRfFAUwFvOx/n7tfF7kZW3aE7EI2lv8tPhtImIrg/KbcnP+6b5oOA0tNKE
	 lOFJvsPW1zHnxmIz1vAvWNmTxsAx4J1DLpvmlh/rqSdZ9M+uUiLGqEmlDSLTBS0NVdoVy
	 WIkraAZ9t9403YrE8FzSbEf329irzs4KycgNoeLxrL5oA0MUjp8YDOcJZf2i3LEMB1OUj
	 pby7oAN8fJBMnd9WUHF4QgMyFierUh9AfGxOARboefiJn9RcyCD61Y/N3USv6+lK/bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910117;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WlLw67I9EEXqVq5ZJWR7FiHk6Da7HpT5ejJqURpDetI=;
	b=PPorTYwNbzmjtTSONyz7Doqo6xUhMilLJ9U8vPOS03ijVdBTHm46X+BL2i//VOj3J6OV
	 buZUhYnrghIfRDIoTFzobZ5ScH0UlZVd3sr2Qb7WGgMIiDvWTMV5wcg385qEYERMwV/9j
	 ZNC6CRNYp5PAAbocG/umoqC6j/nLJgMtd2FoXDDA2JqLDDt1aTKh9P5Q4vS68KjHWWE3E
	 HT02RtstKoMJY1vNJTiWohSvPGRs9VM4PA3IzyEn2WKszXSaIKxRd/YsIupXHiiZsjXNd
	 SNnG9RNQiHaqcrcv3aiYCG18U12VL0ANUVVZX/7Rz7lCGgIekx/ljxZ3J4gkmf1gdwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=venYoDl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4239D606A682;
	Thu, 10 Dec 2026 13:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=venYoDl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E1E1F00AC7;
	Thu, 10 Dec 2026 13:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910116;
	bh=WlLw67I9EEXqVq5ZJWR7FiHk6Da7HpT5ejJqURpDetI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=venYoDl0YH0VETQ9WxJxkq1bqzh68g38nQqQGnmAw1FFD8ruJ3P5aJlFsc2mVMgvv
	 v0oaFpMDv49MaZfynZxyPGKK8PSnpI5OMgSZftfFH68gtc6n6Exz7abTOFC/qdR/Ft
	 iJIPGRRiiNGgbuf4fR0v0657RVekBmVCY6aHLpHQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 002/588] drm/amdgpu: clear the entire mapping when partially unmapping
Date: Thu, 10 Dec 2026 14:31:14 +0100
Message-ID: <20261210134032.044316359@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index bedb5997ec028..212ff93eb94ff 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2085,12 +2085,6 @@ int amdgpu_vm_bo_clear_mappings(struct amdgpu_device *adev,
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



