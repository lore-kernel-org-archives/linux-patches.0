Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444251;
	b=rV9QsnCkbdOzhy4tzZdS+nw+nirpYP0Yt622Q5woJ2Vmjw59KjPz0OsfOmZS7IYIwiaX
	 n1Ec8unhMeFKA6LVPTaCEH8Qw09AIX/FWyam9Fx6cZH7zlVKNcI825bfHHrMI9BOjnNey
	 qTptY8MRW9W6Ppp9kkE/tSvhcHW5WHOaG+vGo58ovz9dqC9+zCMqrag8kVv3Mn4U1UaUQ
	 A3HWQf2t9u8PFFaJJrqN/lPgyZJKuzwpDH5JQey4IxehBms8pB9wv1ZwkT0K9mYSNHaJQ
	 9hZSbF6fJaTis+rKWPkGUoNZl+RLmNSeadR21yEznterdztcYUk6GiN5KY8vTyPu3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rLtoevuPnHDd6pbCKyHWyALAMV3lxnsRRjFjt8LjjC8=;
	b=ZE0Lk5jL3/TDPVYGXg8LSg9uK459/QBvD3YhtCaLaZXc6hS4FPis/RbEL+X01yu3VS0S
	 E8kSd/C8q5vfYEEXxjWJTYaQdFeVotSTmGJB1clKPK9CAc8cDDjUTsxBfrGvCuJ6wVNYS
	 FUAVgpeGP+J6AwzP/yfE2ahFWvbLNtFIFkf2GYLYzRG9LSB5l3Q8BRFp9lzT0TAeIDEDB
	 GO5styaKdC9ygyIKYwWvgDLPkDUVLi9P5jOI0CwYyoUwAU5s1y3mx/G7pxsp1wO3vK65w
	 z89m5sozeKX0epOlWd84i+/szJFc2CRbAUO7RW4ifLVd/D0VRQz4P8ozyXPBRpz/8/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bpTvAWxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB7160A2605;
	Wed, 16 Dec 2026 18:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bpTvAWxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FBCC1F01565;
	Wed, 16 Dec 2026 18:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444251;
	bh=rLtoevuPnHDd6pbCKyHWyALAMV3lxnsRRjFjt8LjjC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bpTvAWxWVhck/e8YLJY7B/oCxhLcM+cE8GGW9QS7N4cbeJyEquzGbYbLUX3dNAQwi
	 QABaRUT2RwTRjaHqj2jJw9hEoZIW8xiNsSCNipZ1gtKYOsgAIwsugioiZvz6/T3kg1
	 haOboVGMgZkVEZSF+2vQFpLhGElWL9GWV6KTRTRQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lukas Wunner <lukas@wunner.de>,
	Nicolas Brainez <nicolas@brainez.net>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 047/540] efistub/x86: Fix the size type of the Apple properties protocol
Date: Wed, 16 Dec 2026 15:45:04 +0100
Message-ID: <20261216145247.476441904@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
[ sashal: Adjusted context to match the non-static guid declaration in retrieve_apple_device_properties(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/efi/libstub/efistub.h  | 8 +++++---
 drivers/firmware/efi/libstub/x86-stub.c | 4 ++--
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/firmware/efi/libstub/efistub.h b/drivers/firmware/efi/libstub/efistub.h
index f9c76c71ba7d1..08779f9ec929e 100644
--- a/drivers/firmware/efi/libstub/efistub.h
+++ b/drivers/firmware/efi/libstub/efistub.h
@@ -756,15 +756,17 @@ union apple_properties_protocol {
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
index b8246fc7f4122..7028d7b055ff9 100644
--- a/drivers/firmware/efi/libstub/x86-stub.c
+++ b/drivers/firmware/efi/libstub/x86-stub.c
@@ -167,10 +167,10 @@ static void setup_efi_pci(struct boot_params *params)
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



