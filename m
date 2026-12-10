Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917788;
	b=v+IW8pgtpyD24pRmH4doS8S1xz6qosi3x7OZqNklhZXRK1bj4ByZOvHcHagmbLFfQzEu
	 SGepm287HaeXSIG/OMvzXR6IpPuACEjb7qLjftVFvVF/s5pFmUuHxgODQCBcnF1h27ESr
	 YUwduS+FNQkg9g+9AOhBejeNE+1jyIaNjnaFg2mT/QmVh1U9LPCMmQdBQ16ipIeU8yU08
	 oIwP3Xa7iEiLbjr93DXeyh4HUMK/m/sdldHFXBTs4vgKp5kmmXISkrYy1Ikr4g3xK5WQ4
	 b0u8bGIELGzwtLbsMCaYp5vEueFOt196TtFYcFcfpHoiaRg8nJEy1z1Izm2zhgJ8Fgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QVFk3x16GkVAVROMAs84yEb1yFi0/QTvCY5TI13GB2o=;
	b=cu9k8kaOIcWju7fSXBCrXgPz278NxfvlxpTe/smxzufr0ywPccp6IBES9fIarWc4QybX
	 40u4XDikcVK2CweqLV9myA1MYEkefde77OwlqT5Xbv33rIWR0jvHwuyZzNK9ynP6Ie4Ei
	 Y2TscxzStb3exaHbLn0Ky0O5KQ3bOK5rYm3fVDYbNTvNItqvOGGZF7EuDQLCMtrSJRQzm
	 vwXK43vFIkXDNPqvk9oJaY0XXwvXjKglTO0/A0wJaKRZEdDAiNSW13iE++IJFK9it2hTs
	 wT8BiA4ojgMHPFqb8pw1YWfH+20S4tenqX9I9WRLV5nJ9u+/5WLczaLsfihkn2RkK+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o9F84sca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6024606A31A;
	Thu, 10 Dec 2026 15:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o9F84sca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35DDE1F00936;
	Thu, 10 Dec 2026 15:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917788;
	bh=QVFk3x16GkVAVROMAs84yEb1yFi0/QTvCY5TI13GB2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o9F84scaTZc6dKqwSE00//f0XQYoyF4VV764JAI6BSyX2zLg0WB1d/+MNsEurczZn
	 qjxxJMr/LIrYAH5E0hUdryWard9LmgXCAHS0Hh6/M9gXqUGjuv9ekdR1ylDZEW1xjH
	 WyDmQXgn/gyN1L6XPMzj7/5/CGBaIZ3PTciH0UJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jasmeet (Jazz) Bhatia" <jasmeet.bhatia.us@gmail.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 315/443] efi/tpm: Allocate the event log from EFI loader data again
Date: Thu, 10 Dec 2026 14:38:38 +0100
Message-ID: <20261210134028.483612164@linuxfoundation.org>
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

From: Ard Biesheuvel <ardb@kernel.org>

[ Upstream commit cc919b0db7d322c65067801869bc6354669726dc ]

The EFI stub currently allocates the TPM event log as
EFI_ACPI_RECLAIM_MEMORY. On x86, this becomes an ACPI data entry
in the E820 map.

On a Framework Laptop 16 (AMD Ryzen AI 300 Series), the EFI allocator
can place this allocation at different physical addresses across boots.
Since x86 hibernation validates architecture-specific data from
the firmware E820 map, this causes an otherwise valid hibernation image
to be rejected on resume with the following error:

  Hibernate inconsistent memory map detected!
  PM: hibernation: Image mismatch: architecture specific data

Allocating the event log as EFI_LOADER_DATA avoids changing the E820
map, but doing that alone would regress the kexec corruption issue fixed
by commit 77d48d39e991 ("efistub/tpm: Use ACPI reclaim memory for event
log to avoid corruption"): the E820 map that kexec passes on to the next
kernel describes EFI loader data as ordinary RAM, and so the event log
may get clobbered before the next kernel gets around to reserving it.

So use the x86 implementation of efi_config_table_is_usable() to
disregard the TPM event log table after kexec, just like the INITRD
table, and go back to allocating it as EFI_LOADER_DATA. This is simpler
than preserving the event log across kexec, e.g., by installing the
memreserve table on x86 and using efi_mem_reserve_persistent(), and the
utility of the event log after kexec is questionable to begin with.

This also protects kexec'd kernels from a clobbered event log if the
previous kernel predates the change above, and allocated the table from
EFI loader data as well. The kexec issue was specific to x86, so other
architectures can use EFI loader data as before.

Tested-by: Jasmeet (Jazz) Bhatia <jasmeet.bhatia.us@gmail.com>
Fixes: 77d48d39e991 ("efistub/tpm: Use ACPI reclaim memory for event log to avoid corruption")
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/platform/efi/efi.c        | 8 ++++++++
 drivers/firmware/efi/libstub/tpm.c | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/arch/x86/platform/efi/efi.c b/arch/x86/platform/efi/efi.c
index fd15e8cfe80bf..bf6ffb3e5a3e9 100644
--- a/arch/x86/platform/efi/efi.c
+++ b/arch/x86/platform/efi/efi.c
@@ -404,6 +404,13 @@ static int __init efi_systab_init(unsigned long phys)
  *   data, which is released to the page allocator once the kernel is up and
  *   running, and so the table is stale by the time kexec boots the next kernel.
  *
+ * - The TPM event log table is installed by the EFI stub too. It is allocated
+ *   from EFI loader data rather than ACPI reclaim memory, as the latter would
+ *   create an E820 entry that may move around between boots, which breaks
+ *   resume from hibernation. It is reserved by the kernel, but the E820 map
+ *   that kexec passes on describes it as ordinary RAM, and so it may get
+ *   clobbered before the next kernel gets around to reserving it.
+ *
  * - The Memory Attributes table may reside in EFI boot services data, which is
  *   released to the page allocator as well. Even if it is still intact, the
  *   sanity check in efi_memattr_init() may fail spuriously, given that only
@@ -417,6 +424,7 @@ bool __init x86_efi_config_table_is_usable(const efi_guid_t *guid,
 		return true;
 
 	return efi_guidcmp(*guid, LINUX_EFI_INITRD_MEDIA_GUID) &&
+	       efi_guidcmp(*guid, LINUX_EFI_TPM_EVENT_LOG_GUID) &&
 	       efi_guidcmp(*guid, EFI_MEMORY_ATTRIBUTES_TABLE_GUID);
 }
 
diff --git a/drivers/firmware/efi/libstub/tpm.c b/drivers/firmware/efi/libstub/tpm.c
index 95da291c3083e..7acbac16eae0b 100644
--- a/drivers/firmware/efi/libstub/tpm.c
+++ b/drivers/firmware/efi/libstub/tpm.c
@@ -115,7 +115,7 @@ void efi_retrieve_tpm2_eventlog(void)
 	}
 
 	/* Allocate space for the logs and copy them. */
-	status = efi_bs_call(allocate_pool, EFI_ACPI_RECLAIM_MEMORY,
+	status = efi_bs_call(allocate_pool, EFI_LOADER_DATA,
 			     sizeof(*log_tbl) + log_size, (void **)&log_tbl);
 
 	if (status != EFI_SUCCESS) {
-- 
2.53.0



