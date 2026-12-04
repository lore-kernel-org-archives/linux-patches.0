Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382102;
	b=jPXHONQP7EwAaeUqupgtrmU8SbUDbgFjcj2mUDEiqu/WMbNgiw7AFU/heWcq7Oi0qHM3
	 nCQUZgAfgxBqVsjOHf5FmkxtNGbzlSdrvWP20U72ahu6+RTU51UhSPsQzLBDO0Hx/ngfm
	 pBwxOo/bq/70WV0JbcCzL8vQ3k4aG/VNb8IWezIBVQFTOD5o4Qu3acewLzgUxA54afkIP
	 x1xVwIpbOOQCIuUerxplo4xUDKTb3uzuv5wQwmraOrWSo+m0vJ+nk87SuaBmAIrm+WVUE
	 UueNU9uA9D3NYK/6SQyuVIUFYljvnlwfAlc3L/a4nYneSKljgcihU0Vl1WqBYpLQRIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fdcd6OhMoumKRqXotwKF3FFoEo6XI2d4HEN36IdPOHk=;
	b=KE0QoNYrAgiQtVuOQJsQY13rlosMpCeBtmzJJhcX+fmf6hCJpGBhNyZBp29XH1P3T7Qd
	 f6H246kgZwXxryd+L7HP9nPaAmPDgYk17j6F/TOrVwPYDddYc+LOQ8W2gIwocXDtdnOGU
	 aNqVAoiaNF4Q1HrUvS81gr+0YQX0T9psswKc1qnk+U5uLSlNrXgV+1bWXoGvnUr4gCdr3
	 qbyP22M3nJKxb9nFI8kwNd4f+SupO+syNc3Bw2qg0URR1tbI57a5DICM5/WZF1YJ2sXgH
	 BZyjwVGhL05/+2ZV1Mf9CzemuhFXToYewEkUv+XC4R1qEkAaExV1X1DzABX0ogH/cWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wb3j8A9y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FAE606A32F;
	Fri,  4 Dec 2026 11:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wb3j8A9y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29461F000C2;
	Fri,  4 Dec 2026 11:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382102;
	bh=Fdcd6OhMoumKRqXotwKF3FFoEo6XI2d4HEN36IdPOHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wb3j8A9yi8o0+DKsUoU9p8D+mCz+ARar+8Q1qvCMpx3hvyoL8EejHQbJzUbYjyN0j
	 RYS66mMnGAcqGiitL1LkpsYtGdju/1ub9SYggeOIil40XY7LWLH8TUy/zay5iDWDrf
	 e6ufzPPBfs2QB2ZDhBiI0/rWDjv7wprGRkmcusLQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 308/703] bpf: Refuse mmap() of a part of an arena
Date: Fri,  4 Dec 2026 19:03:27 +0900
Message-ID: <20261204100635.966565770@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 0cd1f2029b1b9fd7ceb52e3dfec181452cf20be0 ]

The first mmap() sets the addresses of an arena that has no map_extra.
It can be shorter than max_entries, but all pages stay in the range
tree. An allocation without an address gets pages behind the end of the
mapping. They can be mapped behind the vmalloc area of the arena.

Require the length of the whole arena, as for an arena with map_extra.
libbpf and cilium/ebpf map all pages.

Fixes: b795379757eb ("bpf: Introduce range_tree data structure and use it in bpf arena")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-22-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/arena.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 3d3bad292bad0..5d0cb5917b3dc 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -335,16 +335,13 @@ static unsigned long arena_get_unmapped_area(struct file *filp, unsigned long ad
 		return -EINVAL;
 	if (len > (u64)map->max_entries * PAGE_SIZE)
 		return -E2BIG;
+	/* each page in the range tree needs an address */
+	if (len < (u64)map->max_entries * PAGE_SIZE)
+		return -EINVAL;
 
 	/* if user_vm_start was specified at arena creation time */
-	if (arena->user_vm_start) {
-		if (len > arena->user_vm_end - arena->user_vm_start)
-			return -E2BIG;
-		if (len != arena->user_vm_end - arena->user_vm_start)
-			return -EINVAL;
-		if (addr != arena->user_vm_start)
-			return -EINVAL;
-	}
+	if (arena->user_vm_start && addr != arena->user_vm_start)
+		return -EINVAL;
 
 	ret = mm_get_unmapped_area(current->mm, filp, addr, len * 2, 0, flags);
 	if (IS_ERR_VALUE(ret))
-- 
2.53.0



