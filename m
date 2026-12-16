Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439194;
	b=JuDAs1uVH4eOd8OiLBbpUaoPDMZJ3FkNHMC0GcoFbwRdY4O1bAooeZkr24hfV54w8pzH
	 q3VuE3FeUwXQFGemWY1ZQxeeIy5PdQbG/QkhSMW+sWwO9ELMFn2i2vNTjqb26JDTlsLcF
	 43nv25ppWWgNP4GWvgxJN7DGUy4lEXF5J9wF6/tEA8OQDiOakhCy3Ov2pc+1po3XIZuJl
	 wO1mxbf6cSEzIt381ds+MERxyrHs+kKbfLEnHOJp+S5ax1rNPmvfcJnVuoSpNK2ZVlDw4
	 yNcOEgN0BsSvurCO9FHj9JCsX1I/INiK2IrcYeWAgqHnJ1NnNWn86Y6S6sr/RVF5XqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=em7JTvjWOwMd4NlwA0G7LwWnXyXiUG4qfmJQoruoLl0=;
	b=YaOw/lLDSjHydOogI64N0fZr/pq/ub0XTO6hdS56OaUVbNuEnqitUk9gsAV3bgHzX4CF
	 G/lEsvYw5f4ODED4nfWwf9BweE/TtAilFf5wG+pQ/twTRlu2x785qX0Nu2zZPH1qlnOVO
	 6axFX/NlMbdxc44en8Nf/nSOFMNJCi2lKPu56X5LvY5u3wC1C5JvL1hA0QudpJfB2il2c
	 QCEEvaupzDYQ8fG4goZ9ujqrTPipaOuGk79ZsgTNFa86+KGGO80++cbtV2oj2m+BCQJhf
	 CYo6aEniGuu2tdAjWboujYQOIywcs9fkwtjux4wgU4XE+mMu9vgPSDcL+aKJKhOrrdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CkU/T3rd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C29606A31D;
	Wed, 16 Dec 2026 16:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CkU/T3rd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53D7E1F00936;
	Wed, 16 Dec 2026 16:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439193;
	bh=em7JTvjWOwMd4NlwA0G7LwWnXyXiUG4qfmJQoruoLl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CkU/T3rdz94cTKIuEV8MkZxtl/CVX+sUQTMXw15BwaC5c+x1hIlT79DjjWk1fN+PO
	 vFOGpLyryCELfaOdApN2BdM5pni8W616bLvpJHILmjWSX3cS22XoNwlX6vEI3OZ+te
	 d2IZGH3NTUdSa+AgCKrGT8Um6jYACM9LEfPd73/c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	stable@kernel.org
Subject: [PATCH 6.18 611/986] usb: gadget: tegra-xudc: Disable reset delayed works
Date: Wed, 16 Dec 2026 15:47:50 +0100
Message-ID: <20261216145343.547886337@linuxfoundation.org>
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

commit e2fe662f2f10f1f46a1b00611b73411760609ed4 upstream.

The devm port-status IRQ stays registered through remove() and can
queue port_reset_war_work and plc_reset_work after
cancel_delayed_work_sync() returns.  remove() never stops the first.

disable_delayed_work_sync() drains both and rejects a later queue.
usb_role_sw_work stays on cancel_work_sync().  The PHY notifier is its
producer and is unregistered before this cancel.

This issue was identified during our ongoing static-analysis research
while reviewing kernel code.

Fixes: 49db427232fe ("usb: gadget: Add UDC driver for tegra XUSB device mode controller")
Cc: stable@kernel.org # 6.10+
Assisted-by: LLM
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Link: https://patch.msgid.link/20260921230849.502492-3-mhun512@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/tegra-xudc.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -3932,7 +3932,8 @@ static void tegra_xudc_remove(struct pla
 						&xudc->vbus_nb);
 	}
 
-	cancel_delayed_work_sync(&xudc->plc_reset_work);
+	disable_delayed_work_sync(&xudc->port_reset_war_work);
+	disable_delayed_work_sync(&xudc->plc_reset_work);
 	cancel_work_sync(&xudc->usb_role_sw_work);
 
 	usb_del_gadget_udc(&xudc->gadget);


