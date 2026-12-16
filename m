Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445369;
	b=XwPIq/a2nd+UKK5f2tVSIwx8Bhs0e5q9SJ36i+IaO5hVQGuak8VE+HNP0BGHSJ9LGfTZ
	 HAnEwcgYgLEHK/Jv66kSKwdaJSVNh8AoiV17XUYSWreGTFNvAJVFqVrt6evQ+WVzz1Z0C
	 iN1KXX/o8OjAdny0R1RaV3jTbIWR030KSKg7Dj8gI6YKw36uL3uNWFlaQqcqntGPSKIdX
	 ksXYt27GS1bYhvwI4gw1mvBqJTYJivE9GUTJILPGiNpgGai9I6Y1/K8ZBL6tchEBlQTZj
	 Weq9+P3FnieORm77lV8OIT+T2974aK8fsMzPqNfjXbSguIOgIFMEkenD7ccFta502ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ih6BIcmHmtqGU/jZN39kczxRFwaGYNetjWclRnw9qoo=;
	b=bhHovzO8mQWsBXH8M7PKiAaWEai4/DZXNVkKFMCgA664fMcOaYfsX0r54pZMDB4fj1rx
	 f8rUDUkhZpkI6gjhJZgPjBb0JC8UdgqmvoKIPwe1/Lujg1EsHgrXafTV23W46A0vGXUau
	 5VBpj+geSqTMyFvq/xF9d4ITxm1tc1b60XDvdU59tY5cwl4CtZyDJSgk3v0vlSS1J4hQe
	 +c0gv59ef/2ZcPyWjJ7ulsPTRL0lJmCn0kyYhsCvc2YrtFosNhCJ8QGzmRz4fBcoPf6cG
	 lUPqmAeUqTcsRq7qvpizvck9mmUGuWqky3BlNaXQ6Z3yh2fFxxhnIKF2MJUP7ZnSBdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G46HDRlI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689F9606A31D;
	Wed, 16 Dec 2026 18:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G46HDRlI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83181F00936;
	Wed, 16 Dec 2026 18:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445369;
	bh=Ih6BIcmHmtqGU/jZN39kczxRFwaGYNetjWclRnw9qoo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G46HDRlIWgygsGSlsPGrl8P2S31nSfYiHBEMF1LPuiM8IA0XsYQrmvgNXOLA58K27
	 Y+G0pKxl/LML52NxwfNULi1cZveC5IsKKYJonGIcNEEBh5qXy6l9IA7FaKcf/OVYf0
	 aglhAJnhcJm+Iabp6JG6ZkmdKUlZY42guZ4lD40k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.1 435/540] thermal: int3400: Clean up ODVP attributes after unregistering thermal zone
Date: Wed, 16 Dec 2026 15:51:32 +0100
Message-ID: <20261216145258.313121393@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -644,8 +644,6 @@ static int int3400_thermal_remove(struct
 			priv->adev->handle, ACPI_DEVICE_NOTIFY,
 			int3400_notify);
 
-	cleanup_odvp(priv);
-
 	if (!priv->rel_misc_dev_res)
 		acpi_thermal_rel_misc_device_remove(priv->adev->handle);
 
@@ -654,6 +652,7 @@ static int int3400_thermal_remove(struct
 	sysfs_remove_group(&pdev->dev.kobj, &uuid_attribute_group);
 	sysfs_remove_group(&pdev->dev.kobj, &imok_attribute_group);
 	thermal_zone_device_unregister(priv->thermal);
+	cleanup_odvp(priv);
 	kfree(priv->data_vault);
 	kfree(priv->trts);
 	kfree(priv->arts);


