Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869011;
	b=KeU991UXAsOJObwfrWZMT5/W9Zj2TsYU8x3WSS3ThU3EeMIFiecVwDawexqNRgMOuRtG
	 wptRjhEbsPce/NQfnftuVPlj0LwrWy5YOJ3RtINr3ghB7mbDtDVm/65mKKsXD37+3W7GF
	 fBgWTTAzsvHQcosPiZ1w6lP+mcVxAK95RWurJMYklrhTEzRoS/7lFot00+0+kB4ZppX7V
	 3IGectWJ3AF/UZGclPm/6JZzfAqZQ+5R+5Vzz5nYiXzIcjCC9yVCOthxn4EPm6+ea47gE
	 FtC5e16Ny8SgPi2Tncm8qz1PV4tSLZwc2X40EKFUpVjVYOoyBIvlFhuxeB4yQQh9AEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869011;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9A58RF3iQRTgm+nPejhjXwnR748v0EHsyHibZi7aJ/o=;
	b=CWirLYMkQxXNNpkZ/PSFXkRr8u5rMBw/y77NStHzmG+a7cNU2u1XWBN+dod26xvzR0wZ
	 EidE97eRiugRHinl1bAntT7wlTOG1nOUKdlKPujbe66sqWADbsAgPaGj/oAF6bXvLIITn
	 9rCL1k4HHUu0pVDGUXmX4xkayvTWRkpjas8kkEYM+atmgIXikfPimwZu3B/XD5m00QKMr
	 nNN5rerZcQHnUQpUpv2sngrOvZSwSQBaj8ISshVyyzPCB3ADmeFtDruz7yU/SbgUdVeez
	 97oriO8aUpFtTBrt7MRab/XMC9WimbLW1e5l6UnpJR1AwOCVN4VcYiRc0X27jeGcBeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="jUP/bE+V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7323A606A31A;
	Mon, 21 Dec 2026 16:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jUP/bE+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A3D1F000D9;
	Mon, 21 Dec 2026 16:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869011;
	bh=9A58RF3iQRTgm+nPejhjXwnR748v0EHsyHibZi7aJ/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jUP/bE+Vml03RCx1rU57kJR2O9z9nd7dbd79z4JmlnsJ+ZsgQTdPM4WOscocqEaHR
	 zYVb89TV7/ynoDQNyouOlheFqcEyWDSTbxD7lgb97zPii96KO2qEjztj1bC07AtyMC
	 s9zUuSbb+V5FcTmjayUfVoaMjLOp69TQi2uzQAUk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 7.3 219/359] KVM: arm64: Fix THP block mapping when the PMD level is folded
Date: Mon, 21 Dec 2026 16:51:59 +0100
Message-ID: <20261221155111.151781766@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Fuad Tabba <fuad.tabba@linux.dev>

commit fb92b5981ae3c0c2ecea37c234c73d821cfff005 upstream.

When a THP backs guest memory, transparent_hugepage_adjust() rounds the
faulting gfn and pfn down to the THP's first page, and KVM maps the
whole THP with a PMD_SIZE block. However, the rounding uses a mask of
PTRS_PER_PMD - 1, and PTRS_PER_PMD is 1 when the PMD level is folded
(64K pages with a 42-bit VA, or 16K pages with a 36-bit VA). KVM then
maps PMD_SIZE worth of pages starting at the faulting page, and the
guest gets the host memory that follows the THP. With pKVM, the
hypervisor rejects the unaligned block, so the guest doesn't get that
memory.

Before the conversion to the generic page-table API, the unrounded pfn
went into a block descriptor, where the address bits below the block
size aren't part of the output address, so only the THP was mapped.

Round to PMD_SIZE >> PAGE_SHIFT pages instead.

Fixes: 6f745f1bb5bf2 ("KVM: arm64: Convert user_mem_abort() to generic page-table API")
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Link: https://patch.msgid.link/20261123103505.1006067-2-fuad.tabba@linux.dev
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/mmu.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1461,9 +1461,9 @@ transparent_hugepage_adjust(const struct
 		if (sz < PMD_SIZE)
 			return PAGE_SIZE;
 
-		gfn &= ~(PTRS_PER_PMD - 1);
+		gfn = ALIGN_DOWN(gfn, PMD_SIZE >> PAGE_SHIFT);
 		*gfnp = gfn;
-		pfn &= ~(PTRS_PER_PMD - 1);
+		pfn = ALIGN_DOWN(pfn, PMD_SIZE >> PAGE_SHIFT);
 		*pfnp = pfn;
 
 		return PMD_SIZE;


