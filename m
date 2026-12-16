Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433618;
	b=0aLslH6Putu1/tNIKWZnX7586JxlZSSBsdBvwiUpJhe5i92WheFxaRY5TCYheedJEpo0
	 p/no7CfCCX6ZNk51hJQ5f7LqXGGgk4OREgzoqe7Iq6fNRV/Ae/+s/RWJvfXQp/sYnPVsP
	 CauUpbq/2LMM53v+EZS3B2SvV+18nRpWNi3K8+Jgu/9wz4XyCNBrgXr/itGN+v+f+s8W8
	 Dadqcy6/WO8kcluSEkMtroSw0upmJkqQixkR0Dg0bqhW2ej1jYUyZj2p8xI/XaY2YlFxR
	 4pYJOl0FI0t9gK26dABntCC2AS9d5rc04ZT8+++6bPbgXoVvTWEnK9PbUqpaQxZBGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ySuBdyYiOXLcMDQdambO5x69LjyxvqJNYhRpl9FZDEo=;
	b=x6DW7SvKhaAmFptyALVigMXUA4C4nMJ+Kdmlvb6Lx1fjJ8LLqHYXj24hm8MerhKMww3E
	 IGbOZ0VRNXk51EK7zcvYl9A4URswGbWzO/9scsJ1hvmr4sec2++59C3SlIcO7YeLZ2hK4
	 2qumvv0lPKA59cDg4JG52rN0wa1128ZnizAEVAyid/VQgp+P51fVPrmR6Uqo/9jwuQpmt
	 oBIzCnM34b2gmmFU1fSmcX91PjXRl9jEiqsyzhns/NdAjQ/KD4nM7feroGaJKNVyYKBMB
	 04Lq4MUsS3/efRECVxkZf9ZziM1S3eI0w6DZERXwwuFYYCLqCLeYxBOSZ/dscmBkOjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LHtoOEX4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBE7606A31D;
	Wed, 16 Dec 2026 15:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LHtoOEX4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E017D1F00936;
	Wed, 16 Dec 2026 15:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433618;
	bh=ySuBdyYiOXLcMDQdambO5x69LjyxvqJNYhRpl9FZDEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LHtoOEX4i5xcGtX0g/JY2KZGWA0nEwdByM3AMJyJHbrYDnzodbFVcpUc3ffiuhSao
	 jDk0RaUPfCcqLfxuydz8A+DdYYMDjW3KH5KU9agBpwGT0FHI7EGQoB7xkxz85pcHb2
	 FxgvI36jj5QvB1buFm2WtjKW8Oiv/z6AQBoJLR/Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Paunovic <royalnet026@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0269/1124] accel/rocket: release the shared devices devres on teardown
Date: Wed, 16 Dec 2026 15:40:10 +0100
Message-ID: <20261216145349.202554188@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index a27d587ac5179..e62a20edeca75 100644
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
 
@@ -231,6 +238,7 @@ static void rocket_remove(struct platform_device *pdev)
 		/* Last core removed, deinitialize DRM device. */
 		rocket_device_fini(rdev);
 		rdev = NULL;
+		devres_release_group(&drm_dev->dev, rdev_group);
 	}
 }
 
-- 
2.53.0



