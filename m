Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915319;
	b=H+gPbsUSxCv3KtOMyyscZnD7Z3SShOzWWbl6i4zOTHskNRd1QdeUA1HYHIRjemQH5ixg
	 s+h8AHV1wNGJ9Ou8wG+Dj37VRxtkYBghA9v50vd/GhwgqKgbfxa7aCvi3iaVVQh7I5IXW
	 w96RJQS9WepMMUVL63bxdrxARjglhLjRNSd+9QrNJpPsw/HHDQj09ikoUS9Y2nirtg6Kb
	 0BZrLmNtIGV1JDQxnQtnQnNx8y33OOmoI5mIDDxfavF0vVGjllH8YEnrOD7fNZ1bayU/K
	 2nvmhJJ92/8KoXCdEfRKsrmgrMxaJMzoweOzslCEZBA9Br9RinMYUcXFW366SCWCu1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=syMfJAmB7JRPVZdhBE4jyGk0+MsAE4aYTqzDVbfg9oc=;
	b=Cf/es7wf2EBVSEbNobe6iu6Yeu7p81Qpn3D9OxsVIDj3lGj/Tbf8sbG5BYp7p3D+3qPD
	 q6DIQ5gPkGcdnfCs5Znh1xZuei4cDXBpgizeRIoCGyfTs9wputFu1/cVUSH3lwPjBqF1k
	 c5aW6Tt4596JWxS6QCrrnvyz3fdUMiddQTmvIN2GX+hojuQ41gPSuVj7E65F/zshjirIJ
	 OEUCDDXOXMJjUlrGbgp7+OCNzCJ+R9uSioN877k01zs+2e3QyhQdyhvQxd4k8Ilvd33re
	 ZiFSWxbNOyGTEEbXXD4QTdMDG/6BCLsqIPe/IMTyIhlaLoUqmy1SiP6QECXL1oL9/iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tBAOoXCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C18606A31D;
	Thu, 10 Dec 2026 15:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tBAOoXCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4541F0092B;
	Thu, 10 Dec 2026 15:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915319;
	bh=syMfJAmB7JRPVZdhBE4jyGk0+MsAE4aYTqzDVbfg9oc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tBAOoXCnEE3+Q9Oz/YmDyxlICUZgsrk2RO38z1NLFDKJgyanVcfhPZm38rzLm0HQn
	 pZ4zuLQ9CCs19Jo841FUNNRZsEEPaANcvnD3I6Z4hmWHDTAHVmZqEWVKd0HC+Bevz+
	 RkowY9mz0LbZJkXxcOOwkUzktScIw9LfLVjrJRyk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.12 581/592] usb: dwc3-am62: shut down refclk on remove
Date: Thu, 10 Dec 2026 14:40:52 +0100
Message-ID: <20261210134046.854278466@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

commit 9fb790aeb56b91c7c8a62dcc4bb64497b52f164c upstream.

dwc3_ti_remove() relies on pm_runtime_put_sync() to invoke the
runtime-suspend callback and disable the USB2 reference clock.  The
callback is not guaranteed to run: autosuspend may defer it, and a
reference held by pm_runtime_forbid() keeps the usage count above zero.
The following pm_runtime_disable() then cancels pending work while the
clock remains enabled.

Balance only the reference acquired by remove without requesting a suspend,
then disable runtime PM to drain any operation in progress.  Disable the
clock explicitly when the stable runtime status shows that the device was
not already suspended.  This also handles CONFIG_PM=n, where the runtime-PM
calls are stubs, without double-disabling the clock after a failed resume.

This issue was identified during our ongoing static-analysis research while
reviewing kernel code.

Fixes: 6661befe4100 ("usb: dwc3-am62: fix module unload/reload behavior")
Cc: stable@kernel.org
Assisted-by: OpenAI:GPT-5.6
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/CAGEsz8EXYLRxnOFOD=FxKn6QFFFTGhqDpsvs3q_dZw5dna8fTg@mail.gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/dwc3-am62.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/usb/dwc3/dwc3-am62.c
+++ b/drivers/usb/dwc3/dwc3-am62.c
@@ -309,9 +309,11 @@ static void dwc3_ti_remove(struct platfo
 	reg &= ~USBSS_MODE_VALID;
 	dwc3_ti_writel(am62, USBSS_MODE_CONTROL, reg);
 
-	pm_runtime_put_sync(dev);
+	pm_runtime_put_noidle(dev);
 	pm_runtime_disable(dev);
 	pm_runtime_dont_use_autosuspend(dev);
+	if (!pm_runtime_status_suspended(dev))
+		clk_disable_unprepare(am62->usb2_refclk);
 	pm_runtime_set_suspended(dev);
 }
 


