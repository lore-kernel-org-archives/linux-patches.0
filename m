Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439638;
	b=RZidBN2ferwF9fsVTEKc9Jqt/unuSKP0TJ5h+THet8gsEVIxz51HX1ilik+WnhNkTcEw
	 2kgJ8svMGuwhNwrzDV2LuwU2E6t+Pt2DC3KBkWheBbYaT+LqC+V2ADdoybrX5F6/22h77
	 2LfuN5LnUgQn+HAkOOArY7EqG7DkdpHMnozTZZv8vEK+An3ObJulI9BLF8cVEF/wlaTad
	 zEnRrhmXOlQUjbUABj9e/SRxXN/INvf333a6WWqN0ZfDhd5pRghAc04j+JlQp507X9ZZY
	 ryPj/L0CUsSiFAqmwwkBSKHKVQxPEwLQnzP0Hg2DsaN6fPxEuHuzuVupZGrpwiglh4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QxVRH2qTpvhkXzNkbtzf+nd7PUcHbmpf0FHUOcTHdEA=;
	b=ZJtenqhhA7eKezBXq2CJTcAXxeGIN59F8nKXHoQID4Mf2JzWtbj+yBhdGFDhs9DFEsYt
	 WQZeEGbASRXC+53+ctCyQzo8/Fho1IEjM5O3111bv/mIMg3hNrbMdCdkvvnzthnje315k
	 q628AIWK+EH7peVTNHN95w1V9Efp+TGSogwFhmII641c8V1gxXEoR/L6elFIRmMwz8y1W
	 MPvaO7WM1D1qTF3ogag18d+pKsd9QJ3jAf76qN6ay4drh71hrV/u+P6hKMG/RFlg7Tgfq
	 Bbk6rcDb/R9j7GJhh14kMsWzsU1VH+ECkI8E29H5cx1DycUx1gRjK+ziuMauahUfBDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pEvhaAxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5A0606A31D;
	Wed, 16 Dec 2026 16:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pEvhaAxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8F71F0156D;
	Wed, 16 Dec 2026 16:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439637;
	bh=QxVRH2qTpvhkXzNkbtzf+nd7PUcHbmpf0FHUOcTHdEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pEvhaAxA608ZVEJ2LAcJmyNC8c4c3fsP+8dGkOLNpYy6+zkIWKY6Jm1nH7vVhQ9k8
	 tRHGUMS5QsaNM51N3dMp+6YNX7WK5i5qmVCjJ9+9yi+9cT8W8dkf7+Kb3eXYlXhMzD
	 bBsjpA++s6Y/oDQautQL0WLF4QB+MD8r52O9Sc/8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	BeaCox <0xbeac@gmail.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 769/986] mmc: dw_mmc: drain bh_work on host removal
Date: Wed, 16 Dec 2026 15:50:28 +0100
Message-ID: <20261216145347.349185750@linuxfoundation.org>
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
@@ -3591,6 +3591,11 @@ void dw_mci_remove(struct dw_mci *host)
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


