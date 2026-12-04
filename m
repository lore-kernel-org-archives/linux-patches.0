Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379926;
	b=oPucXes/14vPoNhosyQi5QMYNCpvyWP3TSTmE5zQjA3m83t5/j6evNaEqfPDxpY3Uzay
	 /JAKze2Ak4KUchpUXEHZ2hLHg+79gJhGM0P/j9NSd3d2gRZ0SEvyBFqEmbiS2f2LSt4vd
	 8dy8L64/AXZQ9M2waeOGMhi8hM0CEowv6CX47KHPHxVSDAB4TvXGsbgSoWWvtDt3xm1bI
	 rI2UezpyKL2pliItQmCGsFFzpE899EG11BPeRV1dP0t4jiLbbe3qQS5c4xB5MT2Kk60mi
	 iHEpw8b209sAdXcsiW+a8UaiSnwf7DyHWqpALQV2TJ+c6ryrNsUsZpAFM8t65iehoUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ce7cPjRpxzgixrnxCDweskUfC7bRuhKF0iEtNfM5Fqo=;
	b=vyExbM+8IZKpL7imxuL2TmV1ZPkxV19elm7FUl08Zf1RwsHxeTiEtZBzWkNcdvFPyW0e
	 /MA4u7djKKrkM6TrPzuuX8JOPrSHx1p/qvhrS5pNxhhdBLzNlInmgAXKPKf6x/yCoWLO4
	 1SaOLTyDgztobT8ydI/pZ3jut7qK8jcQHC1m/nnmiiPkqlMn/gb/OKpfcHi9VNrFu0Qgs
	 1bEbcAPVKb+pYqWI9PRhOy3XSHNw+OBCVeeC0hBLGBAmSDMIQ3qrU17JxbbrCEjAU/fsc
	 eOu4v0MlyPcvI0TC5gezMUDINwS2AKDOn3SH9rqc7b1/ntgBKTaJnZnz92pCQ5NKHfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CM7exxfz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D86606A334;
	Fri,  4 Dec 2026 10:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CM7exxfz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14FD61F000CE;
	Fri,  4 Dec 2026 10:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379926;
	bh=ce7cPjRpxzgixrnxCDweskUfC7bRuhKF0iEtNfM5Fqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CM7exxfz7/Kb60rlwx2ts8Ni19CCjPo8WFTufbTU8dnblNvHvAr/qgAD3KFwzTC48
	 x9MOJzrHgVz0pIIs7mr0iD91AgQ3KfY7D3jGoOIlW+COnNqK0kxbQC9A4KzlyeCZzH
	 a1+MlPWJPa97av6qw9I+w7L0nnTmDnm0Ire9BuRg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 053/742] firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n
Date: Fri,  4 Dec 2026 18:58:37 +0900
Message-ID: <20261204100636.485998908@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Julian Braha <julianbraha@gmail.com>

[ Upstream commit 6cc03818814aa98c3584a346b82165f1b561f2b7 ]

Add fallbacks for callers to avoid needing #ifdef guards when
HAVE_ARM_SMCCC_DISCOVERY is disabled (32-bit arm).

Fixes: 35727af2b15d ("irqchip/gicv3: Workaround for NVIDIA erratum T241-FABRIC-4")
Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20261020222817.1231643-2-julianbraha@gmail.com
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/arm-smccc.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/include/linux/arm-smccc.h b/include/linux/arm-smccc.h
index 4de81848fe2ee..75f9d3f1723b5 100644
--- a/include/linux/arm-smccc.h
+++ b/include/linux/arm-smccc.h
@@ -324,6 +324,7 @@ enum arm_smccc_conduit {
 	SMCCC_CONDUIT_HVC,
 };
 
+#ifdef CONFIG_HAVE_ARM_SMCCC_DISCOVERY
 /**
  * arm_smccc_1_1_get_conduit()
  *
@@ -363,6 +364,12 @@ s32 arm_smccc_get_soc_id_version(void);
  * When ARM_SMCCC_ARCH_SOC_ID is not present, returns SMCCC_RET_NOT_SUPPORTED.
  */
 s32 arm_smccc_get_soc_id_revision(void);
+#else   /* CONFIG_HAVE_ARM_SMCCC_DISCOVERY */
+#define arm_smccc_1_1_get_conduit()	SMCCC_CONDUIT_NONE
+#define arm_smccc_get_version()		0
+#define arm_smccc_get_soc_id_version()	SMCCC_RET_NOT_SUPPORTED
+#define arm_smccc_get_soc_id_revision()	SMCCC_RET_NOT_SUPPORTED
+#endif	/* CONFIG_HAVE_ARM_SMCCC_DISCOVERY */
 
 #ifndef __ASSEMBLY__
 
-- 
2.53.0



