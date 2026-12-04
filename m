Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381655;
	b=SrornZetDw5pm6eViu6pMktjXaos+Afv4LiV+cL7xEyTHQL5g02fofoJ3NI4ETqT5Jrp
	 FJ0Y0W5W6lZE2/+xTYYagjii5GRjR3NjhxjFzNiw/22yZW/v0moduhy6kIFowBUSzr7Ae
	 u7I9K7pmM9wBhG+mCOIV/FVlosNLWJ8gKhevXUa3fm+9eazqwf6bIwLLQxq8UCETD4R+u
	 eeCeTxn68hzwKqzdkjriOpga9N6iYgC3CVU+SgVeNMt+iJV5Onj9Y4ZtT0iVS29Gtlgfm
	 ZymLBbvX6XFcup4xRah9JkiOru0OTHcd/LEzU0CaiaCjC+tX3aqrYyeVC+Wu5zmf/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iw7E9JKNTnAtptjxvh30jioKAy+GNIOEdTMl/hF1exg=;
	b=0A0vw+dKq4yohgSMKFzhPdDsl3r/gb4W/k7fx8cn/UugOfXRQXfxcijLA97gk1/6cMP6
	 1FPjB0VVT+ka6V3WkM++f6AQN4I+H/QzycmBPat6Ab8lmc1dLbQ2fpUPuU/RKzdM5e4K5
	 Xp8BhpJcj2tXGXs6IsckIydGGlTQaII5oNyFY3mPYXgROfcmo1YYFTM0QvVtM6FYQ8kbl
	 I1xzmWLqNWeCWTfPED/c4ZYO1LKukOjKWSsf4QMm7a9SYhCI/2GModbjphtJWcA8krb5f
	 dv4erO+T0Lnn73ySTwhRL+tyAlbn75VR89Nsi9FbCYzNFT5LTgSxCEEAT+3aBEIJgtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kbw87hFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8610C606A32C;
	Fri,  4 Dec 2026 10:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kbw87hFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0D671F000C2;
	Fri,  4 Dec 2026 10:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381655;
	bh=iw7E9JKNTnAtptjxvh30jioKAy+GNIOEdTMl/hF1exg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kbw87hFccPnOGQdIVHWg6MPbMTlRJBWZ4ARL6HJkMyl9Ca+59T9nola1YYUYv45o3
	 8/hWjgaTke3eCnkMLEQUZSOr1hVtuMxfxYWTccBzfAzsj3dTQHTIrJhFlkF6+Pdaf6
	 FXLVBvAX6TVQ8UgV4XqIElW3bLQ9YLN4w6iV8PYs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 117/703] irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64
Date: Fri,  4 Dec 2026 19:00:16 +0900
Message-ID: <20261204100630.916049358@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index a61c6dc63c29c..eb09bb04b1750 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -38,7 +38,7 @@ config ARM_GIC_V3
 	select IRQ_DOMAIN_HIERARCHY
 	select PARTITION_PERCPU
 	select GENERIC_IRQ_EFFECTIVE_AFF_MASK if SMP
-	select HAVE_ARM_SMCCC_DISCOVERY
+	select HAVE_ARM_SMCCC_DISCOVERY if ARM64
 	select IRQ_MSI_IOMMU
 
 config ARM_GIC_ITS_PARENT
-- 
2.53.0



