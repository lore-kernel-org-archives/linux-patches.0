Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435895;
	b=v0V8+AQeRAxG0Af6cGwsTfNKZJhMJ//LcxhwNesDKBEM42HV0fx5DiLNkxG+zQdzUkdS
	 WQyRhiGe9kcb5kSwFU75fOqhpPmVqLHj0XKCureTbDRzJ9VQnhFw/T1mSsuS7ITGKWYhb
	 Ax7GDkNw6C0l/LI5cCxjJZpngWR9BlGINQv/FUwdBPdMsD35F0cxmdftJt9edGLPBmOaF
	 8121faN/tYPtjnDEyQzvwXD7pw+gwz4l9aFXvVu5uPlPZYDnjd7MGv3ddcq/aWHUYON4j
	 XFyquDVW1WgYyK0tg4sr9d2mxG6vv9O9Aznog9uJLGTHCqpHRFdIu3G73rPEkVrtcEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aSJbpM97zHG7rXczGAaZwWAP0aMj2P05zFFuVI46leM=;
	b=xt+5UAiv03BbrBEsGSNSX7MCwjPLKG5O45+RuPq64ctsEy+rtnrOsZDK8LZrx3u9VhAH
	 eXkCkbxcxofQEkpXKCX5LknOSSusrdW7J9U3egM9dVv6TRqLUiK9XfKPEOJctIY4Zo7RY
	 AP1r6mgNQ01NoulfJu3EdSABUZYL8Z90FlZr957l2kVeWdSEYxw3xlxUaVpt2C44ho2M3
	 BATpzwSRmL/0cqbkQAg5EEZNsUxq/KmSVTIzYsMRCexOpdGiOp1yNM8iVW1NmdIZvBgWx
	 iBcs3QPt7JjYdFF2Ub4Lnz/Lkr66ukaVsETAT7+9PDtJ49MV61qSxmaYJ6G+Ap5e4ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XRFjAqaD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61AD606A31D;
	Wed, 16 Dec 2026 15:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XRFjAqaD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E6251F01568;
	Wed, 16 Dec 2026 15:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435895;
	bh=aSJbpM97zHG7rXczGAaZwWAP0aMj2P05zFFuVI46leM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XRFjAqaDLhf5Z13RZUjXsW+FF9h+WSMX1z1tk0CaKHNpE7XW0z0HuKmsLTMfTYj1P
	 gUUCI54VucwHUEsjRIkIipx7LOAGC8RdfzFlnSMcWD0d5YIGpvaL9MjcwnFOhmN7re
	 fpp7Vbeb9IltpQ4MFRaR0UyD/gScgu8jz9gYNxuQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Kevin Cernekee <cernekee@gmail.com>,
	stable <stable@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH 7.3 0824/1124] serial: rp2: remove ports on IRQ request failure in probe
Date: Wed, 16 Dec 2026 15:49:25 +0100
Message-ID: <20261216145403.469895471@linuxfoundation.org>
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

From: Jiri Slaby (SUSE) <jirislaby@kernel.org>

commit dd590dea30fb33bf016ad1302e56cccce515f946 upstream.

Since commit 016002848c82 ("serial: rp2: use 'request_firmware' instead
of 'request_firmware_nowait'"), rp2_probe() loads the firmware and
registers all the UART ports (via rp2_load_firmware()) before requesting
the IRQ. But if devm_request_irq() fails, probe just returns the error
and leaves the ports registered with the serial core.

rp2_remove() is not called for a failed probe, so the ports stay
registered, pointing to a card whose devm-managed memory (card->ports
included) and iomaps are freed. Any later access to the tty devices
then results in a use-after-free.

Call rp2_remove_ports() when the IRQ request fails.

Fixes: 016002848c82 ("serial: rp2: use 'request_firmware' instead of 'request_firmware_nowait'")
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: Kevin Cernekee <cernekee@gmail.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20261125084059.84951-1-jirislaby@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/rp2.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/tty/serial/rp2.c
+++ b/drivers/tty/serial/rp2.c
@@ -756,9 +756,9 @@ static int rp2_probe(struct pci_dev *pde
 	rc = devm_request_irq(&pdev->dev, pdev->irq, rp2_uart_interrupt,
 			      IRQF_SHARED, DRV_NAME, card);
 	if (rc)
-		return rc;
+		rp2_remove_ports(card);
 
-	return 0;
+	return rc;
 }
 
 static void rp2_remove(struct pci_dev *pdev)


