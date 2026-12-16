Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435229;
	b=lHiecqbuOm11SugQX3VLG+y+t07YF6gtGUeKgSDqA8hGE/9j0DsBqMRviowe3ukKBsbz
	 GLkI/Z98pO93RRq70NhCfRa8gGEPhE8c4OCq8IEKXDlPgH1dc5AXkfM4EqXadX67Bhn/h
	 6kOCQCloUbBtqA/jyh9K1etHZuwyLB/cPafhCE0BmyXY62UXYVfN7CqIVqQKN4mNQUeG2
	 CcX0qI/W/NoRafOCoP7KoqVx6nGsfdkXvE6+9FOS7+y44Eghb1Q1wI/nKuqPI0+j210T8
	 cgRqbtpJNJUVX4vW5j13qni4xX/MzrsLGkwRIkEH5tLVu1hjvXSe/779m58b52/kJNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=41Vv6EiUF5PE9A1Awf26zvUI5/9/NG+PUJsxHv4cK7Q=;
	b=cqj4pX+mclzHdWDuJDX4+lSckBgi16q/1YBpGm6Q7r6e9iBUpef4Sgkr52lge9NsjE8+
	 4QVHU+tNliSwO0u3KuhM810pJ6KJlpKikP1kdbZ49m4gM3dTK6YBBQbkWPzpjU7AYblu0
	 jeNaBYpCWvCLxsLwdmFImDBidDA1n6apX4UwPSlRcfXDPWVu4KR0iRX4uSMZYjZHJcSP9
	 GIdMKvGKrwGg8bW/91XjAm0nW37w6YJt5YJZAhGqQ9wBhRPHGa4UZ8xB43Dw0iAemn7/0
	 uQ32G3ViaPlLZ1hIDDL8FCfQTLDtJzrRg4VYymLflovOw9+ndGVDqtR65+5uUn9WwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J+BhMeJ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E14E606A31D;
	Wed, 16 Dec 2026 15:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J+BhMeJ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6328C1F00936;
	Wed, 16 Dec 2026 15:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435228;
	bh=41Vv6EiUF5PE9A1Awf26zvUI5/9/NG+PUJsxHv4cK7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J+BhMeJ9n2alOrSa6DalO9na5Eu4+BPTMaFiRFIeVGGOYyf+0e7N0CzXngXPI+ybO
	 72kBkpb5f+IkYKgANJDCir1Xg78wy5gQH3M6Vw8NmTBamYDpoh14H1/5PZzIQBSShH
	 fpKG6WJSqKr8uVSjDEoc3eMon9sABtswH1kXJddw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Ian Rogers <irogers@google.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0626/1124] drm/amdgpu: initialize r in amdgpu_ttm_clear_buffer()
Date: Wed, 16 Dec 2026 15:46:07 +0100
Message-ID: <20261216145358.311113801@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

commit 89abac69b89bcb7c11c0bb4038e012a8c03d590b upstream.

In amdgpu_ttm_clear_buffer(), 'r' is declared uninitialized. When
consider_clear_status is true (such as AMDGPU_GEM_CREATE_VRAM_CLEARED
allocations) and all backing buddy blocks already have DRM_BUDDY_CLEARED
set, every iteration of the cursor loop hits 'continue' without assigning
'r', returning uninitialized stack memory to amdgpu_bo_create().

Set 'r = 0' after the cursor loop directly before the 'error:' label.

Found via an x86_64 LLVM=1 (Clang 21.1.8) allyesconfig audit with
-Wconditional-uninitialized enabled; fix and changelog drafted with an AI
coding assistant. Build-tested under LLVM=1 W=1 (-Werror) and
-Wconditional-uninitialized; not runtime-tested on AMD GPU hardware.

Fixes: 23bd7e67961e ("drm/amdgpu: get rid of amdgpu_ttm_clear_buffer")
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 6002dd69992103cd006ef8066ae8ef44531bfb42)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -2678,6 +2678,8 @@ int amdgpu_ttm_clear_buffer(struct amdgp
 
 		amdgpu_res_next(&dst, cur_size);
 	}
+	r = 0;
+
 error:
 	mutex_unlock(&entity->lock);
 	*out_fence = fence;


