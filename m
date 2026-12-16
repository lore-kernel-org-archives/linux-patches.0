Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443840;
	b=qiKBVkR32KLs5V/kvYl/xzoX/WXsZFhCXCUoCRNqcgbMvzEoYTOQ7qDgvppieHK3LO5/
	 8PAa6P/bpenS7gTVWHEtapXDCKjFD7BqNEkgRak5hLBm5c/u3E7XU/OiRD1/xJjhjEJq7
	 5E4fuRYQSXzGDpf/qZntLIDxI/i49WUz6bTwZp3tNOT70ZRVwasjbFsT4gbAzV5LQty7B
	 7y4Wp2ootyJGhhMttIU9DlzKhZskeSbQnNuWaz39+ZiPF1hrx7lBpV1jGJycK5FntFsZQ
	 ZNoyvOHuJ+/lUShJRgwQj2ZJH9JYH71J6TfBc3WK889sWy981+F5+LNeGwcOYoU4kmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TiaRze/fqLpolPMIfDvBkKc3M3s/x8jdpd/DBEkraSg=;
	b=ZayHA+GPA44HhWsZhoqQ0UsXmfrVgMU3zqY9+ITdDmvClfabSrN3KGWMZxGNzr9Uf16T
	 NyfujG8gDem6hs/AP/d71bTP/RSIFsAmxeBkv80E4Xg2/EGLVTkiikzMoQ8jqkK1KKgig
	 BbnSOKGotxL4Ik94/tddq4Eb9ekoDOoIuKVBNoZxNfrlfsaBAOiJl0rkb7HnS0hbHGK5E
	 4LHhjfziFgplpdPT9JHdTNX7psKswd0nc/r40wYA7zbIxQwEEpFd/Q7Z5sY6ciwhQkrSg
	 K998KR94RNHJk+dCWHCpDYh+Qs5U3xNDJWoYTocZEBRmpn1c7S507OoLsyNQaQBwhlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A4sfTkwZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7091D606A69B;
	Wed, 16 Dec 2026 17:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A4sfTkwZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DD391F0156F;
	Wed, 16 Dec 2026 17:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443840;
	bh=TiaRze/fqLpolPMIfDvBkKc3M3s/x8jdpd/DBEkraSg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A4sfTkwZfpsn9lQROYta63b08f04jKfe/PXrH5mUHWuZ1Wj1+dY5KFslqu50KuCYT
	 XZVgu9Qn6sghZz16wceLhvt0cCnEa73Ujg58JEj5iCeW1BkBTSRNOgh76wL4aNGDvz
	 7y5Djr46ZQ/tVadNtcQRoXVK241TLhJx3LsoK/1c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.6 491/631] thermal: int3400: Clean up ODVP attributes after unregistering thermal zone
Date: Wed, 16 Dec 2026 15:51:07 +0100
Message-ID: <20261216145307.143545891@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -686,8 +686,6 @@ static int int3400_thermal_remove(struct
 			priv->adev->handle, ACPI_DEVICE_NOTIFY,
 			int3400_notify);
 
-	cleanup_odvp(priv);
-
 	if (!priv->rel_misc_dev_res)
 		acpi_thermal_rel_misc_device_remove(priv->adev->handle);
 
@@ -696,6 +694,7 @@ static int int3400_thermal_remove(struct
 	sysfs_remove_group(&pdev->dev.kobj, &uuid_attribute_group);
 	sysfs_remove_group(&pdev->dev.kobj, &imok_attribute_group);
 	thermal_zone_device_unregister(priv->thermal);
+	cleanup_odvp(priv);
 	kfree(priv->data_vault);
 	kfree(priv->trts);
 	kfree(priv->arts);


