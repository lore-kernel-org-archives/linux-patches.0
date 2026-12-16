Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435506;
	b=bFg2mL3qnkvJuljNRXcsLjK38x6y7GlIXgpZRsQCWTbHIgfqopvggAW8J0ZoyKv73Mai
	 5mXIbrJFpsH7hBUTPObvhJIUy96Bp+FEHhhD2ODp1fLKKfEZAqi1oIODzbHN3wyJSfmBN
	 YXWMryStg9etBM5X9SneyQNMput72LAElzmUanpWjaGhoKJij2fyoBXrKDjr688HEgf02
	 QsITkJMNSz9S9unRUSnAaQBJLrQcslhZ7cTsW19DLY8AY+DCi/hnZjPN86YaWTs0TU5GB
	 5F0RLfHtHtE79RvlOyj3RGYR9l/BeXdS8wOp6mn18CpksDcCdOMbM+82l6xxxZ5TGsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+8ZDhI3u/g2PAENeuuZ3hSU22lwhKuYKeYtlJcxpZCo=;
	b=im1AiQb4zT2Potg3uoTwTW+ZYz8i/p/tdo/fwFOnBIyZZLj3XSCKiMeEVpwDb9L/Edzx
	 m05R2vwdxkrB0J09IttPfyOmKWDHlKzk9Kgof+pCbT/Wooqvg9ny9AD2kDG6Vr/bjAglg
	 ZVgwcHgOexaofE4GEIpUwxjXXIaUQBqEKjuONkN7Ikvxgex72snSimJRdvbxa90LFvteE
	 31HMyhHBnovjQBC8/22TKvZ9jB8LlmJgRAvKJSbGcXJ3rs+8+kA8I9m1tPf4a94TD/Rsx
	 XQTvjjuM8XIpkwYRdE867BoIztmmLAIeT4mTNyp+kDVnobm4jsuKsEV4wWYeXdzL0Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="v+/8v24I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53C0606A329;
	Wed, 16 Dec 2026 15:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v+/8v24I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 363941F00936;
	Wed, 16 Dec 2026 15:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435506;
	bh=+8ZDhI3u/g2PAENeuuZ3hSU22lwhKuYKeYtlJcxpZCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v+/8v24I5QD/N2Fjt1PJCzSgeNEjyVH91RsUKDnl2Xo2EGgJMvNPDIRyEHX9lPJzt
	 bZhOMI0SU8wfxXmwgZsw/JxenTflhowZzUO6VvEr0L813Bar8x2wMqXbMQ1soeEKER
	 RqyMeiXSAuI6uVqUE5hc2kYDPewn1/GMVuCRyKBs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	stable@kernel.org
Subject: [PATCH 7.3 0724/1124] usb: gadget: tegra-xudc: Disable reset delayed works
Date: Wed, 16 Dec 2026 15:47:45 +0100
Message-ID: <20261216145400.918356322@linuxfoundation.org>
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


