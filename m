Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916402;
	b=FceIMx+KUH5ejL+nklBpIemklihxTjjA+0672sXXndzolGq1jDaogCxDGfjFiSAhWQF/
	 U3QArbg9e1fmFnWcyskSn7f7vTBXjmIOkU0lhtfeV51QSLJ18rdVWd52rqvIfglyB0n9t
	 2xDlKNA5YUkb5eER12wYyb8kF1pgT+6KpVpmWD85n9N78bHW8rmWMGApeE4tZ61Ht50Z7
	 JY1hSbuUED31AuqY2yfXjoQRPkL6bFIxmv4mbQ4GSc1PBwLiQ8oOgjy2P70/Yz+0VIFMl
	 BrpNKXXX9DZd2Xrnb+ocFCdJpBWAHLl1OGldaxJ9887f6WsllbCUy3cf+q4J+xxzAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BMZc9zVQH6sjHV/THjknsK9eBeJdgpRFqs/9zFtEd/0=;
	b=uPo/m+2JVH8OzHT7KWtL0zBUZZVSYufpa04P80jtlnGb688jDjU723kp28Z4jLFxV+27
	 HLmcqWlnzA3zTOEzo95JUtKe++85pKwAwrzdqo0PrwEqPbMOZwgWe6Q+1VmBonwoulYjM
	 KfI4/SPahumGTSZOrMJKr3idV/IKqjNWWY/R3Xv41Ex4+FsOeF9QStilaBcVkQHMq236c
	 CtbL9GhqMhanuO9NkMnm2UIPXpoWgNzIJ7PrHa0tLK9SSYhkZknczFlcxwoBoSiSbH4+A
	 RkP8z9mT1wtiJ5gaeDb5hHfZ9jUSN+6V+5sGIjM92isem4pCUolvC50xIdO42NEtC4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nOOCuR7i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB88F606A327;
	Thu, 10 Dec 2026 15:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nOOCuR7i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05A7E1F00936;
	Thu, 10 Dec 2026 15:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916402;
	bh=BMZc9zVQH6sjHV/THjknsK9eBeJdgpRFqs/9zFtEd/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nOOCuR7iWxcFW6spHIfY6cJC0HexHUbnhZf+ruHGFQ50sBPOzx6pgG72kRNdeVxng
	 0uuQ+Kcd+fOlBO3LbVUpesvEbP2gILubVW68C07Kru4a/npNCQgpwjFDCw42uU0eLd
	 nbJGVcovITgT+mgA5AsbQTYWLzWT+M35GOra32XY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jasmeet (Jazz) Bhatia" <jasmeet.bhatia.us@gmail.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 364/502] efi/tpm: Allocate the event log from EFI loader data again
Date: Thu, 10 Dec 2026 14:38:32 +0100
Message-ID: <20261210134032.814838885@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 4366f8e5ea832..4fc2465836ae5 100644
--- a/arch/x86/platform/efi/efi.c
+++ b/arch/x86/platform/efi/efi.c
@@ -451,6 +451,13 @@ static int __init efi_systab_init(unsigned long phys)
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
@@ -464,6 +471,7 @@ bool __init x86_efi_config_table_is_usable(const efi_guid_t *guid,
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



