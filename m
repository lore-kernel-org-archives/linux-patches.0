Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438200;
	b=g89qbIM/lNm9gBMWJ/NGIZG+7SvwiGZ+Itcz+Y8S1kDG4GEHchQF/9v4rF2/0D0qNUkk
	 wGn08VA9ClJ87I/5UIsnOgeBGZLnfWwiP1BaHtE6uv1qcE6LBuaZbY8pgdME7XZVJZ+ax
	 6575rYAb3s5hLOemvgeOZR+WvgIkyVTM6Bd3p9jm7IUpf7M0at4sGlcwPPUmdyzcOep9z
	 5olNqu65GrAP/b9wNGlMF2QLtsBiQ63I2R/1bEMeVilzvFGUNva4bU2fLHuZ5cJz/RDWa
	 dBNjXY6a+WqzBUpLIO1uMC0tA+Ejzz60oUTPJ8nMxjovkBHVeV4Zd5n2579LKMp3hmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438200;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BGwrJyxIl0QY/BhzY5THTI1Vuq5raZdUs7ODPXLqpqY=;
	b=S+la222KoSlYwMWJZs/4bxSERxDVu+XkT38Yyxhpt35BIgKnIkAUqPGqXPOVKiRBBV9U
	 wZUcJ4Xze79g4kcQf2HXIw2BwHmumyOpuye8/DmdrzYyZmYwfB3qDddsA7lEK1CBP/upT
	 wSBrFXpNP4CjyIQ4crg7HIqlPnRqvJbBEGb8xAOXDeJIS0DPz9WRtG6L48Tj+Kh0cZOlH
	 njaYw0mSKC+B2kr3Xcp0pdNnCIh9+qZ7GbVzdpCGHAgFaBaS28uUr63hgxk5zTbI6t+Yf
	 6mkFLF0/ooYVNnWktHAT4ATQ/McRhZSLDM2pCQfVmT7ie3mUMBiRWzuj1F/DX4gJ7MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KgFNd8rl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE46606A322;
	Wed, 16 Dec 2026 16:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KgFNd8rl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33781F00936;
	Wed, 16 Dec 2026 16:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438200;
	bh=BGwrJyxIl0QY/BhzY5THTI1Vuq5raZdUs7ODPXLqpqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KgFNd8rlidPTp8vN1HJrNRgnyIx1GTUcEzuEHoF7XgjtaAEcHe5m8NXMwMBC31QfM
	 zFyntd+6zNtD5GwdDZeFzhb+JsmEFfOMqLCVXtwqOape7Ph/S697kVwioqvKkZpBsV
	 9PWzt34a6/sZRSyXLkGfTkQ0Q7PJGrLPhpkPHuyg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Paunovic <royalnet026@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 257/986] accel/rocket: release the shared devices devres on teardown
Date: Wed, 16 Dec 2026 15:41:56 +0100
Message-ID: <20261216145335.551488605@linuxfoundation.org>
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

From: Igor Paunovic <royalnet026@gmail.com>

[ Upstream commit 349a91af66d6a50ac3b82fd025dca7289a5b8ec3 ]

rocket_device_init() attaches its allocations to the shared "rknn"
platform device via devres: devm_drm_dev_alloc(), devm_kcalloc() for
the cores array and devm_mutex_init(). That device is registered at
module init, never binds to a driver, and is only unregistered at
module exit - so its devres list is not released for as long as the
module is loaded.

rocket_device_fini() only calls drm_dev_unregister(): it does not run
the drm_dev_put() devres action or free any of the other entries.
Every fini/re-init cycle therefore leaks the previous rocket_device
(with its embedded drm_device and all drmm state, including the accel
minor number), the cores array and the mutex devres node. The cycle is
easy to trigger: unbind the last bound core and bind one again, or
fail the first core's probe (-EPROBE_DEFER retries included).

Observable symptom, RK3588 (Orange Pi 5 Plus): each unbind/rebind
cycle of all three cores moves the accel node forward -
/dev/accel/accel0 comes back as accel1, then accel2 - because every
leaked drm_device keeps its minor pinned.

Wrap the initialization in a devres group and release exactly that
group wherever the device is torn down: on the rocket_device_init()
error path, when the first core's rocket_core_init() fails, and when
the last core is removed. Each fini now frees what the matching init
allocated, and the accel minor is reusable again.

Fixes: ed98261b4168 ("accel/rocket: Add a new driver for Rockchip's NPU")
Signed-off-by: Igor Paunovic <royalnet026@gmail.com>
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/20260731064933.12548-2-royalnet026@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_drv.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 7ae54c76624ac..83f17a68c0a8d 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -24,6 +24,7 @@
  */
 static struct platform_device *drm_dev;
 static struct rocket_device *rdev;
+static void *rdev_group;
 
 static void
 rocket_vm_destroy(struct kref *kref)
@@ -181,14 +182,19 @@ static int rocket_probe(struct platform_device *pdev)
 
 	if (rdev == NULL) {
 		/* First core probing, initialize DRM device. */
+		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
+		if (!rdev_group)
+			return -ENOMEM;
 		rdev = rocket_device_init(drm_dev, &rocket_drm_driver);
 		if (IS_ERR(rdev)) {
 			int err = PTR_ERR(rdev);
 
 			dev_err(&pdev->dev, "failed to initialize rocket device\n");
 			rdev = NULL;
+			devres_release_group(&drm_dev->dev, rdev_group);
 			return err;
 		}
+		devres_close_group(&drm_dev->dev, rdev_group);
 	}
 
 	unsigned int core = rdev->num_cores;
@@ -208,6 +214,7 @@ static int rocket_probe(struct platform_device *pdev)
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
+			devres_release_group(&drm_dev->dev, rdev_group);
 		}
 	}
 
@@ -230,6 +237,7 @@ static void rocket_remove(struct platform_device *pdev)
 		/* Last core removed, deinitialize DRM device. */
 		rocket_device_fini(rdev);
 		rdev = NULL;
+		devres_release_group(&drm_dev->dev, rdev_group);
 	}
 }
 
-- 
2.53.0



