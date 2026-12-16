Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443632;
	b=ybxolkqk3WoYKed6LfxVJBj9QRfa8pDO+Y8tpQwqewOv8Npi0odyQ//0Zxr7J2pK8yJ8
	 MFqoZBt+y+G6+nlBKN044LOtK6zzKHF4lmY51Z8UkLIALPe6gGWCMcI/PhB3iAdYStGfH
	 a4WlAJvSg2539u2ACnaIOUv5TXhFw6eFdK4aKvyeUJuU5TfJskzt1RISBcwLCfVpef9Vf
	 lgUqzOCFjfRyjYC+AHEEeR2ZDLmiFxXnytiAICpvkAsAmXjY375JnjaWfgzbUIanywUZ8
	 dux7AfN6o89oVVrCjkyEZ+/JP2fq3r8wdeG3XDj5S23qeWvy3B3tybZll/Z7zx2iUTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mgkCxxKaEs5qoijTG2EAM59o2TxqN3oF/CYaCcPV/sQ=;
	b=IZxzYJ1htHrEApKtBxzwVim47KjlXb9nONHA/6CbOs3VMY0iA+7FQrdoX+rH9ODQ6xIR
	 JZZZxmfzgGO7NNVfFAajc4+CLzFzLpqysYgV+WuyvDhZjjJoMZc1fFsde6futogoLSsQl
	 ISY1gwZC/wj65eIxDlS7d1e4oJ8WQ77VbeZuMwSeJg0M/86+5YKFNBEqcpb0lL10ioDag
	 mm3Xr5vUmZBv/5SjCWwUuFUqxh75JwERc4iIHGsq013DXJWgNDuzWW5rDVsug5duS+XEt
	 SrCd28P39X9R/Q96X8jiAtzRllT3MKQ370RL2vZeVHoWyB/aZwXkdpeNH8hgtePVgiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GiZrd7B2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0A2606A31D;
	Wed, 16 Dec 2026 17:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GiZrd7B2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DB6F1F00936;
	Wed, 16 Dec 2026 17:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443632;
	bh=mgkCxxKaEs5qoijTG2EAM59o2TxqN3oF/CYaCcPV/sQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GiZrd7B2KHBzpMlTfP9fXcuK9K2kNiLyZ+GOCDfixm0rwP+JR7aMyaL8cN2Le+mE0
	 bfFmP/QLQz1gDFWzZNsOpo/d4pThEG8aq1YFHz0oUf1xqb6As0Vqu2MUFeF3azST+t
	 28VmkdKwGQ8tmPLdP24SYZG5RVTGfbLhbTGFcL8w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.6 456/631] usb: musb: dsps: free the VBUS interrupt before the child teardown
Date: Wed, 16 Dec 2026 15:50:32 +0100
Message-ID: <20261216145306.178187766@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -917,6 +917,17 @@ static void dsps_remove(struct platform_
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


