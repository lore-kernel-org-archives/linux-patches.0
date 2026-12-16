Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441762;
	b=RC12wA5zVviD7vW/odEtnEgDZ6EuithUo1lcGg6vXdBjS5CCQJkhDDjZlNGkNLOY6au5
	 0RjqJQOEb2sb+jUJMZCW0WVyEj/qpJ2DzysoojGWuGQwt/wrbuj6PqxjZao10dCSX15WV
	 Yf1agMRf271LvNxEBaLFY/o//HihTXol+9uk0K62NgMV4VMAG/4YC9fjOjJDiQQ3awMAy
	 T1k4OKDJKQP69bVm2r4uHT5oNNr/o23MlrBM+TIZjDINBoWTDAsrqM6RFFeZ4BKpr72fb
	 63hSi94UL8UmNVHN6ZYwYthK69L6EQN38aemJrwc6o4EdKJYgCnOtktOmLm10S4JuYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oi0hcdyP5cbCBFxvkhjASF/D5Dtav9KLCZ0+Yx4kuTY=;
	b=tobGOdPhrYTnx8MzsnaVbJOlt/yLXcSrQKmA7YFi16zdnBw+hfhhV141xREeJ34mdmxO
	 eZKtce/FIuqHalBrTMJUoOsNKW9hUCkXu5wDV+hhSzYbPHbpbccb4AojxxbsEY0U0tDIh
	 X/FP9bJZN0Wmt+X+4O1phTbqLa5xdbAOS3STyzVjgj88PARA0yBdQAz1BPeqP5fjHUaCG
	 Tu5DsDnnt2KnWjTJiEWc8w6YnnB0GMjzNwcICiuZBeuImcijqMRvDXg8Qo3UYXfBQ1Pi0
	 44w+lRXqKqSJBNR0eD8kM4+HTsNBG37J5CX1Ffnj0Q7oaUumPaxDLp1E4EGeJ42gtXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UiupKVq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917C3606A31D;
	Wed, 16 Dec 2026 17:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UiupKVq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2ED81F00936;
	Wed, 16 Dec 2026 17:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441762;
	bh=Oi0hcdyP5cbCBFxvkhjASF/D5Dtav9KLCZ0+Yx4kuTY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UiupKVq35b5KUyCi2BJxR5zAO8PzqyA4SyCstlPPXPhnzvaDMrA651TDNd2835OXg
	 uNBujl8tESbtpxDQPd13OhtC/c8lezTqUkX3AgbZqKkPcORrZC8xvVv/FuYe1tEPIY
	 L7OdMUqg0pCnw9t1rM4de0EGBOIp28ICRUBmJwRc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	stable@kernel.org
Subject: [PATCH 6.12 539/747] usb: gadget: tegra-xudc: Disable reset delayed works
Date: Wed, 16 Dec 2026 15:50:09 +0100
Message-ID: <20261216145320.359933135@linuxfoundation.org>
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
@@ -3928,7 +3928,8 @@ static void tegra_xudc_remove(struct pla
 						&xudc->vbus_nb);
 	}
 
-	cancel_delayed_work_sync(&xudc->plc_reset_work);
+	disable_delayed_work_sync(&xudc->port_reset_war_work);
+	disable_delayed_work_sync(&xudc->plc_reset_work);
 	cancel_work_sync(&xudc->usb_role_sw_work);
 
 	usb_del_gadget_udc(&xudc->gadget);


