Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382892;
	b=0E4TyHxv2qTOYg3KGlTuCgy8rq0OJkK9E+L7uA1jbkX5xw56gFOftUHMaopx9PG13bCx
	 Fhca5JjG3stPjD8VU2lzWEvBVQUmLobhOiM1bRyQTOgOQlQNc4pMbV8WNzu6eYMXE/0XT
	 yvX0jnCo/5kEDGRhp/OmCabl/NmqdP/c0cXJzmoTHSKKczcREph9qpbG1BXKoqWkcNgXd
	 4JwwhKFAr1ut7rPGVPSjenMAdJsNHOp2XPX1KmQ8H7Jr8EeP2ZLOvkqitlNrQOKQJKJ6G
	 DVtgbAaO+XrcIcnZXlkOtfTInYtCy3LNheSbv2OAKV0+/4Caaa5Q+LKGVJzvBblXWNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iKnjfotH+8RTP38NtCHywu56D/IFCtkPSUD95w+Fwhk=;
	b=iMse4oA8nNGQ11N0Q6zRdRbnNq4VmqTbuA1Wg3vL/V1RgSuz9Y6lfY3mTUNeiSve+KIT
	 Hw+6XnByawQeWav4MY6iLWdNVnEogyXwNPrmo4IeZJKROeYOXfdYsQNIaJN4T/ePkPE2P
	 629eDxbYDuislGQOyFdFLJ6WLsICZgsJpQjJL5LMxkdW8D/8VttrynR47bZ1kcMLY7wTT
	 qpMFsNZnfrCBKdLMfjJNd1/J5IR1BNsKJq9+3HjnflcmYRP/v5CWdtA1olrXmLjUoo4yy
	 YzwNonZnFS9gnYF4GsFCPudhfyvAwPVsDVpMo8XoHnDJY7dGfJ2AOZWufq2w5ZR5o7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HmssPKLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB25606A322;
	Fri,  4 Dec 2026 11:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HmssPKLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821EA1F00931;
	Fri,  4 Dec 2026 11:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382891;
	bh=iKnjfotH+8RTP38NtCHywu56D/IFCtkPSUD95w+Fwhk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HmssPKLXTduaJ64B09ln8jrf0GRx+4MalUJfA2oEyUVk4dnbPt4Aq4DpTWfV7SRwg
	 rGk5zC2eXO+Y8JIDjrHgqyA61wD9rt4rnS+cnMJ+HMgyPFOW5KevuFTCjoG0mdqoDA
	 aANnDbzn7UBXIwUcyseEjggr5lUgsrZ8iZSpm3Y8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Gyeyoung Baek <gye976@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 640/703] accel/rocket: put IOMMU domain on BO creation failure
Date: Fri,  4 Dec 2026 19:08:59 +0900
Message-ID: <20261204100644.810511997@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index b1b24d60973e8..7256fbf1e91f9 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -126,6 +126,8 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	mutex_unlock(&rocket_priv->mm_lock);
 
 err:
+	rocket_iommu_domain_put(rkt_obj->domain);
+	rkt_obj->domain = NULL;
 	drm_gem_shmem_object_free(gem_obj);
 
 	return ret;
-- 
2.53.0



