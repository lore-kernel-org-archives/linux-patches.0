Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435118;
	b=Y7G5pDE40Q5PBOMN9ebQQX685nd4hWVbCKZQMpSSv8C2SXm4jwtdg1YxEFkAKF17f0Ct
	 OA+woYwwveteAEih9eNg3bZ4pw0LdoXuqGdL7WLCHBuVDbIXsECs3Fyy+1KnBmXlg3YqY
	 m/MAv4WwppmOc2ieV679vRIPOe5JMi1XGRV2cCuU1liZ3uSq9QHLWGLCr4puGyBY+8viy
	 Cdx1DGbof6Um0IQ1RQM+TI0GVJeLxfc6ZWfCi/2iMnEnHNG0FX1AmdLK5uAU4Q3LftUd4
	 FaLOsgTjl+8xRsgwKMXBwMzOXpuCcThKZddLJKZOrlaT0b9C6ECekdLNM/12AZf6uVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435118;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i0MIzC0CHm7jQjrNo9tw55oev3Ar6gqGRLkIfei14iM=;
	b=WFoo0x4SW5SwukoHSF7PJu1e1CJ1njJfPCcrZVFVEd58fE2kALlw0dHzijX2dk9biJks
	 7tbk6vq+3dDRduTjrdXG41mpX3OkRZFN7Ao0yJlRZ9368kMZXQgNrxd8zQ3bHUiucpE8q
	 j3jmemrOlJ6BYiQLry7MP6XTpkWZ8pQeWLFt0ZlfLOtGdcECE8+KxP0llT/o692viaHDW
	 5UkSUAHKXD1GkYBaRsAOKJaIB6cLCfuFtkuwQMqzReTBql3eEvdhgQioOnPAmOlrMnlr7
	 jxgvxl1oOAixYVpm6sp/gTtoAX9a0PLWhb8LxqKWdWSWSMGWvEFXLsHi1J0zAq1PRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wsc9ecbV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBD2606A31D;
	Wed, 16 Dec 2026 15:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wsc9ecbV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E8BC1F00936;
	Wed, 16 Dec 2026 15:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435118;
	bh=i0MIzC0CHm7jQjrNo9tw55oev3Ar6gqGRLkIfei14iM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wsc9ecbVY0Q1363wss9gwQbdTlemn36ktuUZZLqGFZmI/qVrkdEiCl3dq/KJeIUoy
	 oOSTnSUy30Pb8XWyPkc4vfdbr9xKb+4Bc2D/0nBQlCfHtj3w78VnxZztfyp6KcNlfG
	 kgHZpXhnbSRrmBDsaqLgDbzuewSI16PyWi02pj60=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Adrian Ambrozewicz <aambrozewicz@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0587/1124] gpiolib: remove the shared GPIO proxies before freeing the remaining IRQs
Date: Wed, 16 Dec 2026 15:45:28 +0100
Message-ID: <20261216145357.296177035@linuxfoundation.org>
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

From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

commit 1f7d535465a5568187cbdfec3beb734bfb5e5015 upstream.

gpio_shared_proxy_to_irq() returns the parent chip's IRQ, so an edge
request on a proxy line holds an IRQ of the parent.

When the parent is removed, gpiochip_remove() frees the IRQs still
requested on its lines before it removes the proxies in
gpio_device_teardown_shared(). The release of a proxy line request is
serialized only with the proxy's own removal notifier, so if
gpiod_free_irqs() frees the IRQ between the release's irq_has_action()
check and its free_irq(), free_irq() warns:

  Trying to free already-free IRQ 22

Remove the proxies first, so the character device on each proxy frees
its IRQs before the rest are forcibly freed.

Reproduced on arm64 QEMU with a shared gpio-sim line and a test delay
before the release's free_irq(): 3 of 3 runs warned; with this change,
none.

Fixes: 1e4f6db614a3 ("gpiolib: support shared GPIOs in core subsystem code")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261103-gpiolib-chip-removal-v5-0-aambrozewicz@nvidia.com?part=7
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Link: https://patch.msgid.link/20261124-gpiolib-chip-removal-v8-8-aambrozewicz@nvidia.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1461,12 +1461,12 @@ void gpiochip_remove(struct gpio_chip *g
 
 	/*
 	 * No new interrupts can be requested through the character device now.
-	 * Have it free the ones it holds before forcibly freeing the rest, and
-	 * both before the irqchip and its mappings go away.
+	 * Have it free the ones it holds, also on the shared proxies, before
+	 * forcibly freeing the rest and removing the irqchip.
 	 */
 	blocking_notifier_call_chain(&gdev->device_notifier, 0, NULL);
-	gpiochip_free_remaining_irqs(gc);
 	gpio_device_teardown_shared(gdev);
+	gpiochip_free_remaining_irqs(gc);
 	gpiochip_irqchip_remove(gc);
 	acpi_gpiochip_remove(gc);
 	of_gpiochip_remove(gc);


