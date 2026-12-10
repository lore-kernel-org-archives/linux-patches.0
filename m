Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917718;
	b=I2033cBVM64oTEh6e/9C9/X1WO8mkgqePtgjl4DyL9xS8poxPx5ikAKJhiZvMARKVxCT
	 TK/TWvQ6e0Dn5pOxKYqMQ5wi5dPKCei+kB0I/9aarAXJ+BkBDqW5eD0J8pBgSrJOiYZPX
	 DW+0KeZc9rPUGtVkdvh18tXy1e345ZQlQ0EkaXy+TmPBm55adSeQUztlklEM/rvqWiCnw
	 9s6m1Xynaw3b3Xj6YoPx6uEFLLzNvaMX3ifcPHsEBLgmMryURLbyLmezoB7+B1+o+bgqX
	 1+swY5jLNsUQL3RIP4lAMEZ8/Elb+AuUXh1BxgPYbSujTd0pq9hIbeT3hQVHtiMKofA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o8NrN6MMJGhCDOR+mvflIKvgy49/HIcz0BFbS27YSdQ=;
	b=OJt+tv6DeMYDIF82ChyvdbmaVlE366kpr6W1J/MXR5wP0ORk640frpwrUnVhVxg6b/pm
	 QxfUul7su8oolVKGB/sk1S4He6bLs5BNNQAO2iN9Zc7s6HQJJCxZmffB3WJZDInmC6kGp
	 lGNc8ENYlcfLqqx3noRXCQ0l0Yf2y+zHIohjt2Lk4BmUWBySOj4duWcZiSIC8iqLC0n2n
	 iYPThQ5gGd0SMntTwAMT5DnJwgT6Vmmytr5Go38hD0FTR6MR5sSlhkIsuJJNUTVLv2nhy
	 CsPFJQ8LBv0z7m4WopbOqC+6/Q75QK1gejps6CDj/ittn+qFPPx1AmRii6+UeMQtyQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uDVJ0pmE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9756606A31A;
	Thu, 10 Dec 2026 15:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uDVJ0pmE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069E81F0092B;
	Thu, 10 Dec 2026 15:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917718;
	bh=o8NrN6MMJGhCDOR+mvflIKvgy49/HIcz0BFbS27YSdQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uDVJ0pmE6lb74jL0iSsRZFXI1yccHHlLgdkcm//U1zgVddWTMMTtPc1OiwOGyaMJR
	 IZPvWimulyT421WbsSDvBDkmyULZ5SVvrm8mZ0VOgZ4GeXDwJJW62AljMlVwUSN7M2
	 CSDDDkQlo8zbpRMEo8v+0+xFtv8v3/pJXgg7Itqo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>,
	Demi Marie Obenour <demi@invisiblethingslab.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 312/443] efi: Apply allowlist to EFI configuration tables when running under Xen
Date: Thu, 10 Dec 2026 14:38:35 +0100
Message-ID: <20261210134028.404304105@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Demi Marie Obenour <demi@invisiblethingslab.com>

[ Upstream commit c0fecaa44dc341d86e4ce96efcda9ea8b4c106af ]

As it turns out, Xen does not guarantee that EFI boot services data
regions in memory are preserved, which means that EFI configuration
tables pointing into such memory regions may be corrupted before the
dom0 OS has had a chance to inspect them.

This is causing problems for Qubes OS when it attempts to perform system
firmware updates, which requires that the contents of the EFI System
Resource Table are valid when the fwupd userspace program runs.

However, other configuration tables such as the memory attributes table
or the runtime properties table are equally affected, and so we need a
comprehensive workaround that works for any table type.

So when running under Xen, check the EFI memory descriptor covering the
start of the table, and disregard the table if it does not reside in
memory that is preserved by Xen.

Co-developed-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Demi Marie Obenour <demi@invisiblethingslab.com>
Tested-by: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Stable-dep-of: 6863183e8b65 ("x86/efi: Disregard the INITRD and MEMATTR config tables after kexec")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/efi/efi.c | 13 ++++++++++---
 drivers/xen/efi.c          | 25 +++++++++++++++++++++++++
 include/linux/efi.h        | 10 ++++++++++
 3 files changed, 45 insertions(+), 3 deletions(-)

diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
index 45a5d4fbd16b4..a7b7216a17fe9 100644
--- a/drivers/firmware/efi/efi.c
+++ b/drivers/firmware/efi/efi.c
@@ -592,13 +592,20 @@ static __init int match_config_table(const efi_guid_t *guid,
 	int i;
 
 	for (i = 0; efi_guidcmp(table_types[i].guid, NULL_GUID); i++) {
-		if (!efi_guidcmp(*guid, table_types[i].guid)) {
-			*(table_types[i].ptr) = table;
+		if (efi_guidcmp(*guid, table_types[i].guid))
+			continue;
+
+		if (!efi_config_table_is_usable(guid, table)) {
 			if (table_types[i].name[0])
-				pr_cont("%s=0x%lx ",
+				pr_cont("(%s=0x%lx unusable) ",
 					table_types[i].name, table);
 			return 1;
 		}
+
+		*(table_types[i].ptr) = table;
+		if (table_types[i].name[0])
+			pr_cont("%s=0x%lx ", table_types[i].name, table);
+		return 1;
 	}
 
 	return 0;
diff --git a/drivers/xen/efi.c b/drivers/xen/efi.c
index 3c792353b7308..fb321cd6415a4 100644
--- a/drivers/xen/efi.c
+++ b/drivers/xen/efi.c
@@ -328,3 +328,28 @@ int efi_mem_desc_lookup(u64 phys_addr, efi_memory_desc_t *out_md)
 
 	return 0;
 }
+
+bool __init xen_efi_config_table_is_usable(const efi_guid_t *guid,
+                                           unsigned long table)
+{
+	efi_memory_desc_t md;
+	int rc;
+
+	if (!efi_enabled(EFI_PARAVIRT))
+		return true;
+
+	rc = efi_mem_desc_lookup(table, &md);
+	if (rc)
+		return false;
+
+	switch (md.type) {
+	case EFI_RUNTIME_SERVICES_CODE:
+	case EFI_RUNTIME_SERVICES_DATA:
+	case EFI_ACPI_RECLAIM_MEMORY:
+	case EFI_ACPI_MEMORY_NVS:
+	case EFI_RESERVED_TYPE:
+		return true;
+	default:
+		return false;
+	}
+}
diff --git a/include/linux/efi.h b/include/linux/efi.h
index effbf903ed882..927854fcc1ba5 100644
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@ -1362,4 +1362,14 @@ struct linux_efi_initrd {
 /* Header of a populated EFI secret area */
 #define EFI_SECRET_TABLE_HEADER_GUID	EFI_GUID(0x1e74f542, 0x71dd, 0x4d66,  0x96, 0x3e, 0xef, 0x42, 0x87, 0xff, 0x17, 0x3b)
 
+bool xen_efi_config_table_is_usable(const efi_guid_t *guid, unsigned long table);
+
+static inline
+bool efi_config_table_is_usable(const efi_guid_t *guid, unsigned long table)
+{
+	if (!IS_ENABLED(CONFIG_XEN_EFI))
+		return true;
+	return xen_efi_config_table_is_usable(guid, table);
+}
+
 #endif /* _LINUX_EFI_H */
-- 
2.53.0



