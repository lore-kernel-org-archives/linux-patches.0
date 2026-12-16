Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436023;
	b=x3C4Hr4eidC/mVs4MoiaSr3bmCg2RDloivDrDP7oJ7sSqd5b6nRpNSc8Bw2NFdpnfgyW
	 Rh1R7DLIwQtMmtmeCAPkhBIhFlF9HA66xMcx/ai5MNDVFIu5gpIZP5q8itzWT/IPp4qzr
	 zM78ij/bU+rRa2ZqC2fD3l/rmPj6NmaQH5m7o5fV7Ojyd91s9QdbJaqHX28VevbFvJ7ml
	 ddC4yOGIZLtS43DyROZw1A7hcuA+weWlXD/bKP4AWPHhWFvn2Y2nBk5JSN+RdiMfR0Tkn
	 X/KY8TSaAJBmljXTVFjfq6WPaQCGM5wqr3PM4si6SE4X+Ntpc5r0jcI1b/f2mC/3VDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xEK6J+wzWdhZ+6dkxk21Loculu/hwuszhC6jzRLmAvE=;
	b=xK0Brq56I70jWPqqzGJ3MiBuCNjZ7rNQgPjv6CKnfUSGTkP6etee83hFoaG9Lr5OHnrX
	 BI79xScfkZGq82FmxqbQgipsyFe6wUjctr1LqPw3r4gtHskokmrYmLJ9OAVjARmbBN++w
	 kc22iSRHGw3/ovf4Coyz/gjR2CRiWIg28GD8BzlaePU2830tw9HJz3kJxbap4I0qZOB+U
	 YBqfBqjCxkoNfdQZ3TGkhpfB9UauBvlj3HOhb6ycOG7EMKysLSh7K46eR8f73d0ksLvvr
	 OPalkCRat9HMRuf9hevWNhLAvl4ujHtZuKMl4hifHXO787L0oF8qFKemH4Zy2rdGM2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RzgOJC+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C12606A31D;
	Wed, 16 Dec 2026 15:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RzgOJC+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E85B11F00936;
	Wed, 16 Dec 2026 15:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436023;
	bh=xEK6J+wzWdhZ+6dkxk21Loculu/hwuszhC6jzRLmAvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RzgOJC+S/82y1KwND1XOgD4kmAbB63BzGpT/eQE2UtLslWUCTC1wlZyLXMTt6IQDn
	 wy4LRkFHoUNl0OaXk5gsbwBCcIT+cJhEqS+CrKtyJvovIt0OZdnVqmCMkE3uU5K7ff
	 BA/K0jPThF6Ln1oJ6oosskGniY/RtJu6FIU+OzAw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	BeaCox <0xbeac@gmail.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0909/1124] mmc: dw_mmc: drain bh_work on host removal
Date: Wed, 16 Dec 2026 15:50:50 +0100
Message-ID: <20261216145405.567929389@linuxfoundation.org>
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
@@ -3410,6 +3410,11 @@ void dw_mci_remove(struct dw_mci *host)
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


