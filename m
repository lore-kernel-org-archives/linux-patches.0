Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386586;
	b=x8zlO5SjixH2LySk+JfHVrD0yeArAi9QLLiOsM/sMM8pfUsk590pFU14AVmOq9HCSyqe
	 WAnnt2nWQT0zPd7yUQlKZTMTbb2GLJathLy9/86xG9+GWjrAXGUUmbzqsmAcVLpFbbwL2
	 64ARWhZCHNuFwIPBnmTMkMz7J905+FCesZ59beFVcZIYCnjDEZVcKUGraIsdR90KKH0hG
	 IQnXdsNdIbvi6NG67D/1Xa/9Xil6TjSX34ENFvtbpsLRmm3eDdG0z2lyI3REJJcOKcYzY
	 3+sD9EDyDcFqOh71WaXpCgHMSIxsoygrgs2Bea3yjyt/AsrD+hRu5DrdCTNUCDOfVAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1tMeDJjco0iZH8XVACmHoiSC+ZiwCssvFpwrTGoo84g=;
	b=QU4mblJXWiKsRUFGavp9jDxjh5spHFwmaULmkDHLyj4/IjdBg1z3Nd5EK0UEXipq5Cma
	 rwol6Q9kv/jqeQaqUpZwbW4p16LPRzU0R9NRl8SvG8/3RDfROAzQCjqZlnwtdE+Kh+97x
	 TqwZ1p1kOwRY7XRMkY9XPSVh03/xJeLaY+xYPjr6STKMY4FUUYxPva47RPD8vkmwMydKq
	 bYIOtDY2oMZ3vhZU1b+d9xGHH0mstA7UxCyuYpIu3td2rLgD/UOmIJAYoG4dvm2n5rgVt
	 U4e7n8M3j5hZ8u0aMaKqBqGC/M8qLTJxDJwnyv2bUEKi6NswPs071UQ8ebK8vwDHFaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="YQss5t/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1850B606A330;
	Fri,  4 Dec 2026 12:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YQss5t/P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8902D1F00931;
	Fri,  4 Dec 2026 12:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386586;
	bh=1tMeDJjco0iZH8XVACmHoiSC+ZiwCssvFpwrTGoo84g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YQss5t/PJUxJ3nWL5zYk7aYeyfqZX/4+w4w4sOlMjB9vUcfm2WZxJcu2i7T4p5u4B
	 7h1UGcV2U+0LZTTxtGkJyNz6nm0lJ9mC3w+BnVG9EvT0qxuoyN6H55sRtvN33ziTYM
	 NKGDcYWroGfCKPrTuOUVYbMHZSlsRt46Pg1OD+5M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Andrey Misiurov <amisiurov@cloudlinux.com>
Subject: [PATCH 6.6 0986/1167] drm/radeon: Bound GPIO I2C table entry count from VBIOS
Date: Fri,  4 Dec 2026 19:06:53 +0900
Message-ID: <20261204100727.884239692@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Andrey Misiurov <amisiurov@cloudlinux.com>

commit 7345797c8652c976d18dc4be4bae632557c3bc38 upstream.

radeon_atombios_i2c_init() derives the number of GPIO I2C entries from
the size field of the VBIOS GPIO_I2C_Info table and stores a bus for
every valid entry in rdev->i2c_bus[i], which has RADEON_MAX_I2C_BUS
(16) slots.  A table that claims more than 16 entries makes it write
past the end of the array into the rest of struct radeon_device.  A
size smaller than the common header wraps the subtraction and the loop
walks far past the table.  radeon_lookup_i2c_gpio() uses the same
calculation.

Reject undersized tables and cap the entry count at
RADEON_MAX_I2C_BUS.

Fixes: f376b94fbc0a ("drm/radeon/kms: unify i2c handling")
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ad5ddb2f77ff5e80b3c793f062dc1cad9907a2b9)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/radeon/radeon_atombios.c |   22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/radeon/radeon_atombios.c
+++ b/drivers/gpu/drm/radeon/radeon_atombios.c
@@ -124,6 +124,22 @@ static struct radeon_i2c_bus_rec radeon_
 	return i2c;
 }
 
+/*
+ * The VBIOS table size is not checked against the image; cap the
+ * entry count to RADEON_MAX_I2C_BUS, the size of rdev->i2c_bus[].
+ */
+static int radeon_atombios_gpio_i2c_num_entries(uint16_t size)
+{
+	u32 bytes;
+
+	if (size < sizeof(ATOM_COMMON_TABLE_HEADER))
+		return 0;
+
+	bytes = size - sizeof(ATOM_COMMON_TABLE_HEADER);
+	return min_t(u32, bytes / sizeof(ATOM_GPIO_I2C_ASSIGMENT),
+		     RADEON_MAX_I2C_BUS);
+}
+
 static struct radeon_i2c_bus_rec radeon_lookup_i2c_gpio(struct radeon_device *rdev,
 							       uint8_t id)
 {
@@ -141,8 +157,7 @@ static struct radeon_i2c_bus_rec radeon_
 	if (atom_parse_data_header(ctx, index, &size, NULL, NULL, &data_offset)) {
 		i2c_info = (struct _ATOM_GPIO_I2C_INFO *)(ctx->bios + data_offset);
 
-		num_indices = (size - sizeof(ATOM_COMMON_TABLE_HEADER)) /
-			sizeof(ATOM_GPIO_I2C_ASSIGMENT);
+		num_indices = radeon_atombios_gpio_i2c_num_entries(size);
 
 		gpio = &i2c_info->asGPIO_Info[0];
 		for (i = 0; i < num_indices; i++) {
@@ -175,8 +190,7 @@ void radeon_atombios_i2c_init(struct rad
 	if (atom_parse_data_header(ctx, index, &size, NULL, NULL, &data_offset)) {
 		i2c_info = (struct _ATOM_GPIO_I2C_INFO *)(ctx->bios + data_offset);
 
-		num_indices = (size - sizeof(ATOM_COMMON_TABLE_HEADER)) /
-			sizeof(ATOM_GPIO_I2C_ASSIGMENT);
+		num_indices = radeon_atombios_gpio_i2c_num_entries(size);
 
 		gpio = &i2c_info->asGPIO_Info[0];
 		for (i = 0; i < num_indices; i++) {


