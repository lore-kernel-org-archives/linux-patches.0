Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387026;
	b=wS2SvXsJSc+9MOLMMH58XaXbJzG3G/57B6UEE5e3j3ZC1bMWq8HYwXxUiCZvn9V07FPP
	 48FWtgf+UkPGnVKT2cZHmFrDmSc/YmCk8AUIZICbis8fAswFqTq1flBxMvKqny/qu4zjA
	 EdFCzjBogu596c5FdMVClQbbC1nusqCBpgOT4THyrLBmtHODhQtctQC1G8SLKQwoF4lK5
	 cIsnADXsU5pcZb4oKto71JQywB0XWVFjYGyU5BgUcsSYosy2SW1Dnco+0j1yjo051HMjN
	 8pOERBSnbEf/qWeUD4x2OLhuJv38y4PljZRkk3bE6GYeXA8yTr0nTjDpVhShCeT2u6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AHNtSA77FQQONebUqcwO2FzON9QnDjaRNMPPLZhn3S4=;
	b=ucxVoGKdGki9j84FKOq9OIN6IAwmxfw64E56/Rbc0ogiaVKAHKcP1BX3cjG3fJaZx+j2
	 s4marw6f7QvliX5A4rBWCvhIKqIEnOEQVYPn1JaTZ/YNQTTxMdkUQLg5Q0vam4jlMHx98
	 3qikWzqp28zLhFyNpRiyAHGlVE1gsIgkbcT/4iKQAt4s+W+HC6/LqVUSa/RH3yFo7q0L9
	 OTKjQCyBjRCjQ2iZrmoH6VAyoCV3Xo+pqCeCgkVG4YMaHymXLL5NwYVbqzo8aMZIRiU4m
	 fEXhwoNxgK3XnBeT5KZqj6UudsTdOMJ9Vudh6fcmtz/RPOnMOYXv0Dzi3XZvho8dJxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ObgVpz8g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4C4606A332;
	Fri,  4 Dec 2026 12:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ObgVpz8g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628531F000C2;
	Fri,  4 Dec 2026 12:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387025;
	bh=AHNtSA77FQQONebUqcwO2FzON9QnDjaRNMPPLZhn3S4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ObgVpz8gNQtiuIEqfVziP04IH7+jZkgCfvNInl5jsgab+3yrDENic9eWPK2AVN+su
	 J2GObyqSkvD9Pnyv5suBwQ8ynUTOAReCoS1dDpsNc6aCUl58v0/ryoSYmTknURvDYi
	 cbOf8hhtWjoHYEu6B0GGPSjNJ0q3w8wPptWoSPRg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Austin <alex.austin@amd.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0065/1059] sfc: ptp: drop the stale frequency reset in efx_ptp_start()
Date: Fri,  4 Dec 2026 18:53:16 +0900
Message-ID: <20261204100645.775031926@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alex Austin <alex.austin@amd.com>

[ Upstream commit 21d4917cfc8b6837c44d8aa186941a6a16ec17a0 ]

FW does not touch the clock frequency state on MC_CMD_PTP_OP_DISABLE or
MC_CMD_PTP_OP_ENABLE, so the driver doesn't need to either. Doing so
just desyncs the driver's cached current_adjfreq from what FW still has
programmed.

Resetting current_adjfreq to 0 here means the first efx_phc_adjtime()
call after efx_ptp_start() reprograms the NIC's clock frequency to 0,
since efx_phc_adjtime() always sends current_adjfreq to FW alongside
the time step. efx_ptp_start() runs on every SIOCSHWTSTAMP mode change,
on ifup, and on the reset_required path in efx_ptp_worker(), so each of
those silently drops any frequency correction the PTP servo had already
applied.

efx_ptp_start() is also reached from reset recovery, but that is fine:
on an FLR or PCIe reset FW does not touch the NIC clock, and on a full
MC reboot the clock is reset to 1970, so a stale current_adjfreq from
before the reset is hardly consequential - especially as it is bound to
MAX_PPB, 1000000 ppb.

Fixes: 7c236c43b838 ("sfc: Add support for IEEE-1588 PTP")
Signed-off-by: Alex Austin <alex.austin@amd.com>
Link: https://patch.msgid.link/20261026123023.3566549-2-alex.austin@amd.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/sfc/ptp.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
index 4eb6234292b1e..3af6ed5de2ad2 100644
--- a/drivers/net/ethernet/sfc/ptp.c
+++ b/drivers/net/ethernet/sfc/ptp.c
@@ -1415,7 +1415,6 @@ static int efx_ptp_start(struct efx_nic *efx)
 		goto fail;
 
 	ptp->evt_frag_idx = 0;
-	ptp->current_adjfreq = 0;
 
 	return 0;
 
-- 
2.53.0



