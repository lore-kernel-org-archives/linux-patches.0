Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869897;
	b=bddWLUBF/ffpCaS/qLc7oAshjOGnk/y0Yitkr5pDbp2BKKttcP+mFRHzedTH+pML9bKD
	 vN41t1udkeHy88nTbBArzUskNfzXqXQOmZXe0qUWky+RtIwsQ1jKuvItdbTm83IXTOFop
	 Z79MHc/OBBLFjRB9MkOWAAw5EZjmW74FuwtIshbShxvLrGOaq5xXo/YGvoV07rK/srp1s
	 SD4VR9BGP6i1c4mHyCyVDg2RpKFHbaOPGbTMRTQttalz+hqgozTWa6FdLa5mL/yOVfc7w
	 T3ar4JrCuAlcBBi7BFSB1B/rhjB0IkRoaGjregHHBZYv8tkW0Xs0e0UTkEkajeArx1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ITT41CAL+dn4eV0+L8gw/KMyS7yPvTiyOj5tUAojocM=;
	b=wUCiK3XJTDp/8kw6rH6bPLRgIY5WHeerjsd+4O12/rCSOe4b5fcGOcOIrh2Nmv/lUDQP
	 01EYnDl6Mda2WPF8F6BNDbO0KmDZnBRrFG5seOk4LpEpwHc75TITX06aXWfqsPRCatk+c
	 KyCvpRAhlOpohy9bMHcb9vPf7Z1C8rhA/I+XTkKi7oC6CzDsGVXKkjlb1mHLtkqc1mO5O
	 BP7f3fNscKfLj9p6Ydp61zcA5v/9n1FZ5QTo4wAiOOVFRRTCp0zgZoy3dwQziQqDTLLR1
	 AxrSujSfMB4ZKVrD9gEgLRF43HYKIXN5kwPQrwahyVt5AS68zTHFA0wEI6lJaQKKIHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJ1yjm4h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A3A606A31A;
	Mon, 21 Dec 2026 16:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJ1yjm4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A031F000D9;
	Mon, 21 Dec 2026 16:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869897;
	bh=ITT41CAL+dn4eV0+L8gw/KMyS7yPvTiyOj5tUAojocM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sJ1yjm4hfhPUCsKSOPCh6wezyZKcF2LhkLqNJITBcS8F//8cTlL74MWizRQ7OyuYI
	 A6oSkf0s++uEtUQa2S7W1iGU7nmv2ArAbbkZt5Oq5Ps8pmQ4Z9itKQvKr2olR1wXmU
	 65VOttZSwdnJEfn9gqnNmXw767TLT8pvp0ZJ88ss=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 218/336] drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit
Date: Mon, 21 Dec 2026 16:52:39 +0100
Message-ID: <20261221155108.441377913@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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



