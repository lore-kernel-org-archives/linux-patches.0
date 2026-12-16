Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439008;
	b=YPvvrSQX4ZpuuAcd6raF4KmxANeP0bHAHQOHaFuEakjGj4Y59/TOFesXFCZlaWCjGfut
	 feWJvKdPIB2tUJcO14dMdQ6DdF0uhFXgsf9hTeMUupUW2m6FhzAa9LCIcUhzE02KUooGf
	 U6ZbMY8ybyT0/3t9R3erNyOY+8kLVkhdzlKals9c/A2O7n3SE++uxdQ9r/CyuBeZIcrp4
	 DgiPrJg8xpRay+NLIlb9vR7bTpQtZEx0c6M9KKr2kSVfm07dWkN0ZU6lhoyAYlUZXOYZo
	 0l0hm47wAihbTEBorLU9gq7J+vmYEGxqBiUIBO3dO3/WvdxaWb3WvfzG7U6lj1kUJ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ogdotp68nat4pD7b0GP9DXayHhtEECAmfuw99t3Ob7U=;
	b=mFIW/uXYWMlBazVCY7PYoCF6F3ZaijXibdOU2TYBPJkJ2QnYlJ18RPk2nowVpdArEuaW
	 xjS02l0ytNfPC71OQTD7SAAhCyOhr2890IM+JC2TfkWzN4E6l/Ff1V6nqy+o5AqtskE3m
	 50EB+OE72IuK3qvz1LfPU1zw25fRPk3QEDNelrvYRCBaxJYPYZF/E4Ui+t76lq/UImlQP
	 Uy6tvKU2UcLJipSLHOwbZMGyD4A6U8uCPnZgepixyI0RSIPTkO/dV2hE1GuPjoStd2DXV
	 ZE3NIaw6jPnZTs7l1NLHoqqGPEHsGaDvtJ/JkMVrErQ9InjbfVV4g5AGJQl8fM4PjQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MhlA9ibP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9628B606A31D;
	Wed, 16 Dec 2026 16:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MhlA9ibP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1131F00936;
	Wed, 16 Dec 2026 16:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439008;
	bh=ogdotp68nat4pD7b0GP9DXayHhtEECAmfuw99t3Ob7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MhlA9ibP/VCKlO7BcrFxcRFfNAU5z1YKuV6bdr9h58vXE8hR30ac/8r+vkt3a3xBP
	 Nzz17BJo0q26/hdRihaDzgnF07fsXdSV1eG2tr/JKAoEZhO3vtnsrfcT8OaegCxHsk
	 7UclsCzVV5fkvdkI5rYwGFASy4dtb6r0ZvtwMnv8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Ian Rogers <irogers@google.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 544/986] drm/amdgpu: initialize r in amdgpu_vm_bo_update()
Date: Wed, 16 Dec 2026 15:46:43 +0100
Message-ID: <20261216145341.995307998@linuxfoundation.org>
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
@@ -1308,6 +1308,7 @@ int amdgpu_vm_bo_update(struct amdgpu_de
 		}
 	} else if (!bo) {
 		mem = NULL;
+		r = 0;
 
 		/* PRT map operations don't need to sync to anything. */
 


