Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435529;
	b=oWOa3zmOFt8KDXT3HcuXvEwggO01lxGH0W04YafvvqlCRBDggXorQ3qr0iNUFfwhRNW0
	 zrXGMsSaBu7Q6usfP1aBLgbzfD2e8IDAReNvp75RVVU+6Ui/qqjvidNagxWexh1q5AsE6
	 PdFQRDW15ftSk0biaAsqbfOHYapp3MD/acdQUCKTvilailNHna1gZPVSnZjn69HXFyA7y
	 tHDlSnsaeMEwx6dEVqNbLHwRwTf28wI6Q9mfai6Zhq3nLl/5enTnIvqtw1HOqzIt9otSl
	 eFEI7Ool31juS0U2gBC2zV8yPv21x8dNNaqoHF3ehfrzUEKO14eFI7wRgcvkPnFYnzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Ku26dvOF0RXnOV7B2ql5hZfxe8sKHsf+eHtNaxq/Mc=;
	b=Zt25f9x1Ye7geVcQI1lLxHxthIjFltbeOycLhSYWh2zoLic47xe4Pc+++g6i3zTpJE+Y
	 S/c3UK+WGDCWG8SExUdwJKoTgA2ZSdoBarnq31KwvlX6DPtk4ZwK4aBdvHoiCDwyFSX7Z
	 4VXcRaOGMBsH8Wjb0aBYwLzNWQujrgEGdnzwZgkgtPI2EsMrGIRd/HTEY4PM1H258yHcm
	 w2yvhkEf7E6GElYve0eXBVZwK7EO/iKeArbUqD4bpZ3dQN3HekbjQqOVBlmVvH6BUOojO
	 cm/JlvKYPzYhLe9mhWEVBeFqhfbXdHswCuWj1yGCCsNSAN8XpuXY1UZZmdqkkRYs6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XXaKcfoM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A76C606A31D;
	Wed, 16 Dec 2026 15:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XXaKcfoM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797741F00936;
	Wed, 16 Dec 2026 15:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435529;
	bh=9Ku26dvOF0RXnOV7B2ql5hZfxe8sKHsf+eHtNaxq/Mc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XXaKcfoME8un9x1z3WEDzR9F02NCLQvNYylmQjeG9iadtwGJ6HWVAKIflndwesLs5
	 nw5zWDKcY8W2q7b8lGuIv96EoZm05CO9HLY9lFBLCYnmXICLThwUF8nSZTmzMVXiM5
	 XrWACpAod1NWG4zsJCvaUiwDMEY1pLFhs9B2mcYk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Cunhao Lu <1579567540@qq.com>
Subject: [PATCH 7.3 0731/1124] usb: core: hcd: Skip PHY rollback on failed autoresume
Date: Wed, 16 Dec 2026 15:47:52 +0100
Message-ID: <20261216145401.092657442@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -2368,7 +2368,9 @@ int hcd_bus_resume(struct usb_device *rh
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


