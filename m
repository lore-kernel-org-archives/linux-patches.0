Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439005;
	b=ojoCEMLQI3LJM+OEnUSIB7QUJwZZYCJAe8JD8Npt4t+Fkx/pSy9vCipnPB7YqBHxnmBr
	 p0sr5h6eKjXtMb0n3SlQY2qS861WbiErHEPdgLeHbMzWPsQtDi5zreD2z9VLASymPvIdO
	 k0R9QsB6139DCEamnfDwK11945JdwtH+TnED6bXbvxCfY2XgOyQTQ6D+iiCH9QIlDn/0U
	 RGpCr3ndjIc6LHMID+GpZKvyiTk2VFTxAbzM2rZwY4YeEZkYoFwCl4cYW9twlQSoA3cmC
	 +NdnBoofgAhgPsS1V9K/HCsCjrrV+IODFxQkJBfLK1nVlyLQQ7D/uqoKiJ7Qi+VH4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=735ZtmjNlkUh4DgoajBe1Q++1RkmjClMZZLPg78xHWM=;
	b=EbMrz1H0SwejGQ/Bi8iCev4AH3zl/HnBrBH61sU3TkCPBYmkVpIpBoOmrQHeVKb2aXbh
	 1djEetBBKGoh3FQD0slFQiGs7h+DO2NQPqkiX0uS5pgxleeEVn2WhMfAPGlSQqzqmVyf9
	 xzZWv/raKtuOgHaLN5vmHl7FTlFZYIGra2wi2v3ZLIOemooouLyTSZAPgiM99q285J1Jd
	 pV6PbDJZ9uSL52lct9CczjeY6nDMQoeSj4sM4XdHQ0zzEfJlO3lMVSLQtK7CpVDtY0QX4
	 pNTxLa5AZpt4KvXoDNrYO5TjbraRkB5GlhyjGQU5IU5XHXKhG8KSlywBq1UZMW9ulhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdKzvd7a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D396C606A31D;
	Wed, 16 Dec 2026 16:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdKzvd7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C13A1F00936;
	Wed, 16 Dec 2026 16:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439005;
	bh=735ZtmjNlkUh4DgoajBe1Q++1RkmjClMZZLPg78xHWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YdKzvd7aUboycgEELiOyohRqeUbD6j/roCkmck2XCw9L+kZVdlMbiTaCCD/NCsHOp
	 ENACJwqBuoChrXa9cBWFP8Gnb9LdN8Ovpoj5rNxRVSTMx3HJ5r+pGroDyPMI91kyhw
	 OnlUWa3kVaB2siNd/u4fhwE1rmjsLMwIh3hOmcMA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 543/986] drm/amdgpu: fix NULL deref in error path
Date: Wed, 16 Dec 2026 15:46:42 +0100
Message-ID: <20261216145341.972627485@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2669,7 +2669,7 @@ error_free_root:
 		vm->pasid = 0;
 	}
 	amdgpu_vm_pt_free_root(adev, vm);
-	amdgpu_bo_unreserve(vm->root.bo);
+	amdgpu_bo_unreserve(root_bo);
 	amdgpu_bo_unref(&root_bo);
 
 error_free_delayed:


