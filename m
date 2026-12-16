Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435932;
	b=gkysUdATqQlfpghVaVoUC8bdWy0GgRMz0C3pSxucvOBkVhZ7WCtBUz4rOb3ZM35ebaUe
	 QQiSkJBxNlXiUN+WLqHKVYGAr8OKViqJlFGdkNnWaoVygfmjc8YWka/K96MpeuNqy50nF
	 h1L7jON2IrBfG2D5AP2ZLx+1wAgYqF/3fIPXCqjvAuiAykLG+cjqdyl0CyWNaOPHS7wP4
	 5y5NW3s41A5jiInw4wwvSPSZTMYSpF+xTdB74sUTyE6STS6iymY38VongxTvSbV/q55Zl
	 meCTXE1KbMVEmfNW1zMVe4I5UaB3LzY6Eeq9uuiZHj5dF/MatiYHTLuDH2bjw93wBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wKziey0QqUiMrfxWVjDxmqXlPX7a1h9hwdx3MKYaarE=;
	b=J6Lao9pL0qRCynKDWd3YBpTUcHcXPVIknEB3y4aZZNE82Wo/OPsP4yLVQ4Y10LIzIj9I
	 aoIxIEfqNgWOmITqNdpH8IRtTRqnjZGtSpzRb00JsJJyrT9pUiGQ7SQZQrbFO/mcVlwIu
	 x1/Xi0Yn5INfHIQkwtKM3BYDpiP6jdYksngTObUItpEB5QhYq5MkItvWd1Q9j3EUdc1J5
	 cltvBT1gxBxTBDoTlHJBxJlP4x8Q4iaac/yvLBNdg+/I0jG9qJVJ+4nuarPcdylxW3iJi
	 GdGx5+UfzR7cNHSUyil6768xBgbmJa8Aa+V37z8ZJ4+vsCSmLoCQv2BDHkujYLH0Sjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="D8oUE/q+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E54606A333;
	Wed, 16 Dec 2026 15:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D8oUE/q+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E8D71F01565;
	Wed, 16 Dec 2026 15:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435932;
	bh=wKziey0QqUiMrfxWVjDxmqXlPX7a1h9hwdx3MKYaarE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D8oUE/q+VDJW7uLqpGpe3648b9RWjrt6awPAmGTnHBqZtysamWpU+fpt1OGRTKrnp
	 DZSYx+f0Q4ukhFslRU7TOGUpzzy7GxIuRBtDIyIYcZSgEWJ79DXVWuRtEaaHT9hy87
	 9sG1HhgGfx7WzloVK95xBj6Je9hCyYCcfTME/H/4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0876/1124] Input: pinephone-keyboard - request IRQ before registering input device
Date: Wed, 16 Dec 2026 15:50:17 +0100
Message-ID: <20261216145404.760585215@linuxfoundation.org>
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

commit 90cc2f75cf72b2480e320f2fe5135cf5df4eb3e3 upstream.

ppkb_probe() registers ppkb->input before installing its threaded
interrupt handler with devm_request_threaded_irq().

As soon as input_register_device() exposes the keyboard (including
synchronous open by the console keyboard handler), ppkb_open() enables
matrix scanning.  If a key is held during this window, the controller
asserts its level-triggered interrupt line before the handler is
registered, causing the kernel to disable the unhandled IRQ.  In
addition, devres unwinds in reverse order on unbind, freeing the IRQ
handler before input unregistration invokes ppkb_close() to disable
scanning.

Request the threaded IRQ before calling input_register_device() so the
handler is in place before scanning can be enabled and outlives input
unregistration on teardown.

Fixes: 17406967ec0f ("Input: pinephone-keyboard - add PinePhone keyboard driver")
Closes: https://sashiko.dev/#/bug/linux-f24d8390-cd48-42d7-a3ea-c075b69c127a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261123183200.3900004-10-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/pinephone-keyboard.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/drivers/input/keyboard/pinephone-keyboard.c
+++ b/drivers/input/keyboard/pinephone-keyboard.c
@@ -422,12 +422,6 @@ static int ppkb_probe(struct i2c_client
 		return error;
 	}
 
-	error = input_register_device(ppkb->input);
-	if (error) {
-		dev_err(dev, "Failed to register input: %d\n", error);
-		return error;
-	}
-
 	error = devm_request_threaded_irq(dev, client->irq,
 					  NULL, ppkb_irq_thread,
 					  IRQF_ONESHOT, client->name, client);
@@ -436,6 +430,12 @@ static int ppkb_probe(struct i2c_client
 		return error;
 	}
 
+	error = input_register_device(ppkb->input);
+	if (error) {
+		dev_err(dev, "Failed to register input: %d\n", error);
+		return error;
+	}
+
 	return 0;
 }
 


