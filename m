Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436051;
	b=m6mQ+MksXz8c+kLNY1EU2ASKtMJadnZEcp1Y4OwcY0dQeXBqJObJKZcEmSb8sjNbBS/P
	 I+U+VxfY4i3UkC1Q0DrwQPhvgv+ECq8QoY9jn9qonBSQVA0CqJfOD5RTrmq7kQI0Wsp27
	 IkhWWmXJVLYAUcBkptUnksNeRy8e/PC+LZ6qy3HSQFMH19PWZtCoZrnYPVvLFvoeZWaS2
	 LM7YA5/r/ijxd6HelxdtL0fYtYZX0BM6Lh273axHJNjBaMQcC9yKFac/DrEiKxUDNDRCd
	 RpgZ9f7dTaXl+bzKXUdakClbeFeRbhh5cjkEKcFejcRAWB9hZNdiSkCWDWR2DM8F+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zBHIeydnsQIyA/t761sMUdVAPGGSeL314P9hngyOC3g=;
	b=CFl5KkcynD3Ti6BTmLvuKglKAFvS4XxGGgYLW1pZ2z4I779XN9Pzi6WK4/Mo+obEFV/L
	 TpMQCZtqNwDBtiflUuc5ZZYEbN0y/fpZMiDNUG1j+GlKw7q89G2IhNiInCFXs2O7LTH6x
	 WL0KAf9i8oEAR2LpIxzWFxodo09IMR938wSFgp2oFU4CzzogWo5a/FnlEydj2uW62Q3RA
	 fWMHHU3sRoWrQQ8eRWjcS2o+O2KPhFSccKuA8bWD0roaqaNo245hd+gtwaa6THCZuMqj6
	 PjzzChjY/b4CBB5zIPYpcWTMMs1ZuQuIICYqFJT55kymyt8utViiApLGM2o7ISPO9Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="D0W/VID/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E043606A322;
	Wed, 16 Dec 2026 15:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D0W/VID/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D165D1F01562;
	Wed, 16 Dec 2026 15:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436051;
	bh=zBHIeydnsQIyA/t761sMUdVAPGGSeL314P9hngyOC3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D0W/VID/aCT6SQNGhBMEBqHuWxKPCmG4xwFsPrMrbMirCNCBmt9F7lkHr94tCN98l
	 jpTVTMdXV6h6Zqt0VDiOPW/7x88j9D/8uF6Q+vt4/Vr83m+FVY9/XDejGyUQua7vxi
	 jS25CgabEjC2hCzoG2NBwgOvTgUOlO2/eT1IwxlQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0901/1124] memstick: rtsx_usb_ms: disable poll_card work on removal
Date: Wed, 16 Dec 2026 15:50:42 +0100
Message-ID: <20261216145405.353850646@linuxfoundation.org>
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

commit b3aebfc62ab0efef6c57034ab635dec8b7b30663 upstream.

rtsx_usb_ms_drv_remove() sets host->eject and cancels poll_card, but a
concurrent rtsx_usb_ms_set_param() that already read eject as false
can queue the work after the cancel. Its callers, memstick_check() and
ms_block error recovery, are stopped only by the later
memstick_remove_host(). The delayed work can therefore run after
memstick_free_host() frees the host.

Use disable_delayed_work_sync() to drain the work and reject later
queueing. Probe initializes fresh work on rebind.

Found by a static analysis tool under development.

Fixes: 4676741a3464 ("memstick: rtsx_usb_ms: Fix slab-use-after-free in rtsx_usb_ms_drv_remove")
Cc: stable@vger.kernel.org # v6.10+
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/host/rtsx_usb_ms.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/memstick/host/rtsx_usb_ms.c
+++ b/drivers/memstick/host/rtsx_usb_ms.c
@@ -820,7 +820,7 @@ static void rtsx_usb_ms_drv_remove(struc
 	host->eject = true;
 	msh->removing = true;
 	flush_work(&host->handle_req);
-	cancel_delayed_work_sync(&host->poll_card);
+	disable_delayed_work_sync(&host->poll_card);
 
 	/* Balance possible unbalanced usage count
 	 * e.g. unconditional module removal


