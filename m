Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441759;
	b=atMEDBwaE9aYIXH+cIGYBQSEZMxT7YSTOC+n+/MxJvcSw949Nrh4MT5PfydkVzaQOfZp
	 TUwpqBaxhvsWSIXDFrh/HZlzDrvPz07IVZ0+yLXHVUJ+rxfPOCmSDEVhnDwW6j8h0jS6c
	 SV+RlqSDjqNAEcZEaf8hsRZkCWUcC3Xt69gEFMlWYo/b+eUvaLUZATHY9NZamBYTRuINe
	 1bQF5mOnh4KUT/SgpNEsoFsnEZ8vGNAmEuNStXi+kuJxW2Nrw+7LsnLvBcK5j0IIwEbYO
	 UElx9h+5z0ss/IyqH1c4du46sOsz0d2FqcqHLu134x6NA3T0XceS5Y9LnpdswABDcUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SUpYG2RmJNtuXl/PJcBEmyVDJdlAxB1pDQQJLr5QVN4=;
	b=5anttst1uNa71AA312YCjjKcy9tJdT22MRZDiMHs6NMWvjSShtn+0Fm35kY5Eo5vymyo
	 J8MBSgxrDCcA89u2dxUu+qIA4wQ60ugny6F1NeqScq5JgVwEBf3qOBEegKIM/Is1Gx1sQ
	 bez3iz+nxd2vAXJzPt8Ai+i8cJpjQc9CWgm62wLMLqSXDiIr1OYniWnllxQ5CpIrcQlwt
	 aGIRuPvuEF9DDL5YGWevznpnuH08uiJeWB/mLwbQzqWFpFahl4pDZefA9cJe096P1ei3s
	 Mi/QtbEFL/4Ulqkg1wWcQovrWQeIvh4tqISDZxEPh64cndkCa7DyS76JLOLq7dbBOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ozkYR48/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45DF606A31D;
	Wed, 16 Dec 2026 17:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ozkYR48/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35C361F00936;
	Wed, 16 Dec 2026 17:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441759;
	bh=SUpYG2RmJNtuXl/PJcBEmyVDJdlAxB1pDQQJLr5QVN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ozkYR48/xWTRuptg84qmnd5WSTegcQevwvrfqGMgeZ5xDtnI+5cEukwBEJJWbZnps
	 3qBBjnLRgB2yKXRhx7Nsw4877Qy1oudsxO4R9vvlP61CCCUuQ0V2sy7/hzZZL9Qdm8
	 /f8mtXHp0hzpoOKAOZ/eLWsZ7A1T/tezJoYwbVlA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>
Subject: [PATCH 6.12 538/747] usb: gadget: tegra-xudc: Unregister VBUS notifier
Date: Wed, 16 Dec 2026 15:50:08 +0100
Message-ID: <20261216145320.336750349@linuxfoundation.org>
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
@@ -3922,6 +3922,12 @@ static void tegra_xudc_remove(struct pla
 
 	pm_runtime_get_sync(xudc->dev);
 
+	for (i = 0; i < xudc->soc->num_phys; i++) {
+		if (xudc->usbphy[i])
+			usb_unregister_notifier(xudc->usbphy[i],
+						&xudc->vbus_nb);
+	}
+
 	cancel_delayed_work_sync(&xudc->plc_reset_work);
 	cancel_work_sync(&xudc->usb_role_sw_work);
 


