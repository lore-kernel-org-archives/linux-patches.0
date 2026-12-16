Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435226;
	b=uUBuOM4s3eCQPft+3I3alwVwjYbuZvSQ6RgdvQu5etjbriBq+RhwBztcvACz8D+V1A2Z
	 QCV7FYpoY1UY/uUzGQBUjSjrWgqAUTtZ3T6ZQeayZm8ZW5fOqWgxS5XP7w0+Xzh1Ennka
	 IVYYsuwmZJWTcbTE1CeTV0uZLXIvuDZDAlj1FH6feBi530n9Z4DdgKeinJqp6WtKlwQ/J
	 CrU4gm7A1DeJGa6eTIGz2O0wXE2rcCqz9QhhoKKOL8EouBXTVO7QeJDvMEnaAzkJsNOm+
	 V9s0J2+sCrLAhjhMXRikFezhY3njUdsGCJrcbt6lBl2fMNS3QZb7SEDHY4rqGIcf0KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435226;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o6srkMeBxKs4uDMAmjKJdlSHKiHlz3fnla7FvQ+7j+0=;
	b=og2WR2Kn804QFX0lgXjGJ6nGpFfr29dCkYIYX+aG7HrFHGqOnju7ULHgVhh78qUjH15m
	 2+zLcSl0tgGkFemhz7PgUbMwcefECTaKt59+7fHIKYUOXRMRaCP1RUlBdGfpC6JBvrvFV
	 tvUa8kYTsPfbWiw4gyu3+GgyIb8xfoENQm7ilZ4jIbkyeGnWdJsjQmaYaIJlFwPG73z2R
	 XeVYv8mb4XFgrCa14O9+rx9x95Z24h9tpL0mVKQyw6KlSFunh67kTcmvK0me+zjJzPx8F
	 /XmVJDVvbBYZlcjxYuf0+4KvcE9ko/U8bcmVXNZD2hSMRrBLW5NMnxWYN5/uI0Humew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QSbu2HEt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D31606A320;
	Wed, 16 Dec 2026 15:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QSbu2HEt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98DD71F00936;
	Wed, 16 Dec 2026 15:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435226;
	bh=o6srkMeBxKs4uDMAmjKJdlSHKiHlz3fnla7FvQ+7j+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QSbu2HEtKo7+TaiC3sN7R4AWX1THL2sWuNBH3tO/KMLuuK16ucHNJqOLrQPLBmph7
	 EXNv+ptx6ZKqSDxujuKx50HXmtnS6li6dWtLUJo2/YM8ARrtyzvlQ5x0z8/4dbCiPX
	 9aE2IRX2UpavI4dLJW1OOLqIKuglgzh7EyhFiVYA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0625/1124] drm/amdgpu: fix NULL deref in error path
Date: Wed, 16 Dec 2026 15:46:06 +0100
Message-ID: <20261216145358.285219258@linuxfoundation.org>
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
@@ -2681,7 +2681,7 @@ int amdgpu_vm_init(struct amdgpu_device
 
 error_free_root:
 	amdgpu_vm_pt_free_root(adev, vm);
-	amdgpu_bo_unreserve(vm->root.bo);
+	amdgpu_bo_unreserve(root_bo);
 	amdgpu_bo_unref(&root_bo);
 
 error_free_delayed:


