Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439420;
	b=f+pc4mWQSNa2ZjuWDpTviolqYkKZzCWToSElhWw+slHsmx11BONT6ogUL765fD7346B3
	 3L8Ajivx5EudhbPvyub0bxifFlKhtcSBmKaIdZntbyyXhp0MZBRnrNq8AiMXaiBwhshAs
	 vXDVawUv4cS+/cSHMSbxqZp5JnEMYV+3Lw1Q0CJK6Z7oDJTSeXVwj71J2xQ1kMvmGXIbK
	 nMA52j+IB2A435/urjj6Zod7WBczCDl7VORElPQ3X4wdBhyB7dQh9fhGAJf1OPuhhN84i
	 hackUN4qo7gPMe9usankPlkIQhMyA49ureOFHxH8p7bKYlAQimkRo+AgtVRdJ7q40DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g9+cK86/xlua3qJ/25veYopnf7e2r38QyoG+RcGXD9Y=;
	b=KWvg7iKZ/Otsoi+LZIMLgH9Ubj1k228X5xo/+FMFs6kaXMEPzWvitIxKX7kyOX0aNyrT
	 VnEJqZ2r56XCpcg9sCdu6ebNZmoJeKH/KRcy6KSKq4Pk8J129SyIU9OL2xxi6VDtKuhQL
	 7q9Uu0xNi8jxBAwyaApM145KYUMRz0o2sNlQ8RFHruK8q7ez/ScnHXhZHBOxZPI90LmpK
	 RzrdruLxR2OLpeZf2nl43WdhTc5q/FS0hkjHoiZOnC9rW/QJVz5O/A1i3zS9ZASnyeKIf
	 QwErjjBW11b1DyZUxDg8PZFER2f3vgHO7kShE6WTnojCO+fAUYG0jyZAKhJch3aHSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YJ6S4Bka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B07606A320;
	Wed, 16 Dec 2026 16:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YJ6S4Bka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21D4C1F00936;
	Wed, 16 Dec 2026 16:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439420;
	bh=g9+cK86/xlua3qJ/25veYopnf7e2r38QyoG+RcGXD9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YJ6S4BkatDzLtDphbBUrSFjBkYCQEchwjCISWxSE4dIT2ROwVyMZg3ElR6tnltn5w
	 ueO4Pyz1B9imFMOqAmH+aQmTVtYdno8L2lk7jnDX6j/lefupGdW6vEC7rzRzCnedOq
	 2McLWWKOpJ55NaWQG4wC4Sv2Mnt+SMtZz8smLy+0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Kevin Cernekee <cernekee@gmail.com>,
	stable <stable@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH 6.18 692/986] serial: rp2: remove ports on IRQ request failure in probe
Date: Wed, 16 Dec 2026 15:49:11 +0100
Message-ID: <20261216145345.497367456@linuxfoundation.org>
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


