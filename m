Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869119;
	b=YuZauD6jZey6mXF6kBqxlWCsCIDMv0yNar3RYU/GaBHbpWj5ICTXP920BKqcU0tJLwf7
	 ZR1EKIiFLxW2KtRQr72S+lqVB3mZWMdfxFqD8HN5fvIGjEejH/MZ+yVyDNBKGoHmVD+HY
	 SqDNPqavkTGOgZG6kz960fV24xGjPh+zHkc3ARRpkvfhbGveR0NlqqMFVCWoJxyYWXo98
	 JcC2TeB8kiK9VoIyDRk1238tBqT5492E2mJ6irwZF6VISQFORNL+yxFTTYLgHBbaK23QX
	 wqGuL9lpcEBdxTGSz3SdFt4Sb7asVOu2hftK6Dlvg2Ta8IU4K4p349dw4D05FTiUt3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SjZUn6TmP6jCrpmgZ0pM4M1K6Wn3EC7lKGIMhAUsZxU=;
	b=guTxrS81Igkii1O5ZsPBK3zRjpb3XoyeAXVG3OX6WPUOYvw4mUHNQIa8njJDgiEY8qb7
	 hvM3929DLjSsDGgke5yoXsQp/uvorch1uQ1X1mh25rg5N1TaNWqZcl+ftNL+X0vX+/2Er
	 9fe9VjcESROnZN50ZElcDhexMY7ERnG1utW19OT9H0+FRYhqZj1NOgvq9cN5+y2PWdx3s
	 bTuVHa2d4FpNtRcUSkidgxm2za53Pxle4vm2olaGtnFpAL/E/I30bC2wW/5dO3sLHpNF1
	 1A1Ql1rXert+s9g4fbkm7pb6RH6WlvDxfb0fDyS/CqDZZR1O3JTYi5RRTQGkqWazZag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YaqZB5qi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B0B606A31A;
	Mon, 21 Dec 2026 16:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YaqZB5qi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E6031F000D9;
	Mon, 21 Dec 2026 16:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869118;
	bh=SjZUn6TmP6jCrpmgZ0pM4M1K6Wn3EC7lKGIMhAUsZxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YaqZB5qiZIRF/UUwkKJ0HDaoSFEwSqkBkxixoa2NqV95dQoSrAxPmQ7sv3+WYVs2S
	 458X9ypFh6a8OJZ0eo6jOpHqUn16omH0qAUUjUT9oPRK3h7Q47k/EY4AUoIC4d0x8J
	 +pR/CeDaWJcQcsM0XkeZ/0G4RNs+Yuk4PUmW/p4M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kajetan Puchalski <kajetan.puchalski@arm.com>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 7.3 224/359] KVM: arm64: Mark HACR_EL2 as non-VNCR
Date: Mon, 21 Dec 2026 16:52:04 +0100
Message-ID: <20261221155111.264451342@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Kajetan Puchalski <kajetan.puchalski@arm.com>

commit c7491363a8affd7bcf7db963b14e4f040f8e1511 upstream.

HACR_EL2 is marked as a VNCR register, despite it not having a VNCR slot
and already having a non-VNCR storage slot allocated to it.
This results in the "bad_vncr_trap" path being hit on access.

Fix the register classification by marking it as access_rw.

Fixes: 9b9cce60be85 ("KVM: arm64: nv: Add EL2_REG_VNCR()/EL2_REG_REDIR() sysreg helpers")
Signed-off-by: Kajetan Puchalski <kajetan.puchalski@arm.com>
Link: https://patch.msgid.link/20261208141227.696880-2-kajetan.puchalski@arm.com
Signed-off-by: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/sys_regs.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3843,7 +3843,7 @@ static const struct sys_reg_desc sys_reg
 	EL2_REG_VNCR_FILT(HFGRTR_EL2, fgt_visibility),
 	EL2_REG_VNCR_FILT(HFGWTR_EL2, fgt_visibility),
 	EL2_REG_VNCR(HFGITR_EL2, reset_val, 0),
-	EL2_REG_VNCR(HACR_EL2, reset_val, 0),
+	EL2_REG(HACR_EL2, access_rw, reset_val, 0),
 
 	EL2_REG_FILTERED(ZCR_EL2, access_zcr_el2, reset_val, 0,
 			 sve_el2_visibility),


