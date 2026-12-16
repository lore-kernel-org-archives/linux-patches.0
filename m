Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441784;
	b=4c8gxhKr9CXtK15i9n1i8n+8x5ehmKgFRaY70aAaaaa+T4B+29a/YgLfNsXugmmGOxe3
	 ocCeBxsZCbyAKNvCfyzof3pbhaRaqTlH5D+odNmw/F2GbHDvpNSGIpqwBFdIzhb5XRBl7
	 gDPEa1g/HGMn9tHjtFUZn7wBnval9l8DSt+vOWxtD2fY0UtOlVZBxiBuOZmp7LaBG3brH
	 b9nZot7DsCv8SNamCpgY1HcklwjOMx5amKHSY6vxHNFsfosxPqWeuIHDWYw/HVkJWHP6C
	 oCASZ+zIqO+JoSvpJmA4qnYuvb7l/xalKOhrLhm3VsNSGAhx0AuCAEc8EON5Lsh3tJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441784;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5TBnfAjC/u2hZLB/eaQ7vyjZ/7yW3vDM5mDyIIETBWA=;
	b=DtNz/Ei9Cd5uw6RX6J3UZh8GT3j5XMe5CBDtd9Os4bwJmngm8ueFsUU+dQk5QYJwUDWb
	 2Kw/7Hq7lgL8h9lIzWAF1nls9/DMRHviR1MkVOXoXiL9YpU+jwLD3tLib0ofj+IXf3cvO
	 GMgwsVEFuTu4EOYNFvSO9jJelpQQ9T4ytzIwVnkbxuZcvHlnDAkt+H7Vm/sA1duplczYI
	 h5OdNAstumYZFSR7XomOsy6zjs3k4f0UOwFWOcXI6TVpT8lda6t+9TnWEbaU+rln4qvi+
	 6CefMbaqDM81+N1YnMZTq772zBxsW4suSa/FXkdfir8lUEV/MsCwt8oEbE5LYHKNJ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BblKNdtZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE39A606A31D;
	Wed, 16 Dec 2026 17:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BblKNdtZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D28C1F01562;
	Wed, 16 Dec 2026 17:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441784;
	bh=5TBnfAjC/u2hZLB/eaQ7vyjZ/7yW3vDM5mDyIIETBWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BblKNdtZa7Xaj+aHl6W8PwtiMfolnJ4B3yGeqKwpZ94bRdyI5kEn0j4kXB+g/j6d6
	 pROq/6+xbDmUlxpBM4Hv0ry4qaIfjizhEpQopf3OCq+cmQH3u/q40zoegOPxR4eVqT
	 S574Ja7wOeqK2iYUEeYCNLDfnxmr/IR9KamyFLnE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Cunhao Lu <1579567540@qq.com>
Subject: [PATCH 6.12 546/747] usb: core: hcd: Skip PHY rollback on failed autoresume
Date: Wed, 16 Dec 2026 15:50:16 +0100
Message-ID: <20261216145320.522683097@linuxfoundation.org>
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
@@ -2359,7 +2359,9 @@ int hcd_bus_resume(struct usb_device *rh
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


