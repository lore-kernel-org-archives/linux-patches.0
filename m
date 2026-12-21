Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869076;
	b=Rq6WZY8V+VlgDzCazaDwezLudCNrI0jkDKhIwbj52NxqNAPLuaxdIRLvgv9wCpfTzQsU
	 n9F6zCJ9ZIjrNkXx6ZQnluJQmhTe8HFOynL3AmMTmjqWB3WTdRL8OEUZo9IV72AvRVzlQ
	 bmRHaZahU+6u5qOoDYs+T9YRSOIL+hImjKgglTrWGd3uwHWeNBKWOtyv7f8udxfIB5Im2
	 hhc0ww1fEkQFpfnFm9SoDwygK2HuF6ntbJL24hpqqq+BTH/X1nEJNc8T5gdIMNhGdaGtJ
	 mnyKcEeNTkQ+DO70dY0+EoZ/Uk2zLhbGEF3KFPl4XNd0Sj9V0zaKR8UWPEIjpWjchaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PtWbFnN/4wqX9imV3j6nCFgBMbLFhlZopiqEWrdLLwc=;
	b=1WW2C9ZTZY7L413E33su9zjdDx9yVGoGKpn275WtdeERlXwsjypkNGA3mbIqgquMI8Ac
	 Q1hNR4x534fNgmxZR597yMwCDoq75En4r/00HKLuJ5bmV223wLnzP2GlnBLOgL7dyB6YK
	 c2GSy5cBBh12e03n/n1xkzruM2ckpBUc9B6SX5//LHncr3aN71ew+6VRQA1DBwGQj3aux
	 6bX9Js8SuJKRm5oMAv2pS+/XK/EcPEJt/Y828MifCalKtgFco9mRVbIXxqa/Mi3b/lcYF
	 K8EffXGF/1/OuvTMEbXEhkSWD+WiTeSCqG2In1Z8ge/HDGWooaxz9F+uJW5fDnDMMrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=riXDo4BG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DB1606A31A;
	Mon, 21 Dec 2026 16:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=riXDo4BG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 011661F000DB;
	Mon, 21 Dec 2026 16:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869076;
	bh=PtWbFnN/4wqX9imV3j6nCFgBMbLFhlZopiqEWrdLLwc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=riXDo4BGc0BEZds9XOQT4MPy+nHbGfFKWNi//zz0bKfx43cfEpsPUaWXykaUES3mJ
	 3eJfIVC1acDcso70QF19nQps0bL8wWfL6CfEzIv746IkcXzeDY7KyUoYK91ouSh+nb
	 K9y7NVSEbLWpoff/hQl0gpty2n7DZQIJzndP1kzI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 251/359] drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit
Date: Mon, 21 Dec 2026 16:52:31 +0100
Message-ID: <20261221155111.884985812@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>

[ Upstream commit a7f229934aaa7daaf825c4e5b3b68d51bc364913 ]

scaler_commit() calls pm_runtime_resume_and_get(), but when the
scaler_reset() soft reset does not complete it returns -EIO directly
without dropping the reference.  On the success path the reference is
only dropped from the frame-end interrupt handler, and scaler->task
is not yet assigned on the error path, so the interrupt handler will
not drop it either.

Each failed scaler commit therefore leaks one runtime PM reference and
the scaler can never runtime suspend afterwards.

This restores the pm_runtime_put() call that was already present in
the error path before the conversion to
pm_runtime_resume_and_get().

Fixes: 445d3bed75de ("drm/exynos: use pm_runtime_resume_and_get()")
Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Signed-off-by: Inki Dae <inki.dae@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/exynos/exynos_drm_scaler.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_scaler.c b/drivers/gpu/drm/exynos/exynos_drm_scaler.c
index c8a1b6b0a29c3..dc81896859453 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_scaler.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_scaler.c
@@ -372,8 +372,10 @@ static int scaler_commit(struct exynos_drm_ipp *ipp,
 	if (ret < 0)
 		return ret;
 
-	if (scaler_reset(scaler))
+	if (scaler_reset(scaler)) {
+		pm_runtime_put(scaler->dev);
 		return -EIO;
+	}
 
 	scaler->task = task;
 
-- 
2.53.0



