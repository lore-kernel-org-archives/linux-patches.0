Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915024;
	b=ellx3I7UQ68TuMuU/Cvt5Z6kCO8HS5/oqeNLn89MRrRW3pyY3Y4wPA57S2aSbSyYB/T4
	 MmFaKIAF60oRzLWD5MfZBaLdqc4cXYuMovKhNV5liaEYxyENrzoK7O/P0Z/sbYa0cXQyQ
	 JzLL2RTkh9abaASUV624SoGbSOGVYGYqdCaNV5MY+RkvS75kvrQfV/lf95VnsHjYr58tm
	 lgG3IwO3DuI4BvB0Wvb8XtxO8ihgh83jkZAXztd2SynTbBgM6z5eArsY2uEwtpKa5bUt8
	 diUXLHcZ7AzJbibstZdfm0vBCtR3i/dc3pUo/DuIdm6074B3U+aTpyQx/+TOPOufsbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zsRjPnGfzNDeYgF/0kn4fpiZYCHEeGlO7as/Ahp8CbY=;
	b=tLf2K+K4ErCfLgoeSKbc/19x00+fZX6PB3c+mGt5xUptL3E0CkMZtkN4YUmkAALAyOnR
	 c/mQU0PrJpi/izejzXsVjw4g+RSA7nD/Kl7FuESY48LtvqGxe80lqrSFEZ28tInStULhr
	 R53gnDMnM9NnSdQ+csxZIrynUp4S4byySYB0u0f2cF6QGulYXC9VbeI50AAh5WJhFKWzu
	 hr9BuDYi+o2DCm4WUwC1lkugTxkCcxuJvWDKKTCtlSX8RhcrHtK1g+sdJ1EEKJCoWxCri
	 qccz2E4JqDS7AP68iqAGrOweDrVSvu+wAH8visdkPEL9cmuaYzValN9O4bueNzPVuYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XU98CcXz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B187606A31D;
	Thu, 10 Dec 2026 15:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XU98CcXz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64EE81F0092B;
	Thu, 10 Dec 2026 15:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915023;
	bh=zsRjPnGfzNDeYgF/0kn4fpiZYCHEeGlO7as/Ahp8CbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XU98CcXzdq1rokTk9w7Gft7gken9o5EBZ9IKEkgr3dBSnj/BqNMECk2gn+hbxIAGn
	 o4UjsxfPeyHlk0OMKNHqr11Q/RE8tX8x5n5qG6NOgLNaz98N+ce/FDBecFSzDU48dx
	 1ABSFIqfVw1Yz4WjTPpUL3D2ZGuQaq02jg6oHV6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Dave Young <dyoung@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	Usama Arif <usamaarif642@gmail.com>
Subject: [PATCH 6.12 438/592] x86/efi: skip memattr table on kexec boot
Date: Thu, 10 Dec 2026 14:38:29 +0100
Message-ID: <20261210134043.363924935@linuxfoundation.org>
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

From: Dave Young <dyoung@redhat.com>

[ Upstream commit 64b45dd46e154ee7641d7e0457f3fa266e57179f ]

efi_memattr_init() added a sanity check to avoid firmware caused corruption.
The check is based on efi memmap entry numbers, but kexec only takes the
runtime related memmap entries thus this caused many false warnings, see
below thread for details:

https://lore.kernel.org/all/20250108215957.3437660-2-usamaarif642@gmail.com/

Ard suggests to skip the efi memattr table in kexec, this makes sense because
those memattr fixups are not critical.

Fixes: 8fbe4c49c0cc ("efi/memattr: Ignore table if the size is clearly bogus")
Cc: <stable@vger.kernel.org> # v6.13+
Reported-by: Breno Leitao <leitao@debian.org>
Reported-and-tested-by: Usama Arif <usamaarif642@gmail.com>
Suggested-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Dave Young <dyoung@redhat.com>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Stable-dep-of: 6863183e8b65 ("x86/efi: Disregard the INITRD and MEMATTR config tables after kexec")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/platform/efi/quirks.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/platform/efi/quirks.c b/arch/x86/platform/efi/quirks.c
index a29efaf6fe411..a808ca9079abf 100644
--- a/arch/x86/platform/efi/quirks.c
+++ b/arch/x86/platform/efi/quirks.c
@@ -610,6 +610,11 @@ int __init efi_reuse_config(u64 tables, int nr_tables)
 
 		if (!efi_guidcmp(guid, SMBIOS_TABLE_GUID))
 			((efi_config_table_64_t *)p)->table = data->smbios;
+
+		/* Do not bother to play with mem attr table across kexec */
+		if (!efi_guidcmp(guid, EFI_MEMORY_ATTRIBUTES_TABLE_GUID))
+			((efi_config_table_64_t *)p)->table = EFI_INVALID_TABLE_ADDR;
+
 		p += sz;
 	}
 	early_memunmap(tablep, nr_tables * sz);
-- 
2.53.0



