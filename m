Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435504;
	b=oEgrXVDLccmYfRoqHnQK6eQCqwZs/6JmVCPQng3TZHGYZhVGFY3cl6Ud13OxMsAuFJEV
	 1lvqa7boSP15WGv1dPiyM3g05+kMZXdh0lhG7peqdETYZapGyD2pcB7JNTjRXhsLZGsH8
	 P916MTxmfmvO6nNQWJqWtSZPxD0mvVESf3KFeq7QfOf89n1Cn0BLRD08knSZGQYO4bhpT
	 m6gNnrSvKJaU/4/PAO0Hy6//00aEz9JvTT/Ba5L4BxJiDo6VNXBho9sFicfBEditCDQgA
	 Ra0L+//FW6WJq0PM+OxWn86CFZVfYotdM9bny5XQDrFoK6zKdzetkk3T9bD4sPdctEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YWwStqn/SaDuQwj8ZkoU83FZ7eYO1Pzez1vdHsFehmU=;
	b=ufV2wY+Tcq+GLWqfBj5sA1CwWaDo3pH903w5bncriPG8bXEt4Cwtb25r/E451bdnXQZU
	 AnfNnouzyS4CvTkzxFervB7RB2laZLSGIZHgquX26xYKhiHEl+dDDftqz1ZBdNt41bTt8
	 CFv1bdj3kWNtVbgPz2iDn/rW0xCO9M4iHF61rKtlKWzxiggulZiZmSMzWOUrCkuADLGFE
	 HhNNbqRCAgzdbjW4kkSuk88Sh7NE446pWknmDJj9SAsweRilR5nKx/4eFcksHd+It6Zl3
	 7VnsGQQiFnCebV8EGp5n/jR8Yk4PplbCRRQpc4hZYIUGnUWq2m0R3K9NI+DvQBazg0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wz3PhYFb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4576D606A31D;
	Wed, 16 Dec 2026 15:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wz3PhYFb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E3521F01562;
	Wed, 16 Dec 2026 15:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435504;
	bh=YWwStqn/SaDuQwj8ZkoU83FZ7eYO1Pzez1vdHsFehmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wz3PhYFbdxqDlgTC9cPrwymYo6rnkgRymPJ/vrYE0tHOrWpU32yG6JxGJMtDBznmT
	 wEoiRbhf+vzrKC7X41cs7EzOFxf1DO4NCXtqpfMHNpOlQoeRMAtUCOFSqf4VZM5Fd/
	 VlUHlyl6q2AyEfaFDbgM2ayqy9OYvCNHv2s8lSMo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>
Subject: [PATCH 7.3 0723/1124] usb: gadget: tegra-xudc: Unregister VBUS notifier
Date: Wed, 16 Dec 2026 15:47:44 +0100
Message-ID: <20261216145400.892893329@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

commit 21fcab32394fed89c89e2a2a80e81b6af315b7c1 upstream.

tegra_xudc_vbus_notify() queues usb_role_sw_work.  The notifier is
registered with usb_register_notifier(), while devm_usb_get_phy_by_node()
is passed NULL, so devres never unregisters it.  vbus_nb lives in the
devm allocation, so a later PHY event calls it after xudc is freed.

Unregister the notifier before cancel_work_sync().  That waits for
in-flight callbacks, and the existing cancel drains the last work.

This issue was identified during our ongoing static-analysis research
while reviewing kernel code.

Fixes: 2582d629c9e0 ("usb: gadget: xudc: Refactor update data role work")
Cc: stable@kernel.org
Assisted-by: LLM
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Link: https://patch.msgid.link/20260921230849.502492-2-mhun512@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/tegra-xudc.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -3926,6 +3926,12 @@ static void tegra_xudc_remove(struct pla
 
 	pm_runtime_get_sync(xudc->dev);
 
+	for (i = 0; i < xudc->soc->num_phys; i++) {
+		if (xudc->usbphy[i])
+			usb_unregister_notifier(xudc->usbphy[i],
+						&xudc->vbus_nb);
+	}
+
 	cancel_delayed_work_sync(&xudc->plc_reset_work);
 	cancel_work_sync(&xudc->usb_role_sw_work);
 


