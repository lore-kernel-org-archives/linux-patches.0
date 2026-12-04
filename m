Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385326;
	b=qyvc/afZZhmKkhNv2KH9g7aqPLi9a+6vXrEpdp9AZpNldv8m3CzIlsG4dM1X2nl3XyaK
	 Azgg6kbNK8soXE2kTjMPYEnb63abnRWiLcH9cnaDxV0kkDQngspcrAoendPQZ/+Nc1HkZ
	 9to7qZuv/V6knnykvuwpR9WTokILLhLwskEzpksqZkbhjuqIhpUa+F9kdp9uZx2aTXOkg
	 SXi94ePxPS4x7rrjQXgazUfOIFXe8Y1InPCBDXu69MCy25mVHMEUxq69IvTXpwSBNc3Z8
	 ubfwbYr37GZ3uGgDesb6zwkugWGkInfnuhePLUDOlsUplYz0mXTKC1hnOyyXiEWD20Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JtIwKyaKWlyHk4MIRgUsEVt3vvWDHImbyd9EHTcHGQQ=;
	b=bSJ3BhZgXojG7DbySmStITjrKwGcYROtjmUDuCES/GM0mtoB2Eo//0lm1X8iOkOJbk9A
	 lRmkSMR3kgKidgVk8PAl/CiUgNfEaZoz1mUfRnfhLJ8/8Me5Rd7rxNwPAUlx4LZBU6Q1S
	 u/zaA7TqkWCFsOLSxHSsomRUobI3njfkegs813DjX/Bn2xJUFfVTBq+9HlwrmY2g++CX8
	 2hD5tSaCfol/Gig2YQpUOdQ42hZC7kbPRK/bML8Zz+cZIOi9KE1AKFmkcYNSJovUGU9EZ
	 PlIWNmgQNFPsNHUHK9ozP0ybkbZu+yn6iuOjYwCAtwZMCGXGFPNAot9RUW5daRaL2+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jZyRaQjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A7C606A322;
	Fri,  4 Dec 2026 11:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jZyRaQjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2A591F000C2;
	Fri,  4 Dec 2026 11:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385326;
	bh=JtIwKyaKWlyHk4MIRgUsEVt3vvWDHImbyd9EHTcHGQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jZyRaQjb58t5O+viGD1Eov40OxXws95Rl+1cO7rjugOII/U29ftzIbt7w4oXZJR+o
	 sjKxGUvjNGFC7UxKB7l3EL2g4Ve0TSZ1iwErR+NwBhmCAKG0y4dFeou0LItLdILaAv
	 oqhvqOC1xBSJtOTvDQHwWlhZN80/B3bV5yVrtL3c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tapio Reijonen <tapio.reijonen@vaisala.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 0511/1167] net: dsa: microchip: initialize the IRQ access mutex
Date: Fri,  4 Dec 2026 18:58:58 +0900
Message-ID: <20261204100715.374034391@linuxfoundation.org>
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

From: Tapio Reijonen <tapio.reijonen@vaisala.com>

commit ba1dc196502f3435f4ae53ed6745caacf066f83e upstream.

ksz_switch_register() initializes dev_mutex, regmap_mutex, alu_mutex and
vlan_mutex but not lock_irq, which the IRQ chip takes in its bus lock
callbacks on every mask and unmask of a switch interrupt, and the PTP
code takes the same way. The zeroed mutex happens to work on the
uncontended fast path, but with CONFIG_DEBUG_MUTEXES the first lock,
from the IRQ domain mapping during probe, warns:

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  WARNING: kernel/locking/mutex.c:625 at __mutex_lock
  ...
  ksz_irq_domain_map
  irq_domain_associate_locked
  irq_create_mapping_affinity
  ksz_irq_common_setup
  ksz9477_setup
  dsa_register_switch
  ksz_spi_probe

and turns lock debugging off for the rest of the boot.

Initialize it with the other mutexes.

Triggered at every boot of a KSZ9897S over SPI on an i.MX6 SoloX board
with CONFIG_DEBUG_MUTEXES, on v7.4-rc1 and earlier. With this patch the
same board boots with lock debugging enabled and it stays enabled
(debug_locks 1) through two hours of unrelated stress tests.

Fixes: c9cd961c0d43 ("net: dsa: microchip: lan937x: add interrupt support for port phy link")
Cc: stable@vger.kernel.org
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261104-ksz-irq-mutex-init-v1-1-e3bb7d9dbd80@vaisala.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/dsa/microchip/ksz_common.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/net/dsa/microchip/ksz_common.c
+++ b/drivers/net/dsa/microchip/ksz_common.c
@@ -3564,6 +3564,7 @@ int ksz_switch_register(struct ksz_devic
 	mutex_init(&dev->regmap_mutex);
 	mutex_init(&dev->alu_mutex);
 	mutex_init(&dev->vlan_mutex);
+	mutex_init(&dev->lock_irq);
 
 	ret = ksz_switch_detect(dev);
 	if (ret)


