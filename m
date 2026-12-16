Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439168;
	b=P6AyPfv06CYonpyRyWo1InwTsd30uQw6Cbil3a1ad5dfziljDR4R+7vN5NFP9TSVnRV4
	 qAEpS3l8tFuGsDxmUkwF1tQnYYtsMqqajY5xJrtVcs6jcUxYvCzDJtKrzYyH0PwkCjrhP
	 aNNiUCWhcktd+EwXOXPiXgkhr4qQvkdn1c+Mqd8BtxKM43TfuvwjEM0TXFkCCmVKboXAg
	 79aN8f/sVjp8CB+shpMFNTIwI0705sqTD7mAs6uMveLvXnswl30IaE/MrOljEyQD7lUvB
	 fsDXZrgwotQjldZ4cf7CHFYFR/bHzexTtmNW2HR9TuL/JondJ6/CkwP/tcnd1T5ij8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VwsSa+5IX7qAamzifVI44sMHvSZsaeNewEyOqvkkH2E=;
	b=xhAPdBVpiDvclkCnwSda1dEESpFHU5ZXuwqVB+JCpGOJDEbVfWX7aJsZ3JxEvKqL8UjP
	 n5Af/ml5LvHIX5/zLzKcgpXAswAlhSmBsGzrBgy3c+shrV0pUP6n8i9jC8dXit8dh38Bl
	 JjZu1TblbAj/MhZ/3eXaIuiC7HkmstxRiFP2TKdlpwS2wMHGC43hs2yji7cHMQYtNLV97
	 jztJtCY9grpk1NFqIJ3WiTVUEo9NxE7iyDUUEVo8z41NfcsZb05Xtju7ziNC010rLxlyV
	 qSMotClLET2Beb3XPJtrYoAU3wZVt+cLYECqz2HjNlHPUGKcyLsQ8v/7EMoPCOF22Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LU/a8QBD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE49606A31D;
	Wed, 16 Dec 2026 16:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LU/a8QBD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ED121F01562;
	Wed, 16 Dec 2026 16:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439168;
	bh=VwsSa+5IX7qAamzifVI44sMHvSZsaeNewEyOqvkkH2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LU/a8QBDWLIQQogt1FSd25gA1ZSlyBM6mnWpqVC1BeCiPzGxcoX3d1wW2uODK4y8A
	 NKPqdtQaQ8gTaY9cuD+IQx2pm0tbY7NXmExkb+O2w9vInnE5OJdldG5OUGQdet8WO/
	 RHO/m4roBLIgSpP8vugmDmELNNRtWbnfY8qsE510=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 6.18 602/986] usb: musb: dsps: free the VBUS interrupt before the child teardown
Date: Wed, 16 Dec 2026 15:47:41 +0100
Message-ID: <20261216145343.335686195@linuxfoundation.org>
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
@@ -918,6 +918,17 @@ static void dsps_remove(struct platform_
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


