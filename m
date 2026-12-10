Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918062;
	b=2cCMLZIeVzkxe+LDgNAg1g8L+U2+4r8STCfDt9drzwNYFtKbgqiW06+muvIIB17dv0+G
	 2cWhBiJ6AtgVRKLvQAZ/VfDNm3KyVVyKc0/W0efOFOMhiO9cKEmycvE+vZCvHU1WNIlra
	 Mg8+HgdfkZVkgr/9Ucw4A4+yk2dchnTaT9ahdWrcU1WHDIuSQxeG2+HOmYdEx9ujHNNxu
	 8SndPrj0OVbdvCIDeYwJyOyU4MMVZQdJRWTa506mkpGE4UQrzRa/qPZ2H5ijgXRER1EEp
	 3mJ2P/I2jUyV6oua9HxEU1DsJyZlb5Rmbj3khhajeQAm+u4cj13ZCtRhg5a7Q6WrEVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IX59w20FHVuHk4uC8szmv+CI+yo7vFcfNwpc9Rbq3oI=;
	b=RqmVmiGPcPK0UoQyKjhwe6ediPxP/Xv8dwPTPqnLF0eodujqP42jF9zMk3xgVRecbpr9
	 836g0n2PL3oTrnk7heyKzdHMmlfgInuuMrIr8gX0225RQvFQFBLAS/bIDgxRZgg+I6zmI
	 bI1vvm8a4V4J4CHqm/jgRvazz3IFWWBJNOy+uixXVnG/ppSn6gwVt+yXzmaWd8MvXqaYT
	 j1SGnlUXbj70waf/rT9KFQQtbyz7nrE85Abxp955mAHFceQtz+D/tbU6FfYGjHmkl6bDO
	 jXno3ezrYp7eDscZfPvgCC6szBfgw4gzinSPA7CKisHqPpidKdUy+I80ByHwdkkzL8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zjX+PHCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9DA606A31A;
	Thu, 10 Dec 2026 15:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zjX+PHCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BA1D1F0092B;
	Thu, 10 Dec 2026 15:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918062;
	bh=IX59w20FHVuHk4uC8szmv+CI+yo7vFcfNwpc9Rbq3oI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zjX+PHCw5NxZ4JDGXqybUvpZyLQKowJoJpCjlD052hcI6Qe68irHyL9OY+CGTf/5x
	 KsjVmrctzo6SMVD0A2GvftVrgEv4By8H6tpJCesRu8ePAuvqw+j80gAzZyrCAruR8H
	 S5nB6ozWRRb1vAjv2j1phjQ62NlNrVSinKakk0tM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.1 436/443] usb: dwc3-am62: shut down refclk on remove
Date: Thu, 10 Dec 2026 14:40:39 +0100
Message-ID: <20261210134031.665306616@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
@@ -263,9 +263,11 @@ static int dwc3_ti_remove(struct platfor
 	reg &= ~USBSS_MODE_VALID;
 	dwc3_ti_writel(am62, USBSS_MODE_CONTROL, reg);
 
-	pm_runtime_put_sync(dev);
+	pm_runtime_put_noidle(dev);
 	pm_runtime_disable(dev);
 	pm_runtime_dont_use_autosuspend(dev);
+	if (!pm_runtime_status_suspended(dev))
+		clk_disable_unprepare(am62->usb2_refclk);
 	pm_runtime_set_suspended(dev);
 
 	platform_set_drvdata(pdev, NULL);


