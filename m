Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916594;
	b=Q/q5Czn9SEDIZuXlduUqYm4vrn3Exj95OvkFeyxUdOSKG8DfTqx6aeytqkFCrWISYOoF
	 zhpuQoJLHH9eawbEQ89pM2w4AA3fbXSfVFrgxGW9iUePUf3RBcBgidwoUScU7y6e1ejzM
	 pCGfPtunYWxes69041ibkR3WZpUgBFW6ZJyL4gP5FGTGyQEAOrzy3aKlS0i9mwVD9osf5
	 6eYet1gUNiaNQGCJfoddMuPaxEZFtaoknBGnMFQ6VPh28kQhxMexNhDxsEMXYuXoAyJqO
	 4IHBjfzNqV1pbv6kAUEyCtiIXX+glCscXMRez61VztJkjOkz5UX+/Etl4I9ujqg66sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=50Ewobg5oKNTOIgc0byt6pfoybyS6sOOkJXzMJ1Nl9I=;
	b=M+wjlsj5gC1ihj94L/qBLpJ9gFnTKjmSP+hdArd038kw+GXTaB+TdQkZwLlX/JoBpMCj
	 ewnz4+pm0jTSB0fJIQOK7ItRfm0w7y+KdPv9LVFv51wZicBr11lf6cz1FBbSOR0RfrPRY
	 Z+cfMllXIw0KW/J3jPiKCe4pG9NbMd+Rs6Kzn0SxR/r7nKxlwU4ZsYgZjz0EUWAl21ylz
	 MtS/WMYNvBbSPZDAt5N9tLubfuYF6CseZUPbw63wBNQ37yiAd4Mx7IQfbTsGWVtvJY/bf
	 ZTchrH0B8FKk0vyiGKdntbudctcrf55ev1J4UlIB6GXMhLAfy/yGJjNBN7TT2REOAAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hPxhIW8U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758B4606A325;
	Thu, 10 Dec 2026 15:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hPxhIW8U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC1861F00A07;
	Thu, 10 Dec 2026 15:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916594;
	bh=50Ewobg5oKNTOIgc0byt6pfoybyS6sOOkJXzMJ1Nl9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hPxhIW8U+f1MuUen9s4mV7leUa0k19ZTwJOfQB4ja+tmCKoXdd2cuUS4asdr8Y/0c
	 bDQLzQEjitfSveggXNRDNWwCEtExNbwqZd0EcXxHMke5k2tIiBmiGlXxhJvQSZliZx
	 xUdMyf4zhRhJLkiQ/9QMT9rv0ahvG+l1nVspASJ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 430/502] Revert "ACPI: PM: Avoid initializing power management for absent devices"
Date: Thu, 10 Dec 2026 14:39:38 +0100
Message-ID: <20261210134034.554593205@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

This reverts commit edb71bf09cc4e58aaa4de6240e8f0b2a6cd0bb59.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/acpi/device_pm.c | 15 ++-------------
 drivers/acpi/glue.c      |  8 ++++++--
 2 files changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
index 7723cee100ec3..368a495e6f5dc 100644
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



