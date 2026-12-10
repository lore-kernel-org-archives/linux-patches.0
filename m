Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917871;
	b=fZs6DzC/LnpgWGXr5CzujcUyci0+W84j3Fdr7Vu4cYTOOctB4/dcX4LaoHPOtuE7v9Y7
	 vb+xYLFseZZlhNWrmCr2AwhXCvv7PLiYDPC/6JjxuxpKTsRoKEZHLYlSmpJU0Nt0l2Xws
	 TL/6D4XYCUI6EIZHDHlQTN2IMzeJEN8TkndaCvMoD0aGTvjg1JuvsYRz3/7jfDwgJ4zGz
	 WEHOhhuyfP/OJpOrevtAqmJ1HWU8uT9tWfNL1vH+msOAUT5jyE53+IZ6UQ70IVgHVvDj3
	 GbzpdqV6HFRK8B2GB/4gDM5tr5uxdyp3pxZKh2ZRDnGGbQ/7EYgeWB8N7KlI7yRnmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=laRxtf5Xh4WnX492BUNX6wpmOhUk37l1W4XD9f2nsR4=;
	b=46oFz2FcNcWSHQALRBy2wRlyq3v8xY2FqMk1HNynzbqLv/YEYq4pSDcQWpXAXnSVnJVP
	 FTwMP6eCaEQXZHKbcnfz9fHKWwMR1C1fRX3WWzfCpnAv53ToRsDz4OO1yhHNjyNU+0F19
	 jVXnLBRKeke+Fl47YNl3Y67y3w+nsweADZVCX7hPPv9Rji9CUEEHSw/zMSML7hSvLgMeN
	 1XehWIs7RGtWlgiozE4w5bUrF0tzyy3LUBcS2UM7kwdAuI5DN6z3jlyZJP4xenSEzyL2+
	 iethUwbE2ULR3AlQbmIACjc4hDRRW929KVpNBT2u8zRwhidwGWZuETcYGml625mve7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eFJuwfmH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17DA606A31A;
	Thu, 10 Dec 2026 15:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eFJuwfmH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201D31F0092B;
	Thu, 10 Dec 2026 15:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917871;
	bh=laRxtf5Xh4WnX492BUNX6wpmOhUk37l1W4XD9f2nsR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eFJuwfmHGCAh6BmnHCwY4U+Bmlna3+u3j/139qTcgJhQ1zLZfx0VvnamP9LN+9p1M
	 fFGWVZd2RB98AVlZdQALHuHqLzJu3whR3yMqkwKB0iFDceawKbvEH/HXceJPl+Iu09
	 V6KUw9jtjXzmlOdXwMJFvCufe8bFHBbwlge4seoI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 382/443] Revert "ACPI: PM: Avoid initializing power management for absent devices"
Date: Thu, 10 Dec 2026 14:39:45 +0100
Message-ID: <20261210134030.242531325@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

This reverts commit 5345365a4bbe25d8373828723dbd814babd42f50.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/acpi/device_pm.c | 15 ++-------------
 drivers/acpi/glue.c      |  8 ++++++--
 2 files changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
index dcfbc5a73f32a..e02622bcc7c11 100644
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



