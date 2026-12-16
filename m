Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441626;
	b=uy7UVVCZaE2z7fzuwgg4jtnEgX27Fh6BwnsN9XbEFzAEf9cztlg5bBEIBJmHNwdVFcSS
	 /4UMaQF3QQv0flr9CJS7IedsCAv9fiUV/NaWIhaFMfIy4ojPjKw8NGrFooFnSsQ1i1ws2
	 H+q6ZyceSAjlZvBrgQUI8aeX873cHES4qEufx+HbzCSsV0ssjRXEGrhHO8ttljgft0oKv
	 PlzwGofqWvQQK0KKDcPA3F5Bbt6/MrUd6pJW6rR0g8XoUcYN0XcBRbHnPcdUPsbUT846i
	 XrnAGeqMeA/ULHnq5xgUBMTEF+w1/y+yymaCcoCmd/bzwOWRFNTnFHivQXHuTmIRV0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Wct2mOVxBiiI9p5NnNx4t5v+Fh79kdHzosnOnl2//W0=;
	b=HIzAeSHmRn7PDsdw6X+T5CoP7DkOxr6V4YCPK3enSCJReL0nUUqrQK3MkEzgtl+TM/Nv
	 o07GXpOt0PSU0SizvrZD0WaKdyAK7oHSO8egUp3bFYiUnhOIPUJtirXdW2gLJqizqMjsI
	 tztrlpUn3k8YCZpE2tn+Z4RfvTqqjBggfRGRalx+4m/XZkQWpOxNbjMGTB9Bq7uWNuuyG
	 Wo0nKG3uXqdUqG0jXQ3KuJMQdq6lLKhqppWDPUUiuHh/TDB6/Jj9bF/40xvgWu7daQu2n
	 SUFfTlWb0jTDEnxgMeE1THu2zEvpRH5y2dFKYsIXxiIV3emoz1toE9AMqDNGTOwMGOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q9VzIQV6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE09A606A320;
	Wed, 16 Dec 2026 17:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q9VzIQV6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FDCB1F01562;
	Wed, 16 Dec 2026 17:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441626;
	bh=Wct2mOVxBiiI9p5NnNx4t5v+Fh79kdHzosnOnl2//W0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q9VzIQV6dj6GK/4I0Rh0cTGk6I3MAKBP210bzYK3uu1+2tl1sfOi4teJYEC7LXKCU
	 FNIjkY/fVPoQaLn4seBwxUbyo783IYHi86KFyMZPCfCC5xonR0CvMvVgaPHc39lsxZ
	 IBV5tK3KszlGejhtqAWxlMnvOcyxocanJKpj2mkw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 491/747] drm/amdgpu: fix NULL deref in error path
Date: Wed, 16 Dec 2026 15:49:21 +0100
Message-ID: <20261216145319.227297679@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2492,7 +2492,7 @@ int amdgpu_vm_init(struct amdgpu_device
 
 error_free_root:
 	amdgpu_vm_pt_free_root(adev, vm);
-	amdgpu_bo_unreserve(vm->root.bo);
+	amdgpu_bo_unreserve(root_bo);
 	amdgpu_bo_unref(&root_bo);
 
 error_free_delayed:


