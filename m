Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912608;
	b=BwPCTtbQBOcaZihRgkMVCcUuMfULg9Y1nMJLUcHy5yr3pluwl2xLdecYzCp0xG/VUhVZ
	 PRcWZE3wAxGwYaVbYRkZo8X9uUaMU2UvECVjROvU8bGMt76S1WRQfFwRzU5hrV3P54prl
	 QqBbqUGksAFuRoSAPITYRwF8c6MVhlYga7iSlqCLDl+zrV1TtVLWaTjTsRfHSPu2Fpgu3
	 hIbDA295e4QjBMPIIz1NIhbIlUDMKAd9CTDymyRovbnejfOiMCwHdXESgFyuC/HXZZ9KG
	 4Y+SoAfIsjHTPFH65iyimCDik5yArmSum3EesV8XD4YgCw3oYDbA2HKhmoevhEIQ8JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xxrJlRbW1U0Vsjk6wcPPu1iEdpgwcUnTU79xwRUaevo=;
	b=mjpKsKIRYPv5HZAkLllxk3BlhOw7TEuAc/QRFm7o5JYXdRhAeZY+RT4ja6Zez6YDG1dc
	 pqiUpvhaiOQfiC6i0pGnntegWiTMWVQOS+sS9a4xSCqn8KWzlaRPkwW686hNUuC9jhBA2
	 m9Hj8gprIFqluVR2Ru4EPENPBIc0zepmKMLBtnSdS0tbJrzhFseXSn6/ntnbsWLiPAl2l
	 9C/vE6OWuvgc168d1ERakMZG9KTBxqHKHVcbGwE+AYW047WKudhOkvN4hdmWmhjuA8ti5
	 0UmQ6NDLHAdoS+WhmseIpikZWsIgdsWVjVSStlL4hdQ9a9DPnlVuVoTC1I7TYxkrnJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hClWcsQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758F3606A31D;
	Thu, 10 Dec 2026 14:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hClWcsQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F19ED1F0092B;
	Thu, 10 Dec 2026 14:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912608;
	bh=xxrJlRbW1U0Vsjk6wcPPu1iEdpgwcUnTU79xwRUaevo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hClWcsQ4hhWyWK62ZZR4k2xML8IhaXHKFu//yPkocNiFhC9JBrUvzwmHCyafKuPxp
	 zZsa7XC/PBHCYmfRCkK4fdBktf0Td8klhH2cTVX1EC5XlzY4dLW97wVLrXkZHgLn8o
	 YKCfvL1QMWmFkxWF0q1+PCPPGkyWIFAFRvIM8uzM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 375/588] gpiolib: synchronize updates of descriptor labels
Date: Thu, 10 Dec 2026 14:37:27 +0100
Message-ID: <20261210134041.561313054@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 82028344caeed2ea3536708906adee02e472633d ]

desc_set_label() swaps desc->label with rcu_replace_pointer() but
without any synchronization of concurrent updates. The swap is a plain
read + write: two threads can observe the same old label and then call
call_scru() on the same SRCU head corrupting the state of the chain.

Add a spinlock to struct gpio_device - we're using a single spinlock for
all descriptors as using a per-descriptor lock would unnecessarily bloat
the size of the desc array with very little chance and no consequences of
contention - and use it to serialize the pointer update.

Cc: stable@vger.kernel.org
Fixes: 1f2bcb8c8ccd ("gpio: protect the descriptor label with SRCU")
Closes: https://sashiko.dev/#/bug/linux-2f7ac8b6-5034-4ff1-9afa-5700ff44e3e9
Link: https://patch.msgid.link/20261105-gpiolib-set-desc-label-corruption-v1-1-fa84726ceac0@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 11 ++++++++---
 drivers/gpio/gpiolib.h |  2 ++
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index b9b3a526695eb..e1beb7be69012 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -155,9 +155,12 @@ static int desc_set_label(struct gpio_desc *desc, const char *label)
 		strcpy(new->str, label);
 	}
 
-	old = rcu_replace_pointer(desc->label, new, 1);
-	if (old)
-		call_srcu(&desc->gdev->desc_srcu, &old->rh, desc_free_label);
+	scoped_guard(spinlock, &desc->gdev->desc_lock) {
+		old = rcu_replace_pointer(desc->label, new,
+					  lockdep_is_held(&desc->gdev->desc_lock));
+		if (old)
+			call_srcu(&desc->gdev->desc_srcu, &old->rh, desc_free_label);
+	}
 
 	return 0;
 }
@@ -1065,6 +1068,8 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 		goto err_free_ida;
 	rcu_assign_pointer(gdev->chip, gc);
 
+	spin_lock_init(&gdev->desc_lock);
+
 	ret = init_srcu_struct(&gdev->desc_srcu);
 	if (ret)
 		goto err_cleanup_gdev_srcu;
diff --git a/drivers/gpio/gpiolib.h b/drivers/gpio/gpiolib.h
index 2b4f479d32123..08124af7992a6 100644
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -34,6 +34,7 @@
  * @valid_mask: If not %NULL, holds bitmask of GPIOs which are valid to be
  * used from the chip.
  * @desc_srcu: ensures consistent state of GPIO descriptors exposed to users
+ * @desc_lock: synchronizes the updates to descriptor labels
  * @ngpio: the number of GPIO lines on this GPIO device, equal to the size
  * of the @descs array.
  * @can_sleep: indicate whether the GPIO chip driver's callbacks can sleep
@@ -68,6 +69,7 @@ struct gpio_device {
 	struct gpio_desc	*descs;
 	unsigned long		*valid_mask;
 	struct srcu_struct	desc_srcu;
+	spinlock_t		desc_lock;
 	unsigned int		base;
 	u16			ngpio;
 	bool			can_sleep;
-- 
2.53.0



