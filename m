Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443666;
	b=ol0DiLAiDrefUMCtzbGeHPaM+HNVm7RBY0Xl/jVxj6Psziql5HiGHijvmlyT9txcbP6U
	 6qdFofYWFBZWy0RE/Xf7HZ0nOGeL8OvX3cufxOp8OB9yFIxSwCqK8L2h5VVCzmrU0aRy1
	 uCwsuMCEdPx+mO+cjM0gl4Ne999BKguuy8XPO1XPSCZKmvdYwIFwCRDCPO3qHXz8/NbHv
	 3YvdIVvBWwtPAkrgjQ8Z4YOejKoEjvsnwefRakAjTqFfno9TLySFWFZFW7qw94dInLyk8
	 +14HRah7JEmxWVPucWBgNDFqx2h7+bk4iP5BHmaWnMfCebYeAyH8K9fIuZf9K67G0TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t5kuwweLhzLjuvFnTLnGl+j2o3iIeqJMsGZr+R60hAg=;
	b=1+fGl8CNAfzQaRh+hy+Msmc4zx90ROiyc1QsuejzbCtGnqODJr2Ed7TS89+S6gdG7241
	 0W0Hj6sS1dU18Rc686RWzb3t2AHV04zDcKZV4CKp3yolON4kR5iI3O1O2F3cqcJ2dgWWL
	 hQIGbnbvJ65nVa+29PQkw1xRasDosuLQdE+FqOmMWbTm30BQJ1SyusDhwegwmgSPYC+k4
	 Z9sSaQpy8xwCeQq7UInIDdgcIyfDNBR0HHisayyZbnPENDC1MUd1Z48HLQeorNRLnJpRu
	 H3nZS10eLWpTIlebeGFx+kZe0uxrPmqU8qoMm3BVs1E72IggXdY7exKTmUdRzXU6dJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YG0rmImN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC6B606A320;
	Wed, 16 Dec 2026 17:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YG0rmImN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E041F00936;
	Wed, 16 Dec 2026 17:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443665;
	bh=t5kuwweLhzLjuvFnTLnGl+j2o3iIeqJMsGZr+R60hAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YG0rmImNChTYsiO+bmg7eXd4Y2IKOIVr5f2H7oxYtZZgiI0HAc/SWc/pd+55iQHNM
	 14kgY3bJ6/7h9t7ce65B8J0iy9FEDWo+Q+XK4QU7LCrvLOMBXabG+M5EFkKwFWffQ0
	 MzisQJZtEFD4bfftYeDUf2/qI4OPut1noL2mwuQg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Cunhao Lu <1579567540@qq.com>
Subject: [PATCH 6.6 467/631] usb: core: hcd: Skip PHY rollback on failed autoresume
Date: Wed, 16 Dec 2026 15:50:43 +0100
Message-ID: <20261216145306.468265108@linuxfoundation.org>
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

From: Cunhao Lu <1579567540@qq.com>

commit 9d8f8d4d28261bd122afa458d5fabd3323b94c79 upstream.

hcd_bus_resume() resumes the root-hub PHYs only for non-automatic PM
events, but its failure path suspends them unconditionally.

A failed autoresume therefore drops PHY power references without a
matching acquisition. If wakeup is disabled for the controller, it can
also drop PHY initialization references. Subsequent cleanup can then
report unbalanced regulator disables.

Guard the failure-path PHY suspend with !PMSG_IS_AUTO(msg), matching
the condition used for PHY resume.

Fixes: 178a0bce05cb ("usb: core: hcd: integrate the PHY wrapper into the HCD core")
Cc: stable@kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>
Link: https://patch.msgid.link/20261106-fix-usb-hcd-autoresume-phy-rollback-v1-1-1ed900ddcd2d@qq.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/hcd.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/usb/core/hcd.c
+++ b/drivers/usb/core/hcd.c
@@ -2360,7 +2360,9 @@ int hcd_bus_resume(struct usb_device *rh
 		}
 	} else {
 		hcd->state = old_state;
-		usb_phy_roothub_suspend(hcd->self.sysdev, hcd->phy_roothub);
+		if (!PMSG_IS_AUTO(msg))
+			usb_phy_roothub_suspend(hcd->self.sysdev,
+						hcd->phy_roothub);
 		dev_dbg(&rhdev->dev, "bus %s fail, err %d\n",
 				"resume", status);
 		if (status != -ESHUTDOWN)


