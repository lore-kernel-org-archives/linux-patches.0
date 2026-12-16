Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435104;
	b=ljwCV9dk6deijekH9e511bNOVpBNU2xcLd31y3sT1Vfrl1eKfcqlV89zSYn286RZFE+3
	 Zi3TkOKB++/tK6gIiAR6/ERbMcF6NQcsjp3NeKR1iTEOtksMdLYTcj1qkqI4BsGoblxLg
	 t7HWXzZftydG+yRzvBFerlXaoby0GKxuXddvVlOSTRYRXdQcKTIrRiG2sqEuXtfc5N/Y/
	 Jk7cCTckJwtppPHH9N0t8byBRv3+/AuTyU7bwe3byfNWe8EbtLtobj+wD1yCxFJB3ZjZn
	 9aP7vteG7DkPBJo5mh47xRV8n2ayWxxGxy6v7uBTDEFeco4Q458OLXwDUmR2yNEt+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kfxpq5tVKrTF77Q94J9MjDHBRflO6Ctv0kI8FA3C9xI=;
	b=UdPJGDdieZPsuDTIfRbVzTe8wCq7zvwQErnwoei288uReo2e6tAgfStkry6F6Bn4G3wV
	 e/sWcH696JxtyInAZIAY+APi4L7OTR42KtxhWc1fwoB7mHEGL0jq0HAudZbUFusFpmfTe
	 e7dnQvcjUZ0l+pzke9rhexo/U5N2Szsd9BaS828O63ynis0PfKW3cYIZ65rlQFIjQeiP9
	 KTfhT0Z8E6yELuwQPhCdrIiMFshiKM03fjt79vid1LhLcNAhtYNDWnDY1oD2fbgG5Nfd+
	 NCPJoMsFKeFYdLX5X+lI++is6Jtrjz+nKU1OJS10iNPObWBPUvL2r20kuT8bYIsRuJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fm24ugSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E628606A31D;
	Wed, 16 Dec 2026 15:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fm24ugSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 820461F00936;
	Wed, 16 Dec 2026 15:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435104;
	bh=Kfxpq5tVKrTF77Q94J9MjDHBRflO6Ctv0kI8FA3C9xI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fm24ugSk326l0eTOx61Q7T+LG/O0zSEaRCCK0Xw+4qVrgBoC3NdHrJp4de6eijVg2
	 bl3Wvq5yAtnGUFwYK71DASD8baaRfAXMMM79SFbpVm/UhVByBlLeHIbxeUCNFroMWn
	 7gdP699X+ORdjA77XUJcmnDzAVGJmRFjhe3yFhpE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Kent Gibson <warthog618@gmail.com>,
	Adrian Ambrozewicz <aambrozewicz@nvidia.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0582/1124] gpiolib: cdev: dont report a failed line read as an edge
Date: Wed, 16 Dec 2026 15:45:23 +0100
Message-ID: <20261216145357.155617465@linuxfoundation.org>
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

From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

commit dcd5d2c2da6ed732b8e7eb415349d043018bc6c8 upstream.

With both edges requested, the IRQ threads read the line to tell a
rising edge from a falling one, and treat an error as a high level.

The read fails when the chip is gone. A driver's ->get() returns an
error once its device stops answering: pcf857x when the I2C transfer
fails, dln2 when the USB adapter is unplugged. Since gdev->chip became
SRCU-protected, the read also returns -ENODEV between gpiochip_remove()
and the IRQ being freed.

Drop the event when the read fails, as debounce_work_func() does.

Tested with gpio-sim removal (test delay in the IRQ threads) and a
test chip whose ->get() returns -EIO: both reported a rising edge, none
with this change. The HTE path was compile-tested.

Fixes: 61f922db7221 ("gpio: userspace ABI for reading GPIO line events")
Fixes: d83cee3d2bb1 ("gpio: protect the pointer to gpio_chip in gpio_device with SRCU")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261020-gpiolib-chip-removal-v3-0-aambrozewicz@nvidia.com?part=6
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Link: https://patch.msgid.link/20261124-gpiolib-chip-removal-v8-6-aambrozewicz@nvidia.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-cdev.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -636,6 +636,8 @@ static enum hte_return process_hw_ts_thr
 		level = (line->raw_level >= 0) ?
 				line->raw_level :
 				gpiod_get_raw_value_cansleep(line->desc);
+		if (level < 0)
+			return HTE_CB_HANDLED;
 
 		if (edflags & GPIO_V2_LINE_FLAG_ACTIVE_LOW)
 			level = !level;
@@ -736,6 +738,7 @@ static irqreturn_t edge_irq_thread(int i
 	struct line *line = p;
 	struct linereq *lr = line->req;
 	struct gpio_v2_line_event le;
+	int level;
 
 	/* Do not leak kernel stack to userspace */
 	memset(&le, 0, sizeof(le));
@@ -756,7 +759,10 @@ static irqreturn_t edge_irq_thread(int i
 
 	switch (READ_ONCE(line->edflags) & GPIO_V2_LINE_EDGE_FLAGS) {
 	case GPIO_V2_LINE_FLAG_EDGE_BOTH:
-		le.id = line_event_id(gpiod_get_value_cansleep(line->desc));
+		level = gpiod_get_value_cansleep(line->desc);
+		if (level < 0)
+			return IRQ_HANDLED;
+		le.id = line_event_id(level);
 		break;
 	case GPIO_V2_LINE_FLAG_EDGE_RISING:
 		le.id = GPIO_V2_LINE_EVENT_RISING_EDGE;
@@ -1974,6 +1980,8 @@ static irqreturn_t lineevent_irq_thread(
 	    && le->eflags & GPIOEVENT_REQUEST_FALLING_EDGE) {
 		int level = gpiod_get_value_cansleep(le->desc);
 
+		if (level < 0)
+			return IRQ_HANDLED;
 		if (level)
 			/* Emit low-to-high event */
 			ge.id = GPIOEVENT_EVENT_RISING_EDGE;


