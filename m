Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439191;
	b=2P3ImUTb2Rk2o+T9BkpNNLAIoryIYhATHv6WNdXDjGWugbSfPYlrjtD1Sgv9aehfV3N6
	 EyhAxjcRpEYYMjNk3pn1gggvud/NJhQkUH1+8pcv+w+z6y8fFAAPOMHy9xg57iDBTfPdM
	 ONd2B9QeGHBdpgskrW4iNCu2B7BuxYu2NcTrYbWXSoVJ43ykAInYiIjG6YnWd53lPG6I9
	 IoXkdTrNMwzq/U/HGIFzDG/hA06PzUmWPZKuOKR9eYY0x0X8mWHi5x5ZsVnoMYsC8bOsY
	 J5TMjNmwQpWp2sTQ/Ds7Yi9KQciP6W4CZrKsxD3V1w0lWaMVFPjjvoOKseFvJg2KNlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439191;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S0xL7LcZKlln1kAqO1xL+b0MLuzlOjaBw9F+MFYPYmw=;
	b=tyhA0t14yUhzpERrFicNlrhoK/LvqpSQLNU2OtZ7KL+00J8eH39ZCjQyHzAqvWYh9AkI
	 X1BPCe9xzBK7rdJPtwzIJqV63XeqFu9fPNqQsOhYwl+tUxXe6Du6CAq41IJkpJzrGwBpn
	 jxgBE7A2Lv7ZRoycMsyk5eXiuTF+AmHvXc7X/cUYI6rZBHPcBMMhfqGffY8d8RG2oJdM5
	 4+aX8iMf6StHlbWX3GQcYFQJ7Xu1nMFQDdiZGvicIQVWLbgl+p/DbRPfTJiur4zOMja4v
	 AnZIYY8SunEixVT/42QExsYadVWBmY9M6aqNPI4saYzvbYDNpRendgRvSy/eCEbqnbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9ASwrW3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746DD606A31D;
	Wed, 16 Dec 2026 16:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9ASwrW3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81CD51F00936;
	Wed, 16 Dec 2026 16:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439191;
	bh=S0xL7LcZKlln1kAqO1xL+b0MLuzlOjaBw9F+MFYPYmw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9ASwrW3SHsLWgy2ryloDntvTR+GxqLSs7jm2bUzZI3vELXSMpR7h9bTOtPQ1hLuI
	 AnqLaBjbUTEZbyOMTzENpgkEHjcLPaPajYMsPzKCaFJ0o0Hq/K3m4qrqFvPvTHy/rX
	 hoP8sGvEiYhtIxW/uOG1rEDvW+OfFPpYcyhFB9JA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>
Subject: [PATCH 6.18 610/986] usb: gadget: tegra-xudc: Unregister VBUS notifier
Date: Wed, 16 Dec 2026 15:47:49 +0100
Message-ID: <20261216145343.524424797@linuxfoundation.org>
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
 


