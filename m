Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445422;
	b=3cgL8lkO0hWs3ePqNdc3n3VZtqF3s0vD6L3wGhXCwnOsrNvV5PwcClIkV4pmfvCZIn58
	 EQ99pBEQ3nQ85Muxdvm0aevWkOUExe9p9626cdd5jtMM82+tnsPD8NL8Sg0xKU2TUoiIZ
	 OB+EyZ/lNvULtiAFHI4uFdTnaub22Zq1g1KBNe/6vqxOdGNZ63mquYmH/Q6JYjqTeJI13
	 MVnyXPVyAD7JcFue706X+713ORMHrB9uvRxer7jnFh8dip1H6YN8Jt0505a0Jl570ewJU
	 ylUwFKk3yQqb7saEgyTvdhyeGzKV2S1cdzX6LCqOPFoNY/2n0ML/oWoYuJpXhi4Izyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P4aZ7lex/XAim5iY+tD94b9ARYGrzNqtQjLBgz+if6Y=;
	b=ipY1xl98jfQcp73jvgnLnyLrhm2Jwy0FidmFG214xG6UT6I5ZN7d5Q7nSYPf5sqKJQG4
	 rV/CQHkjjokjA7e8ogyeF+WS7opHmhvHLMPB+sSHs9g5BKb9ftztwy01o7rxNSpQlYsio
	 S+7+IYEQjhW1eje7Byx17xej6RYrX8sCDxt3pFX3X0qSqblpHCiNDORC1jlWqolFNQ2Th
	 Sc58ciH642LB/toEqmEQJj8n/++PQzOcD64Wai/fu7eulpEsUOKfV19OIDWePvKojbwtH
	 xPGvN6hDVbFy0IIpOIW26U5vz3KeEcOMuBVaLVMdHabzy3ikfIUgy4J81X+JN3fRzcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qtpmfcPt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950A3606A685;
	Wed, 16 Dec 2026 18:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qtpmfcPt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9B31F0156F;
	Wed, 16 Dec 2026 18:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445422;
	bh=P4aZ7lex/XAim5iY+tD94b9ARYGrzNqtQjLBgz+if6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qtpmfcPtIwW6JArK/yMB+jprOVq1Ew/Q1FYCBfZXfj/4FGuR9oqdP6Mm4rqBPheCd
	 D2MuqcjAO4caBvDpWIgYoccxAOGAORlt1kFGV/dFTWAGIGN7/8x194OL1z3hMo+exs
	 thNHNzI1CCq/cx0F8jFjIfpqVi3N0HCWiDpd1osQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Cunhao Lu <1579567540@qq.com>
Subject: [PATCH 6.1 413/540] usb: core: hcd: Skip PHY rollback on failed autoresume
Date: Wed, 16 Dec 2026 15:51:10 +0100
Message-ID: <20261216145257.742454318@linuxfoundation.org>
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
@@ -2385,7 +2385,9 @@ int hcd_bus_resume(struct usb_device *rh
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


