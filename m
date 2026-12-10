Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911471;
	b=JRQAZ34KUU6kmASezWQZ6XhxH1Y/NrFOTgs7MJSNu2dEqwr6Hjh7hPz778icxCTm+R17
	 pdmE9ysjiR6ZzmRI5FQ60SVccVXgZ2TqKd8b0nDVl521iB6hQBQwHzCog7fmm1HWFcGTs
	 +GK0Y5fg4hBW3bFp2dso9Tn5XdICKnss07Iee7kvGQSlnNy/VPV9RABLWTPi7IV+I81Zr
	 sNi2c3Q0XsW558wQX9x5okpGR5tQxqsu2l9gcL14tkbHu7WTGRRbq1bBNeJ2RWzW8if7Y
	 hPK0nwYJyLPv6QD/P10TyoceLGsRoB+UCe6U9pk159YFilWcnk7P1RxSx83N+m/Yrzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvyUJjOFKeiR2o/UagsJpmmoLJ2xZczC4AKIMKzMxV8=;
	b=23yQvImenV5pvzjQZWyWPPQSx9eefkHlUn/2DxTURslOcn7VUpGzsLeXlVHrJ5QtTh3w
	 WhhyYEURF4BvhyZ0WA/nT0rWk3sGhWQhvWMPmn7Wbzmz0CSTcx+ynfWwp35Te/qlyqO3d
	 vwibma3yQ2+VsgsNSdAS2JqY4gLGnqcWiMVf/cO25UzP+jsg1wBXm6PGD8swXwJ4aQJUL
	 jZ2XYEoiYeR6KANsN2CfPfHjbSoJlgiVAShoDYxtFA760Zf8xTm0vsm0gPYHDBOv7v4Is
	 8YYT7ivei9HV5CtD+eYM5+lxVoHGjFkV34j/413OmDcOvbI492pK8prZaaGou31W+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yyi7nwJu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9EF606A31D;
	Thu, 10 Dec 2026 14:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yyi7nwJu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4EC1F0092B;
	Thu, 10 Dec 2026 14:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911470;
	bh=rvyUJjOFKeiR2o/UagsJpmmoLJ2xZczC4AKIMKzMxV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yyi7nwJucFalJIoWJofYYsDsrM3flzC6BClX9ruv1O2qqEeykd/iv93m47O0ECYne
	 uwJYK2Cinf6kHLuv0ari5Lhda3+H8sZXjCDbLQCViAlhl3CMdv23qXybQIo4g/ftJF
	 nhEszJVGIRFh57dsh+DTFOVZEGFEvqp8X6Y9wggI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lukas Wunner <lukas@wunner.de>,
	Nicolas Brainez <nicolas@brainez.net>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 7.3 450/509] efistub/x86: Fix the size type of the Apple properties protocol
Date: Thu, 10 Dec 2026 14:39:57 +0100
Message-ID: <20261210134035.274859841@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -838,15 +838,17 @@ union apple_properties_protocol {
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


