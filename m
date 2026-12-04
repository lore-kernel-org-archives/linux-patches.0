Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386144;
	b=tKXjavdO/2HzCqyDwsOpUeHEKyWLQsAdEsYXPE4mIFuQhLGz7lBrVSA8xe8ASb/HA2PV
	 bCpdX1twxfQr9krvSQ7dwDCmJiYgi3di9AmioACRgNXiGItLdviUWqiBDJ2lnJgZL1a0n
	 m2RWussQ9YEPSp3We284qr/l/O2bfEvIRVAvUXEDPQJ8liMAQeuwZR7nIeK/CDsMTgMza
	 crnuUTc2VC3o5oVrYgb9ZnAsYr13S1zspffLW9+FJOM0FXhwNo4qqeWgMce4FMfyPlwH3
	 W8pG9oy/Zx8ib33RHbVxP2arJULQNr59wvthGhM2pfqUSmwbLEyc7PDlutbZPYdwWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386144;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jknt9jRUNkdPzR7vyPOnAvc+CnbKb7EDaY5Bh/+0KS0=;
	b=HXCktQTtQK1t7dflAhUSO9gUM4MLZtlMsDU70a/Y2KZ46+6263zVgtaXW1xZh6jAr9S+
	 Z99BmveG7NQHpbQyDzujrsaWPkZD6JdKJ8XOQ1tLviM3ACmEtG4nndYTsRuSTk1he/r+I
	 nIpzLrmpNC7NTWJ7h5esySjnF/rT2N6UEwnXWvz1V0Ug25Mnsn0BmbrKoIcmrjXQBpcmk
	 uJDaviQS8Gcu/3sLwAKGWEDwPVesyqFreQIvzcx6gw00IIuNDAFMO/zB6gv/kpnXX11hS
	 FyNuVNpK3t/LzyPutMOqCNp8t3LO8GKmUYewIbGc1ZlFLE9uMKCvbKIXQ4xNe8c44nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Qn/GVCEm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ED8606A322;
	Fri,  4 Dec 2026 12:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qn/GVCEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 761741F000C2;
	Fri,  4 Dec 2026 12:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386143;
	bh=Jknt9jRUNkdPzR7vyPOnAvc+CnbKb7EDaY5Bh/+0KS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qn/GVCEm7NTl85uIgqLTbuQs8uiTEnBcs7iK3xb7A3i2CTtnEXIPTIyOcKra3nA6l
	 zdrr2VIRGHs9uM0BVrdfbES+D7N/z2rcFa9V2KaHRT6R4AkvG+cAq13x6UPDO0jVVS
	 hWlBEzqIOUxo92g98gLx7XrYz9Gf8ZBZGdy/mFFs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0844/1167] firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n
Date: Fri,  4 Dec 2026 19:04:31 +0900
Message-ID: <20261204100724.104854398@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 374ff338755ca..77067d70281f7 100644
--- a/include/linux/arm-smccc.h
+++ b/include/linux/arm-smccc.h
@@ -205,6 +205,7 @@ enum arm_smccc_conduit {
 	SMCCC_CONDUIT_HVC,
 };
 
+#ifdef CONFIG_HAVE_ARM_SMCCC_DISCOVERY
 /**
  * arm_smccc_1_1_get_conduit()
  *
@@ -244,6 +245,12 @@ s32 arm_smccc_get_soc_id_version(void);
  * When ARM_SMCCC_ARCH_SOC_ID is not present, returns SMCCC_RET_NOT_SUPPORTED.
  */
 s32 arm_smccc_get_soc_id_revision(void);
+#else   /* CONFIG_HAVE_ARM_SMCCC_DISCOVERY */
+#define arm_smccc_1_1_get_conduit()	SMCCC_CONDUIT_NONE
+#define arm_smccc_get_version()		0
+#define arm_smccc_get_soc_id_version()	SMCCC_RET_NOT_SUPPORTED
+#define arm_smccc_get_soc_id_revision()	SMCCC_RET_NOT_SUPPORTED
+#endif	/* CONFIG_HAVE_ARM_SMCCC_DISCOVERY */
 
 /**
  * struct arm_smccc_res - Result from SMC/HVC call
-- 
2.53.0



