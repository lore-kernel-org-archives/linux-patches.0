Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916776;
	b=vHBZvl067sPB77qgd9fniAVHvhJXmkJ2y2lCPZAAfLGLDtTr4xDvtHWPyGzC9k6K+6PW
	 7TJa8u3D+fmSVJhSk7b/+t4VIhISurn/WBoMNMLTDtRKX9sBYnpguiBdnZEB7AMZM3Fvk
	 ypw0UiLDj5W+XL/KivQNAs9UceWf3Xbk1Ifi+n+SNeKhZ4G+SAMgfNQ5J06fp1xLPL9VM
	 IbSjI0YXpGl9EAhJe013DH9kDRH2uH63yrPUs7YAyurzz8HvjMio9TYMio/TqCwE7ERYO
	 Ij1kT/XbYR8qFoyWUYG7ZlhObA2lv9hGAgUAUsnbY7zZC/t1omJHZEYTKC92Avtyejw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3E13/l9ux/i4d776LpbX3aMtb1w2o2BZxNK5dw8MCJg=;
	b=qynVuIeYr26J7aNrDO53E72z8lC76KbEmVQYj2hzjLht3mshJNg6bv7TxD3VhqXE3VPM
	 0FdS8pl2nhCy4LecqEzKrqDUr/fcRn1R7lsEsJL/IEa2iz8OuD7HE3KwFcoO0XMJFfGYg
	 p5uI2QQK+BqedeIXuB3ZBKQTX00n+9On4OWZ666AYY1x/4phufLOw1zKQ0+dbwN72QvxM
	 AnrBihxFyj3aXHwwIkmwJuQbqM59RjdNYvAp0oI9Yx57jKxjy/4ml9iWth+u6QBFVJ++1
	 Ld39/3e9fPipbYPj153ril8LJuQGJS3oBP1Kj6i4mwRs0k49/j+KfhlAUPN8RP3gZVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hobl+xft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891D9606A325;
	Thu, 10 Dec 2026 15:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hobl+xft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A2B1F00A04;
	Thu, 10 Dec 2026 15:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916776;
	bh=3E13/l9ux/i4d776LpbX3aMtb1w2o2BZxNK5dw8MCJg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hobl+xftDubOZVvN2H0lWeMJqPdfXIn5+ZJZSnDCxWwEdAegTcXsxqYXX+NmTaYLB
	 lYB98KJNsjZ7UkMwijXLAah2bcnq/HI1hgXDp5uhG5wGR2tkgvPKQXdby5ScpjoCNE
	 a+907AU6hB5ptqTy0wj5rvaZ5hKb2mTYp5CV5+Bc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.6 495/502] usb: dwc3-am62: shut down refclk on remove
Date: Thu, 10 Dec 2026 14:40:43 +0100
Message-ID: <20261210134036.240272306@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
@@ -284,9 +284,11 @@ static void dwc3_ti_remove(struct platfo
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
 


