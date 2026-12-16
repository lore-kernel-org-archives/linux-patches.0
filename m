Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442463;
	b=yfD3AS1t3e47nk3Rvc6C0Emz/TPJ1DgfePkGQlXbdxZk7AhbV88zhB2NR5vnd7BHdbcI
	 s73G5My1zIStSCmhOVySgnRT0gzJUgjrqDOsWaN8C/6RJYGf67s84IFwwT6teLg5sfAlb
	 QVZtErG2bXXMwDbwxvuk34lDTzilcMaHKfENQVjbUCANFkC9hUurPfJZ8UYNlBbYrdCia
	 soQ+wXLNeVFoo7PMxVKLRBUdCml95ToV91k/mvqgNMU/p55oGInpu4pFXRiZOM+v6VkKg
	 jNgchcNtBrbBk2VDQq6NxSo4gf491XbOUiwDpr1ShS/zPG9nKujhEEYeTCSp1ypYwKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tYIaJqA1wkeHrX1ZOWfA5HSynM+fm4BK7jx3XuO1WTM=;
	b=Dvnud0AnnuVSytTWE7AXbT/zva7CsxUHjerpNs18AWbQAphrqVwAVz8jDUk2m08Bl0fB
	 kiO0R3CF3416b0ddVrmnEh9mLov2i+9YNu4YsXdAoWenGdFvxRx7bMI7LQyX7isE5kcB1
	 Fgn5lhGSzjY+HPSdgcmVMD4U1F2BbsjXUzdo9RC6omZ6KYjJxbnOVs5ZomIwkZzWeDaZa
	 iKE9mUAPjcWFOwfRkSKeUPaAJ5IRdlq0d1soZtmJ6M6t85nMBCgPNOawUgIJTe9Bw+e96
	 Ahyp7LVAuITDEjLSxSD5PuU1BV2bUq9HsfE0NhgeDuGXDY0yr7KWxBFcKVEDcBwn8XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bwDw3oBh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC30606A321;
	Wed, 16 Dec 2026 17:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bwDw3oBh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E71D01F00936;
	Wed, 16 Dec 2026 17:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442463;
	bh=tYIaJqA1wkeHrX1ZOWfA5HSynM+fm4BK7jx3XuO1WTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bwDw3oBhcgstBAiG87R49LVDpDIBc4MoFmAapGPB2iW7xv2fRwdPeK5Zvxd2EGud6
	 8QdDov4lgkUkmDfeCBGZuqOcod0iAzc9i6n3hrtIKRc5U1HCVyeGxdRGC/A1ldzO4t
	 KiMWe/ZO81ytLeoIRUis5saXyy1tRvxgAgF/HUoE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lukas Wunner <lukas@wunner.de>,
	Nicolas Brainez <nicolas@brainez.net>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 046/631] efistub/x86: Fix the size type of the Apple properties protocol
Date: Wed, 16 Dec 2026 15:43:42 +0100
Message-ID: <20261216145255.220491325@linuxfoundation.org>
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

From: Nicolas Brainez <nicolas@brainez.net>

[ Upstream commit b2210d8ad09eaad479a91835493cfbc54e5384f3 ]

