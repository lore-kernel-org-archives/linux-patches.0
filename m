Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435962;
	b=W7qd+qjmYQS4bQjTMjsZqPjTC/b/4bY9CR9NlyZYWnV98R24vrM+CrecgSoa3g/40wRi
	 fK2nGFNdozqJVtf1MKXYVTFoMrvD9fxJqe6RFqUP9A8AKOQ6pOoMcBaNZYRc7myBhGXRi
	 sjgldgGcWsu1SHrflUN8TbG0UEEC0A8WMcCwXyEo/qUEuo/bSM10PFGL6Y2r3drqoQq4M
	 yGZk2RN6OvmXm+Mz1ZZOMUkeN2P0oi5+W2TjNN95JQOQj5z6MySELlkPFLHO5huvhmXFx
	 SOHk9AdKExheZ98Qyai9L328jscWeXc9QUXS2RyMz0mfkTA1RYbJn0l/WG325TGFtDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435962;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MfAWRzjyI9OuC4+pNSGuZT2Y5jpYXfUn09xT2zwSrns=;
	b=BapKoQcpapyuv3XB5i+RmivhwJOcQ3NM4Es8ju0mO/cYf2GmzfFMyzmz+NLMAdjmYz3x
	 nFs8RPLma4AwOhp4gdU9kcl+fgFoDFOcGXqNTfFsjtjR4tu/ALsgMkf039AzxR8e1jZV+
	 +XAhHwU+ZOdgs0mlvUe08c+newqo6dNO2IC5P0M5ppYjhXC7UaEMymlNI1N/CJ9A0SnrS
	 3Teck3E1ihJ7uVB9P/4yXv5AT7E6siHbr+hNqSlYlKbOYWki95RzR9qPFra7HIyxZfuvL
	 CsZZLNhcRBL1s86GfURBO7rAItW65QMaFKNF02VEEh9gCJ17yLZQBb67yeNiNE/JnsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujODPkkz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3F0606A320;
	Wed, 16 Dec 2026 15:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujODPkkz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF0AD1F00936;
	Wed, 16 Dec 2026 15:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435962;
	bh=MfAWRzjyI9OuC4+pNSGuZT2Y5jpYXfUn09xT2zwSrns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ujODPkkz+a/HM1BUE7gymv2Z2g2KPdc4HlopjV45LpJWJYYvPMtJAlvv3ahZJ46n9
	 WxQVUGSu3EwCBxisC0ilYleCiieAPdMMpHoQnwIHLsnMxzF2ZN/tx5JHamLNpieXdt
	 eABzOd932A9UFtEsluM0Hu2zb23dkEovhxFFeSWc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0886/1124] Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing
Date: Wed, 16 Dec 2026 15:50:27 +0100
Message-ID: <20261216145404.994556412@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 19ac3e9cc71193de1036320cb2f6daaeb2feb905 upstream.

When XenStore disables either the pointer or keyboard device,
xenkbd_probe() leaves info->ptr or info->kbd as NULL.
xenkbd_handle_key_event() dereferences info->ptr->keybit and
info->kbd->keybit before checking whether those pointers are valid,
causing a NULL pointer dereference in interrupt context on key events.

Check info->ptr and info->kbd before testing their keybit masks and
remove the unreachable NULL check below.

Fixes: 3ef8a2eeb6dc ("Input: xen-kbdfront - allow better run-time configuration")
Closes: https://sashiko.dev/#/bug/linux-9e0f9c2c-45ab-4045-80b4-47629154e917
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261127201050.3532488-7-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/misc/xen-kbdfront.c |    7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

--- a/drivers/input/misc/xen-kbdfront.c
+++ b/drivers/input/misc/xen-kbdfront.c
@@ -98,9 +98,9 @@ static void xenkbd_handle_key_event(stru
 		return;
 	}
 
-	if (test_bit(keycode, info->ptr->keybit)) {
+	if (info->ptr && test_bit(keycode, info->ptr->keybit)) {
 		dev = info->ptr;
-	} else if (test_bit(keycode, info->kbd->keybit)) {
+	} else if (info->kbd && test_bit(keycode, info->kbd->keybit)) {
 		dev = info->kbd;
 		if (value && test_bit(keycode, info->kbd->key))
 			value = 2; /* Mark as autorepeat */
@@ -109,9 +109,6 @@ static void xenkbd_handle_key_event(stru
 		return;
 	}
 
-	if (unlikely(!dev))
-		return;
-
 	input_event(dev, EV_KEY, keycode, value);
 	input_sync(dev);
 }


