Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440162;
	b=TqY+dTzW8yLkLcdJXuD/0/hCsm2pNotvuh9xXPQ/AIc2Flz6ycodeav1lEFVJ1s27HBd
	 qnmeq8xHFx5vmQmIyoB8phN6RiTD6Z59ySrvBrWRzZ+3ptTUTBDRnSkLhK7MagZHWySe2
	 eehLuD5AdcTVFdSz/Zeae5RU573LKdfz/BOsBBt51I1PP5c+TsuTkCe78cSSQbdiIiBoF
	 Gf/gjAx4SCLCCOZLHCkr19H/R5jkSXeEFlHwvOlFFc4LmFGGwINphao5g7XcbGKMXsQHY
	 +rF/qIMxMnc+61DuzB+Hou4pRUcoR/ieGc5QGW34+SbHK0wcorIJHzO7eigDWc9jNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440162;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUenTPGWV60pE9Al51YySUBjTf2z/HGjELX6damfk04=;
	b=XSd8ykK1+GXnDo35hIbZ0Zo72J6G7jv7CNXeB2i2K6EaL+qVMK9pu+RW2Cqqu173c0Ux
	 vABMV/ked/I8+cJU1AkyLaoo0QjyfoLrHXywqoo96GYKnjpOnSOhvpGypSJiealuwVR9P
	 VqBBaMnU6MSyAB4IoZmJJLq1DTr2uYAz6vlNY1qgQHYV5Oj9WGDpNBtznnnIlXJWeLmfY
	 Yw7h9WqNJsREsUBZGFtdePFfoBPx1zoSzuxeMblf3xUzr2L09olOjxg7xQ0atC35sdYRT
	 nTCI8xTago/DJ0VJMY+AyYuuHk9kErb/0GgQuh49qs1aI06FNaFaqY7eS11x0hA54+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WA+L3ipv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99944606A321;
	Wed, 16 Dec 2026 16:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WA+L3ipv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAD6C1F01565;
	Wed, 16 Dec 2026 16:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440162;
	bh=NUenTPGWV60pE9Al51YySUBjTf2z/HGjELX6damfk04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WA+L3ipvc/il1QpmMnn3viKVctF68Wh9R2DcuF7qYyVSdUQ1zzjAIIk6HUVOBjCy6
	 oBFpQpidF7u3luvQW38QIYiMHGpM22ZoADTFK0k+Nk2IonXRWGw8mIjepwJUPZ2I4J
	 nWB8M27CHAj+Dpq2zt6Hmvs7foBj6d/5bkCb0ieI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thorsten Blum <blum@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 953/986] thermal: sysfs: Fix indentation in create_s32_tzp_attr()
Date: Wed, 16 Dec 2026 15:53:32 +0100
Message-ID: <20261216145351.828448084@linuxfoundation.org>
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

From: Thorsten Blum <blum@kernel.org>

[ Upstream commit 361da59d7909a63b978fa1cd19cde65c34c86ffd ]

Indent the show callback consistently with the store callback and use an
early return if the thermal zone parameters are not available.

Signed-off-by: Thorsten Blum <blum@kernel.org>
Link: https://patch.msgid.link/20261003000011.58045-3-blum@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Stable-dep-of: 52424a7805a0 ("thermal: sysfs: take the zone lock in the tzp attribute handlers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/thermal/thermal_sysfs.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/thermal/thermal_sysfs.c
+++ b/drivers/thermal/thermal_sysfs.c
@@ -288,12 +288,12 @@ sustainable_power_store(struct device *d
 	name##_show(struct device *dev, struct device_attribute *devattr, \
 		char *buf)						\
 	{								\
-	struct thermal_zone_device *tz = to_thermal_zone(dev);		\
+		struct thermal_zone_device *tz = to_thermal_zone(dev);	\
+									\
+		if (!tz->tzp)						\
+			return -EIO;					\
 									\
-	if (tz->tzp)							\
 		return sysfs_emit(buf, "%d\n", tz->tzp->name);		\
-	else								\
-		return -EIO;						\
 	}								\
 									\
 	static ssize_t							\


