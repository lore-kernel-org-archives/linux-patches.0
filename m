Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443997;
	b=YKbV/hhzqeqimyRjiCSXfxLgK8eqaM0ZC8M8Qa2GjLn+LStha5s/X5arULz7OQrvlDH/
	 GTuj8rIn47CWqYktSMUODo3wyzFU6+UQaKGkJ4CV6HWOqcPJElpsdAOaGyZY8y8wkn1XG
	 P4/2+IUDY7N++RT/F8l0sip+pIIFHEpeuKViD0VQ4MiRpdz9w2n/MsDh0bm2ABz7+rDIs
	 FhDofJqmtoryLJN57e3HQvZbVMiEnr+wOrie0l4osoVH+wQgP6x4Cs5Ka5toH+rW0h8Oj
	 KDzq8skn+ujcVn3mpd8L3bNo39QAUv7c1Se/oJFWfQ2Nh6yK4VSQDtwnPNY2NXyPtpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lhqNRvylK/mgt/aqR8NN1S+jqrQdrzzv8y9zfWYaU8s=;
	b=ee4gbRc6YLiMNK2t3I4nNepfg2yRihsqSqPB00zyZAsNLF9/Q2FpHMQWnnkLqhlUAoRz
	 ATnyVb6JIHoiOhtbNlrt+zWnKtmrbK67zvzyxWMijwbf5+WeWQ6QXWwG3rOqCbbAdzOGM
	 wuBIJqPKIj0ezs2wNQvdLmHGmf1+3ZHg8OgAzz08r89dCm3EwQ7nSWfnzDSjyVkA4mjMk
	 VUFrXllMVu/rAgsNAxfJ5h4Vk+kBYUv31vKNeLhO7R7+L0DO9IXKG7s40x/kpUULGtdMy
	 tQID2zKmn0PQH1bxk3h6OB0OrxdJWxY1i7g2hwSthJAN7KkbnpGb9MGQhkzPVb7On6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fUu8hjDZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D354606A337;
	Wed, 16 Dec 2026 17:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fUu8hjDZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0CD31F01562;
	Wed, 16 Dec 2026 17:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443997;
	bh=lhqNRvylK/mgt/aqR8NN1S+jqrQdrzzv8y9zfWYaU8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fUu8hjDZYOdoB9giU/qU8vZGsUodr46KneyJoWQRbXqcFMVYK5kU3p0EJvlW0A5E/
	 rCBeIo5sdtt1l2K6azYwZYRz9JJK6PuG7ngpYCl+ZcitYuRux2f6HUmIraKtXwZ2H2
	 +ae7fhT5EakVtV6Hlgg9dfHBCeXgscMQ0TjQ8PoY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 586/631] parisc: align the boot wrappers page-aligned BSS
Date: Wed, 16 Dec 2026 15:52:42 +0100
Message-ID: <20261216145309.801745184@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Matt Turner <mattst88@gmail.com>

commit 9241cebd55f90cf3a8de1b91f3dcf8d62c6c4e1b upstream.

real2.S puts real_stack, the stack the boot wrapper uses for firmware
calls, in __PAGE_ALIGNED_BSS. In assembly that is only a .section
directive, and aligning the section is the linker script's job, which
the main kernel's BSS_SECTION() does. The boot wrapper's linker script
has no rule for .bss..page_aligned, so the catch-all *(.bss.*) sweeps
it up wherever the preceding input section happened to end.

In a gcc build of the boot wrapper for a C8000, real_stack lands at
0x1506168, which is aligned to 8 bytes rather than to a page. Where
it lands depends on the sizes of everything placed before it. An
experimental clang build put it at an address that was not even
doubleword aligned, and real64_call()'s first store to it took an
unaligned data reference trap before the kernel had been decompressed.

Align the section and name it explicitly, ahead of the catch-all.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/boot/compressed/vmlinux.lds.S |    3 +++
 1 file changed, 3 insertions(+)

--- a/arch/parisc/boot/compressed/vmlinux.lds.S
+++ b/arch/parisc/boot/compressed/vmlinux.lds.S
@@ -76,6 +76,9 @@ SECTIONS
 	. = ALIGN(8);
 	.bss : {
 		_bss = . ;
+		/* __PAGE_ALIGNED_BSS is only a .section directive in assembly. */
+		. = ALIGN(PAGE_SIZE);
+		*(.bss..page_aligned)
 		*(.bss)
 		*(.bss.*)
 		*(COMMON)


