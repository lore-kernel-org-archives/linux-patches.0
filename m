Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439216;
	b=TbfojnWycPmXvNMmBcePpStn66X/6KmT5xQSL3LRtz893yAxBwyGc0sOS1qZS/rHALoc
	 WWHej/o7zwX6s9XF4Q7HP9e49+jnuiak9PBcBMFvkZyMV69bI8N4BcgzEL5VsW4tA2DxT
	 JAcRuQRg1WcZBfpHBaXx1Wp8bjHJiHRUo2LvRRX2uSPwVhGYBpBWCZTqp51JDKpBc56W3
	 0Di6hR8ahuhXOdy6WQ5DxE4jiUaH5BNbriYhFo8Qjuqa3nsH+T0GkvcZmECfE0peiAf3S
	 /0I7vri3WwRXnTDzv74+nyOtY88TgxP8Fmjv29qzKE29VUxXUMR6ZeqooqT68FKTBVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+6v722GrlzmDU+fxw+/NJep7aoVWgM6FsmfqI7GvB2g=;
	b=oUJgPI8ODfXwkuQOegpS0i7VevIGwiumtz1kTcmnMemz4yJJIzZe97vvD2iUxcsLKv79
	 E7v9BRfAJABTzCIpP7Rpm3B+VLh/3s/jwGEx09RpOEiYfExmD/uRAuXci8WGIfzl3PsRy
	 Oz73z5DYnqOmV76yXMEMlNsU5XCk9OzM4m+yYACIZUN547uFaMZzrJyCcDAlJKEgEwHIC
	 FXv5Q9fU6AkCL5pq6a6nsbRhDrqOH/2qTbpOQucE17cojccSeC7i4U66+WYakfoxpAiYo
	 Qb+e1bSZ4rRkQ+v7Ej5mTrH8mgo3j21vQ83E+nHw8NVlay0Zax7w8C8sjAP3FIDDZ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPZKDOd7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C01606A321;
	Wed, 16 Dec 2026 16:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MPZKDOd7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AFB71F00936;
	Wed, 16 Dec 2026 16:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439216;
	bh=+6v722GrlzmDU+fxw+/NJep7aoVWgM6FsmfqI7GvB2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPZKDOd7/oCEG6ctVcj3Nbif401ZaSs5LSfhml+VSeOQXGt7Ygke87LlMv26gzWcs
	 EXzuNsjhWvO2m3UgHvmKD2kQH2JnIzyuFS+UdpeIggwBZt7hXSQWyIEttEBt0dCZ29
	 H+20TU5oQuynU/j8QvnckDss7TAJHYo0MhF07Ojo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Cunhao Lu <1579567540@qq.com>
Subject: [PATCH 6.18 618/986] usb: core: hcd: Skip PHY rollback on failed autoresume
Date: Wed, 16 Dec 2026 15:47:57 +0100
Message-ID: <20261216145343.718184364@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -2372,7 +2372,9 @@ int hcd_bus_resume(struct usb_device *rh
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


