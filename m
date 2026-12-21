Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870202;
	b=egldZGdwmQNqsL5LKAq7edZdko/R6yESLvzp2hy3XDpreWJ3HK1dZjGAwn/fO6ZQNFyv
	 FtqXGNTu4RaqZj2BgHKAX9g2jE+d9YupLP0XrdKr90Enw9Z5W3qHluZHeAY+x8XQWhOCi
	 hA/5qU5dqkf6tQd8dTfoYC7AjuBPCR4uyU/gJxrlsHdU5Jz1SRg3w99QVJJgzBSUW6emG
	 bjvQqyYj37wsiBkHbRcmXOnK9bwjVPZTeZZXi1iyBn7I7n8R9T3GJOaZGJY0Pgin3+QXe
	 y7kJIeq9ce3C251hUaPQGVKStjw+BR9LmgYWRiJPzqtTRgWxXGu4Al7mMZkf455eHLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZvJinINOjt5EjtUoggtLZAOPUhTQYtcK+bLN43CD1gs=;
	b=nc9qCxyvfrWRI85PyldHjw+xX1UNVHwMjwqoItEvW85Ua++BPOa+X0mxqG+/+cnfh8sl
	 ipw/2VLY2MD2N7h5DYzuqphf1+mwiqcXWv38WVsi3488v3teKD+s+G8orE5GBHuwM7nXZ
	 RNdAf4g3WNuReHuZ3z1USEtd4AuZhii1rx4bzhwujySKTbzWlogoIBa27FsmOahjB9hrl
	 Y1mchxalCyw4SD9tOVw7GxU/RsHITZlNg0ECil4f8J4yuoX2Se9XOCEwpsCa4x1FGBCft
	 8pWzei/dTWE6EbYfqkPdw6d0Gb/6yqriaoWtyVnxNg9PcImcCFLWhDw0ByEHqvqsFNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AVAes3RW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD2B606A31A;
	Mon, 21 Dec 2026 16:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AVAes3RW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8011F000D9;
	Mon, 21 Dec 2026 16:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870202;
	bh=ZvJinINOjt5EjtUoggtLZAOPUhTQYtcK+bLN43CD1gs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AVAes3RWvU615f2LEpppRksRp9+Zv7Fn/jgcJ5rQdp1EaSza9A/w7SXPRZMtJWYBy
	 htEGhaSPEw/af7DKD13xH0/gz4rN2I3W5aYGQb5Z+tR3pEzNIPxWDRmatSYuACJ+uN
	 rUwRmayIRnnaag6vcev9QHePMP/rjn3CzjOvythk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Asad Kamal <asad.kamal@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 325/336] drm/amd/pm: fix hwmon power1_input above 2147 W
Date: Mon, 21 Dec 2026 16:54:26 +0100
Message-ID: <20261221155110.945807112@linuxfoundation.org>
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

From: Asad Kamal <asad.kamal@amd.com>

[ Upstream commit 8960ebedbee908a08dc1bf4484447423bc96e745 ]

hwmon power1_input and power1_average return microwatts through an int,
so values above 2147.48 W look like errors. Return the status separately
and pass the value back through a u32.

Fixes: a5600853167a ("drm/amd/pm: fix error flow in sensor fetching")
Signed-off-by: Asad Kamal <asad.kamal@amd.com>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 29d00aa47c46771fdbc2f4b970ea3eda830ef625)
Cc: stable@vger.kernel.org
[ sashal: Retained power_2_mwatt() to convert sensor readings that aren't already in milliwatts. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c |   31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -3259,44 +3259,51 @@ static ssize_t amdgpu_hwmon_show_vddnb_l
 }
 
 static int amdgpu_hwmon_get_power(struct device *dev,
-				  enum amd_pp_sensors sensor)
+				  enum amd_pp_sensors sensor, u32 *val)
 {
 	struct amdgpu_device *adev = dev_get_drvdata(dev);
 	u32 query = 0;
 	int r;
 
+	if (!val)
+		return -EINVAL;
+
 	r = amdgpu_pm_get_sensor_generic(adev, sensor, (void *)&query);
 	if (r)
 		return r;
 
 	/* convert to microwatts */
-	return power_2_mwatt(query) * 1000;
+	*val = power_2_mwatt(query) * 1000;
+
+	return 0;
 }
 
 static ssize_t amdgpu_hwmon_show_power_avg(struct device *dev,
 					   struct device_attribute *attr,
 					   char *buf)
 {
-	ssize_t val;
+	u32 val;
+	int r;
 
-	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER);
-	if (val < 0)
-		return val;
+	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER, &val);
+	if (r)
+		return r;
 
-	return sysfs_emit(buf, "%zd\n", val);
+	return sysfs_emit(buf, "%u\n", val);
 }
 
 static ssize_t amdgpu_hwmon_show_power_input(struct device *dev,
 					     struct device_attribute *attr,
 					     char *buf)
 {
-	ssize_t val;
+	u32 val;
+	int r;
 
-	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER);
-	if (val < 0)
-		return val;
+	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER, &val);
+	if (r)
+		return r;
 
-	return sysfs_emit(buf, "%zd\n", val);
+	return sysfs_emit(buf, "%u\n", val);
 }
 
 static ssize_t amdgpu_hwmon_show_power_cap_generic(struct device *dev,


