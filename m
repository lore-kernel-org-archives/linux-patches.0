Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438915;
	b=GqzANkXkvFvHvctRqJl5xEvV+13RkVydxUrOvcE8fQzWz9Q1bz0dIE3l0fVukO249Qsp
	 vbVInY4pJptLRY55OafHEqFexUovD1jlkmESsccbbCLvyVKq0e7gMePTDIH/pR6NA5izm
	 HfNmQSMtoVQKGnN+jYZzNUlLzFp9R1MLau+K/sz+uxZAUCSYge6wycmwO+HdMCV+O2ljh
	 VsaJTou1gIoaZYL97UPNKevbSnxnGkrUHfrlKNmLpDv0O90Or/HYSn1uBrzRzDR3vCkku
	 ltfeBL/7k9o0E6fIMoRwNfeto4a0CtCXBTKIdmxHpiD2FTUjNC68r+IueTkUR7tOh7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qa4ucDHl+QchP+whkkrpkCXrwh613curLEKttERsYNA=;
	b=gtrhTLoL1RqVrVX/R5leRJFmWkXOoN5jkzFbhsnTyXI54kNPTsIWi5LiLiWEeRp6EQh2
	 FglwTwJJ9tYNx/Ktof10jgB+3SX3XlFTC7VL3mwlzyX+vISsK2j+3bHkjI3rEjhE7iU27
	 K3gWZldpydOA35bIT7m6y/pNaec83kaMQ4h8kR4M1pO9i0DHdQ1GcbBix08ME0vKYdLFJ
	 8ss4vEFTTuOmgcy7C/1sg6GRtG+Mb4snfCMaVl3P9c6jmn2dchpoql5o+vcC8pCuT1AW6
	 m45+TCc8Eqk1T7Z8Q3iZlD54y7odvUzMb7/jpDcHscA3w3HkgWiyq3rNuad4lSr0KJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IwNIHmzv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9358606A32E;
	Wed, 16 Dec 2026 16:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IwNIHmzv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043C01F01562;
	Wed, 16 Dec 2026 16:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438915;
	bh=Qa4ucDHl+QchP+whkkrpkCXrwh613curLEKttERsYNA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IwNIHmzvcV9l5pIr4mQh2X0M98p/T7REIZ6/Q7u2fUmuI4dJtgt7YMkT5NsrwTJnV
	 E4RK1YZzerEQ7WnKU1b0uTRzNyYpEXHds0fgaIuwGNqDexZ1g1ywYZNvYv95lVOaI6
	 NI7SL9s7drBYfnu77afLbRVaFVJaFIgv7YnuyGBs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.18 475/986] arm64: pi: Add an ISB after mapping the FDT in the initial ID map
Date: Wed, 16 Dec 2026 15:45:34 +0100
Message-ID: <20261216145340.437883793@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Fuad Tabba <fuad.tabba@linux.dev>

commit 98032adcb615473d3948f79f7b251d5be2ee6233 upstream.

map_fdt() maps the FDT into the live initial ID map with only a DSB
before the caller reads it, so the read can fault on a translation made
speculatively before the mapping was written. This early in boot,
VBAR_EL1 doesn't yet point at the kernel's vectors, and the kernel fails
to boot.

Add an ISB after the DSB.

Fixes: 84b04d3e6bdb ("arm64: kernel: Create initial ID map from C code")
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kernel/pi/map_kernel.c |    1 +
 1 file changed, 1 insertion(+)

--- a/arch/arm64/kernel/pi/map_kernel.c
+++ b/arch/arm64/kernel/pi/map_kernel.c
@@ -211,6 +211,7 @@ static void *__init map_fdt(phys_addr_t
 		  fdt, PAGE_KERNEL, IDMAP_ROOT_LEVEL,
 		  (pte_t *)init_idmap_pg_dir, false, 0);
 	dsb(ishst);
+	isb();
 
 	return (void *)fdt;
 }


