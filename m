Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869397;
	b=gVdJF0f1FkZrEzICbGKv3f/A5mGx0vnCW+NjJrvKNSKPEn+4/rTXjAYcpWtnUDD6SgP9
	 k/TcB3It9jH0IOLiyrXiO0CWBZrqjfrdvdyzs7qr0uzPFWtNSRNUeV25wfC4jlulmZQbe
	 MlvAkV31CjqfvMSH9z2zfvmUsBUfmry17UkrnIcycJdV+Wwp57w6YAGX/+w5DgRdgchV3
	 KOO/J5MBeOQk1pgAguRLJsM/UjdWyRfAxKz64qPmisq4u9ySPMkgmerj3+iFGpVLWKsZB
	 tz98L3+T/R2kC573gde8LYGkxXxL8N9OL9C/3xNaJyX/Mb4ZzaObVay4KV9Wu9BK9lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8Ew4hcAYUQXdHUNGCsufKpHkrk34n/2bFsp1NaS8NJc=;
	b=t4WXn1+fJDWhAGnF+drxPTgVQ8QA58qPqvAG0oURAG0gdVfmV89qIKUDXuiaEXawN46P
	 UaikGQE2viKAWyc3Eeq40GKf+155ndx2OvCxPTvjCE8uuGb0WPI2oaTznTr5Ak7bcg42e
	 bCU23kUGWXQ/vg0obIpaPqVpsW5PMt/vouRb+kXRx87uXKC2a+sJs4+RgsyAgQCh1iw1K
	 tdfp6YuvDYQMa1oVJymgTDoI1mGt1llqGlkO7E/xGwrLA6UjwBNRydajXw3IM8U5Q6xQf
	 5pcsXI/ibm95y143CUfsPjwKFYsEcbBhRMllhh+8EStNo3NFALR01rfzWdBFOb95e2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AcvaDnlo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB8B606A31A;
	Mon, 21 Dec 2026 16:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AcvaDnlo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37D261F000D9;
	Mon, 21 Dec 2026 16:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869397;
	bh=8Ew4hcAYUQXdHUNGCsufKpHkrk34n/2bFsp1NaS8NJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AcvaDnloliGaiArNa674VSj7vyElbIEUiK9xddwbaAW0u2Ol11KTPAuf8lZ/l03Mo
	 QRsD6yccckFMX+YTDPiOaYoWGYkBiVI2QI4FBZ2PwQ8GLMnfSDsUVfZ5WGjBkz/7KG
	 U5q4t6WlovKV+1GD7NhCiKkijYFs05c1khzCrq04=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luo Qiu <luoqiu@kylinsec.com.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 020/336] platform/loongarch: laptop: Fix backlight device lifetime on unload
Date: Mon, 21 Dec 2026 16:49:21 +0100
Message-ID: <20261221155103.790538409@linuxfoundation.org>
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

From: Luo Qiu <luoqiu@kylinsec.com.cn>

commit d80805f5e466fe4080aaa8e2889800aa519c3931 upstream.

The driver registers a platform backlight device during module init but
discards the returned pointer. Consequently, the backlight device is
never unregistered when the module is removed, leaving its ops callbacks
pointing into the freed module text. After module removal, reading the
backlight's actual_brightness attribute can call the stale callback and
crash the kernel. Registration failures are also silently ignored.

So store the returned pointer, use it for resume, and unregister it on
module exit. Check and report backlight registration failures.

Cc: stable@vger.kernel.org
Fixes: 6246ed09111f ("LoongArch: Add ACPI-based generic laptop driver")
Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/platform/loongarch/loongson-laptop.c |   25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

--- a/drivers/platform/loongarch/loongson-laptop.c
+++ b/drivers/platform/loongarch/loongson-laptop.c
@@ -57,6 +57,7 @@ static acpi_handle hotkey_handle;
 static struct key_entry hotkey_keycode_map[GENERIC_HOTKEY_MAP_MAX];
 
 static bool bl_powered;
+static struct backlight_device *backlight_dev;
 static int loongson_laptop_backlight_update(struct backlight_device *bd);
 
 /* 2. ACPI Helpers and device model */
@@ -197,13 +198,12 @@ static int loongson_hotkey_resume(struct
 {
 	int status = 0;
 	struct key_entry ke;
-	struct backlight_device *bd;
 
-	bd = backlight_device_get_by_type(BACKLIGHT_PLATFORM);
-	if (bd) {
-		loongson_laptop_backlight_update(bd) ?
-		pr_warn("Loongson_backlight: resume brightness failed") :
-		pr_info("Loongson_backlight: resume brightness %d\n", bd->props.brightness);
+	if (backlight_dev) {
+		loongson_laptop_backlight_update(backlight_dev) ?
+			pr_warn("Loongson_backlight: resume brightness failed") :
+			pr_info("Loongson_backlight: resume brightness %d\n",
+				 backlight_dev->props.brightness);
 	}
 
 	/*
@@ -411,6 +411,7 @@ static const struct backlight_ops backli
 static int laptop_backlight_register(void)
 {
 	int status = 0, ret;
+	struct backlight_device *bd;
 	struct backlight_properties props;
 
 	memset(&props, 0, sizeof(props));
@@ -429,9 +430,12 @@ static int laptop_backlight_register(voi
 	props.power = BACKLIGHT_POWER_ON;
 	props.type = BACKLIGHT_PLATFORM;
 
-	backlight_device_register("loongson_laptop",
-				NULL, NULL, &backlight_laptop_ops, &props);
+	bd = backlight_device_register("loongson_laptop", NULL, NULL,
+				       &backlight_laptop_ops, &props);
+	if (IS_ERR(bd))
+		return PTR_ERR(bd);
 
+	backlight_dev = bd;
 
 	return 0;
 }
@@ -625,6 +629,11 @@ static void __exit generic_acpi_laptop_e
 				generic_subdriver_exit(&generic_sub_drivers[i]);
 		}
 	}
+
+	if (backlight_dev) {
+		backlight_device_unregister(backlight_dev);
+		backlight_dev = NULL;
+	}
 }
 
 module_init(generic_acpi_laptop_init);


