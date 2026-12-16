Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439303;
	b=ejt9NJ1oh8c3pQLsOwvQx4pxGsBWBMFBiSCSa9a/Cox4v3JdqRWZRwiqqlAs7/uRHqwx
	 pagbISwjteS366X1w82I6igJR3k0dZW+ABGBKFSfRAE6XXHAwsJCe6lUC/KUcqvmJZBJf
	 Ahty2J4CE8xqgoIZaZNg7DKZS61wjw5lS5TWvfKw8Jyqyd3S8OW2pc2QE6AeJ8LIx5DHu
	 eUz336NsuIJzTmmR11Q80LNCJl+Tsy29PPw/d9Jd3qbkSV/ZYxjQMR/6Z9TsfMWIrMlzo
	 4HBdySW7Z8vROUGYeGBAT6WamovYixCRkmNT+aOdCDzYfOgHMtAFLyvEDzw8GgNMGcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439303;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=weHpfjdrEvCooyLMqisC1rZr6DZZCbwVIZ4kWKH+PNA=;
	b=GrYhUjYbCpSpaspFguJnCPMTNwopYu2p0K9R3IuWcYWGnJluJWRqY+ix7ulTHPAhbzxM
	 JTmGgdNWHl3Vg9B8FYU2/P7elpy5PIeF93wi0koRWFUK7fWEzkgH1NdNrnb29ZzhZX8A0
	 fCqqnEsowK7VN2mZAtp1Q9tHlYZmjCo33qUpsKNwhey4WkiCMqjiSBxtGiZfrF+XnFuzc
	 pAystx6UgRNhahwr7q7JLCEsoaXtcLnP9sjTv2cJPb411jcdoynfqVpIV8mqiqK4K/mKO
	 7aFvlmJe2EIyJUGuC2OZELQYYGdPBKa0aQZfMmEr7T1VVyPFx0HLc4ye9++OxblJNuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rrlRXZZi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F32606A31D;
	Wed, 16 Dec 2026 16:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rrlRXZZi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243861F00936;
	Wed, 16 Dec 2026 16:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439303;
	bh=weHpfjdrEvCooyLMqisC1rZr6DZZCbwVIZ4kWKH+PNA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rrlRXZZiz4j7vDIKA8ERkKMHeBJR6OcDh4ugb/+Xkcc2z5KHyuioLXp1GDn2Mdg8m
	 /6dsuekCB+uVr9H5xQwO/uAt0dPHiwWsm7BHxHB+GR43S9vuNScyRlUka2rVR+9wvG
	 hE/2jAqZWa/qmvTLWSquYWB5M2ow9tNa8JGyD3pA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.18 650/986] thermal: int3400: Clean up ODVP attributes after unregistering thermal zone
Date: Wed, 16 Dec 2026 15:48:29 +0100
Message-ID: <20261216145344.478966962@linuxfoundation.org>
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
@@ -668,8 +668,6 @@ static void int3400_thermal_remove(struc
 			priv->adev->handle, ACPI_DEVICE_NOTIFY,
 			int3400_notify);
 
-	cleanup_odvp(priv);
-
 	if (!priv->rel_misc_dev_res)
 		acpi_thermal_rel_misc_device_remove(priv->adev->handle);
 
@@ -678,6 +676,7 @@ static void int3400_thermal_remove(struc
 	sysfs_remove_group(&pdev->dev.kobj, &uuid_attribute_group);
 	sysfs_remove_group(&pdev->dev.kobj, &imok_attribute_group);
 	thermal_zone_device_unregister(priv->thermal);
+	cleanup_odvp(priv);
 	kfree(priv->data_vault);
 	kfree(priv->trts);
 	kfree(priv->arts);


