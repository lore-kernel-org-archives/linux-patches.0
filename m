Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442186;
	b=xEZaJ309fo82rQoNWgwJRJ4xeOEdeUJWcRJPyxkhdqulu0/+Z6x61JmY9OtbVn5CFZo8
	 oKOuByJoH3bMIJaSyH0Z8DJRJU2PWQzkOfC/Bg5wWPhktofLn1TeuFJJCoaAvpuNvjrx9
	 tUKQF8Bb2p6vg+IEFGtWx+oVCfxgj655bilaTPsvKLZ33WgwYKxNvlrivZID3F5s4Fegs
	 +B/PgCzGmV4Pb4b380YJal0X90s7MYHW3BexgeRpTeJbZQ6gXkDwYmIQNSPBZ/wePe4nX
	 opxAU4Ajhq3xy8EPnjMPR89R9FWY71esH6RRx+j3Lue2xPmn719PQUeQVMCGcFCx0oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442186;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PMxkSGNbxN9Ze2deWMBax0zRwiP0lE+/XMlKnBPTh3I=;
	b=eWWAl9M/S2yW5kYCsUvh6UUzDPj4PA8Em6WgAQAtwq7UbnrQWswY6VJVyawqkTrR7+Ht
	 yuzYSZ0sfz8m2Jw2GUTjXSt5bRkfkwDiaUeQ5i/4cVUexItfiFc1MmHiH/dBcGdGw5onr
	 LzchwKUU4FDnEc8k/Df5CYu0gQWOOOAPI/sM9J27NZJod4tqaKy/PFmcKyPLxLit7KCjV
	 hVynjuNrJ3ctU9GgTT/AEY99u4AnG3pAMx8EaA8atzzfr08CfNhewQbQJJDSf+sazkJkS
	 2OL5PUCTPsT8e9XemBZp4nyZZrr2mwuzqw/Sr9ogaMCVYDZgRRvtquiaX2IzMNPl+cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r6H5SL8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCBD606A327;
	Wed, 16 Dec 2026 17:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r6H5SL8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0886A1F01567;
	Wed, 16 Dec 2026 17:29:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442185;
	bh=PMxkSGNbxN9Ze2deWMBax0zRwiP0lE+/XMlKnBPTh3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r6H5SL8yQMYbRKBoTVKMWiOt5V8QBfPrg7u263LBk5Nayia3YzDYnB06lp69CvrnB
	 Ejos24GbP37/egqi5d6Xyr1BNg257ar8ybl+kBUkBtKvXOF0CwWvcvTPzFFs47aB1D
	 MSC2SKkeLhOkH68OkOpWlLLB3Wxq1Q88iZMUwfYc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.12 691/747] parisc: align the boot wrappers page-aligned BSS
Date: Wed, 16 Dec 2026 15:52:41 +0100
Message-ID: <20261216145323.938076590@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


