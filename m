Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868508;
	b=YbO3aRpRPBkx8AnVWbiyMUgTM9ijLm6zimKD0U/U2DT1QTOUmDIAzXNWjHy4TqgPXa6c
	 Rggqq8tYR7v4MxvWwE2mfe4UonNzxeAlwRYu8wA94l9Pe499NcwvMuJKJBYIC1iTEKapQ
	 eqqn00CYT95Il5sM6FiggwYsfXyLhzq1PzaJ04X8eF3kn/SaSi/LZYdSBb8ktzSs/XSQw
	 iyw09X9vv7TMmUHQ9YgLbTsd5ut7UB+L/OfC9En8woZgcxe7ac1MptS8ji+pN1MGj4+dE
	 94jmaf9Jj1GtlsOtUOOXbd+2CO9ZG6MyR3cxqe3MPuGmUEIilrslPzWUYOotTvmeXZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5IrPlNKHoy8P2Mb2EYijyVTIURfNVd/wD31wAqq4uCA=;
	b=we0clEGwbbY9eZlGdVf6WdopT+NcgKPkcedGVyqkOreeBika5Kk1DoT1Eke6vJtelba3
	 i6f/DX3rihTliMEcBSAe5zj3ycYuKPh00/PvfAjxCp/oNhuB7r8HU7tuKSsd3auXwY9ZZ
	 emJEHhu9v3UXNh31rkA5ft5HwwSBixtcnS2qgAZlAQFRZJzhtXyt6bRnEkBuM71jKK5b+
	 +vbeLF5DxHzKqUuzdfvLahhhjHS9aSv+dFnhHcBjpt+6EVw4sQhN/jxx3RAmoKDNp2PL2
	 Ye0IFuRxPiHOrrCM+t+hbzGWlYqEBKE8JYqKQ71toupsSVDGdTMLiMFJl15mr2+UiCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YBAZ8b9O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A146A606A31A;
	Mon, 21 Dec 2026 15:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YBAZ8b9O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108911F000D9;
	Mon, 21 Dec 2026 15:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868508;
	bh=5IrPlNKHoy8P2Mb2EYijyVTIURfNVd/wD31wAqq4uCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YBAZ8b9Oda4TYIA4sCEgZs3d1lnaov8QynSxL3181ue/H2uTxhsziWzhPAwdDkyom
	 +ovSTqNcNbn/mi6aZmAtp88tELLhgGGQKEk2DMutPMow5Y3Unlemj63AxJ7SU1cCnA
	 Dp3akz/EbeDTym+BVck0P4S8kO9zi/jchQw/csco=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luo Qiu <luoqiu@kylinsec.com.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 025/359] platform/loongarch: laptop: Fix backlight device lifetime on unload
Date: Mon, 21 Dec 2026 16:48:45 +0100
Message-ID: <20261221155106.594991597@linuxfoundation.org>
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
@@ -56,6 +56,7 @@ static acpi_handle hotkey_handle;
 static struct key_entry hotkey_keycode_map[GENERIC_HOTKEY_MAP_MAX];
 
 static bool bl_powered;
+static struct backlight_device *backlight_dev;
 static int loongson_laptop_backlight_update(struct backlight_device *bd);
 
 /* 2. ACPI Helpers and device model */
@@ -194,13 +195,12 @@ static int loongson_hotkey_resume(struct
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
@@ -408,6 +408,7 @@ static const struct backlight_ops backli
 static int laptop_backlight_register(void)
 {
 	int status = 0, ret;
+	struct backlight_device *bd;
 	struct backlight_properties props;
 
 	memset(&props, 0, sizeof(props));
@@ -426,9 +427,12 @@ static int laptop_backlight_register(voi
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
@@ -622,6 +626,11 @@ static void __exit generic_acpi_laptop_e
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


