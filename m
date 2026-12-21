Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868999;
	b=XrA++EtkC8Nnh/Wakn/30j+jMxYIOw6syCW30Clc5QvjoO/62PA1O6rxDJh0GqSVvaTo
	 qzk2LwRskykczEtuXFT6vJ59rc0/O1eH5pSXnyGgyyo85l4d1UHazCPDvDMydEpOWHC0D
	 a924+N0bJ1g8smZjz508yhk+r3EZXW5rb8BZ/Yyjw5g8a3yjaETnD9JvPNXOeyTPJggl5
	 tlQkCQb/Uda0tumdTA9yWHAt/7GwafB9VMjz47RA11dgO+jEm979saBxhTO8XFmGy02Y4
	 0KpruGoXFP+PkwNM2Gfd5ZxpaPwtBejoDbRgNbmAuXSYeCimv9dmyNo3L5ugnCu4cRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BJ2WF0IxZW9Gl6vyiEe70NM8Dx193ZwS83TaHdv7Icc=;
	b=pxT26N4+SKkPAROujVai6FHNycB8JqHpBrkKhFLQq662ivq025ZaS4E6X9s/gc8+KXmB
	 PQRhwoVc7bpShllCP8ppfk6J0qTjARy/pFNC1sOv9Zitfz6w4bWAAtJGr5CpH1s1KTxdZ
	 FVf7c8aB22/wKgTt24Nxhl58X8+41pK1isb5AfsVOQlCUa3HH4TceJ9w99MlmR2lCD2mf
	 2Ggag3iF5Jgq8KB/K75BCcyHj/FAV6/8HsydhEEPplvgqVSEgpK+tfzpUT5SE0VTWhAij
	 LaILllBhxVmAevaMX4MaWuP7laxYJoXMNvpauXj3yurQ9NZvCrcgv+lFhSOsV7HZnNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RMGnsPts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E675E606A334;
	Mon, 21 Dec 2026 16:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RMGnsPts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54B261F000DB;
	Mon, 21 Dec 2026 16:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868998;
	bh=BJ2WF0IxZW9Gl6vyiEe70NM8Dx193ZwS83TaHdv7Icc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RMGnsPtskmHs5AGlM99TU6s8dAFfkWj9HRiVZfyd/HUglFSrC4lj9OFMjnFSkJ1rg
	 97fGUArgQZxlCAIDw00xWneCcKUkyZRisE2RqNJdUAVa3j1wp4YdRUNP6gPXNiropL
	 rKVjsMWOhXFepeAmQ7NThpjj9Y6vrKncIhDTONgw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Asad Kamal <asad.kamal@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 176/359] drm/amd/pm: fix hwmon power1_input above 2147 W
Date: Mon, 21 Dec 2026 16:51:16 +0100
Message-ID: <20261221155110.159104179@linuxfoundation.org>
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

From: Asad Kamal <asad.kamal@amd.com>

commit 8960ebedbee908a08dc1bf4484447423bc96e745 upstream.

hwmon power1_input and power1_average return microwatts through an int,
so values above 2147.48 W look like errors. Return the status separately
and pass the value back through a u32.

Fixes: a5600853167a ("drm/amd/pm: fix error flow in sensor fetching")
Signed-off-by: Asad Kamal <asad.kamal@amd.com>
Reviewed-by: Lijo Lazar <lijo.lazar@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 29d00aa47c46771fdbc2f4b970ea3eda830ef625)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c |   31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -3350,44 +3350,51 @@ static ssize_t amdgpu_hwmon_show_vddnb_l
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
-	return query * 1000;
+	*val = query * 1000;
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


