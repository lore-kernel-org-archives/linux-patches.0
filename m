Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915055;
	b=2cmz1Ee11xR27ORkp+17AKyJXPH186avCwdAr66Gp20+c1eWjDaz7j+g1XgxQhSfsTko
	 Fy90e/FdlTCTy8Mf0xJGfnEChI6iWYWZ0vHbTygqSqDXv52XMDh+XDxyhG6R5f28jzKZu
	 H+UiFEO1VS1lg42S7GBSzM4fqgb3vCJGduxdFLoaZp89RrwWE6TaZviW7A7PA34cPdhHz
	 ddk09KWvs5LVgyl8cIc9qJn46UsdUMWRBbE/l5WquDFltMqAf87FF5Tam0sxkUuXQDJ3E
	 kVXgYCST9KgyS6230gbHFV9RjOBCm514XyAIYFEEu7dTGSmoXw7P0BbjK4cMe5wVznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kYZfvlY811NBHTUpRPPKjzb7oQMSyMp/1OpZAYcdfyI=;
	b=maR6i95P7GgRaB9v/PO6HHyAv6aJMd56efgSOxizrtFuz0o5+/05bKhVqyhukWzjMPjd
	 grDCWfS4zR3n2zv+50R48045BNuZpZZzUcmvjnz2J4qTTN4hroFdnFiu5gcNe/9qNQ6Y6
	 QfOoBWoG4rOettJSk6+WlowZ0VLDnLFwDvPws/v46/CD0wa9OrjqhpkNcfEpbNSPbC/gw
	 Wk5GgMMIXcIlbfN3ZtAvAb5jMZY7e9wpOUBVw3PQ6xjT8YUtzkSVVy0lwTkDrR5KF+l45
	 iXdnugN0faFG94yWv8XKqcyUmAnS98HjrhX0qlFTGeKaB5SjRO47wdVnd4/HdZxUy8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="TK1qDm3/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7C5606A31A;
	Thu, 10 Dec 2026 15:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TK1qDm3/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B4F61F0092B;
	Thu, 10 Dec 2026 15:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915054;
	bh=kYZfvlY811NBHTUpRPPKjzb7oQMSyMp/1OpZAYcdfyI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TK1qDm3/EMrKaE+pUWzKpSqwASSrdHLDo/34GVJFQB1iBjbm9zRrVOrVUQEwz9Ru8
	 xi0Zxa/j7sCCLLrFq91qQgddXWXw5Ja5ZCtbbdYTnww7dR+V2UiPEXJ+HNbxQwnYtN
	 d3nBOIrrbFc0gTVGY06rL8pnlYyLqHYFsf1LL9PU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Will Deacon <will@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 488/592] arm64: cputype: Add Cortex-A720AE definitions
Date: Thu, 10 Dec 2026 14:39:19 +0100
Message-ID: <20261210134044.638153498@linuxfoundation.org>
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

From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

[ Upstream commit f38c2c3e572ce0ce5c01de0358ed70328e0cb5af ]

Add cputype definitions for Cortex-A720AE. These will be used for errata
detection in subsequent patches.

These values can be found in the Cortex-A720AE TRM:

https://developer.arm.com/documentation/102828/0001/

... in Table A-187

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Signed-off-by: Will Deacon <will@kernel.org>
[ sashal: Adjusted the insertion context to fit the Cortex-A720AE definitions between the existing Cortex-A725 and C1-Ultra definitions. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/include/asm/cputype.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index 62bcd8ff1e637..befb9c62621ae 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -97,6 +97,7 @@
 #define ARM_CPU_PART_NEOVERSE_V3	0xD84
 #define ARM_CPU_PART_CORTEX_X925	0xD85
 #define ARM_CPU_PART_CORTEX_A725	0xD87
+#define ARM_CPU_PART_CORTEX_A720AE	0xD89
 #define ARM_CPU_PART_C1_ULTRA		0xD8C
 #define ARM_CPU_PART_NEOVERSE_N3	0xD8E
 #define ARM_CPU_PART_C1_PREMIUM		0xD90
@@ -188,6 +189,7 @@
 #define MIDR_NEOVERSE_V3 MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_NEOVERSE_V3)
 #define MIDR_CORTEX_X925 MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_CORTEX_X925)
 #define MIDR_CORTEX_A725 MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_CORTEX_A725)
+#define MIDR_CORTEX_A720AE MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_CORTEX_A720AE)
 #define MIDR_C1_ULTRA MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_C1_ULTRA)
 #define MIDR_NEOVERSE_N3 MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_NEOVERSE_N3)
 #define MIDR_C1_PREMIUM MIDR_CPU_MODEL(ARM_CPU_IMP_ARM, ARM_CPU_PART_C1_PREMIUM)
-- 
2.53.0



