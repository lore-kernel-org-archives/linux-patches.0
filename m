Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435184;
	b=3NeR3GcDE45q5jM2wN2RBY/1V//sk1WezF+1FEanEvwqEw7of8KH6DAl4xU8n6MWwfN0
	 zlPdv6MS6SP0tcjwFrYUPyIyTxbyzHCxONk2tb8ctUPaSXIbQQiNE1YIxJWuu4rBnZD9q
	 AA3IAET2Wtc21r44NYgZydEX57Tr4aO8YkZPfMmwwXoL4gDhNERMLS1vUgnfXATmN+rIx
	 qQmHtmY7cSKmo7nRHvsFmCp1Oix+gzwjuSZUNjCWOpfEvJ6sy/oXxd3CXR3+TQ4RLHgVx
	 S5po7eBkRhLUIu+XOEqIodRqBMpe5MSkSL5Zt4vRbSc5oSXkDF40btHMKWvo9vcSWbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435184;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6JdOIGyXDuS8UtdNTuyY8C8v+D1NtgSWj/PBXmOxgYg=;
	b=yRnzI87Zzp6PTHN5xBl9LgiBGXrNRYrCqfajkyFV9zw8ZKYw8q4M1hcq7UHT7prrUJil
	 c1h5XhITwBOank6UuRIIKuTCgvVUtGVdRZFrfF4i6iHysa5VNryUtG2u7YvJAMBYMBnLR
	 c6L5iXUZzGKrEEsyyF4NgfgGi8cY8mU/IpEI61N4LQvHVQr0e7yqhz73qBUoYiiVixzid
	 Wyf7MMDqN+iucRDB/Ar5dANg6sNrcCYafjZT995BlFMDhADgTTxFRvGDhSoUlG1TOROX9
	 ZhkzolLEBWB5WMDV+/CJQx8pFqNza4IwVJDd1TyWc4zNNJL+g72jHyZ8yfzPVHgs/Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zk6KT7my;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686F6606A324;
	Wed, 16 Dec 2026 15:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zk6KT7my
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1A691F00936;
	Wed, 16 Dec 2026 15:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435184;
	bh=6JdOIGyXDuS8UtdNTuyY8C8v+D1NtgSWj/PBXmOxgYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zk6KT7my/43qVj69lngJaH/95apImDFFCHSy/Fpa5z78fOCDHRjrJyzTUxhRqKVbO
	 7KACfmcZxw1VjZWsV8t/taJpcXOMDdbP66W9E2uPzZqrngSlVXTLLPJM/PvMbSaxG/
	 ztHAME+z6Y1Ks2VYFLbT2MhYRLY7ppYlv9CBrUZE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Benjamin Cheng <benjamin.cheng@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0608/1124] drm/amdgpu/gem: reserve fences on the VM root PD
Date: Wed, 16 Dec 2026 15:45:49 +0100
Message-ID: <20261216145357.841535093@linuxfoundation.org>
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

commit 1893e8261de741e97e572ebfdb610e08b3953363 upstream.

When creating a BO that shares the VM root PD's resv, TTM eviction
fences are added to the resv, and there is another fence added for the
BO clear job.

Signed-off-by: Benjamin Cheng <benjamin.cheng@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 6b69c31ef097bf89ce1ba28c58ec30435001d526)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -475,6 +475,14 @@ int amdgpu_gem_create_ioctl(struct drm_d
 		if (r)
 			return r;
 
+		/* ttm_bo_init_reserved() + clear fence */
+		r = dma_resv_reserve_fences(vm->root.bo->tbo.base.resv,
+					    TTM_NUM_MOVE_FENCES + 1);
+		if (r) {
+			amdgpu_bo_unreserve(vm->root.bo);
+			return r;
+		}
+
 		resv = vm->root.bo->tbo.base.resv;
 	}
 


