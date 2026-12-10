Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915221;
	b=u3jFiAiv1T+1wsI3WR7UeVtYCEeXoRjjB8ED7r6HBJ4tMGoP2H5DlV59Gvd16++3cBmo
	 vxzY5TzaaT2uVY8J3tyNrQ1dyhAs6w3jrN9qFx2uIpGKA5EdlN3YrCEW1NfAZhH842uwi
	 CUgWTpOjrTGcJkOqiNbn0Pe8VAXo+31It8w/8gil+K3uHl6U4Oh4qGgoGMScFOfWexC3b
	 l8lwkHLj1FQi4YgkebJm5e0HhJEkxZR4C/KYJIaRmqrKB8NniVTBtwtaSnLSlcqQjfbBy
	 gameSF9xjD4JkaNanAEgTA6MKnemBjE4MvX5k6tOlES3ifUVl1RNf2z1DuusXnFg7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=segXVXrPmc/VFebPHp2t5gphVrYqLWXfathuebtgJtw=;
	b=stfnvhl7GH3jIRDxa/UtvrLniaJMeAX38yaN2frsqJ/zUpQgij91raODgiOjLgeyYG9q
	 3uUJoZzDWeV4CTcGhOUDxl6aDWd9jO3oOV2Y7e1FLDq1nRzQu43+CPE8u5pQIVGrM/l+P
	 biaNxV2IH8mYjiq3npl76acubMDVYPsY9Cl0q2qVe3H1fTwz6ruUTcjqkgwZQaYZvQ7lx
	 ec3VSSHvF/9s0GAtRu9fgztlgdkgbLXjCmvj7ZdTD5dofIuCU3hcmEDQ6EXgSRzzoDW4F
	 LqWi1zNXtxsWktUaGhhFMHYXy73Ylb1OBcjf4CTbCqMHrrEEFfEzZgIA4ho8Xo/dXcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mc77Riye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B3D606A31A;
	Thu, 10 Dec 2026 15:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mc77Riye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10AC71F0092B;
	Thu, 10 Dec 2026 15:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915221;
	bh=segXVXrPmc/VFebPHp2t5gphVrYqLWXfathuebtgJtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mc77RiyeuOJtBQsaBSN7Di6mdpJmOsYC93sWFlxU3C5O0CSeBfKo386W4c2MwrnL7
	 A9VyuRHr9JPwkrBdhXm8QVyNHBLxSWeqJ1sxJ6N81a2HMmcZ7yzchYJo0AUedleBCp
	 /yZF4cD1jiPxrO+20XUrXafgG5W15hM0gqkWwhls=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lukas Wunner <lukas@wunner.de>,
	Nicolas Brainez <nicolas@brainez.net>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.12 545/592] efistub/x86: Fix the size type of the Apple properties protocol
Date: Thu, 10 Dec 2026 14:40:16 +0100
Message-ID: <20261210134046.007839283@linuxfoundation.org>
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
@@ -160,10 +160,10 @@ static void setup_efi_pci(struct boot_pa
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


