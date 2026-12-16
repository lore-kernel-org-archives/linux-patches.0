Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435279;
	b=wwW++2XvCZWauFZ7133mYvr9qwHrLjDkZqsHvJ5GMlJ02ND0LkZCuTr+GHxi1TSbbN4z
	 LEKxSMVqy3Q3nFTM3XuJRSnPJsscr37HQrGgK+ZhMb7hvrut94+YAvhlmIxuY/QQtFHFu
	 cvN852k8gaPdP2LrE6MuO2fWe7IMlH/LsKiJR9V3qUYLp5kg/1kbcTSI+2rKSq9qScQDb
	 qa5F3zryxwn30QIGzAtwkWR4zsEIln09X0AB8KrUYaGX6y6MKf2gy5fg/FAfNlNQIFlA4
	 NMNUg5VJxGccRs/CNicG5I0j6SEkiaOW3AJmZ4pQMtX90aqyZaQ3cFNAwyCDebwTvKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SlQEnAdh3Pfkl+u/efj3qvqcjwYPtsIfmA5M/nPu67I=;
	b=iaL9XH9CzWBfbrILZNt+3PiNNK8a3DZPGywYgnhon2kD4PcvfofpG67wBpQcTetzf2WY
	 eAmVzf5hnjSzOs/+forTG8ZHzN7CAOaOG9yPkyeqCWjNmVg+EUehUnKZFjEzvfXg9WW5K
	 lRTPSiBIqow6ZFAyz2afNKk6miOVf/8/BneE0VXQGVOVX8pexmhoWCR/bZpYPhyh1/5ax
	 p8z9JA6RAE1ZPgP09hsL+vws9rd/bp+ZAccyoYxVLa3/jSvqvvishIqoOY90jvd8lnguH
	 Gcs8w3UYSK/7i1X4TXO89iRyqQxo13SWn/587Ac0VK5tf7YhL2x21DmzY4WCsRZT0Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T5V41TXH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308C6606A320;
	Wed, 16 Dec 2026 15:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T5V41TXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DED1F00936;
	Wed, 16 Dec 2026 15:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435279;
	bh=SlQEnAdh3Pfkl+u/efj3qvqcjwYPtsIfmA5M/nPu67I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T5V41TXHX9zZA0Z8pWeJ2PTcHIzaS3hDIGskslhNEswX5FyLBBAKUIoNQUAUa7+Xs
	 mKVXO9eb2yB647815ByaEMLV5aFzVH/WvT9LhDqji2L71iFMP5FufUsuzYI3xP4uFQ
	 o86abqwLvW9CSyIJSN7d0/E/o7g/mW3507L1mf4E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Benjamin Cheng <benjamin.cheng@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0616/1124] drm/amdgpu/vm: reserve TTM_NUM_MOVE_FENCES in amdgpu_vm_lock_pd
Date: Wed, 16 Dec 2026 15:45:57 +0100
Message-ID: <20261216145358.050994896@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Benjamin Cheng <benjamin.cheng@amd.com>

commit 27612b9588d389f51c1e58815ded7ce7a10cbb26 upstream.

Page table updates may result in PT/PD allocation, which can add up to
TTM_NUM_MOVE_FENCES to the resv.

Fixes: 897ee11ec020 ("drm/amdgpu: create multiple clear/move ttm entities")
Signed-off-by: Benjamin Cheng <benjamin.cheng@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit d2a44d97c3c68ed764496a71e747b869b75220a3)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -460,9 +460,13 @@ void amdgpu_vm_bo_base_init(struct amdgp
 int amdgpu_vm_lock_pd(struct amdgpu_vm *vm, struct drm_exec *exec,
 		      unsigned int num_fences)
 {
-	/* We need at least two fences for the VM PD/PT updates */
+	/*
+	 * One fence slot for clearing newly allocated PDs/PTs and PDE/PTE updates,
+	 * another fence slots for TLB invalidation fences, TTM_NUM_MOVE_FENCES
+	 * for validating PDs/PTs after eviction plus anything the caller requested.
+	 */
 	return drm_exec_prepare_obj(exec, &vm->root.bo->tbo.base,
-				    2 + num_fences);
+				    2 + TTM_NUM_MOVE_FENCES + num_fences);
 }
 
 /**


