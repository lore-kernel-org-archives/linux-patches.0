Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913616;
	b=0c/utFE+MkYxffSMRRdoIAfhOHklS0uSmBBMQzc0uJIgGuBKBAIkl3oGMI50SpItpg2u
	 Vp6q0z1YlFqD8Zy0PdnSI2fc29jq5KYpGoiDUJHf/IFV4L4vYVqQf2BYikC6E1X7FrbKv
	 GWUpYzwINlOKyerBwnHA3UiNLAkwtKNvOpZ7I2oxKyGtlq2sscVfJ0M9rtUimLROz7sY6
	 ksNfn0XyZqfwimnQ17dYD3DVn+KN+P/LfEcoEVMGXnO3gGxdsRCtWIfuBUpCDuR2Gqj6I
	 lVFDUlIkCFTvZFnQq4o2qOD1PBu4APHEgC4RKcoWYJxyx1bsqLrsVkc7YENAQuBX6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h39A/Hvohc5uF21rN/ceCKvJPNHpwf2JNVu/MR5J3Cw=;
	b=CZaUP5iXZncDRFQmdlTWRe4Yi+psOLnzbzmPPr9nHr6p3fr6saqK0YY8TFJmSat1pOO3
	 Vh4oOZk870kN+xbjh99mP23LP2IBUv5MXdqQW/0PGZgdi5oIFuB0m/I72Cj4Z5L/73p6O
	 0a7M737iRqqtU1NlukB3eXfZWQ1wi0gAkdleoxjkeoHHweonS1m8unh5kUwaWsOhCE239
	 CL2MTiKePByS06wV/PCwklH9+2DT++0PHHGmkUgmbLVKuY5sOQ7DyzahKB2CSLQxgwsem
	 rsQjjT14TzvDY8B3dofbTqFsk0fc8bjD00/4R316Gf2R8lCbd5xXjct8hY9qAcITXog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="vwT/fmgT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F2A606A31D;
	Thu, 10 Dec 2026 14:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vwT/fmgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94BB1F0092B;
	Thu, 10 Dec 2026 14:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913616;
	bh=h39A/Hvohc5uF21rN/ceCKvJPNHpwf2JNVu/MR5J3Cw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vwT/fmgTTAa1GTHFHnghshyFZsFNBAS7wkNV6NIDKqVJ1sFl7BmoAmy0rQgeHLTzw
	 oIDeQ3ryU8KgNU+/cxYEyVMfqiRrFFyP1Ltvtp6AX055/YyrLeEXlYzBmxzqjRQ1Rt
	 jq8+8U3euDpZgRUI+qgL04ivlBCSVRrxmR6NpSVk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Chris Down <chris@chrisdown.name>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 521/588] kho: dont release incoming bootmem areas when kho_init() fails
Date: Thu, 10 Dec 2026 14:39:53 +0100
Message-ID: <20261210134045.164495239@linuxfoundation.org>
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

From: Chris Down <chris@chrisdown.name>

[ Upstream commit 0e88c65680e2d0afd0abc557d138aed52ed43593 ]

On a non-KHO boot, kho_reserve_bootmem() reserves the bootmem areas in
memblock, and they stay reserved until kho_init() releases them as CMA.

On a KHO boot, the bootmem areas are inherited from the previous kernel.
kexec loads the new kernel into them. kho_populate() adds them to
memblock as free memory, because early allocations are made from them.
Whatever is still free afterwards goes to the buddy allocator like any
other memory.

Unfortunately however, if kho_init() fails, err_free_bootmem currently
frees every area with free_reserved_area() on both kinds of boot. On a
KHO boot this frees pages that are still in use, the kernel image among
them, and frees buddy pages a second time.

With CONFIG_KEXEC_HANDOVER_DEBUGFS=y, kho_init() fails if debugfs is
disabled, so a KHO kexec into a kernel with debugfs=off added to its
command line is enough to hit this. In a VM, the new kernel then oopses
in kho_init() and panics.

    BUG: kernel NULL pointer dereference, address: 0000000000000008
    RIP: 0010:free_pcppages_bulk+0x10f/0x280
    Call Trace:
     free_frozen_page_commit+0x1fa/0x430
     __free_frozen_pages+0x205/0x600
     __free_reserved_area+0x7b/0x120
     free_reserved_area+0x89/0xe0
     kho_init+0x301/0x3e0
     do_one_initcall+0x89/0x260
     kernel_init_freeable+0x1e0/0x250
     kernel_init+0x1f/0x140
    Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000009

To fix this, let's only free the areas when this isn't a KHO boot,
because that's when kho_reserve_bootmem() reserved them.

With this applied, kho_init() still fails after the same kexec, but the
kernel boots and the bootmem areas are left alone. A non-KHO boot with
debugfs=off still frees the areas it reserved.

Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
Cc: stable@vger.kernel.org
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
Link: https://patch.msgid.link/c9c7b0465b1b27312eaa170692836dd30541bba0.1795835884.git.chris@chrisdown.name
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
[ sashal: Adapted the guard to the existing kho_scratch cleanup loop at err_free_scratch. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/liveupdate/kexec_handover.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1287,11 +1287,13 @@ err_free_fdt:
 	put_page(kho_out.ser.fdt);
 	kho_out.ser.fdt = NULL;
 err_free_scratch:
-	for (int i = 0; i < kho_scratch_cnt; i++) {
-		void *start = __va(kho_scratch[i].addr);
-		void *end = start + kho_scratch[i].size;
+	if (!is_kho_boot()) {
+		for (int i = 0; i < kho_scratch_cnt; i++) {
+			void *start = __va(kho_scratch[i].addr);
+			void *end = start + kho_scratch[i].size;
 
-		free_reserved_area(start, end, -1, "");
+			free_reserved_area(start, end, -1, "");
+		}
 	}
 	kho_enable = false;
 	return err;


