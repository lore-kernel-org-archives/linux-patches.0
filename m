Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441951;
	b=K4i42rN7FrMesnPklbW0VdRA7omXRurmYQhn+5y0Twtvmb7sWBbs5mzBP/j8mJpcNd1x
	 Vi0FYGuPDGC2IEOjAIOLLy84iubS4/kxGjrJcuk3JAgg5Pzq5hjKvTTq1g035Jco+2BS4
	 /yTk6uk2Ocz8OGoAKPHJnrWIfXXsPWhapucEEEF8tQqXJ+WS5zPxGjZuA/ScPQuDJEdxe
	 vqk2gcMIsTbLk+qKDXNiVFgQu/TjIZKmo1Z+PIuF44FiJxiHKGRE2YR+dRbIVE2YmH4qT
	 auAbYi6Z6MTY3o3SkmrG2/Rn7DlXmFGveQPsAxHjmxh9Z/GzFRXJKnEU/oL6EUafVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dW2Z2IZGqtsnCOvWpViiZAH+9oKpY7b4nPegX/mP7kE=;
	b=sdZHrJ6DvPa1v/QaomNXOFbcv/Yvt8JUKREo0zLpVomCWmyFnMVosqZrSxcRXCpnDm0r
	 bQ/Xy77iuZLJcuXxd9ksKeW1zgpxb2Alpr0a9w1NxjWmfVMWTEz1MApcQvYA+2RC5o704
	 PLLHZGcQzL1jDVMShs7qZ9G4J+dPuomflRHvAb2xFs6IfQCWfyD79i0Ln3YjV70c0QrVM
	 H13RQmkS5m77vzkQkZ0zo3eWhysyef5lrGshKXM+fxvwciGPrTi7PhaLowhhkjv6LH5aD
	 ZDYoxS03iI/xPosiZnkpXUJyCs3jM7cdwknIJRtNWnxXtHxuOBucaA2UdNun8kYNvgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZypDljxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF32606A31D;
	Wed, 16 Dec 2026 17:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZypDljxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2464F1F00936;
	Wed, 16 Dec 2026 17:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441951;
	bh=dW2Z2IZGqtsnCOvWpViiZAH+9oKpY7b4nPegX/mP7kE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZypDljxi2MHO1WaPThpqE2IXzXJkRmq2mnd87XxDLWN3I8ldOYdwrr1hCxlN+2OVc
	 abgUo02dz72w6THK5LpiG/Gb/ji3cpwedOxX+/ZX35o3x7aAqzSfE8qnsTkE6Mz96m
	 J5YW2WwDyD/wvZle2OVi/u+jcXMcFdSSNmv1l/MM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Kevin Cernekee <cernekee@gmail.com>,
	stable <stable@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH 6.12 607/747] serial: rp2: remove ports on IRQ request failure in probe
Date: Wed, 16 Dec 2026 15:51:17 +0100
Message-ID: <20261216145321.964956706@linuxfoundation.org>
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
@@ -754,9 +754,9 @@ static int rp2_probe(struct pci_dev *pde
 	rc = devm_request_irq(&pdev->dev, pdev->irq, rp2_uart_interrupt,
 			      IRQF_SHARED, DRV_NAME, card);
 	if (rc)
-		return rc;
+		rp2_remove_ports(card);
 
-	return 0;
+	return rc;
 }
 
 static void rp2_remove(struct pci_dev *pdev)


