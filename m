Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443646;
	b=KQjhsK6QBncGzgHrfKLFaIBlwvmkSVI3i/R9yXsAvVF8248tj3Fakbaf6/ztrxN8JYPY
	 pE2UKHftR949T8EGoOpIQN7qn5NCqUIyh6hfQ+Pui2wRAdmWFVRGugwGM/HfBNvzJPbJS
	 BANGFK0M2x/B9CXqgKpUERIFRNHe9BpFIlnOWcA3gF1mq38bdIDxlNB/cLpVGyfok7Izv
	 Bj2DnPw8sIs+SOiUeTTdXbv6C6iL0d1+wyMipN42qRSJXS7X1SygfVc6gvrhR1kjhsfh6
	 8mizkCBhVm5w/s6YPc1yPPY7zmJWyE6nhvEXaYgDsP9pUjxCY0StyYK2TWolgaRwhWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443646;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u4pBO98E08MNgiRRr/i4y/iiDolZePHv7kqtqoIGSPQ=;
	b=t0dGopkasDQdmZLPnAzRoPe6tRIHPW2YE9iYWKmgEPuEFJbTpLKuNS6sBJDh3vntRT3E
	 j8o0QXRS3kBe4cEB2opw2xOXbIQNdXdhY12oVHfQvOwNKzzGtCro69csqntLJCp435cMp
	 ISCMTAZg9JzB2Y6yzVFJGMat3jtFlukVU6r97D4HyGdmJxns0MfSyi4e0vxT2BbqKFaAG
	 LbW5JMstHtMQHQiRs6xvuUytY3/6ocBqj0k3C22V0il2XYH/MRbJheiXHPEINbyOFONk5
	 wY6S74+N3kefmLSmZhoELQ+Hm0pufQfoWJQU/QKN0xL288tUNTP3H9/Bc2Nt8ZUCtlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gFZ2v7Pq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7816B606A320;
	Wed, 16 Dec 2026 17:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gFZ2v7Pq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAE0D1F01565;
	Wed, 16 Dec 2026 17:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443646;
	bh=u4pBO98E08MNgiRRr/i4y/iiDolZePHv7kqtqoIGSPQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gFZ2v7Pq2kx7O8x4qVogh8BTepGsEZVB2n4BQRZ5jw6pZhFNqUXntoSxh8wle1zMy
	 N8stHN3VihNHEjbPZIbxFTRd+apYEThkxQgFMLobLv8++ECRuvQ/K185ip0hgTXTBu
	 HufGK7K0FWUBgbTgC0IfH+dUoCmhlD3jbxR+vp4c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>
Subject: [PATCH 6.6 461/631] usb: gadget: tegra-xudc: Unregister VBUS notifier
Date: Wed, 16 Dec 2026 15:50:37 +0100
Message-ID: <20261216145306.309828053@linuxfoundation.org>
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
 


