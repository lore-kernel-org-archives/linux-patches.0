Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435190;
	b=QKhhTFBsSA1nk59Tdwmrn+4g7fW+eWA47jJeHYj8UX8CmuykXC2YwqTe6JjUV/YbW+Vq
	 hDV4EdObaCAwacpQ7xielvvJdwutyj0lZvf1oOHGNVZU5IQgEWTQPiCALUXsrJZF+WQdI
	 oOieF/ZiaDQslwcOhKzwUr99q/nCWjn0aIDL7NASx8KcjjVavBzBf3kv8rN0JGvx8mPte
	 tgEsL6FncnmBBeUQvsGL9W/7uSz19Tx+kJR3EOU7nn37lyewj6xIDz8zd7zE5Zjd4BQXz
	 dYafgx5qOBkDbnSKc6/pp5/ZCqYBSf4FQ50mYMMOgkSRzCQZJxN6xEQNk7tfjFisROQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aFJoYeV7Pv1NvDbr9hm+xQXabcz6Om6sh6ZQcoBcx6I=;
	b=xjNnyF/+Ec3pJkrQvg56vWEs6DrbGCBFz6r3eQa3S4vJQIIR2C4cCPDrhkmGnc8JHSMX
	 gH9ir8O7+biCkJbNmEbMpcNZn/OgzJsoFqkUkfa+Hh09yycynmcacF6rshkmEjFKvrAS/
	 6h80wC5vm3/+WH/HeE08QuxCb+fxChqcuO5ZbIMLJu4KBJ4fOo84kQ22QMuLJSe3UA0av
	 S55BaeaORo77Ef0d3caC2q1JsGevYUdiWgmjACwqZuGTWnPson0TMiYBZMPdeCIHacOC/
	 8hhHSHL0YdDAOU0hF6Vzl3ekCIclB+4/87GzJkxeOg2DSK418OiFtRAeUVxs4xS00uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sB4OQW8w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30B8606A324;
	Wed, 16 Dec 2026 15:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sB4OQW8w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52C501F01565;
	Wed, 16 Dec 2026 15:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435189;
	bh=aFJoYeV7Pv1NvDbr9hm+xQXabcz6Om6sh6ZQcoBcx6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sB4OQW8w8SYF9k15Ub9AYqDeBFBzXT4cCtwFZTkAPbbz8qdH4cVenw9Ru3KkA/pyi
	 0/fI/wqKyDlhejJicIY5q5Lv2Nekiq95t7EIIRM0ctjOjnireiy2uY3SXHYy6p56QP
	 RJFPFv6sR7xHwj/KKOnRLuUkIfcb2NLUzyuzzoOE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Benjamin Cheng <benjamin.cheng@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0610/1124] drm/amdkfd: reserve TTM move fences
Date: Wed, 16 Dec 2026 15:45:51 +0100
Message-ID: <20261216145357.892113203@linuxfoundation.org>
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

commit 42f3979973a766042ae88df368c9b1764d234017 upstream.

Validation of the BO can add up to TTM_NUM_MOVE_FENCES, so we should fix
that.

Fixes: 897ee11ec020 ("drm/amdgpu: create multiple clear/move ttm entities")
Signed-off-by: Benjamin Cheng <benjamin.cheng@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ee9e47029133bf8931c99106773c207d95093733)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index 1b79c9f182b1..b5e964791182 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -3009,7 +3009,8 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *info, struct dma_fence __rcu *
 			struct drm_gem_object *gobj;
 
 			gobj = &mem->bo->tbo.base;
-			ret = drm_exec_prepare_obj(&exec, gobj, 1);
+			ret = drm_exec_prepare_obj(&exec, gobj,
+						   TTM_NUM_MOVE_FENCES + 1);
 			drm_exec_retry_on_contention(&exec);
 			if (unlikely(ret)) {
 				pr_err("drm_exec_prepare_obj failed, ret: %d\n", ret);
-- 
2.56.1