The size argument of the get(), set() and get_all() methods of the
Apple device properties protocol is a UINTN, not a u32. The reverse
engineered declaration added by commit 58c5475aba67 ("x86/efi: Retrieve
and assign Apple device properties") uses u32, and
retrieve_apple_device_properties() passes the address of a u32 on the
stack to get_all(). 64-bit Apple firmware writes 8 bytes through that
pointer, so the upper half of the store lands on whatever the compiler
placed next to the variable. OpenCore's
Include/Apple/Protocol/DevicePathPropertyDatabase.h declares the same
methods with UINTN, and a u32 canary placed right after the u32 size
is zeroed by both get_all() calls on a Mac mini 2018 (Macmini8,1).

With clang and CONFIG_EFI_MIXED=n, the neighbour is the protocol
pointer p: the first get_all() call zeroes its low half, the second
call jumps through the corrupted pointer, and the machine powers off
before printing anything. A GCC build leaves padding in that slot, and
a clang build with CONFIG_EFI_MIXED=y places the setup_data pointer
there; neither crashes, so the bug went unnoticed since 2016. Talos
Linux, which builds its kernel with clang, reported it on several Mac
generations.

Declare the size as unsigned long, as the stub does for every other
UINTN. No mixed mode argument mapping is needed: 32-bit firmware
writes the low 32 bits of the zero-initialised value, and the upper
half stays zero across both calls.

Tested on a Macmini8,1 with v6.18.51, clang 22.1.8 and LLD,
CONFIG_EFI_MIXED=n, booted as EFI/BOOT/BOOTX64.EFI: the machine powers
off without the patch and boots with it. Builds with clang and GCC,
with and without CONFIG_EFI_MIXED. Mixed mode was not boot tested (no
32-bit EFI Mac at hand).

Claude Code assisted with reading the disassembly, writing the debug
patches and drafting this changelog; the tests ran on the hardware
above.

Fixes: 58c5475aba67 ("x86/efi: Retrieve and assign Apple device properties")
Cc: stable@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>
Link: https://github.com/siderolabs/talos/issues/13231
Link: https://github.com/siderolabs/talos/issues/13579
Signed-off-by: Nicolas Brainez <nicolas@brainez.net>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
[ sashal: Adjusted the context in retrieve_apple_device_properties() to keep the protocol GUID as an automatic local variable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/efi/libstub/efistub.h  | 8 +++++---
 drivers/firmware/efi/libstub/x86-stub.c | 4 ++--
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/firmware/efi/libstub/efistub.h b/drivers/firmware/efi/libstub/efistub.h
index ccce54356a457..d27d104ab0192 100644
--- a/drivers/firmware/efi/libstub/efistub.h
+++ b/drivers/firmware/efi/libstub/efistub.h
@@ -806,15 +806,17 @@ union apple_properties_protocol {
 		unsigned long version;
 		efi_status_t (__efiapi *get)(apple_properties_protocol_t *,
 					     struct efi_dev_path *,
-					     efi_char16_t *, void *, u32 *);
+					     efi_char16_t *, void *,
+					     unsigned long *);
 		efi_status_t (__efiapi *set)(apple_properties_protocol_t *,
 					     struct efi_dev_path *,
-					     efi_char16_t *, void *, u32);
+					     efi_char16_t *, void *,
+					     unsigned long);
 		efi_status_t (__efiapi *del)(apple_properties_protocol_t *,
 					     struct efi_dev_path *,
 					     efi_char16_t *);
 		efi_status_t (__efiapi *get_all)(apple_properties_protocol_t *,
-						 void *buffer, u32 *);
+						 void *buffer, unsigned long *);
 	};
 	struct {
 		u32 version;
diff --git a/drivers/firmware/efi/libstub/x86-stub.c b/drivers/firmware/efi/libstub/x86-stub.c
index 7bea03963b281..6e1ba3dd864d6 100644
--- a/drivers/firmware/efi/libstub/x86-stub.c
+++ b/drivers/firmware/efi/libstub/x86-stub.c
@@ -178,10 +178,10 @@ static void setup_efi_pci(struct boot_params *params)
 static void retrieve_apple_device_properties(struct boot_params *boot_params)
 {
 	efi_guid_t guid = APPLE_PROPERTIES_PROTOCOL_GUID;
+	apple_properties_protocol_t *p;
 	struct setup_data *data, *new;
+	unsigned long size = 0;
 	efi_status_t status;
-	u32 size = 0;
-	apple_properties_protocol_t *p;
 
 	status = efi_bs_call(locate_protocol, &guid, NULL, (void **)&p);
 	if (status != EFI_SUCCESS)
-- 
2.53.0



