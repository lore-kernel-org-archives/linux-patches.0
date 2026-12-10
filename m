Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913550;
	b=G3YIywE4J/GBkGDc3RkhaluL2602m3cZuDh/fKih90k/1ywR3v8eX9ZRBIPe1Ar4jAsd
	 /oqjGvCciFo/MS18Cx0wMlXp7lToxD5yCJxiFzZD4mx1l056fhwhu9ALDqeAbNhrLGUIL
	 aXwIyKqf02gT8ew2SN2c4xiPYXIpkZjsdnT5WRj+w99A+N64v+C7bvoWYQwMMki0QJBmm
	 ieBY2I2rpTSSj3NQ4J4lc02k6ZIAruuOHlR8a7gI8dpEvQ4XKTEv1PIsuCDpHR//xz0oW
	 HYg98Um5gwDD+dBZi7w8o9bmUMD60YGdRGFrAqMU6405BRN0cY2XeuMOH41ECUDKHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5oLzmuZJ2vvM8zIxm1b4Te2Ara9ASj95gSS6Tqx7Vn4=;
	b=XG2e4hICnfccNhbryslc2sDvLsfknPV2kEuNLaZ1MO0ihajSA/DNroH0RTwyqlSuwySH
	 mx6uEWjLi7Qt8DjW1Mlu3SeeBbJ/e+Nsl+X118kZIBpvuH/r+s7WzS6KUZjW8ykNlxTR6
	 FO7q9TrYOQvp0u0V2HX9mNvhQOr59CSxeGnhllGPk+OEip81o7aY1YactSKwSwCacCL5z
	 PT3/k0XBV2ijl69Q/tt3McJ0mfW5zxHuBuMf02JDGgCG4s8Qjaj2k8Ynl42Jala79vF+c
	 KyVWB4kTXhe0OZ5uHxMauxpmdUbt293Gea/AWowbP+TnAyi010nYpTHmURIpYtYXqaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qkKRkmGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC60606A31A;
	Thu, 10 Dec 2026 14:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qkKRkmGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34A8A1F00A04;
	Thu, 10 Dec 2026 14:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913549;
	bh=5oLzmuZJ2vvM8zIxm1b4Te2Ara9ASj95gSS6Tqx7Vn4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qkKRkmGuID8XyZJPvdDkQxpUWDMCVBM4f5f9nq10gW6w6SchPWNPFQhwK340dzbqi
	 +JGPwFLi5idWeURkdyI4BuyNEq55WqNsAHd0dwbkoltBSgtWn4WMJkZElsHWTSw7j0
	 AOn1sx9WBL5asuuwQygVOabeaIkoUj0qkxhZYR10=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lukas Wunner <lukas@wunner.de>,
	Nicolas Brainez <nicolas@brainez.net>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.18 537/588] efistub/x86: Fix the size type of the Apple properties protocol
Date: Thu, 10 Dec 2026 14:40:09 +0100
Message-ID: <20261210134045.550400984@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Nicolas Brainez <nicolas@brainez.net>

commit b2210d8ad09eaad479a91835493cfbc54e5384f3 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firmware/efi/libstub/efistub.h  |    8 +++++---
 drivers/firmware/efi/libstub/x86-stub.c |    4 ++--
 2 files changed, 7 insertions(+), 5 deletions(-)

--- a/drivers/firmware/efi/libstub/efistub.h
+++ b/drivers/firmware/efi/libstub/efistub.h
@@ -808,15 +808,17 @@ union apple_properties_protocol {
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
--- a/drivers/firmware/efi/libstub/x86-stub.c
+++ b/drivers/firmware/efi/libstub/x86-stub.c
@@ -156,10 +156,10 @@ static void setup_efi_pci(struct boot_pa
 static void retrieve_apple_device_properties(struct boot_params *boot_params)
 {
 	static efi_guid_t guid = APPLE_PROPERTIES_PROTOCOL_GUID;
+	apple_properties_protocol_t *p;
 	struct setup_data *data, *new;
+	unsigned long size = 0;
 	efi_status_t status;
-	u32 size = 0;
-	apple_properties_protocol_t *p;
 
 	status = efi_bs_call(locate_protocol, &guid, NULL, (void **)&p);
 	if (status != EFI_SUCCESS)


