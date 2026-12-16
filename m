Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441435;
	b=BJms4gUtJts9vb9p+fyIivy10AQ4go4CVbPyF6vfCace26iznb9mjBMvOHnkkHGdreCi
	 tJGlSBpEnw47xqzHSpT/NEpwqeRxzUpcKfCaOGHBSABZ6f6/yzHnBKtqS5Qxb6zCPxi2N
	 CxlEtqJ8cy3rKzvxqsozmB0u5LNL4E52uWHMq4XM6feHFyO0ssZob0EYSkR57NaRWsLDn
	 qYic52C8TEOTB8FBkfuTevnMzw74CFvlllhxAxRgSrfHwqg51Vr9thBlnZGmipcxpIq6q
	 m896mHNgOBIokjRXIKf6cseh9XmHAF/gkI3MwSgZtvSkyZ2Gn9x83y96JuM3h0myiFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fbih4xmWSu1CR/9js4e2SQhzyJeBhDSBX0PKAQPvELM=;
	b=XTGdNDTYoYCszLQJGpecPzB8Jn6Foe5lNorrxqLx/tFRilViw5Wiy2XANgLf5XKeTsjA
	 8PfO+/l6sdPOk9lyBaRs060rue+0FTJ5zLZwgBWDsjY+QlZIb8EQU6vbDw4pycg5beN0f
	 DtzMLb3YOGpTjyBK3sEvLHDv7X30j7Gbgpe2j63ds+XEhYse5t6hwxA2BpBZkKLvrXMzr
	 z3s7gQvdVYYosfiHNTR/QvMhz2xwHxQxK+KYy4H8YnteN9/6f9WFlOnDFb/n9ubCIpzrV
	 y76Lw3aKerJgMKgwVEpBRax2ybxEOMXtqAzAre+ggJSxu9IbEYTVRcCg7wo8occZC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TmXlxSYD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862CA606A31D;
	Wed, 16 Dec 2026 17:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TmXlxSYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB13D1F00936;
	Wed, 16 Dec 2026 17:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441435;
	bh=fbih4xmWSu1CR/9js4e2SQhzyJeBhDSBX0PKAQPvELM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TmXlxSYDTfxyIsUdkgmGijr3bX0WfYajCCH3W38F2s4Oj1YyqCgMetY29AP1YgL4x
	 WrTdAuZg5Z/F85fewrMZi6IX2T7E3it0U74lKZm95eaUZOI7KA4ZmcrJfNTFBUjkTk
	 jylByAALlRmRBR7mXOkfm43L1RoTX+6yHUAaMEf4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.12 422/747] arm64: pi: Add an ISB after mapping the FDT in the initial ID map
Date: Wed, 16 Dec 2026 15:48:12 +0100
Message-ID: <20261216145317.435118694@linuxfoundation.org>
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
@@ -189,6 +189,7 @@ static void __init remap_idmap_for_lpa2(
 
 	create_init_idmap(init_idmap_pg_dir, mask);
 	dsb(ishst);
+	isb();
 
 	/* switch back to the updated initial ID map */
 	set_ttbr0_for_lpa2((u64)init_idmap_pg_dir);


