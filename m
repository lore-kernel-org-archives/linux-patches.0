Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435481;
	b=QMITBnHiHEbNTjUCoC97TkO3BdBKDYEGqgVfbCNS3hwmrTpnMBkrzlaguBgmDGbcL8tw
	 Wrk1FXRBtOU/0Npj9R3M2Pxa2BrXthb9fMYbW+ZMt+412iFjydG1XShhoGChepbuKVH/q
	 c36d4GjyZMYzWMHRNlhe/VSg1YS3Jqo2w4QpNV7/zXWBhObxLm2Ag9hpatr/fGgXNAPHV
	 iivvU7RAzjKU0+3t6ZwRAWlxPs+pZADyjOjbv++jzFYoOCJUrpv22v0EdRizvIOhX/D0P
	 Y5P0CtgdgJj9oysx4aNc2uo8xO6MkLGfsqZCNY+hwFd30GFLAf+OQeFK3GtDFQoOnaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rZhmVVLHyooe6CNzdcAlyKg0KQFG7L9ZxTghpixMrb8=;
	b=hi91Qi94Y7RVHgNEUlYVuQXArySXzK5i4PMVTYJndYuscVvuG1ahfl9qnuN+8y1F/gYU
	 g/CShW/79l/AI+k5zFt/vHV2GBh/ehJzA1Pc6/j3clwTFacDV0XvAKBZS1DUVRKJDbziX
	 nCgxjRWxvYK2tjc9ZV5VSoFovsj7wT75cLAfDZBS3tbj2JAei5a/onU+YBXy6hJfx1xu/
	 MBwC0hJSQuP0x0MR/FbLwpcfBhkdpdzmMGy9dWYDqD0MY89Xc4AxkourS9PZsWP0HnrAz
	 SkiUbFJZPfJMPSoL02Mvl4jQqKQKR1NibzWhkdVrs6MANsJZZ3s3sX7jVKQ71c1BD9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bX0ajc3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F2E606A320;
	Wed, 16 Dec 2026 15:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bX0ajc3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51F41F01562;
	Wed, 16 Dec 2026 15:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435481;
	bh=rZhmVVLHyooe6CNzdcAlyKg0KQFG7L9ZxTghpixMrb8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bX0ajc3Zo0gXMWSyhCYKUsDI2Vw1Tr+Qac4PAmUmsxFm7PQK7S2eX0cBrBPUE+hr3
	 RyLB9Q9qfxITvNA2gCVErpS35n9x+UECHsJi5yhiif89QDWIh8cLLgPpHvECROjuJx
	 V05FXLjHdnm+F6mT6tQndoqcFK/g8ILjeRixB+W0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Neill Kapron <nkapron@google.com>,
	Chengyu Liu <lui2012qwq@gmail.com>
Subject: [PATCH 7.3 0715/1124] usb: musb: dsps: free the VBUS interrupt before the child teardown
Date: Wed, 16 Dec 2026 15:47:36 +0100
Message-ID: <20261216145400.689768512@linuxfoundation.org>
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


