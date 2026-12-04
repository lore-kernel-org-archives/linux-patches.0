Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386609;
	b=3hZWvWo3VAaT1TonbMYHU9KOrFhOc6ck962BCGR2jYyfKdhBkTa/pLtUfC8TPtnzsnC2
	 87bHMfWBCraRarsm3zVxSr2JNQNfwMMNWBvUO4uh+v4581TDYjQa1DNPPCby32fXcjCs2
	 BsCz7maWAMiH7C0lyVoq83vlCM2eM4brv9KY8Y+5Xtkvnp+7IzhMhQ+A6iFZt1c9U3rPX
	 2DOyCMEvLZWFPyPjVIQdL/7g3ABZUi2je6QKseSzmweHRv1pOzXUe/6feUYaS11KLHl8R
	 2wDxduMdYxHwdXPBXFe7YBRuQkFg8nE7/KYEu66GY+tNfJtNanTdbUhSyS56SKZ4fBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PeWSxFyii6emwGv1txML2Mid6KoLfxpa7dGcpod3fc4=;
	b=qs18q4Aa8C3Vn2IE0bbjw4HyXnRrrUllEzPkWgik1MeQs92brb4xBdJrXES5zpWxz6Ba
	 3EMN+GmG4sUMe9bMISyvTDMaAjx5NiN+CunDtW7ri067l4CXpSqXMDQzVc3DZmUqzufAs
	 3A8sDyNHknbTnxVUlnP+6+eu0ARe6KR+x5UOs5aPu1kzcEC1HNJSWRt+Zwucta+ikfjnI
	 3dKcmyNqVBTt8fYV6EbVd+O9achoSwJKRz3uo/ZCu889l2efe878ZllZ5hHyYQADzFcl7
	 WpivRXbHESS5wj+s6mwZSWN492srt3xGL8GmnXa/Y5kmVw2q1z+M3uASsmSDxOLGuww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LOwAQsQz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9EF606A32D;
	Fri,  4 Dec 2026 12:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LOwAQsQz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807B31F000C2;
	Fri,  4 Dec 2026 12:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386608;
	bh=PeWSxFyii6emwGv1txML2Mid6KoLfxpa7dGcpod3fc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LOwAQsQzsBJSlP7ezhlMBJk/FGB2Y7+AHySrPieTyxqEhvY8UqzFwJy9jhGVdU1FK
	 N0gpLhgya33qul1hr1uk/1kDLEwJ8Hq+yNi/ZkTYb6rz4+q1LbHCmVZtzc5OeNqLe3
	 THx5Kf7WUc4feyzx1NK6Dd9cQNmzunHGKjJYAhCY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexandre Becholey <alex@becholey.ch>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 1037/1167] gpio: ljca: Validate the pin index of interrupt events
Date: Fri,  4 Dec 2026 19:07:44 +0900
Message-ID: <20261204100729.212880931@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Alexandre Becholey <alex@becholey.ch>

commit e6e2181c6920ff59ded349a100f80cf85d074601 upstream.

ljca_gpio_event_cb() takes the pin index of every item in a GPIO
interrupt event from the device and passes it to set_bit() on the
reenable_irqs bitmap, which is only LJCA_MAX_GPIO_NUM (64) bits long.
The index is a u8, so a malfunctioning or malicious device can set
bits past the end of the bitmap, in the members that follow it in
struct ljca_gpio_dev: the output_enabled bitmap, the connect_mode
pointer and the irq_lock mutex. connect_mode is later dereferenced and
written to by ljca_gpio_set_config() and ljca_irq_set_type(), so the
device can flip bits of a kernel pointer that is then used for a write.

Until commit 4c4e6ea4a120 ("gpio: ljca: Fix duplicated IRQ mapping")
an index without an IRQ mapping made irq_find_mapping() fail and the
handler returned before set_bit(). Since that change nothing checks
the index.

A device bound to usb-ljca can trigger this by sending one GPIO
interrupt event, once the gpiochip is registered, with an index that
sets a bit of connect_mode which is still clear in a kernel pointer:
175 (bit 47) on arm64, 174 (bit 46) on x86_64. The next GPIO line
request then faults in ljca_gpio_set_config(). With dummy_hcd and
KASAN, on arm64 (torvalds/master 067c5c24cef2):

 Unable to handle kernel paging request at virtual address ffff7000023dfd30
 pc : ljca_gpio_set_config (drivers/gpio/gpio-ljca.c:212)

and on x86_64 (torvalds/master 7e1392a42ea2, nokaslr):

 BUG: unable to handle page fault for address: ffffc8800f5452b8
 RIP: 0010:ljca_gpio_set_config (drivers/gpio/gpio-ljca.c:212)

Ignore event items whose pin index is not below the number of GPIOs of
the chip. That number never exceeds LJCA_MAX_GPIO_NUM, because
usb-ljca rejects larger values at enumeration, so set_bit() stays
inside the bitmap. Valid items in the same event are still handled.

The bug was found by AI agents (Claude Mythos and Claude Opus models). The
analysis and the patch were reviewed by a human, who also reproduced the
bug on x86_64 and aarch64 with current master.

Fixes: 4c4e6ea4a120 ("gpio: ljca: Fix duplicated IRQ mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Becholey <alex@becholey.ch>
Link: https://patch.msgid.link/20261113144432.1354180-1-alex@becholey.ch
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-ljca.c |   11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

--- a/drivers/gpio/gpio-ljca.c
+++ b/drivers/gpio/gpio-ljca.c
@@ -287,9 +287,14 @@ static void ljca_gpio_event_cb(void *con
 		return;
 
 	for (i = 0; i < packet->num; i++) {
-		generic_handle_domain_irq(ljca_gpio->gc.irq.domain,
-					packet->item[i].index);
-		set_bit(packet->item[i].index, ljca_gpio->reenable_irqs);
+		u8 index = packet->item[i].index;
+
+		/* The pin index comes from the device, do not trust it */
+		if (index >= ljca_gpio->gc.ngpio)
+			continue;
+
+		generic_handle_domain_irq(ljca_gpio->gc.irq.domain, index);
+		set_bit(index, ljca_gpio->reenable_irqs);
 	}
 
 	schedule_work(&ljca_gpio->work);


