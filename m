Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442532;
	b=NFoOSW1a2+Co6GAV7Z7vJ1+opVhEWCH50tddfPnfbtfJ8Bo5v6JSDeCBEAWnOuyMcaGD
	 MdYUTWOOoCnDEPU0K1xhFF9UOSm1E6D2KRQIxOQZuG65K1KHxKBdzIp7UY6rz2/WVxsez
	 qZh02p4TgMLnYaKOXo0LCmRBe9F4nXC1bwBAznJEicA1dr54cd3zXr9gxqe0orP+o/lf5
	 3jQpoYobwdgN/tbp9JsHSMOqftrUsWnRDlpntFyARqF3cWUOd2ltafxX9YUV5fpHLPLtq
	 ifBvNq77+z3RuXqJICYWAzlMRTclT9cO6ih+zqkX/nMQ215IlzfnmtgkTdbJXTZxzuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fLpP8hPSVsL4VGdEkCBPp5WfLuzk3YYdS5xzGCQMJrg=;
	b=Xt2APggEcP3co+GJw9/C6Xxmtw2JseGpQGXWA74FhF/dMd1uKYZXv9eaMWTvP9fLrc3/
	 tbSsHfxlUtMBJEVE4madTTyWfT43UuIZNbeYHgkC7yiBH7P7RKuTqPGQ4S/jn/NmeLgcl
	 0ZcpPcpvRlQZuQQuZ7qVFyRdW355unA3/oF2cIPfYOuQVYXw9lnBpdop60qcuJeCWEmuS
	 npO2gBhSzYNDIG4KcM7cKwnfMD0gOm1Wz3bJ5v71WwQuevGwo3ZudH56+nT6dLNPDJ+DX
	 5Qqibic+br0a9Z6Lqr2e6BludQKrp4HH0WEeTACcRJfGj8ednvJsl9agxXMKOPyZRJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gkSKU3vg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574EB606A31D;
	Wed, 16 Dec 2026 17:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gkSKU3vg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 715001F00936;
	Wed, 16 Dec 2026 17:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442532;
	bh=fLpP8hPSVsL4VGdEkCBPp5WfLuzk3YYdS5xzGCQMJrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gkSKU3vgn38Gc96511dT/2Cw8amBYCsxXJTW5h9I/BibRPLh6wLZEGYJO0P51xPiV
	 PvfjMmmc1NNue9zFjC+tNhJZpfANe5J4FBey4fH6M2439ONvs+9fT+1Mo0ZvXJWMSQ
	 nb2913BkC4cXb+t2QH/VC31k38aFOuRpsZBxCLUE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	David Collin <davidcollin899@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 068/631] usb: dwc3: host: fix dangling xhci pointer on init failure
Date: Wed, 16 Dec 2026 15:44:04 +0100
Message-ID: <20261216145255.865354543@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: David Collin <davidcollin899@gmail.com>

[ Upstream commit a3fee4e3cebe7094864b0c9d0a6176fc7941ff45 ]

dwc3_host_init()'s error path frees xhci via platform_device_put()
but never clears dwc->xhci, leaving a dangling pointer that
dwc3_host_exit() dereferences unconditionally on removal/shutdown.
Clear dwc->xhci on the error path and return early from
dwc3_host_exit() if NULL.

Fixes: d07e8819a03d ("usb: dwc3: add xHCI Host support")
Cc: stable@kernel.org
Signed-off-by: David Collin <davidcollin899@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20260905164448.209348-1-davidcollin899@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/host.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 42510a3f8c39c..9afdf4a6d97e3 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -160,11 +160,15 @@ int dwc3_host_init(struct dwc3 *dwc)
 	return 0;
 err:
 	platform_device_put(xhci);
+	dwc->xhci = NULL;
 	return ret;
 }
 
 void dwc3_host_exit(struct dwc3 *dwc)
 {
+	if (!dwc->xhci)
+		return;
+
 	if (dwc->sys_wakeup)
 		device_init_wakeup(&dwc->xhci->dev, false);
 
-- 
2.53.0



