Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914864;
	b=l6xkT34e8OXCtIvCv9S9T4rCCKBUS9NJWE2m5LuEaYyuP9920/xzIJOZDnN3R5zAUvSj
	 3RcDqrgWcYGMkqlPqx/WkLLsfbV8ZUTMzdcr302qzuva7SQSkEOboxwdNC/QGyXmRKyDb
	 l0nDLDWaHbnvdbR5xLhfAG7jDpyh5W/R44NdCjjLqKVw5JKSBW27uGwCCMoLR3DO/Adyq
	 EeintaDEjiIokFSOnJCxfQlZ/9/JlsGB+LfN85ML4VXT3RsSUcQn6FgPjF2ibgzz0wAkO
	 MhDaNBc8WyQbyybjMUfu/304Mar/lMRV726etcKtgiK7LKurxi0E8lGy3DbU/WeLn2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q5a24ZqCmmtEdgkyMb2KwmD6FLzFb+j6hagra7ZGU1M=;
	b=mv53ItMY0ubwXvtarOsKkYkn94SOPLxrDjaHwPvMP8m3spya7I1l+7d7BGJ1Osj05dFB
	 em7tGIL2qYcs6Lkv7FuA2PEpMpifyiHYBcnu+xTGB1rkhhEjDwXxRJBIq+MMKv7knFrLi
	 QlqToWvCkaX2zseduzHwxCR68oUA4J4XknKwfPpPTlS1W8loZVwt0awkktL9Csw3XZ6Z6
	 jK39WJQ3EOSqhPp7oPwm7ogcvB9h2ftKE4/faFAvifZ9GCsAg/64NEjxGVnmhIKX+6Prr
	 KNZJCrjQRGI4WtwY+DAwZlxKOUTD4xTVY7sfrcCdBA7MHH6iditJS/4i4CAKTxCXA6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zt8KEY7L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2F960A261C;
	Thu, 10 Dec 2026 15:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zt8KEY7L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2FB31F00A12;
	Thu, 10 Dec 2026 15:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914864;
	bh=Q5a24ZqCmmtEdgkyMb2KwmD6FLzFb+j6hagra7ZGU1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zt8KEY7LQcdr0f6bYFd4tgnnC97GREIfe6V7Cyjc+++SjXPgpFAXn6U2Jn0+PF52U
	 ottBA6VuzubHZ5X7GoDs/bypNsqj/ESvEgEBd5g59wDLt7vttsVKLvvDOV0fOteh0T
	 OMN0sDqdtI7WioV7zpVfZArjRckVTH/+1jADVV0A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 418/592] irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64
Date: Thu, 10 Dec 2026 14:38:09 +0100
Message-ID: <20261210134042.878269799@linuxfoundation.org>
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

From: Julian Braha <julianbraha@gmail.com>

[ Upstream commit 40b097fdfd00516ba9a568ccc10e9f166358ddca ]

ARM_PSCI_FW is always enabled for arm64, and the GICv3 driver only
uses HAVE_ARM_SMCCC_DISCOVERY to identify the NVIDIA T241, which is
arm64 anyway.

For ARM_GIC_V3, let's only select HAVE_ARM_SMCCC_DISCOVERY on arm64.

Fixes: 35727af2b15d ("irqchip/gicv3: Workaround for NVIDIA erratum T241-FABRIC-4")
Suggested-by: Marc Zyngier <maz@kernel.org>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Acked-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
Link: https://patch.msgid.link/20261020222817.1231643-3-julianbraha@gmail.com
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
[ sashal: Adjusted the ARM_GIC_V3 patch context to match the local PARTITION_PERCPU selection. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 5d5b3cf381b92..73d8979f9bfb0 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -37,7 +37,7 @@ config ARM_GIC_V3
 	select IRQ_DOMAIN_HIERARCHY
 	select PARTITION_PERCPU
 	select GENERIC_IRQ_EFFECTIVE_AFF_MASK if SMP
-	select HAVE_ARM_SMCCC_DISCOVERY
+	select HAVE_ARM_SMCCC_DISCOVERY if ARM64
 
 config ARM_GIC_V3_ITS
 	bool
-- 
2.53.0



