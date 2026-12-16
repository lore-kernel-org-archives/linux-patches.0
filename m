Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440457;
	b=UPbpKhp5S3P15cVh8NQg16OPV4Sl4Pkk1nS3rPm4ArdrALMy305ptOjkYH9vZh8qmcdb
	 5cabLofwjWpM9G6+A3UfkCxVf4JmOKYNaJJWWKrJcHtcT2Ewh/CziEWAfNYSkGgNN/nw3
	 sPrem/qpyX0FD0JeHHJ1DNjB36LeEn6dAhBfgvl7s63ztunPVMMSHtn9BivpxiNb4VyqA
	 elcONVZj1mR2kaxwYXzbrktED05B6wB3Pv1Gp/VOZTxak1EYh3yXj2uJBEMDDRD41Jg3h
	 BlnIiXujZHkW5RTe9tqQpNSlXoCldG6/LUOu1ACO17GA/8FWaFnW2gRnvxwpt0hHA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SDIYootBZFljKfs6p0uIgWLZuZZpvKWqXnyuem+0HzE=;
	b=QHuh4/rou0RhcDyfdq8sr5NVD1wGO+BALkA/5Qi/dei56F2DcKno2mRLRYOtvWXRPr6e
	 0yZD3V19uELtOTaFOGJ5++X3NqshsNr9X2zq6p8GCEV9w5r/0zeowS2BacvrLXwpM9NZD
	 gcC1klm3HX1gv2KJnu91V5pjvUjLpTuIHXAbOhrV2B/BN1pLl4DTxvCwUjtJ4LyOJ0Ubn
	 Voii18BdrhYH2r7qz7YlWlTVZgINBH1FkN3/CUngtsKjIpABAIZcDNADPCOqECO0n6zw9
	 PTzH8Hf34BN0yf4vBjLS5ObvQWZAiPh0L4NJhX6k+tD1eH8TpJPa2FxQK/+RqxoXbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sn6aB+bB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FC6606A331;
	Wed, 16 Dec 2026 17:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sn6aB+bB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69D31F01569;
	Wed, 16 Dec 2026 17:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440457;
	bh=SDIYootBZFljKfs6p0uIgWLZuZZpvKWqXnyuem+0HzE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sn6aB+bBd+jVjsA8NcuOPGl7eGC0qb7+9nh56ErHdZM1HI+9OJ2KzjA5u0dFuoAgc
	 Lc34KVuqcGQ3mBtUsvsdi3mTnMfIK3uQt/836JboJ/a97HbzfTqw21TucxV/9UHU4J
	 O5OK0tu0tW9/4czpZFemsAVwdfqyVXAHLU9LRVVA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	David Collin <davidcollin899@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 075/747] usb: dwc3: host: fix dangling xhci pointer on init failure
Date: Wed, 16 Dec 2026 15:42:25 +0100
Message-ID: <20261216145307.699187438@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 78e391763d72f..1c45399d20b79 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -215,11 +215,15 @@ int dwc3_host_init(struct dwc3 *dwc)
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



