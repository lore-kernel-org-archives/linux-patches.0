Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441855;
	b=R3WNKG2RMEQt5It3N1vHFpP42fVTbnig97iDVeKaeztgdmxrsKcrvacdTwVIfY5sXsh7
	 guxFoLp3ULZtEhGe1+REthtaalGd4A4UUC4v3mBtpqSvqFqUqrBDrzR4judUGrcfesGGp
	 dkGkaIX/9V9CfL/DvqqoeBaRp96KBAVlU+B9f5r0JqBWzbIurTlTHQgBgo8ks1gxTAXUl
	 BV6UeYiom8cRqsRksTxk01m4N4UEGWs+of+DqmzRbiiRSl8SrT7ZAorWrb1iJl9toi7E8
	 32W9P5nXRDsOtP2m6sEg/p8vV2rB2b2CB8xm1hPq9BVnDnm9VbOKX4ghL0l6PGJktdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IQA5G3E8nraQHgay1ko8Bw9wYIrh6O+TGGLewsgwvB8=;
	b=eHBrh4lmSIUq8V6BMSI/RrWpykcO007Q/vRgC1YPMYB/G4PTfAClnlTk1yT6+5PHXUS2
	 1Mf3YzMbJ4o/Oa13sx3cBbiemw43znz4ICeeA3yBIkoaKc+5arlD394aZwH+E4SpK3+ee
	 +6XiH9Ccn5bxU+MIavP4woTYcWZ6wiFKWr40rgr7dCAMdF/rFkko5gb0NiNVzHZ529+Gh
	 vjs75hvBfCwLWsymJw9TemnRsIp+bGjOSaDwYTLw9g4MURlg76mMpDB5dZTBdmvsJOWtU
	 GzVgJj1FblpUpYwqofe2lu3qsuFgmSnOv3fl4HsXC7LfRT9y7cuoymDLI9ChWyn2A0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CwKOa27Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0925B606A31D;
	Wed, 16 Dec 2026 17:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CwKOa27Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55B551F01562;
	Wed, 16 Dec 2026 17:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441854;
	bh=IQA5G3E8nraQHgay1ko8Bw9wYIrh6O+TGGLewsgwvB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CwKOa27QPRM6Xt97dilT7opjc+9ufMSNZ/27U0WxKFpYYQSYgBVCjDXKT1HsqntE7
	 S6CJRlzV4586EFVBxiBgFHmdZ1X5AT7h39rDHz+iYkODnGsjOKtyxlxRcFxe1UpYfN
	 xoF4YsugP+A3M+U1Pes/Bi36hA5e/IAkt+dATfCI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.12 573/747] thermal: int3400: Clean up ODVP attributes after unregistering thermal zone
Date: Wed, 16 Dec 2026 15:50:43 +0100
Message-ID: <20261216145321.158208329@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Lee Jones <lee@kernel.org>

commit 38c09e6e349a059cace68d65ff83f840e7951a95 upstream.

int3400_thermal_remove() calls cleanup_odvp() before
thermal_zone_device_unregister().  A concurrent sysfs mode write can
still invoke int3400_thermal_change_mode() -> evaluate_odvp(),
recreating the odvpN sysfs attributes before priv is freed and leaving
dangling attributes that trigger a use-after-free in odvp_show().

Move cleanup_odvp() after thermal_zone_device_unregister(), matching
the probe error path.

Fixes: 006f006f1e5c ("thermal/int340x_thermal: Export OEM vendor variables")
Closes: https://sashiko.dev/#/bug/linux-fb387528-ad8f-418c-b2af-878f7ad81af1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261203195529.3063246-4-lee@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/thermal/intel/int340x_thermal/int3400_thermal.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
+++ b/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
@@ -679,8 +679,6 @@ static void int3400_thermal_remove(struc
 			priv->adev->handle, ACPI_DEVICE_NOTIFY,
 			int3400_notify);
 
-	cleanup_odvp(priv);
-
 	if (!priv->rel_misc_dev_res)
 		acpi_thermal_rel_misc_device_remove(priv->adev->handle);
 
@@ -689,6 +687,7 @@ static void int3400_thermal_remove(struc
 	sysfs_remove_group(&pdev->dev.kobj, &uuid_attribute_group);
 	sysfs_remove_group(&pdev->dev.kobj, &imok_attribute_group);
 	thermal_zone_device_unregister(priv->thermal);
+	cleanup_odvp(priv);
 	kfree(priv->data_vault);
 	kfree(priv->trts);
 	kfree(priv->arts);


