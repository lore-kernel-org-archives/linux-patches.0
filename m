Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915057;
	b=NpTkitSGKOqcQ4iYfiPm1WWp1egi2GmBdY4VOpk8glJ7Aekml/PGQ8CfN+4JMGRrNFXW
	 VuJSDT8hRF6KT2wMEmxZPf6lVk41+xyHPPYft5Qe/uM7U/GT5Yeg/BCvgAHhBHijbUMEc
	 FTWIEMbleFuckHX4Ypfo+NbsA28LrFeicEaTDTARIKk0wOknWW9k0lMpp0kxQztCMXwDg
	 tpUNSp3oxL2IZjQI/Lt3qZNr+xTwm8P/s0x9gJlRKs3gfIPEpxu50lxKCYHX+8HsahC2R
	 0xiD0H+r/y9dgrKgoBQeY9nenlv2QWNeOTUoZb754DdmLom9id4mUdOVCF+8cSTwZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UL7PHe8zteDYqZ2iyNzZ6Ki2q8TZ1tTSA5vaq6B87zU=;
	b=l7OG8HgqGDivb9q3vFmc2R47Pxg1IZAyBDXZPOrgZriYyfft1PtrVbz5A0aJjYPA1jRo
	 wV8DIC1YnQZMhLDEF/erIzvUy8kifDLKJUKnPUNcBO0fbs2mDwg4v8FNpZfn8711kgmWP
	 SNWsr8zZu2n7SQkWLphR1TP7e6qLMuPwtiMM95t6mk3Jkzvg/xjl0nZ8iQayfIs+HONRB
	 OETDSFRjHFSumwzmMjgq+mwsURqyACRVxHTF/1bHX3loUr6RPlvHGYEshoVSpw21k794f
	 h49vWSLwo5Mp7Gq/LIo9NF+UMmDzNahQfl3hQbS42WGO0rMimY0PgZXjMPKU0jn9nUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Oqf4JVVW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD60606A31A;
	Thu, 10 Dec 2026 15:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Oqf4JVVW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD371F0092B;
	Thu, 10 Dec 2026 15:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915057;
	bh=UL7PHe8zteDYqZ2iyNzZ6Ki2q8TZ1tTSA5vaq6B87zU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oqf4JVVWP2O5KsEY0dIFScTS9IohJuig5iF3GGl6TBU/xXbH/y9LzDP923dXyPy4P
	 5S7Lz1Q9xi221O2QssuyTtcnZyCdr4hIFT8ESCWyyPK2UAEnyLEDLwb349KUIhHCwz
	 c098lDcmCOiijSIcSz3kekYBDiARu9Vhtt+d5Am0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>,
	James Morse <james.morse@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 489/592] arm64: cputype: Add C1-Pro definitions
Date: Thu, 10 Dec 2026 14:39:20 +0100
Message-ID: <20261210134044.661716747@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Catalin Marinas <catalin.marinas@arm.com>

[ Upstream commit 2c99561016c591f4c3d5ad7d22a61b8726e79735 ]

Add cputype definitions for C1-Pro. These will be used for errata
detection in subsequent patches.

These values can be found in "Table A-303: MIDR_EL1 bit descriptions" in
issue 07 of the C1-Pro TRM:

  https://documentation-service.arm.com/static/6930126730f8f55a656570af

Acked-by: Mark Rutland <mark.rutland@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: James Morse <james.morse@arm.com>
Reviewed-by: Will Deacon <will@kernel.org>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
[ sashal: Placed the C1-Pro definitions before C1-Ultra instead of after Neoverse-N3 to preserve part-number order. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/include/asm/cputype.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index befb9c62621ae..78307a111c598 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -98,6 +98,7 @@
 #define ARM_CPU_PART_CORTEX_X925	0xD85
 #define ARM_CPU_PART_CORTEX_A725	0xD87
 #define ARM_CPU_PART_CORTEX_A720AE	0xD89
+#define ARM_CPU_PART_C1_PRO		0xD8B
 #define ARM_CPU_PART_C1_ULTRA		0xD8C
 #define ARM_CPU_PART_NEOVERSE_N3	0xD8E
 #define ARM_CPU_PART_C1_PREMIUM		0xD90
@@ -190,6 +191,7 @@
 #define MIDR_CORTEX_X925 MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_CORTEX_X925)
 #define MIDR_CORTEX_A725 MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_CORTEX_A725)
 #define MIDR_CORTEX_A720AE MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_CORTEX_A720AE)
+#define MIDR_C1_PRO MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_C1_PRO)
 #define MIDR_C1_ULTRA MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_C1_ULTRA)
 #define MIDR_NEOVERSE_N3 MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_NEOVERSE_N3)
 #define MIDR_C1_PREMIUM MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_C1_PREMIUM)
-- 
2.53.0



