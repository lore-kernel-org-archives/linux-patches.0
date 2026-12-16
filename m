Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445582;
	b=UtUA/QEXpYxi0dVHeKpe3xnwfWsmi00Ml0nVIIOxLe7MGxqR1o8nidEUYZATocTNA6JX
	 aM/x/vL88OwdmEL+D8fs2jpw5X+YVaKAEwkErNE5nPVgF4rA0rIFieoRD/WrDerLac/Bx
	 YGDbX1mwYXs3Zg3y7KMwbacfa6gOlW9eEp12/xyoFD625ckb/VZDoJaG0yPicY/crRNqn
	 89xzbLe7oF6ghXrT+4aF/J1+9dhDj7eoEeya4jYf6eBWWgXtz3a1ezWmTAt1wYqYYudoA
	 BOx+NEtkfuYStnIO97rYUSZef+AafVva/sVDB7r2egLzblHSUQETRLqGdLUjMSsue8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDCwbTp6cHRTo4xpWW8pmJ/3aV/9Gtnr2YdbWT3134A=;
	b=gxR3bclKfRFphdsSY50q2rzcC7QDNcvJj9DrNacJjXsY4OawrZQa4VAU2agPcuQ6eM8A
	 9o7SDSeSZVtLUFbdj05IJPMGiPU3lbJermZ1NPHD63FGWV2oINpCxcwTVuU6pHIKPoe+q
	 pKS+SzCUK4rrbQj+fQL3iOz0aim9w7cLfimrjU+HTpI3jEPnCXW0IQDuZpdtczMbO3tKm
	 Vx4gB27ZYo1o2dazlY3SZobl1BcfvUx4gSp3Mpe+7/9qSLweeH8dxDCR8IGmPxwvWp7u8
	 WeJJpVaBXr43OYkfK7kgYW9Cz4uEm9T+PCXDimUEiwnzRmfHgvIRukHsrY1xB1Ps8Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d3BviDG7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B060606A31D;
	Wed, 16 Dec 2026 18:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d3BviDG7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE46E1F00936;
	Wed, 16 Dec 2026 18:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445582;
	bh=VDCwbTp6cHRTo4xpWW8pmJ/3aV/9Gtnr2YdbWT3134A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d3BviDG79BViIUdLmGqbYd1jyo5KIxNkBCIVPkEZ6yRuOfk9giKtlj8WZIZp57gOl
	 aiFCPbbFIyf7DANxE2/kw5qOuk7R7SUV2xWpYOZZn3iCPKvwvl1Cbr//dKVQuNT4++
	 4ebjKxIJp4j566DgCoY84BBE2g3TCdhIQy0jE71M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 512/540] parisc: align the boot wrappers page-aligned BSS
Date: Wed, 16 Dec 2026 15:52:49 +0100
Message-ID: <20261216145300.351536694@linuxfoundation.org>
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


