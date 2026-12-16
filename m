Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435232;
	b=CdJ9jj+l405Tq9xhYkV0zJXKRcarTr5gKeMiIYIrpv8ihSzRXabeacgUzn2Y/LwP536W
	 XuKcq3TLmSYUgnJRiBNLvZkgbsgpOMdxJsQgRSPtFJu9f33ez9DgMrMS+mDLpMGoIGg3d
	 qecPIGhWumG/WtqUQzUmljfswFn+wpZ2am45Fpl/YlKkKfG3AX/DyYvEWE+Q+npkemLlF
	 PyT5jyFYwpAELj0/5WXIwfqqXBwg3OeO/UFZfnb5fxbGWt3V3M7t9NWbtBe3UbtRirRJI
	 FCpgAL8paAob7JjhjkcQ54oLUx/eilzN2KvHRlorvomnnb1UKvDdq//LLbF5LCwb9yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NO8kDxQvbKJBS2enhPWSt7wGcs/AhnUUuoFZsKotT8g=;
	b=nvW+50v8OEFpOSUNZdy1wlCiJWfJmLE4/FEr82VH7P1RSqL/hXevW3HT39SVQXk5p1Gl
	 g433tKIobigiztp85T449y57Hp/cArG1LNOYoXeOSUiT/nSxjB7gaVWvLbGQNcrcj0gMy
	 urWSo+ISuW3ao7NEBVCfscmz1jPIQKpRr3N2/iNnxIcSjF2LQ/Wv2D5MaL/BFqJBHuFiJ
	 eB0Y6PE6eTsQNw6dMZGNiRI5vWzjoqNy3YeCAP817tHs0oio9O80DxT1H4CSrxardIUHz
	 ZRUD9blOmkgR1TnCEco/WYwrMoWM1F7oPM+ohWgerdc3TCyp8xs1W8mUFmGBjLCdkcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t1yJuMD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03866606A31D;
	Wed, 16 Dec 2026 15:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t1yJuMD4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D26A1F00936;
	Wed, 16 Dec 2026 15:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435231;
	bh=NO8kDxQvbKJBS2enhPWSt7wGcs/AhnUUuoFZsKotT8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t1yJuMD4HIXfM63MUOxy3xxLgwCow66QNcRTi+TnIzd7z5Vo7raMqKhxLeorS4Zk4
	 hRHP0atJP4d4YUJ3jxZtAoPwJ7Y/MzEWZ64hKImmcPIc92q8PQvH0J7Xg+bfIIVtCc
	 mUnUTHy1+uUfnntBf2dr5FC6627xcSU1wgG3cGmc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Ian Rogers <irogers@google.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0627/1124] drm/amdgpu: initialize r in amdgpu_vm_bo_update()
Date: Wed, 16 Dec 2026 15:46:08 +0100
Message-ID: <20261216145358.337035235@linuxfoundation.org>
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

commit a66d93ac6e1cc40db3daf2dc5c1d66fb14e08e44 upstream.

Commit bc566781845b ("drm/amdgpu: stop syncing PRT map operations") added
an 'else if (!bo)' branch in amdgpu_vm_bo_update() that does not assign
'r'. Because fpriv->prt_va has bo == NULL and is updated on every command
submission, userqueue validation, and KFD VM restore, calling
amdgpu_vm_bo_update(adev, fpriv->prt_va, false) when bo_va->invalids is
empty skips the mapping loop and returns uninitialized stack variable 'r'.

Set 'r = 0' in the 'else if (!bo)' branch.

Found via an x86_64 LLVM=1 (Clang 21.1.8) allyesconfig audit with
-Wconditional-uninitialized enabled; fix and changelog drafted with an AI
coding assistant. Build-tested under LLVM=1 W=1 (-Werror) and
-Wconditional-uninitialized; not runtime-tested on AMD GPU hardware.

Fixes: bc566781845b ("drm/amdgpu: stop syncing PRT map operations")
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 8c0cb48e0ce27462d84532112cc88c9a5b08b536)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -1327,6 +1327,7 @@ int amdgpu_vm_bo_update(struct amdgpu_de
 		}
 	} else if (!bo) {
 		mem = NULL;
+		r = 0;
 
 		/* PRT map operations don't need to sync to anything. */
 


