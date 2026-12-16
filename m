Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445425;
	b=HXiiWJ2PaVm61OOwUEv10pm88TMKzNMz5ZhEsg0vTNEsgIfUGaTK5mvG8asB+mi33tFO
	 uubNBSN7TPJbEi1DwILnDMO689PthKhlw4XniRenyhhhGTO48B8uwPUxUzeBUnl/jICyF
	 2AXXGHtQo5Rzl9ZRYjnTfrQC5L9RJHt/Mt1qtspxIHvyRIE52Dt7W9a0GRpkdYtoGL3i6
	 qNPFUE2PZBLOEQa38IFS7hdqBicASArJP75f45VhcOzwRrEqIpf2tV05hrhDrHmJG/T9I
	 qI1jMiE+OAj6JfY8EaUjStr621dFdoD5ptJ1quR2p2NhDJB1mc0IyUECaT4wRoNCfHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PANcSDYwiF3pTE0jiCS9wZyX3lLUiFyL75E2Ttejm/U=;
	b=dI9pwtMT53gk41/kDz8g1fV3GGaC880ZJO8Wu4Gzn/e8ZbWecvnjmn3Ycr/DcrCaFPsh
	 HptEQOV9rgvqR+OmFyO36GCcHH6weIgvEo1hTdfmi0YiipjBSa4prv6++2sluGzfB4Ofu
	 qCVK5SMDemDvc1uIaDRV+a6BZRKL9baI+B7bmWslGNur/ED1h+ESba1j5+89+bTlmuv8c
	 xjAcA4f0EuapODMa7DdghcL5ty792lWeWTGmg1XSs0vcc3lg2ZxJvGg4QbYrtI1anypwA
	 Gajmv5dJ6scW+xIgyci0zkEbM+AnpUwlCiS/T7YCbrhIcJAcEsxPtnVwf5B+WSZtVxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NoJoNfGI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D916606A32D;
	Wed, 16 Dec 2026 18:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NoJoNfGI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B34F41F01565;
	Wed, 16 Dec 2026 18:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445425;
	bh=PANcSDYwiF3pTE0jiCS9wZyX3lLUiFyL75E2Ttejm/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NoJoNfGItC3FRoulKQ/RYkVR1tZAtFJK9KyNRA1uKd5xBYrW6EQBuRk8biFjAZDRd
	 yhTezbyoZvRcZwRCUD7/+W+MoNFSiNq4+UiSi3eRNl01lSnLr/Xkez4anF5z3fV1Ty
	 sz/v7UweKWC4rEIYiKUt0IxIjqgtfalVKk8sHil0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.1 404/540] usb: musb: dsps: free the VBUS interrupt before the child teardown
Date: Wed, 16 Dec 2026 15:51:01 +0100
Message-ID: <20261216145257.470682507@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Chengyu Liu <lui2012qwq@gmail.com>

commit 689f6a638d2e0dd977ac1fe0986a9399ba242504 upstream.

dsps_remove() unregisters the musb child, which deletes
musb->dev_timer and frees the structure, while the glue's VBUS
interrupt is devm-managed and only freed after dsps_remove() returns.
dsps_vbus_threaded_irq() re-arms the timer via dsps_mod_timer(), so
a VBUS event in between re-arms dev_timer past its deletion and
otg_timer() runs on freed memory.

Free the VBUS interrupt first, which also waits for any in-flight
handler, so nothing can re-arm the timer once the child teardown
runs.

Found by static analysis.

Fixes: 369469a92393 ("usb: musb: Add support for optional VBUS irq to dsps glue layer")
Cc: stable@vger.kernel.org
Reviewed-by: Neill Kapron <nkapron@google.com>
Signed-off-by: Chengyu Liu <lui2012qwq@gmail.com>
Link: https://patch.msgid.link/20261113063409.47485-3-lui2012qwq@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/musb/musb_dsps.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/drivers/usb/musb/musb_dsps.c
+++ b/drivers/usb/musb/musb_dsps.c
@@ -919,6 +919,17 @@ static int dsps_remove(struct platform_d
 {
 	struct dsps_glue *glue = platform_get_drvdata(pdev);
 
+	/*
+	 * The VBUS interrupt handler re-arms musb->dev_timer via
+	 * dsps_mod_timer(); the IRQ is devm-managed and would only be
+	 * freed after this function returns, while the child teardown
+	 * below deletes the timer and frees the musb structure.  Free
+	 * the interrupt first so no VBUS event can re-arm the timer
+	 * past that point.
+	 */
+	if (glue->vbus_irq)
+		devm_free_irq(glue->dev, glue->vbus_irq, glue);
+
 	platform_device_unregister(glue->musb);
 
 	pm_runtime_disable(&pdev->dev);


