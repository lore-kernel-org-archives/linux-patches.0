Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910234;
	b=qFKiJHY4y77LlzZcBPBk2HBGG4nXBzRjjBEecSKfx9z8G4FfTEBOlHhHgrHcyNvVYQ7b
	 zOUuoW96It5MCoGy6pUaihgV7GA11RfzFkK/OuMx79zG020SaXHkLfPSVlJFXSbRcpqy4
	 O8exwHDvDygWfaSJV/jntJW25uFc6XqocLT3qanGczqWyjzrGFyeIl7P6UYkQqTypYG8V
	 7FHkraHva9Wy5MFFSHnY3R7bijAHfMeBRumXY+LHMasrBXotWHkygwS4Uo81ginMsmy6u
	 uEypumeebRodkddXTrct2SI5u1xcn0+s7/ZwofADUnc1bq2iylfXoHY/dxTiDchiWEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hkdFf3jlue6ZQ9Dv7WAP36bZer/lfNyDFzMRbkxtVys=;
	b=SuZ3+bmkxLlVswJEaBV6VXoxyGhdLPODPML2fUJ2wvd5FGwIi/wtHBFm2oYtiCOGiBhu
	 rCt/53OJoVMWWyUqKVU39JS1bh/vvo2J2R0HtOnlEHoo5o84bSpamqyJNtgM9igzlPAcv
	 KEjioeExt3bVMOD/dMNvvRvArFPgSu3IlkaT5BWE4upwpw15YvBANnvPJrwsW21PGkLwL
	 np5cJx6iXLs4AxAw9fTTNuN4dIFT5sDQcNljkgcuszgbsYvXnMRsMHHQvKQhQPNZMUL7c
	 lxL49t2Hk+5LpZxJsD4i3zHDsFgd39byl9GK21lVool3Y6VFVEIn5oezfZKANM0r0Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="c/D6qWL8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C504D606A31A;
	Thu, 10 Dec 2026 13:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c/D6qWL8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23CA21F00936;
	Thu, 10 Dec 2026 13:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910234;
	bh=hkdFf3jlue6ZQ9Dv7WAP36bZer/lfNyDFzMRbkxtVys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c/D6qWL8hnBUkA6++WDb2Es+s8enhc1EBrQ91jasjTyM/MFBqSnma1v7o48Xte2EJ
	 9H+q3HbVTKzcm86R+XhZ1qpeloElYTc5/d5Fb1xeH3C7eZTCm+vxwqaoIb4i2CnL5Q
	 TfMTc+i36ws7OtA2nfIqsIpHC2Vm7j6CIJD14ydA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Damiano Melotti <melotti@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 041/509] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Thu, 10 Dec 2026 14:33:08 +0100
Message-ID: <20261210134024.369274052@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Marc Zyngier <maz@kernel.org>

commit 6ddf1c750857c66c25bf1e7d13b29bcfd06634f5 upstream.

Do not blindly trust the vINTID field coming from KVM, and reject
anything that is out of the boundaries that the hardware ITS is
configured to support. These LPIs can still be injected as purely
virtual interrupt.

Fixes: d011e4e654d7f ("irqchip/gic-v3-its: Add VLPI map/unmap operations")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 011415f59b34e..eec653f6859b8 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1922,7 +1922,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.53.0



