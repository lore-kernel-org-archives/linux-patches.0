Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380132;
	b=1jySSDthkUOmoCOHMcKrKnLYeCns0J5iCTUMEqrMM73m1uc8M6maoN3p/wJcnlU3hJj3
	 RSBp3RXVBLLIXqR5wrCtph4DrPtvIYkJCVF4wybq4eFN2gaaQUAwgorchDIuM/hBeZQop
	 /IVDTWwIv7bGrU09VZshPjBw6nV7+jWAWZMjT4i9Sd+xWZlkVpIgmFf8uxT0GKF1B5bOx
	 +Qo9aVjkY05NpT1a9LoY5Bgt98VX/XpkFAwjxqzxhePmu0IDE8HhgU89DjNgp1cJgXZSY
	 lmds5Tt8uLa9W79h8PbGpveATInQ71TOFXPJnMiZVuEZPwxJ+0eac/MeKFfqaM3wj5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eiG5Q7IfkkZ8hYj5CDzNqzJRtFHmMzd0CfjBxFtL900=;
	b=nvq3nrZFyXVBMHu6gVUYwgDnz4hdTYJolK243cexyLxaZCpyNU/dqgE2u5yivl7sOAbc
	 gFyHXdvttuXK4XC4tDbmZrBp5nsGuj28C4V/kzNEvJMRPbbl3sU3SKAB1DkLcRWUzEoWg
	 HC5TFhPO2nvvDm5PeoJ4f6F/7ht8iYL7g0ttQEGGmhWEuQelVgF6SftKB73l46OKYnUkk
	 ofYk76rjhC6a/54Y1z0OYzTYGEvBV31JdgesnNzR1fQPkzvhfIiRRCDg8rsLid1XgD608
	 +nO3VPHiGW+rKB+CFYGSNSXpfZ6nJNQPAO+84RuuaTtEz2UVrCQSQZ3flzlHldmTHsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YrpY6F8c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F40B606A33A;
	Fri,  4 Dec 2026 10:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YrpY6F8c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75D91F00931;
	Fri,  4 Dec 2026 10:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380132;
	bh=eiG5Q7IfkkZ8hYj5CDzNqzJRtFHmMzd0CfjBxFtL900=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YrpY6F8cqQCDyG1xtwEd6irAYElPkL1Q4gIhm3lnRTCVsgg3+EREiev5m3qGdO7EZ
	 5ZGAHUiSjfYejYhs4ibdFCPQQJ715QQNd8hvp16CguGYDuJuWycAtHUcPgfM6dcIk+
	 tN1nv64jt6DDJ4IQyX2iXGyjuT/AbzHDVjGqOw+M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Semyon Maryasin <simeon@maryasin.name>,
	Joshua Crofts <crofts@kernel.org>,
	Zhang Lixu <lixu.zhang@intel.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 133/742] HID: sensor: custom: Disable sensor before hub close on removal
Date: Fri,  4 Dec 2026 18:59:57 +0900
Message-ID: <20261204100638.663693596@linuxfoundation.org>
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

From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

[ Upstream commit 6e66d69837cf07a00cbcdeb6198e08332b422b6c ]

When removing an enabled sensor, set its power and reporting states to
off before closing the hub. Keep the field descriptors alive until the
state update has completed, and release the hub's open reference.

Fixes: 4a7de0519df5 ("HID: sensor: Custom and Generic sensor support")
Reported-by: Semyon Maryasin <simeon@maryasin.name>
Closes: https://lore.kernel.org/all/CAM2dg7ewfVJSP4rFyhkCB1Rmd1+X56sAg=eUdbPthG2xrLqwQQ@mail.gmail.com/
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Tested-by: Semyon Maryasin <simeon@maryasin.name>
Tested-by: Zhang Lixu <lixu.zhang@intel.com>
Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/hid-sensor-custom.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hid/hid-sensor-custom.c b/drivers/hid/hid-sensor-custom.c
index 72e5639cb1d9a..8375697b459da 100644
--- a/drivers/hid/hid-sensor-custom.c
+++ b/drivers/hid/hid-sensor-custom.c
@@ -1053,6 +1053,13 @@ static void hid_sensor_custom_remove(struct platform_device *pdev)
 	/* Remove enable_sensor first as it uses fields via power_state/report_state. */
 	sysfs_remove_group(&sensor_inst->pdev->dev.kobj,
 			   &enable_sensor_attr_group);
+	mutex_lock(&sensor_inst->mutex);
+	if (sensor_inst->enable) {
+		set_power_report_state(sensor_inst, false);
+		sensor_hub_device_close(hsdev);
+		sensor_inst->enable = false;
+	}
+	mutex_unlock(&sensor_inst->mutex);
 	hid_sensor_custom_remove_attributes(sensor_inst);
 	sensor_hub_remove_callback(hsdev, hsdev->usage);
 }
-- 
2.53.0



