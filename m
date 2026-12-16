Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444334;
	b=0ckWyKaPSSkLq7JiDF9lpbu+Oe/q48SF5DtllwTp88X5XFPMTPzxjcg4kRYgly/63qIH
	 PFAf7V4Wg8NCBpmfSwMgswwEEfOzEEZgkZIPE1fRCAqscU92+nAwfV9HMfGv9xSUQzZeY
	 /EFgL5g95todGor74KpR5npiNkX3epZF8aTtJgBEQZ2ooijqowHA23nXZbxFnwWBGeqvY
	 rfjjjQwfo6h2eWETrvoTbFoPWbkca/PqQpktXTMgJWoAh2KhNIqfGNDeJgTtnGGDzOTvN
	 T8zqF+A7C/yeHvx5VEoMCpLEUzX4bfdL3nxzLtvLK+195fKncGUSo5EaGN9qoMSxL/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mc4O1aZ/MUgBO4vm5D+Zheaz5XrIx271gQmaNYvBmKM=;
	b=iKmqDieJnoXYs0FdowLdHcZFgMqVh1ph6NGTHPslr7A/f+oQGODk3suIGGatTVTstgmC
	 hfX0lJGHMua6JTI2Vi7p44s/I5ao7LdEo+jF6gCfsPRoXsy0dZeOVE5Pz4isAT9KSA5bz
	 J/Rx3se5pev9QL4Xc9ikscuvA3owJorkMpt7bwOf6rGxjN/BLqEvo4BlQGRRfEo06mber
	 NmallkYeIoPES4l4hdzaAdc4jax1ETHj3vzdGWM0UgqZRi4vvUD1Rgl6h4SaxtDwM/IGZ
	 JoF8RfFf9QuHv11D3RMItRDwttThzIJPPOj1W5xoqTj69BIFwDPkcLuFH+bosYCcJKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IFyZhQq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D896A606A6A8;
	Wed, 16 Dec 2026 18:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IFyZhQq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319881F01565;
	Wed, 16 Dec 2026 18:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444334;
	bh=mc4O1aZ/MUgBO4vm5D+Zheaz5XrIx271gQmaNYvBmKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IFyZhQq5QsZWNwzX9ruyobnhUCF8XilBO9fRrKJrmn5JLfs//0bCUflsCx1DE7YKj
	 NsJ8kaYxKaOBsNIcKnpCt84qo/vJzZT0ug500z3sHzokYZIVpSIxECdme7vetRQXmS
	 6N8ODE0IXAX8eCvxe9WX7sezL0V3If4oH/XDojuc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	David Collin <davidcollin899@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 075/540] usb: dwc3: host: fix dangling xhci pointer on init failure
Date: Wed, 16 Dec 2026 15:45:32 +0100
Message-ID: <20261216145248.183414580@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
[ sashal: Placed the NULL check before dwc3_enable_susphy() because the upstream wakeup block is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/host.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 5a5e51f6148b5..e01e932a5a1f2 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -157,11 +157,15 @@ int dwc3_host_init(struct dwc3 *dwc)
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
 	dwc3_enable_susphy(dwc, true);
 	platform_device_unregister(dwc->xhci);
 	dwc->xhci = NULL;
-- 
2.53.0



