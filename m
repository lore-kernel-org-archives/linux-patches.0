Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917749;
	b=2lOxYzbheTZsLPGuQG53S2sjqhpsNnYVuTmhg6vo6PbXsQFfFYT7DbhBoK+pLpzp8jyh
	 EoaAwUOY4CruLJzj/pTp39gynYqXQoJscZZl8mflaRkX34M8aiRqilfbjA/tfLmWpHYYk
	 VP3KTr9a09p4B3rnLhrOyLvihOYUYLk1u2C/CDSWwVlZZnpCq0HgwhI9vzOwM7+LIqXAO
	 hJvsFqJ+GPSYORTvAVF8fJJeygzDsXzhd28N5OAZb9KdJLg07tEGEv5H3tMo6YPR5Wdfb
	 vVIS03K6jvgPlK4zL3bl7QbsFXqNEYFTlPL4EjPj+IHa+ozVHynN/KNt7vfQcriMwNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YpbsEfgxfrxA7yd8zNNZycAJAMRG2SlbhlYSfxnceKA=;
	b=CYbhp800zx4ZNM0bPZfklsVfqIDtVyAVhOMVS0u+cPFt8kELstxzWJsmfre1dqXHe4z0
	 AdPpqaAlb4Vz3JrkVVrQUEg0gg1Xxf+P0InrUBUffOIBiNzFyPl3CQPoXVzgfv6VNVFGC
	 sHunLcrbz34AH9AdU9leEopedXRK6JUjjks+BN90lQod/o181jnZ/2AYZH+T0Na9sIL1k
	 W37hO/yQ8UPQNVNa4DCJsVPJAXewWZKXOMOaKrqiVPpROxAEdVznPHYUyiMtBUMn/irbK
	 i+9YgPZ2Fkm2LvnkdcJTJ63CZMwW1qOWuLSTS016XTEmTJvVS4ZICMKnry+i086VWWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="WfPmzI/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D60606A325;
	Thu, 10 Dec 2026 15:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WfPmzI/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61DB1F0092B;
	Thu, 10 Dec 2026 15:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917749;
	bh=YpbsEfgxfrxA7yd8zNNZycAJAMRG2SlbhlYSfxnceKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WfPmzI/HCz+8quG3Djz0EKSCxvfPs/E6USQXMb2e/FeE2f7ki5+d2ZNHq5XN/bPcK
	 VuIsR0Z6A9QLdRxPGciWsWCacid0iEqb9QZb39FFnpmw46NMS/SuiKs+D7GwatNyYc
	 mmVcjeUwE17VIZZLqEW6Ad3RnQVCvTiHItUXc/XY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Dave Young <dyoung@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	Usama Arif <usamaarif642@gmail.com>
Subject: [PATCH 6.1 313/443] x86/efi: skip memattr table on kexec boot
Date: Thu, 10 Dec 2026 14:38:36 +0100
Message-ID: <20261210134028.431378915@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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



