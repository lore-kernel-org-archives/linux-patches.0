Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384997;
	b=FtIh9W4txfya65fXc3pPSGqqfhLOa71+928XHERPS3Z2Ad3+7ri/erLW6i20KF2rOCfd
	 0D5L4Wj6wMbI/QUhTj9k0zrUtYcqhlS3b4F70CCjMV1yZtlhWwta5Is//yfrbB/NGIcqw
	 mjlmQTvWovh3YGqo3szZ3nmBm/j+pT2kP7SOwg8qD4x8RZNMEM1fOgs+5B+qQrlD7HIUl
	 20BUAelZ499WJL0fHqMQEu5F/7GG3S3ngKBnd0WfM7hcJkEXpr9FnAHv6q9KGCf8RaP7V
	 V6b6l8gE8JjGkKT8jv4zCcMRbqDArq+HfPMIxk8gTD4QcYCrBUMJ9GMyWAHApIJsUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cQrKAcl04voOEGe37sUnSi3OCjTFr7Hdn83NmsnHcew=;
	b=LTdoQCXlkkAEzHr61RVJHsWtOqjurBF4cbgwOh30avnlbUyFWqJo0BRlWESNfEjggqu6
	 bAj4UG8ecDOYCxhX/a5A/8Uv6G40M2Vp9BWCDUc6UJTL1qBIRvdaH/8M30lZZJ6Uuu7Ij
	 xXrd6At0dXM6icXFiYn6UXRu1grigUVxS/tnWmRU11HpwB75EK5rBioyRNmsaM6H5qqb2
	 3/EehRGHMiUjyd6kMxlocRSD7Cse7NF7YtUzTAr/ohm5JQRzwoXfuIncw6lCEvXCEh7nE
	 /zWyDbJELSzC1gL7t3D0YxwxwCNqQEbnvlf8oLvmrGk6KhDA07tJuTjOJwh24p7IHcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z3wvBCel;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637C0606A322;
	Fri,  4 Dec 2026 11:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z3wvBCel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96CED1F000CE;
	Fri,  4 Dec 2026 11:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384997;
	bh=cQrKAcl04voOEGe37sUnSi3OCjTFr7Hdn83NmsnHcew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z3wvBCel/82/rTyhnYoHX1b2TlhSjb5hrZDHC1wC488qnJSx77LItyY3WWas36Woj
	 1a2L1SlsG1zdvHH3paMas0axCR4KWVxbdgwjI0kYrViuZKCxY+cMkvxpHgijJDpBh6
	 W5NIwGXB7yqDt51ShUAEVh5MTO4hfgL47oCJBwjU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John Crispin <john@phrozen.org>,
	Felix Fietkau <nbd@nbd.name>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0378/1167] wifi: mt76: mt7996: disable the RX NAPIs before the DMA cleanup
Date: Fri,  4 Dec 2026 18:56:45 +0900
Message-ID: <20261204100711.847929109@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: John Crispin <john@phrozen.org>

[ Upstream commit 7a5a3843178c61d99d939b231318692d08fff79b ]

mt7996_unregister_device() leaves the RX NAPIs enabled, so
mt76_dma_cleanup() deletes enabled NAPIs and destroys page pools that
are still bound to them. On rmmod, the kernel warns in
__netif_napi_del_locked() for every RX queue and in
page_pool_disable_direct_recycling(). Until the IRQ tasklet is disabled,
an interrupt can still schedule a NAPI that was already deleted.

Disable every RX NAPI that was added before the MCU exit and the DMA
cleanup. This includes the host RRO queues: mt76_dma_init() skips them,
but mt7996_dma_rro_start() adds their NAPIs later when WED is not
active, so a check for mt76_queue_is_wed_rro() would miss them.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: John Crispin <john@phrozen.org>
Link: https://patch.msgid.link/20261006205936.669125-27-nbd@nbd.name
Signed-off-by: Felix Fietkau <nbd@nbd.name>
[ sashal: Dropped the WED RRO context (the wed_rro.work cancel and mt7996_wed_rro_free() call) since they don't exist here; the hunk context uses rc_work and unregister_phy instead, with the same RX NAPI disable loop. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/mediatek/mt76/mt7996/init.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index 6acd7c10d28aa..38eef6fa154ce 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -930,6 +930,8 @@ int mt7996_register_device(struct mt7996_dev *dev)
 
 void mt7996_unregister_device(struct mt7996_dev *dev)
 {
+	int i;
+
 	cancel_work_sync(&dev->dump_work);
 	cancel_work_sync(&dev->reset_work);
 	cancel_work_sync(&dev->rc_work);
@@ -937,6 +939,10 @@ void mt7996_unregister_device(struct mt7996_dev *dev)
 	mt7996_unregister_phy(mt7996_phy2(dev), MT_BAND1);
 	mt7996_coredump_unregister(dev);
 	mt76_unregister_device(&dev->mt76);
+	for (i = 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
+		if (dev->mt76.napi[i].dev)
+			napi_disable(&dev->mt76.napi[i]);
+	}
 	mt7996_mcu_exit(dev);
 	mt7996_tx_token_put(dev);
 	mt7996_dma_cleanup(dev);
-- 
2.53.0



