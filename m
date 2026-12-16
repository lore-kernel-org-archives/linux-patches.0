Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442127;
	b=AKC3qC0fVaHzUXqKyJF+7PHb32gguGpAjHBQaSnHhlZzKJg6kh67qwZEiJ5YXtqNVn/R
	 eaUcYaCGrmUDVED+WlQ26hpe53kTAEtConj7Ta6zet27sNuBbp2RnsRAmGvuIvQW5HA82
	 sOtclt0kr5IzgHB1QW/4I5fcswwK/jWoAHyglPzqc8JDDvvfFIKjY1hz8vI1xd+BLDYDA
	 sAj9g5srhUvxL/9ju1AUs1GKDSkqzlZ/fhuuhqUXY6V0XkFaIcULS0ZF8+z/D60xyeJ/v
	 02t6BF5eyxq0cGiNGDfArX9y28EVAdSyrCEOZxqVzu/F2lHFySLAzDrCUexFUyvmPmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DngXhTZC75a9PKidFsfc6xq3xyuAsHNEwAkht6lJk54=;
	b=mP7U6e3LCnOy3DfyuP0QfWtC52M38uEpns3fVm801OsoLRmEXnk6bM4shTJScr27Fwi6
	 BUj+rj3B4NpWadU43yBrrOclMb8SgMM4t9x6cDxCUjgi85HM7WrHW3xBTGS1IBaoFgiQb
	 dq8gXvan20g7hT0Y0dQ1BABh1BW1Ntzl4LVheVibNJ/M2PRbGNAF5Dcn0LmrOXsNXVkpW
	 vWtjg8Pb7v4OSRiOsG8SOBC7uXhvWHuToQPjXXo4vFSEtEa+b94la556WMBSFeC3rxsTv
	 bu6DJKb8QBGpoWPJrVy0Zf/Rl9W0HOTrE6Xu8pWQfSE5+daZinWLJrWiiHsSVCvM5pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G9vG6pM2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F13606A31D;
	Wed, 16 Dec 2026 17:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G9vG6pM2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77AF91F00936;
	Wed, 16 Dec 2026 17:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442127;
	bh=DngXhTZC75a9PKidFsfc6xq3xyuAsHNEwAkht6lJk54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G9vG6pM2gwDe7Uk61XpjWOonBWQNk6u2kmUAM1K6iXzHknW92MRbePbnp9jz2K8wE
	 CsH9M/opDD0og/F0wlZTVdsraxuRlt5cokpnQC0JIQ0N6y4XCB+ScLaWhhw05lTxi9
	 bejr9JYC6YQNPSDE0BsqBLphvbiydDLn4HfPu0SA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	BeaCox <0xbeac@gmail.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 668/747] mmc: dw_mmc: drain bh_work on host removal
Date: Wed, 16 Dec 2026 15:52:18 +0100
Message-ID: <20261216145323.406361073@linuxfoundation.org>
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

From: BeaCox <0xbeac@gmail.com>

commit 5c9c3f4797759316396958b3b040334fe17766e7 upstream.

dw_mci_remove() does not drain bh_work before the driver core releases
the devm-managed host.  The interrupt handler, the fault-injection timer
and the DMA completion path can queue that work, and its callback
accesses the host and MMC request state.  A work item that is still
pending or running after remove returns dereferences freed memory.

This is not a regression from the tasklet-to-BH-workqueue conversion.
The tasklet that bh_work replaced was never killed in dw_mci_remove()
either, going back to the original driver.  Commit 921c87ba3893
("mmc: Convert from tasklet to BH workqueue") only replaced
tasklet_schedule() with queue_work().

After removing the MMC host and masking controller interrupts, drain
the interrupt handler and disable the work synchronously.  Disabling
the work also rejects later queue attempts, unlike cancellation alone.
Stop the fault-injection timer after the work callback has finished so
that it cannot rearm the timer after teardown has cancelled it.

Fixes: f95f3850f7a9 ("mmc: dw_mmc: Add Synopsys DesignWare mmc host driver")
Cc: stable@vger.kernel.org # 6.11+
Signed-off-by: BeaCox <0xbeac@gmail.com>
Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/dw_mmc.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -3597,6 +3597,11 @@ void dw_mci_remove(struct dw_mci *host)
 	mci_writel(host, RINTSTS, 0xFFFFFFFF);
 	mci_writel(host, INTMASK, 0); /* disable all mmc interrupt first */
 
+	synchronize_irq(host->irq);
+	/* Stop the work before the timer that it can rearm. */
+	disable_work_sync(&host->bh_work);
+	dw_mci_stop_fault_timer(host);
+
 	/* disable clock to CIU */
 	mci_writel(host, CLKENA, 0);
 	mci_writel(host, CLKSRC, 0);


