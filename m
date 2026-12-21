Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869812;
	b=LesRf3+BulwocG70hmJcanti3guGvVafsT3ZyUShG0N6uAdkAYW+jrEsb95X0HjcgpGQ
	 T+3et0wjb3VAdwsbIbvqTnsbWQzCW1Mvnl38gbENNjBuVUSBmU0XPgx+dgLMCHV52b6QJ
	 tbrQm0drJfOArTFt0ktkhP9vsS7oYY3YNaZE8IMzWiqMPRcEnV1j7s+JTOSmn5j/WAezD
	 Z8Tnsubm/LiHEQASqk/P3xtzVixEMSf1cOhCzTZukCXzhx4/pcrBtSY9MT/aISmG0Ihln
	 GgoxtHo/hZlJcNNkGU87XSzLs4816adebJ5wrYQEz0Pwj1nzwwa/VpdV6kkWsyMS1nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/pyjonuq13Y4JQxIUI5YUKhHkZuPeV5H+P/Bu2Cu0mI=;
	b=RE+pb0JDjCndh9QZFEGwpgPVHrSliFvDG/yKKXRIg+KDnH4cDf3iYICMKC6e8QBUnLMj
	 b8FiF0IjJ3AE8dP92TWONUvZ84RSScjsVAZrJXtz6TCi1NNxoNUGRS1A5DKK4zxg5B5hP
	 nC8esF4+Hmwuf2jKTQfWpxiqu5/bI8GClqKJaejzVzv1eI20dVH37i0bQRqPsP6dEwa+I
	 ZqIMjtqk53hqWpDACfFQgtVUrvNDUyTvus66Rzf6LvSJzejM1r5pkj1hPd/pkvqO5ucdS
	 l1c5dd8gQQo/Wa3x+Nfg5RHoMf+T+VjDvgBCD966pSq9HZ8DWm5bj0uuDB9q5cuukUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xovdMCtt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BBC606A31A;
	Mon, 21 Dec 2026 16:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xovdMCtt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272C61F000D9;
	Mon, 21 Dec 2026 16:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869812;
	bh=/pyjonuq13Y4JQxIUI5YUKhHkZuPeV5H+P/Bu2Cu0mI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xovdMCttSMDLWEGvf4T07M31NGWLF6y5+fUcAf7AhInMWrToR09TGKkFGekJ8WL0h
	 5uHSwa+i6AsbwHHRLg5wYXS8gWOzPfvapQbHM65tzNRP+H4PQpkz/cbiw+b/o34Xkp
	 FOCm5jAn8j6yLi0zLRSGs2NA2TCvwVgruidvNvWQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko-bot <sashiko-bot@kernel.org>,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 187/336] drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini
Date: Mon, 21 Dec 2026 16:52:08 +0100
Message-ID: <20261221155107.681734724@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

commit a4ceaff47cc753d1cba5ec6be2d870e312fc8142 upstream.

Even if the hardware is not available we should clear the pointer when
the owning context is destroyed, otherwise nobody will be able to
use this feature again.

Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261029152000.22001-1-pierre-eric.pelloux-prayer@amd.com?part=5
Signed-off-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 352c67a3ef800509c437b9a4ecec704c005bbddf)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -431,15 +431,15 @@ static void amdgpu_ctx_fini(struct kref
 		}
 	}
 
-	if (drm_dev_enter(adev_to_drm(adev), &idx)) {
-		mutex_lock(&adev->pm.stable_pstate_ctx_lock);
-		if (adev->pm.stable_pstate_ctx == ctx) {
+	mutex_lock(&adev->pm.stable_pstate_ctx_lock);
+	if (adev->pm.stable_pstate_ctx == ctx) {
+		if (drm_dev_enter(adev_to_drm(adev), &idx)) {
 			__amdgpu_ctx_set_stable_pstate(ctx, ctx->stable_pstate);
-			adev->pm.stable_pstate_ctx = NULL;
+			drm_dev_exit(idx);
 		}
-		mutex_unlock(&adev->pm.stable_pstate_ctx_lock);
-		drm_dev_exit(idx);
+		adev->pm.stable_pstate_ctx = NULL;
 	}
+	mutex_unlock(&adev->pm.stable_pstate_ctx_lock);
 
 	kfree(ctx);
 }


