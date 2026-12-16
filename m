Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436238;
	b=ITpfq8oAkGlqjODJrCsGKFA8Jrlu+1nhEMQLOWq7uOdEmWxl4fw9nBmrvm5NYrjzzyOm
	 ZxUTjtvvg9Yz1KAhhG5wQm/ptRCaOJAAy+zPvLbZumGeENC6iQjRp68ioqisvbxApfoM5
	 K2wia28+haFJwn4J5eqZpMpIMtMQFyFRlhAOoQ24GXsQ4a9A6Xg01PdhK8uOdNh8pwT0v
	 nX/+7zRCtceWR7RAVIO5/RkWF/RnxslsufXlph9g0JnhNfFQxUqZ6H0Hym8RPoM2eBoos
	 OwdEbjA+Mc+yhFhTYU/oUEYqrWK77VioRPM7CsXv0M26DBbDXrGzKxg7kRwqiPiKKwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436238;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s7f6FbQbgYZx9JnMFGkd1vU/vAB4DR5ae7lyCjUSMqI=;
	b=YSkvbY18R+UbNjWHq14KRBDzoxmboKy+4SNXTM7zvb0oIcmw8oPM5MbPUvT9pRYm5yZm
	 ypcUPzERN4d4n91lDh9/OXHr0s0cJ+/RXxn2MAmMGyNghL3qjYtPVFfKCvXStB+aJ3qvC
	 F4/LrST+9Y4LLQYwBI20XXuYNZuMKNzbPkDdXooESd7WgRJCzx3kt0UpCO6aJNXU9Ip0x
	 Iol3YCkqR8U9gnv0XL/onuf+YGQwQqngQzf9LM3aljDwMeIlsba+bzo7JpqoJfqvaz0rn
	 Exr26wkd0K+Ij3o5hBUZF8teUXWO6R+NWg3xZCc7MWetEuojq2D9h1ECEqUfRoljr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ZNQI/3xQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312B1606A6A8;
	Wed, 16 Dec 2026 15:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZNQI/3xQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EA781F01569;
	Wed, 16 Dec 2026 15:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436237;
	bh=s7f6FbQbgYZx9JnMFGkd1vU/vAB4DR5ae7lyCjUSMqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZNQI/3xQ0iGhUFNTqWUCAXDy//lV5HMuLbs7s+hFde80iY6gAWYN5tzu2WCcsUQSK
	 7KvjfpY1nw73cT6cCyhyB5oURFNJrDlr/nxUfXNEeAWIPr18wLgG37CFdRQ2Yh1LEB
	 wbcF7OCu5GkbYom+S3rDfi+b6KiyAAXdJON3WSGE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 0946/1124] parisc: align the boot wrappers page-aligned BSS
Date: Wed, 16 Dec 2026 15:51:27 +0100
Message-ID: <20261216145406.505153874@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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


