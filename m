Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381461;
	b=aDaABIrBjAYasSjvxSlIx2Nvv7xviyJUNbwqtuibck4ih/l6+c4EUXfQYjhq647dJBnV
	 gHJcOJG9BRAm/UcWaN7/LEtoTTPd9gMwLYvG6nIUKMFGnndIlcxdvb0aB759+AhClxChJ
	 4InYjCLirsQKyIZzcy9krEnijyNkUEBTNQmofk4NdzqNFvYIX5+wSBlW2EhSUgtUYH1Ww
	 Mns+MwcjeFVQkmcdj95vDFagGBG8PP042XVcFaxbfjwk2iyh0njddw0Pswbdmeu2Tv84C
	 eGK3qZrv3vULpGF+KYIg8D20iZlLwfoS0VkmaWP1RXZyR5BaWWx+jqc6rAu07UaAGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hzBwo7bze6y/pUrX39pIXZktWZvTdcekT5wFT1xWJOI=;
	b=ub4I6f3dcO48/g7hVEV7KXuI+aRIz+PHDKjEUarCq/lgYQgD65spgLC4GQLC5+cGntzm
	 n3JnUIdKzy1qPEQKYUf4O4mX8AF+t/+x5eTglSQsn9NeHbPZzUm4qHYnP8igfdTlnzO2a
	 TZzxthDyKA+ScZSi0wkJpPqqatritFNtopL8Z5qkbjGjxjld06oaI/Et8w+t85RX8CbI8
	 d4uQcOlEyyC8HcNaF6CqSV4THBgqC0DLKDsgJTqHwUZl2xf4WOKZWoeViyXKFsABe231C
	 wZIu/73DYJtW+yQVPpR+34+TrpNJffHc19NK1u4Z9RumKIrx7gIzXwbH+2IkuUZ7tsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZsW1rrSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9122606A332;
	Fri,  4 Dec 2026 10:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZsW1rrSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45141F000C2;
	Fri,  4 Dec 2026 10:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381461;
	bh=hzBwo7bze6y/pUrX39pIXZktWZvTdcekT5wFT1xWJOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZsW1rrSwL7rhelyuEikTnJxLZpvyJOv19Og5lhTm3ysbVAqegP9SQUV0iyzJQfh86
	 ir+Kqq1lN9pS90e+mUQjSezJP+gd3i12WriAaK9lSjPIBBL/bcywpma6uFcKrTBzjA
	 5UFlRNWh32TzB6xrhbFLqBnJvwqPl5FRVarT31R8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Gyeyoung Baek <gye976@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 715/742] accel/rocket: put IOMMU domain on BO creation failure
Date: Fri,  4 Dec 2026 19:09:39 +0900
Message-ID: <20261204100654.070779450@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Guangshuo Li <lgs201920130244@gmail.com>

commit 90035d3f26e011e16fcf9c5071571f0d956b5219 upstream.

rocket_ioctl_create_bo() takes an IOMMU domain reference for each newly
created BO.

The normal GEM object release path drops that reference from
rocket_gem_bo_free(). However, the BO creation error paths free the
object with drm_gem_shmem_object_free(), which bypasses the driver's GEM
.free callback. Those paths therefore release the shmem object without
dropping the IOMMU domain reference.

Drop the domain reference explicitly on the BO creation error path before
freeing the shmem object.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/20260708114354.753817-1-lgs201920130244@gmail.com
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_gem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index d981c6a93ff12..79135351b8e38 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -127,6 +127,8 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	mutex_unlock(&rocket_priv->mm_lock);
 
 err:
+	rocket_iommu_domain_put(rkt_obj->domain);
+	rkt_obj->domain = NULL;
 	drm_gem_shmem_object_free(gem_obj);
 
 	return ret;
-- 
2.53.0



