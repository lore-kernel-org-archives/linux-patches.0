Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443554;
	b=tf7YBOmnE4djud4NeY6XhEXxrRtn/o4or9sBGMaHJIfEEaTq7fKi71TKWe8P1E+p0aFB
	 gwSZDUEjDxQAm0uuABKjz6H5qBLjLUOg3JDz2MHYAAEsEektzaxehny1/9eReZOE4LW79
	 D7CxB67P4XPsyML+U3TYvHUVtA3u1af28jcph7HdnGgOn7P32gwujSGCtFe4cITpg2loz
	 M+ZuCtNk5Mgt+gbzZlffTktYN5GfquCYTI+waKrCoVoRzCkdK+sxTB7O56w2blKlwYtYi
	 xfKFmuwBOgMvDDfYSbCcEM/IpF3ZfoWfulyXpKR16SdTQ0RcsC4WmNZt6iyScZqszLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=P7/SCBFNfX6uEag0tv0WJiah2g4aNgvh1pc9tG6wHuw=;
	b=eMbuAQ9OJcRRQfFW9La7EZpi2ENJ9QSbu8WckdlK/e0q9xBmObOneHlwFFbKDVgVXSHT
	 cnW/2Ry3YvtAC2Ln24msU1jZTQH87pMAfpO6iB694yGmeZWcW4e8sYxEGhzWaXYh0fE1U
	 DHcSDKq6VioLI8v7K8NBGNCFH1VNSlQe68OSLsBLc4Yss26kbxn9uUIQf7W/wamEPN1cz
	 3Whn/JZ20jNbKHeU/R7hZgDw4AXVFPLWUaD+DCfx6DKZR938gRGUmWmazFsStqsCgmakX
	 VgkSG3YMhySG+/y82ytjd5gRFD29FxDQJtCx3bXnqy1pPiZrMnfhcF2QHox/yASOW1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xTbzTe9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE831606A682;
	Wed, 16 Dec 2026 17:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xTbzTe9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CDB71F01562;
	Wed, 16 Dec 2026 17:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443554;
	bh=P7/SCBFNfX6uEag0tv0WJiah2g4aNgvh1pc9tG6wHuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xTbzTe9YL6hJ7C4IGxSlO9Tti2UcCh2xJYgEGylAB4YXFhkFSHXj2DPSdfnd45USL
	 8WGKKbHIddoNvfUf4GRB1XnmZt1Pio6yHBpAnio1PcvvpBKZAADmkIEnXCGJpmP9SX
	 EJPIl9bs1NZuvMuBJeEOZElzM8e93wvHlUQuCeR4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 427/631] drm/amdgpu: fix NULL deref in error path
Date: Wed, 16 Dec 2026 15:50:03 +0100
Message-ID: <20261216145305.353120856@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>

commit 677cb870c2be354109597428f9d8651208465877 upstream.

If we hit the "error_free_root" error path, amdgpu_vm_pt_free_root
is called which will clear vm->root.bo so calling amdgpu_bo_unreserve
will crash.
Since root_bo is a reference to the BO previously installed as
vm->root.bo, use it.

Fixes: 8473bfdcb5b1 ("drm/amdgpu: fix error handling in amdgpu_vm_init")
Signed-off-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit b03a5b1e3cce7733467d198570e79a4fcfa4cf61)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2330,7 +2330,7 @@ int amdgpu_vm_init(struct amdgpu_device
 
 error_free_root:
 	amdgpu_vm_pt_free_root(adev, vm);
-	amdgpu_bo_unreserve(vm->root.bo);
+	amdgpu_bo_unreserve(root_bo);
 	amdgpu_bo_unref(&root_bo);
 
 error_free_delayed:


