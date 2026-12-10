Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915126;
	b=lSJq2wAwF7jBZZvp3NOwVi+zKQrK32hy+c5lbXMCxgnCZ+F8Yu1PWnEz9jVZ8HfTwUz/
	 sTS/YD/kPaFD38WTLwsm9smyw/dn2zwshnSDYEFgYmB5dSJVGGGO376u0xfGBc/11OWbC
	 72ezQskgV0XWH9YiSqrqDLFNliGK5E71nphSUGrkCATgVy/ez9GDnHAnWbyrULi/WLH6U
	 0u93CUsmTIOseB7+sHMZLYvHLZDR4mZhqQhDgQ/6o0Jv0rcE3n+FnbwsOFSL9a/rY0lQt
	 1PrBhSdpow3PrZDw9mqfnIZc/ITctcLp1vxwnaF5G/mmdwgMIjDzcGvKaZnFy10jCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SgtZoX3HsdfgD7IyFOZMBQuGlognJ+HjPL+mkEjcvcU=;
	b=yVuXxXXy7oQYRSi3RzQM1XwC9OvXFVB80zoRuMwASbUtHDiELYuFUGkfp9PmBm8jQet3
	 YNWRzcndZIcJhEptpoW0XwD7EYxbz89l3IqZsiHBTv1JcOl2oMjM7q0/KFQoegDh3ZCXK
	 sjc9aTRvnZjpTcHEtPwEdBLVDXddZkf1xpwyYmWkf6iyp6uQINTZzLSba3rFOCV3860qq
	 LJArC3Gidc+XaczTf7jnTlPgZDPp89uOZYqgF0yVO1dqFVp94Hefm43mghWG6/RfDsz5N
	 Y89PuA3tEIE0RimjhaPgC7IQRjLfb3GTDik39wRgrt41dJslONn9aRF2obsWN8bCCgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ASMr2WYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E039606A325;
	Thu, 10 Dec 2026 15:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ASMr2WYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD1D21F0092B;
	Thu, 10 Dec 2026 15:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915126;
	bh=SgtZoX3HsdfgD7IyFOZMBQuGlognJ+HjPL+mkEjcvcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ASMr2WYe9y9sSFGvJF3rMmzkb6Tc1myM6qYUaFxxBV4HeuXpJCUndlh52fFgoLEOM
	 NmeokVPMdO4xf81+7MiB7nhwWzozzdYtwAQNMUZHEh+C0EcZ4UDeqwJ1jbfBN02/mX
	 RY9DSp8i01Y8N+R3n0aIIr6QdJkt+9IYZ+nqxDxw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 510/592] Revert "ACPI: PM: Avoid initializing power management for absent devices"
Date: Thu, 10 Dec 2026 14:39:41 +0100
Message-ID: <20261210134045.163566213@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

This reverts commit 5b9a6f177d606afd13532bed6a0f7caef0325cda.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/acpi/device_pm.c | 15 ++-------------
 drivers/acpi/glue.c      |  8 ++++++--
 2 files changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
index 8a5662078b6f4..fef0ec39b8bb8 100644
--- a/drivers/acpi/device_pm.c
+++ b/drivers/acpi/device_pm.c
@@ -365,25 +365,14 @@ int acpi_bus_init_power(struct acpi_device *device)
 	 * fails, ACPI power management will not be used for the device going
 	 * forward.
 	 */
-	if (!acpi_device_is_present(device)) {
-		acpi_handle_debug(device->handle,
-				  "Device not present, ACPI PM disabled\n");
-		result = -ENXIO;
-		goto fail;
-	}
-
 	result = acpi_device_init_power(device);
 	if (result) {
+		device->flags.power_manageable = 0;
+		device->power.state = ACPI_D_STATE_INVALID;
 		acpi_handle_info(device->handle,
 				 "Initial power state undetermined, ACPI PM disabled\n");
-		goto fail;
 	}
 
-	return 0;
-
-fail:
-	device->flags.power_manageable = 0;
-	device->power.state = ACPI_D_STATE_INVALID;
 	return result;
 }
 
diff --git a/drivers/acpi/glue.c b/drivers/acpi/glue.c
index d2c1f969cef27..f915a7c0e7cca 100644
--- a/drivers/acpi/glue.c
+++ b/drivers/acpi/glue.c
@@ -105,10 +105,14 @@ static bool acpi_dev_has_children(struct acpi_device *adev)
 
 static int find_child_checks(struct acpi_device *adev, bool check_children)
 {
+	unsigned long long sta;
+	acpi_status status;
+
 	if (check_children && !acpi_dev_has_children(adev))
 		return -ENODEV;
 
-	if (!acpi_has_method(adev->handle, METHOD_NAME__STA)) {
+	status = acpi_evaluate_integer(adev->handle, "_STA", NULL, &sta);
+	if (status == AE_NOT_FOUND) {
 		/*
 		 * Special case: backlight device objects without _STA are
 		 * preferred to other objects with the same _ADR value, because
@@ -120,7 +124,7 @@ static int find_child_checks(struct acpi_device *adev, bool check_children)
 		return FIND_CHILD_MIN_SCORE;
 	}
 
-	if (!acpi_device_is_present(adev))
+	if (ACPI_FAILURE(status) || !(sta & ACPI_STA_DEVICE_ENABLED))
 		return -ENODEV;
 
 	/*
-- 
2.53.0



