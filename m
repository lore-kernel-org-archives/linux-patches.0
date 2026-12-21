Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869877;
	b=ySryuuQlUxoqGBMhpMDmqxuJdh6UJpQRITaYDhjIyI3C/NbmLNBOW9Nqu8SBtpFLXG8g
	 PyYAbDX6HMcIFwT1m/WYq5hcquBzqNTW1Yh1yxj1BnIjJXItGZeaUBkqkC1df1lDzrHoO
	 Kt7GgyeHTn2aDOA5tsexZvIysnoiNldjMnyxh73slD6+CVVrQwahAJfSL2tfe6zy7k/tE
	 lajXelmL6Dul9BtN0wLtc5UozA331QjcRhiApC+DwC89YDVPOQsTT33laRwzqu0HoyeVp
	 RGzHiNo2cDuD5GFa5pNlSl0sB9dUGw8xcm5Hdp1GzHXbJTSYRcSpN+Y/zq7dmzekFBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xtNHxq6RXjqdVOQVubv5osMfAeuwo2/cJUo7OeD7KEA=;
	b=N9YZEWOTd9GWee7TSV0iM+0vyYOq297+9AFnqWbJXy4F0ftmLSgfJNdU7580SBLO95Wt
	 /5jrZGGv/wxtZjeI76q03ZI0K2ntepmZbip777r5KRg1Zq3bQKdw0/kMRA0vhLeCLgZoa
	 p0j8LFkcYWCPT2Nw2AxksJHPS/nMsLHFcH8ul3EdQGHW+vMTbpYrhpAXdHtVlsn4/gt7Q
	 DcMUbmBb7hoXUXEDqaGQSPOrQJG1jtfHnLV7/53VU1zALHsvMa57CqwfiaKrS1RpDITZ2
	 rYiWTFAeqcisxcXgtC9l/oJyyePGereiAyn94VHkbBiO7l2eYTscLWWrkNt5aRANo7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PubViKXS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3B4606A338;
	Mon, 21 Dec 2026 16:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PubViKXS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFD291F000DC;
	Mon, 21 Dec 2026 16:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869877;
	bh=xtNHxq6RXjqdVOQVubv5osMfAeuwo2/cJUo7OeD7KEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PubViKXSAUhLfQJLZB1+LfXdaBrckhJSTH+6cpT7Cnig4Kv2d2xx8l7vhpRlayqOA
	 xocJjjLkcYHluyqc8s6BokZHq8V0FhmvjNMGGz0NVuG9YfdNIOX0ArLPEmmv77Y0HH
	 ngUiYI/j12/q6gw6E3v2jcFROo7bDNcewJ4BMzRk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kajetan Puchalski <kajetan.puchalski@arm.com>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 6.18 211/336] KVM: arm64: Mark HACR_EL2 as non-VNCR
Date: Mon, 21 Dec 2026 16:52:32 +0100
Message-ID: <20261221155108.279512367@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
@@ -3632,7 +3632,7 @@ static const struct sys_reg_desc sys_reg
 	EL2_REG_VNCR_FILT(HFGRTR_EL2, fgt_visibility),
 	EL2_REG_VNCR_FILT(HFGWTR_EL2, fgt_visibility),
 	EL2_REG_VNCR(HFGITR_EL2, reset_val, 0),
-	EL2_REG_VNCR(HACR_EL2, reset_val, 0),
+	EL2_REG(HACR_EL2, access_rw, reset_val, 0),
 
 	EL2_REG_FILTERED(ZCR_EL2, access_zcr_el2, reset_val, 0,
 			 sve_el2_visibility),


