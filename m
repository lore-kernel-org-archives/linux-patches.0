Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438186;
	b=oJ1G/pYKDKeE52DubfjKjyYz9SE1PkY2VxokL+q6uqVbUvWCc+nTZUhc3GH66pG3DWVU
	 DrYCqQQpEp6ccJs5tDuvzeDLaFjfCMoindYUKdaOr0SsBlpoWgL3k1EIoxUBpiXWnpvRX
	 4gv29xSz0bhK0Za+FX/lwxTf75oI28CQxvg155tXBLY4Ve72WDH9Io1LetOv29SPWIm7J
	 G0YtslmhUE/H00Vmuzr/CNGGHCa+Q13QB4GkXZGxoPjnIo6fBxOHE/VMXXErfoqrdShO8
	 bRCyiJr9+LiiFKSrD5Ad0zsSLAd5ZLT54PWT8fi9qWsdkcWhT8BXSsOoWHUYCxl0EWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438186;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ijLqJ2Zwbj6ZqTaxtqvJUxCIMraMziyVwukGGrkK8uQ=;
	b=eXteI5oJE5AcA9HBoM+kJEGSqKlpnCOgtqfdIw3NP/zv9+p+6cDvSyzX/QdJGm0UW352
	 3H08vTYoljCOwl6qgyjJmthl9dL6Mht0/YYVhSuUiHWD23cPeSrJoDYag08lcYkG+KFyL
	 PPw+E+7VBYvavxAepmcat5tAVRcjfevVKvzCeN1XREX8/q00f/TKTS5drFZ6tTgz9g1yX
	 xc0EAhXCEa/AOrcPxtSjotiq9bs8qEo5zAYKqmZQd1NLcMmmvTE5R5ZaCGV8IgJAylmUX
	 sM1EYqiRco53jr3hIJ9uaj6mHnvuo8RrmmVwskvqFsfMWeiirFETjwR8gKGH/ZqI4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L5K64aIW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFFF606A31D;
	Wed, 16 Dec 2026 16:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L5K64aIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DD81F00936;
	Wed, 16 Dec 2026 16:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438186;
	bh=ijLqJ2Zwbj6ZqTaxtqvJUxCIMraMziyVwukGGrkK8uQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L5K64aIWaUSrDgViJM9+vVunKpSR7FpmGKHP040qz2bgDO33NaHHL3/apOeCLOnb5
	 SQglQ2DqdNpwz4hUFu6y59+2uD7uCmYiB3tQWMvdtqSXv+uJ2FnehgJEUqQzrobskI
	 EGQe+yUuMD2ttO1UhCHqF35NrvqUe8Ue975b9IaM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 253/986] ublk: validate all parameters for zoned devices
Date: Wed, 16 Dec 2026 15:41:52 +0100
Message-ID: <20261216145335.464719252@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shao Mingyin <shao.mingyin@zte.com.cn>

[ Upstream commit 78c4f290e2637f8039e2124a174a24a341b38b1e ]

ublk_validate_params() returns as soon as zoned parameters are valid,
skipping the subsequent DMA alignment, segment and integrity checks.
SET_PARAMS therefore accepts combinations that it rejects for a
non-zoned device, including integrity parameters without UBLK_F_INTEGRITY.
Invalid parameters may reach disk creation or advertise an integrity
format that the server cannot access.

Continue checking the remaining parameter types after successful zoned
validation. Preserve the zoned validator's errors and the requirement
for zoned devices to supply zoned parameters.

Fixes: e84025d2a9cb ("ublk: add DMA alignment limit")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
Link: https://patch.msgid.link/20261115003349683IFDCSTYhPzQtBozUiO8qN@zte.com.cn
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/ublk_drv.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 613ffa2fba849..ec9778c2945df 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -632,10 +632,14 @@ static int ublk_validate_params(const struct ublk_device *ub)
 	if (ub->params.types & UBLK_PARAM_TYPE_DEVT)
 		return -EINVAL;
 
-	if (ub->params.types & UBLK_PARAM_TYPE_ZONED)
-		return ublk_dev_param_zoned_validate(ub);
-	else if (ublk_dev_is_zoned(ub))
+	if (ub->params.types & UBLK_PARAM_TYPE_ZONED) {
+		int ret = ublk_dev_param_zoned_validate(ub);
+
+		if (ret)
+			return ret;
+	} else if (ublk_dev_is_zoned(ub)) {
 		return -EINVAL;
+	}
 
 	if (ub->params.types & UBLK_PARAM_TYPE_DMA_ALIGN) {
 		const struct ublk_param_dma_align *p = &ub->params.dma;
-- 
2.53.0



